// Writes Signal receive vectors for the Dart port: Alice (Go libsignal)
// sends to Bob (Go libsignal), Bob decrypts everything, and the file
// records Bob's private keys, every ratchet key Bob generated (in order),
// and each delivery Bob decrypted with its plaintext.
//
// Copy into a go.mau.fi/libsignal v0.2.3 checkout's tests/ folder, then:
//
//	SIGNAL_VECTORS=/abs/path/signal_vectors.json go test -run TestWriteSignalVectors -v ./tests/
//
// crypto/rand.Reader is replaced by a seeded stream, so the file is the
// same on every run.
package tests

import (
	"context"
	"crypto/rand"
	"crypto/sha256"
	"encoding/binary"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"testing"

	"go.mau.fi/libsignal/keys/prekey"
	"go.mau.fi/libsignal/protocol"
	"go.mau.fi/libsignal/serialize"
	"go.mau.fi/libsignal/session"
	"go.mau.fi/libsignal/state/record"
	"go.mau.fi/libsignal/util/optional"
)

type seededStream struct {
	seed    []byte
	counter uint64
	buf     []byte
}

func (s *seededStream) Read(p []byte) (int, error) {
	for len(s.buf) < len(p) {
		var c [8]byte
		binary.BigEndian.PutUint64(c[:], s.counter)
		s.counter++
		h := sha256.Sum256(append(append([]byte{}, s.seed...), c[:]...))
		s.buf = append(s.buf, h[:]...)
	}
	copy(p, s.buf[:len(p)])
	s.buf = s.buf[len(p):]
	return len(p), nil
}

type vectorPreKey struct {
	ID      uint32 `json:"id"`
	Private string `json:"private"`
}

type vectorBob struct {
	IdentityPrivate     string         `json:"identityPrivate"`
	IdentityPublic      string         `json:"identityPublic"`
	RegistrationID      uint32         `json:"registrationId"`
	SignedPreKeyID      uint32         `json:"signedPreKeyId"`
	SignedPreKeyPrivate string         `json:"signedPreKeyPrivate"`
	PreKeys             []vectorPreKey `json:"preKeys"`
}

type vectorDelivery struct {
	Kind      string `json:"kind"`
	Bytes     string `json:"bytes"`
	Plaintext string `json:"plaintext"`
	// Whether this pre-key message set up a session, rather than arriving
	// for one Bob already had (current or archived).
	StartsSession bool `json:"startsSession"`
}

type vectorScenario struct {
	Name               string           `json:"name"`
	Bob                vectorBob        `json:"bob"`
	BobRatchetPrivates []string         `json:"bobRatchetPrivates"`
	Deliveries         []vectorDelivery `json:"deliveries"`
}

type conversation struct {
	t           *testing.T
	ctx         context.Context
	serializer  *serialize.Serializer
	alice, bob  *user
	aliceCiph   *session.Cipher
	bobCiph     *session.Cipher
	scenario    *vectorScenario
	sent        []protocol.CiphertextMessage
	plain       [][]byte
	lastRatchet string
}

func (c *conversation) aliceSends(texts ...string) []int {
	var indexes []int
	for _, text := range texts {
		m, err := c.aliceCiph.Encrypt(c.ctx, []byte(text))
		if err != nil {
			c.t.Fatal(err)
		}
		c.sent = append(c.sent, m)
		c.plain = append(c.plain, []byte(text))
		indexes = append(indexes, len(c.sent)-1)
	}
	return indexes
}

