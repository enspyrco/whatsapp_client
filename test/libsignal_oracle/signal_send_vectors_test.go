// Writes Signal send vectors for the Dart port. In each scenario one
// party is "local", the part Dart plays, and the other is "remote". The
// file records the local party's keys, every key pair it generated (in
// order), the remote's pre-key bundle when the local party starts the
// session, and each step: what local sent, byte for byte, and what it
// received.
//
// Copy beside signal_vectors_test.go (it uses that file's seededStream)
// in a go.mau.fi/libsignal v0.2.3 checkout's tests/ folder, then:
//
//	SIGNAL_SEND_VECTORS=/abs/path/signal_send_vectors.json go test -run TestWriteSignalSendVectors -v ./tests/
package tests

import (
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"io"
	"os"
	"testing"

	"go.mau.fi/libsignal/keys/prekey"
	"go.mau.fi/libsignal/protocol"
	"go.mau.fi/libsignal/serialize"
	"go.mau.fi/libsignal/session"
	"go.mau.fi/libsignal/state/record"
	"go.mau.fi/libsignal/util/optional"
)

// recordingReader passes reads through and keeps each one: libsignal's
// GenerateKeyPair reads 32 bytes, so each read is one key pair's private
// key before clamping.
type recordingReader struct {
	t     *testing.T
	inner io.Reader
	reads []string
}

func (r *recordingReader) Read(p []byte) (int, error) {
	n, err := r.inner.Read(p)
	if n != 32 {
		r.t.Fatalf("local party read %d random bytes, not a key's 32", n)
	}
	r.reads = append(r.reads, hex.EncodeToString(p[:n]))
	return n, err
}

type sendVectorLocal struct {
	IdentityPrivate     string         `json:"identityPrivate"`
	RegistrationID      uint32         `json:"registrationId"`
	SignedPreKeyID      uint32         `json:"signedPreKeyId"`
	SignedPreKeyPrivate string         `json:"signedPreKeyPrivate"`
	PreKeys             []vectorPreKey `json:"preKeys"`
}

type sendVectorBundle struct {
	RegistrationID        uint32  `json:"registrationId"`
	IdentityPublic        string  `json:"identityPublic"`
	SignedPreKeyID        uint32  `json:"signedPreKeyId"`
	SignedPreKeyPublic    string  `json:"signedPreKeyPublic"`
	SignedPreKeySignature string  `json:"signedPreKeySignature"`
	PreKeyID              *uint32 `json:"preKeyId"`
	PreKeyPublic          *string `json:"preKeyPublic"`
}

type sendVectorStep struct {
	// "send": local encrypted Plaintext to Bytes. "receive": local
	// decrypted Bytes to Plaintext. "bundle": local started a new session
	// from Bundle.
	Direction string            `json:"direction"`
	Kind      string            `json:"kind,omitempty"`
	Bytes     string            `json:"bytes,omitempty"`
	Plaintext string            `json:"plaintext,omitempty"`
	Bundle    *sendVectorBundle `json:"bundle,omitempty"`
}

type sendVectorScenario struct {
	Name              string           `json:"name"`
	Local             sendVectorLocal  `json:"local"`
	LocalKeyPrivates  []string         `json:"localKeyPrivates"`
	Steps             []sendVectorStep `json:"steps"`
	recorder          *recordingReader
	seeded            io.Reader
	ctx               context.Context
	serializer        *serialize.Serializer
	local, remote     *user
	localCiph         *session.Cipher
	remoteCiph        *session.Cipher
	t                 *testing.T
	inFlightPlaintext map[string][]byte
}

// asLocal runs f with the local party's randomness recorded.
func (s *sendVectorScenario) asLocal(f func()) {
	rand.Reader = s.recorder
	f()
	rand.Reader = s.seeded
	s.LocalKeyPrivates = s.recorder.reads
}

// roundTrip reloads u's record with peer from bytes, as whatsmeow's SQL
// store does, so a record is never "fresh" twice and a second session
// archives the first instead of replacing it.
func (s *sendVectorScenario) roundTrip(u, peer *user) {
	loaded, err := u.sessionStore.LoadSession(s.ctx, peer.address)
	if err != nil {
		s.t.Fatal(err)
	}
	reloaded, err := record.NewSessionFromBytes(loaded.Serialize(), s.serializer.Session, s.serializer.State)
	if err != nil {
		s.t.Fatal(err)
	}
	if err := u.sessionStore.StoreSession(s.ctx, peer.address, reloaded); err != nil {
		s.t.Fatal(err)
	}
}

func kindOf(m protocol.CiphertextMessage) string {
	if _, ok := m.(*protocol.PreKeySignalMessage); ok {
		return "pkmsg"
	}
	return "msg"
}

func encryptOrFail(s *sendVectorScenario, c *session.Cipher, text string) protocol.CiphertextMessage {
	m, err := c.Encrypt(s.ctx, []byte(text))
	if err != nil {
		s.t.Fatal(err)
	}
	return m
}

func decryptOrFail(s *sendVectorScenario, c *session.Cipher, m protocol.CiphertextMessage) []byte {
	var plain []byte
	var err error
	switch kindOf(m) {
	case "pkmsg":
		parsed, perr := protocol.NewPreKeySignalMessageFromBytes(m.Serialize(), s.serializer.PreKeySignalMessage, s.serializer.SignalMessage)
		if perr != nil {
			s.t.Fatal(perr)
		}
		plain, err = c.DecryptMessage(s.ctx, parsed)
	default:
		parsed, perr := protocol.NewSignalMessageFromBytes(m.Serialize(), s.serializer.SignalMessage)
		if perr != nil {
			s.t.Fatal(perr)
		}
		plain, err = c.Decrypt(s.ctx, parsed)
	}
	if err != nil {
		s.t.Fatal(err)
	}
	return plain
}

// localSends encrypts each text as local; remote reads none of them yet.
func (s *sendVectorScenario) localSends(texts ...string) []protocol.CiphertextMessage {
	var sent []protocol.CiphertextMessage
	s.asLocal(func() {
		for _, text := range texts {
			m := encryptOrFail(s, s.localCiph, text)
			s.roundTrip(s.local, s.remote)
			s.Steps = append(s.Steps, sendVectorStep{
				Direction: "send",
				Kind:      kindOf(m),
				Bytes:     hex.EncodeToString(m.Serialize()),
				Plaintext: hex.EncodeToString([]byte(text)),
			})
			s.inFlightPlaintext[string(m.Serialize())] = []byte(text)
			sent = append(sent, m)
		}
	})
	return sent
}

// remoteReads decrypts what local sent, checking Go reads Go's bytes.
func (s *sendVectorScenario) remoteReads(m protocol.CiphertextMessage) {
	plain := decryptOrFail(s, s.remoteCiph, m)
	s.roundTrip(s.remote, s.local)
	if string(plain) != string(s.inFlightPlaintext[string(m.Serialize())]) {
		s.t.Fatalf("remote read %q", plain)
	}
}

func (s *sendVectorScenario) remoteSends(texts ...string) []protocol.CiphertextMessage {
	var sent []protocol.CiphertextMessage
	for _, text := range texts {
		m := encryptOrFail(s, s.remoteCiph, text)
		s.roundTrip(s.remote, s.local)
		sent = append(sent, m)
	}
	return sent
}

func (s *sendVectorScenario) localReads(m protocol.CiphertextMessage) {
	s.asLocal(func() {
		plain := decryptOrFail(s, s.localCiph, m)
		s.roundTrip(s.local, s.remote)
		s.Steps = append(s.Steps, sendVectorStep{
			Direction: "receive",
			Kind:      kindOf(m),
			Bytes:     hex.EncodeToString(m.Serialize()),
			Plaintext: hex.EncodeToString(plain),
		})
	})
}

func bundleOf(u *user, preKey int) *prekey.Bundle {
	id := optional.NewEmptyUint32()
	public := u.preKeys[0].KeyPair().PublicKey()
	if preKey >= 0 {
		id = u.preKeys[preKey].ID()
		public = u.preKeys[preKey].KeyPair().PublicKey()
	} else {
		public = nil
	}
	return prekey.NewBundle(
		u.registrationID, u.deviceID, id, u.signedPreKey.ID(),
		public, u.signedPreKey.KeyPair().PublicKey(),
		u.signedPreKey.Signature(), u.identityKeyPair.PublicKey(),
	)
}

func bundleVector(b *prekey.Bundle) *sendVectorBundle {
	signature := b.SignedPreKeySignature()
	identity := b.IdentityKey().PublicKey().PublicKey()
	signed := b.SignedPreKey().PublicKey()
	v := &sendVectorBundle{
		RegistrationID:        b.RegistrationID(),
		IdentityPublic:        hex.EncodeToString(identity[:]),
		SignedPreKeyID:        b.SignedPreKeyID(),
		SignedPreKeyPublic:    hex.EncodeToString(signed[:]),
		SignedPreKeySignature: hex.EncodeToString(signature[:]),
	}
	if b.PreKey() != nil {
		id := b.PreKeyID().Value
		key := b.PreKey().PublicKey()
		public := hex.EncodeToString(key[:])
		v.PreKeyID = &id
		v.PreKeyPublic = &public
	}
	return v
}

// localStarts has local process remote's bundle, as a new session.
func (s *sendVectorScenario) localStarts(preKey int) {
	b := bundleOf(s.remote, preKey)
	s.asLocal(func() {
		if err := s.local.sessionBuilder.ProcessBundle(s.ctx, b); err != nil {
			s.t.Fatal(err)
		}
		s.roundTrip(s.local, s.remote)
	})
	s.Steps = append(s.Steps, sendVectorStep{Direction: "bundle", Bundle: bundleVector(b)})
}