func (c *conversation) bobReceives(index int) {
	m := c.sent[index]
	var plain []byte
	var err error
	kind := "msg"
	startsSession := false
	switch typed := m.(type) {
	case *protocol.PreKeySignalMessage:
		kind = "pkmsg"
		parsed, perr := protocol.NewPreKeySignalMessageFromBytes(typed.Serialize(), c.serializer.PreKeySignalMessage, c.serializer.SignalMessage)
		if perr != nil {
			c.t.Fatal(perr)
		}
		before, lerr := c.bob.sessionStore.LoadSession(c.ctx, c.alice.address)
		if lerr != nil {
			c.t.Fatal(lerr)
		}
		startsSession = !before.HasSessionState(int(parsed.MessageVersion()), parsed.BaseKey().Serialize())
		plain, err = c.bobCiph.DecryptMessage(c.ctx, parsed)
	case *protocol.SignalMessage:
		parsed, perr := protocol.NewSignalMessageFromBytes(typed.Serialize(), c.serializer.SignalMessage)
		if perr != nil {
			c.t.Fatal(perr)
		}
		plain, err = c.bobCiph.Decrypt(c.ctx, parsed)
	}
	if err != nil {
		c.t.Fatalf("Bob could not decrypt delivery %d: %v", index, err)
	}
	if string(plain) != string(c.plain[index]) {
		c.t.Fatalf("delivery %d decrypted to %q", index, plain)
	}
	c.scenario.Deliveries = append(c.scenario.Deliveries, vectorDelivery{
		Kind:          kind,
		Bytes:         hex.EncodeToString(m.Serialize()),
		Plaintext:     hex.EncodeToString(plain),
		StartsSession: startsSession,
	})
	loaded, err := c.bob.sessionStore.LoadSession(c.ctx, c.alice.address)
	if err != nil {
		c.t.Fatal(err)
	}
	// whatsmeow keeps sessions in SQL, so every record it loads has been
	// serialized and is not "fresh"; the in-memory store's record stays
	// fresh forever, and a second session would then replace the first
	// instead of archiving it. Round-trip it the way whatsmeow's store does.
	record, err := record.NewSessionFromBytes(loaded.Serialize(), c.serializer.Session, c.serializer.State)
	if err != nil {
		c.t.Fatal(err)
	}
	if err := c.bob.sessionStore.StoreSession(c.ctx, c.alice.address, record); err != nil {
		c.t.Fatal(err)
	}
	ratchet := record.SessionState().SenderRatchetKeyPair().PrivateKey().Serialize()
	r := hex.EncodeToString(ratchet[:])
	if r != c.lastRatchet {
		c.scenario.BobRatchetPrivates = append(c.scenario.BobRatchetPrivates, r)
		c.lastRatchet = r
	}
}

// bobReplies sends a reply Alice decrypts, so Alice's next message steps
// the ratchet. Bob's sending is not part of the vectors.
func (c *conversation) bobReplies(text string) {
	m, err := c.bobCiph.Encrypt(c.ctx, []byte(text))
	if err != nil {
		c.t.Fatal(err)
	}
	parsed, err := protocol.NewSignalMessageFromBytes(m.Serialize(), c.serializer.SignalMessage)
	if err != nil {
		c.t.Fatal(err)
	}
	if _, err := c.aliceCiph.Decrypt(c.ctx, parsed); err != nil {
		c.t.Fatal(err)
	}
}