func (s *sendVectorScenario) remoteStarts(preKey int) {
	if err := s.remote.sessionBuilder.ProcessBundle(s.ctx, bundleOf(s.local, preKey)); err != nil {
		s.t.Fatal(err)
	}
	s.roundTrip(s.remote, s.local)
}

func newSendScenario(t *testing.T, seeded io.Reader, name string) *sendVectorScenario {
	ctx := context.Background()
	serializer := newSerializer()
	local := newUser("Local", 1, serializer)
	remote := newUser("Remote", 2, serializer)
	local.buildSession(remote.address, serializer)
	remote.buildSession(local.address, serializer)

	identityPrivate := local.identityKeyPair.PrivateKey().Serialize()
	signedPrivate := local.signedPreKey.KeyPair().PrivateKey().Serialize()
	s := &sendVectorScenario{
		Name: name,
		Local: sendVectorLocal{
			IdentityPrivate:     hex.EncodeToString(identityPrivate[:]),
			RegistrationID:      local.registrationID,
			SignedPreKeyID:      local.signedPreKey.ID(),
			SignedPreKeyPrivate: hex.EncodeToString(signedPrivate[:]),
		},
		LocalKeyPrivates:  []string{},
		recorder:          &recordingReader{t: t, inner: seeded},
		seeded:            seeded,
		ctx:               ctx,
		serializer:        serializer,
		local:             local,
		remote:            remote,
		localCiph:         session.NewCipher(local.sessionBuilder, remote.address),
		remoteCiph:        session.NewCipher(remote.sessionBuilder, local.address),
		t:                 t,
		inFlightPlaintext: map[string][]byte{},
	}
	for _, k := range local.preKeys[:3] {
		private := k.KeyPair().PrivateKey().Serialize()
		s.Local.PreKeys = append(s.Local.PreKeys, vectorPreKey{ID: k.ID().Value, Private: hex.EncodeToString(private[:])})
	}
	return s
}

func TestWriteSignalSendVectors(t *testing.T) {
	out := os.Getenv("SIGNAL_SEND_VECTORS")
	if out == "" {
		t.Skip("SIGNAL_SEND_VECTORS not set")
	}
	seeded := &seededStream{seed: []byte("intersyntactic signal send vectors")}
	rand.Reader = seeded

	var scenarios []*sendVectorScenario

	// The live case: the phone opened the session with pre-key messages;
	// this device replies in it, twice on one chain, then again after the
	// phone's next message steps the ratchet, and a late pre-key message
	// from before the replies is still read.
	s := newSendScenario(t, seeded, "replies in a session the other side started")
	s.remoteStarts(0)
	opening := s.remoteSends("opening", "late opening")
	s.localReads(opening[0])
	replies := s.localSends("reply one", "reply two")
	s.remoteReads(replies[0])
	s.remoteReads(replies[1])
	after := s.remoteSends("after the replies")
	s.localReads(after[0])
	s.localReads(opening[1])
	third := s.localSends("reply three")
	s.remoteReads(third[0])
	scenarios = append(scenarios, s)

	// This device starts the session from a bundle with a one-time
	// pre-key: everything is a pre-key message until the other side's
	// reply arrives, then plain messages; a second bundle starts a new
	// session, archiving the first; a late message read in the old one
	// makes it current again, so the next message goes out in it.
	s = newSendScenario(t, seeded, "starts a session from a bundle")
	s.localStarts(0)
	first := s.localSends("first", "second")
	s.remoteReads(first[0])
	reply := s.remoteSends("reply")
	s.remoteReads(first[1])
	s.localReads(reply[0])
	acked := s.localSends("after the reply", "and again")
	s.remoteReads(acked[0])
	s.remoteReads(acked[1])
	s.localStarts(1)
	renewed := s.localSends("a new session")
	late := s.remoteSends("late in the old session")
	s.localReads(late[0])
	again := s.localSends("back in the old session")
	s.remoteReads(renewed[0])
	s.remoteReads(again[0])
	scenarios = append(scenarios, s)

	// A bundle with only the signed pre-key left.
	s = newSendScenario(t, seeded, "starts a session, signed pre-key only")
	s.localStarts(-1)
	only := s.localSends("no one-time key")
	s.remoteReads(only[0])
	scenarios = append(scenarios, s)

	data, err := json.MarshalIndent(map[string]any{
		"source":    "go.mau.fi/libsignal v0.2.3, tests/signal_send_vectors_test.go",
		"scenarios": scenarios,
	}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(out, append(data, '\n'), 0o644); err != nil {
		t.Fatal(err)
	}
}