func newConversation(t *testing.T, name string, withOneTimePreKey bool) *conversation {
	ctx := context.Background()
	serializer := newSerializer()
	alice := newUser("Alice", 1, serializer)
	bob := newUser("Bob", 2, serializer)
	alice.buildSession(bob.address, serializer)
	bob.buildSession(alice.address, serializer)

	preKeyID := optional.NewEmptyUint32()
	var preKeyPublic = bob.preKeys[0].KeyPair().PublicKey()
	if withOneTimePreKey {
		preKeyID = bob.preKeys[0].ID()
	} else {
		preKeyPublic = nil
	}
	bundle := prekey.NewBundle(
		bob.registrationID, bob.deviceID, preKeyID, bob.signedPreKey.ID(),
		preKeyPublic, bob.signedPreKey.KeyPair().PublicKey(),
		bob.signedPreKey.Signature(), bob.identityKeyPair.PublicKey(),
	)
	if err := alice.sessionBuilder.ProcessBundle(ctx, bundle); err != nil {
		t.Fatal(err)
	}

	identityPrivate := bob.identityKeyPair.PrivateKey().Serialize()
	signedPrivate := bob.signedPreKey.KeyPair().PrivateKey().Serialize()
	scenario := &vectorScenario{
		Name: name,
		Bob: vectorBob{
			IdentityPrivate:     hex.EncodeToString(identityPrivate[:]),
			IdentityPublic:      hex.EncodeToString(bob.identityKeyPair.PublicKey().Serialize()),
			RegistrationID:      bob.registrationID,
			SignedPreKeyID:      bob.signedPreKey.ID(),
			SignedPreKeyPrivate: hex.EncodeToString(signedPrivate[:]),
		},
	}
	for _, k := range bob.preKeys[:3] {
		private := k.KeyPair().PrivateKey().Serialize()
		scenario.Bob.PreKeys = append(scenario.Bob.PreKeys, vectorPreKey{ID: k.ID().Value, Private: hex.EncodeToString(private[:])})
	}
	return &conversation{
		t: t, ctx: ctx, serializer: serializer, alice: alice, bob: bob,
		aliceCiph: session.NewCipher(alice.sessionBuilder, bob.address),
		bobCiph:   session.NewCipher(bob.sessionBuilder, alice.address),
		scenario:  scenario,
	}
}

func TestWriteSignalVectors(t *testing.T) {
	out := os.Getenv("SIGNAL_VECTORS")
	if out == "" {
		t.Skip("SIGNAL_VECTORS not set")
	}
	rand.Reader = &seededStream{seed: []byte("intersyntactic signal vectors")}

	var scenarios []*vectorScenario

	// The live case: the sender took a one-time pre-key and sends several
	// pre-key messages before hearing back, delivered out of order; then
	// replies step the ratchet twice, with a gap and a reordering.
	c := newConversation(t, "one-time pre-key, reordered, two ratchet steps", true)
	first := c.aliceSends("history sync", "app state keys", "third")
	c.bobReceives(first[0])
	c.bobReceives(first[2])
	c.bobReceives(first[1])
	c.bobReplies("reply one")
	second := c.aliceSends("after the first step", "skipped then read", "ahead")
	c.bobReceives(second[2])
	c.bobReceives(second[0])
	c.bobReceives(second[1])
	c.bobReplies("reply two")
	third := c.aliceSends("after the second step")
	c.bobReceives(third[0])
	scenarios = append(scenarios, c.scenario)

	// The sender starts a second session while a message from the first is
	// still in flight: the first is archived, the late message is read in
	// it (promoting it), and the next message from the second session is
	// read in the archive again.
	c = newConversation(t, "a new session, then a late message from the old one", true)
	old := c.aliceSends("first session", "late from the first session")
	c.bobReceives(old[0])
	again := prekey.NewBundle(
		c.bob.registrationID, c.bob.deviceID, c.bob.preKeys[1].ID(), c.bob.signedPreKey.ID(),
		c.bob.preKeys[1].KeyPair().PublicKey(), c.bob.signedPreKey.KeyPair().PublicKey(),
		c.bob.signedPreKey.Signature(), c.bob.identityKeyPair.PublicKey(),
	)
	if err := c.alice.sessionBuilder.ProcessBundle(c.ctx, again); err != nil {
		t.Fatal(err)
	}
	renewed := c.aliceSends("second session", "second session again")
	c.bobReceives(renewed[0])
	c.bobReceives(old[1])
	c.bobReceives(renewed[1])
	scenarios = append(scenarios, c.scenario)

	// The phone may encrypt with the signed pre-key alone.
	c = newConversation(t, "signed pre-key only", false)
	only := c.aliceSends("no one-time key", fmt.Sprintf("%0300d", 7))
	c.bobReceives(only[0])
	c.bobReceives(only[1])
	scenarios = append(scenarios, c.scenario)

	data, err := json.MarshalIndent(map[string]any{
		"source":    "go.mau.fi/libsignal v0.2.3, tests/signal_vectors_test.go",
		"scenarios": scenarios,
	}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(out, append(data, '\n'), 0o644); err != nil {
		t.Fatal(err)
	}
}
