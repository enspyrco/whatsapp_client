// Writes sender-key (group) receive vectors for the Dart port: Alice (Go
// libsignal) hands Bob sender-key distribution messages and group messages
// in a chosen order, Bob processes each one, and the file records every
// delivery with what Bob got from it: a plaintext, or why it failed.
//
// Copy into a go.mau.fi/libsignal v0.2.3 checkout's tests/ folder beside
// signal_vectors_test.go (it uses that file's seededStream), then:
//
//	GROUP_VECTORS=/abs/path/group_vectors.json go test -run TestWriteGroupVectors -v ./tests/
//
// crypto/rand.Reader is replaced by a seeded stream, so the file is the
// same on every run.
package tests

import (
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"testing"

	"go.mau.fi/libsignal/groups"
	groupRecord "go.mau.fi/libsignal/groups/state/record"
	"go.mau.fi/libsignal/protocol"
	"go.mau.fi/libsignal/serialize"
	"go.mau.fi/libsignal/signalerror"
)

type groupDelivery struct {
	// "skdm" or "skmsg".
	Kind      string `json:"kind"`
	Bytes     string `json:"bytes"`
	Plaintext string `json:"plaintext,omitempty"`
	// Empty when Bob read it; else "duplicate" or "tooFarAhead".
	Failure string `json:"failure,omitempty"`
}

type groupScenario struct {
	Name       string          `json:"name"`
	Deliveries []groupDelivery `json:"deliveries"`
}

type groupConversation struct {
	t          *testing.T
	ctx        context.Context
	serializer *serialize.Serializer
	name       *protocol.SenderKeyName
	alice      *groups.SessionBuilder
	aliceStore *InMemorySenderKey
	bob        *groups.SessionBuilder
	bobStore   *InMemorySenderKey
	// The SenderKeyName Bob stores Alice's keys under; InMemorySenderKey
	// keys by pointer, so Bob needs his own.
	bobName  *protocol.SenderKeyName
	scenario *groupScenario
	sent     []*protocol.SenderKeyMessage
	plain    [][]byte
}

func newGroupConversation(t *testing.T, name string) *groupConversation {
	serializer := newSerializer()
	alice := newUser("Alice", 1, serializer)
	aliceStore := NewInMemorySenderKey()
	bobStore := NewInMemorySenderKey()
	return &groupConversation{
		t:          t,
		ctx:        context.Background(),
		serializer: serializer,
		name:       protocol.NewSenderKeyName("120363000000000000@g.us", alice.address),
		alice:      groups.NewGroupSessionBuilder(aliceStore, serializer),
		aliceStore: aliceStore,
		bob:        groups.NewGroupSessionBuilder(bobStore, serializer),
		bobStore:   bobStore,
		bobName:    protocol.NewSenderKeyName("120363000000000000@g.us", alice.address),
		scenario:   &groupScenario{Name: name},
	}
}

// distribution is Alice's current sender key as a distribution message,
// making one if she has none.
func (c *groupConversation) distribution() *protocol.SenderKeyDistributionMessage {
	skdm, err := c.alice.Create(c.ctx, c.name)
	if err != nil {
		c.t.Fatal(err)
	}
	return skdm
}

// newSenderKey throws Alice's sender key away and makes another, as a
// sender does when someone leaves the group.
func (c *groupConversation) newSenderKey() *protocol.SenderKeyDistributionMessage {
	delete(c.aliceStore.store, c.name)
	return c.distribution()
}

func (c *groupConversation) aliceSends(texts ...string) []int {
	cipher := groups.NewGroupCipher(c.alice, c.name, c.aliceStore)
	var indexes []int
	for _, text := range texts {
		m, err := cipher.Encrypt(c.ctx, []byte(text))
		if err != nil {
			c.t.Fatal(err)
		}
		c.sent = append(c.sent, m.(*protocol.SenderKeyMessage))
		c.plain = append(c.plain, []byte(text))
		indexes = append(indexes, len(c.sent)-1)
	}
	return indexes
}

func (c *groupConversation) bobProcesses(skdm *protocol.SenderKeyDistributionMessage) {
	bytes := skdm.Serialize()
	parsed, err := protocol.NewSenderKeyDistributionMessageFromBytes(bytes, c.serializer.SenderKeyDistributionMessage)
	if err != nil {
		c.t.Fatal(err)
	}
	if err := c.bob.Process(c.ctx, c.bobName, parsed); err != nil {
		c.t.Fatal(err)
	}
	c.scenario.Deliveries = append(c.scenario.Deliveries, groupDelivery{
		Kind:  "skdm",
		Bytes: hex.EncodeToString(bytes),
	})
}

func (c *groupConversation) bobReceives(index int) {
	bytes := c.sent[index].SignedSerialize()
	parsed, err := protocol.NewSenderKeyMessageFromBytes(bytes, c.serializer.SenderKeyMessage)
	if err != nil {
		c.t.Fatal(err)
	}
	// A record from SQL, as whatsmeow loads it: a failed decrypt must not
	// leave Bob's in-memory record half-stepped for the next delivery.
	before := c.bobStore.store[c.bobName].Serialize()
	plain, err := groups.NewGroupCipher(c.bob, c.bobName, c.bobStore).Decrypt(c.ctx, parsed)
	delivery := groupDelivery{Kind: "skmsg", Bytes: hex.EncodeToString(bytes)}
	switch {
	case err == nil:
		if string(plain) != string(c.plain[index]) {
			c.t.Fatalf("message %d decrypted to %q", index, plain)
		}
		delivery.Plaintext = hex.EncodeToString(plain)
	case errors.Is(err, signalerror.ErrOldCounter):
		delivery.Failure = "duplicate"
	case errors.Is(err, signalerror.ErrTooFarIntoFuture):
		delivery.Failure = "tooFarAhead"
	default:
		c.t.Fatalf("message %d: unexpected error %v", index, err)
	}
	if err != nil {
		restore(c, before)
	}
	c.scenario.Deliveries = append(c.scenario.Deliveries, delivery)
}

func restore(c *groupConversation, serialized []byte) {
	record, err := groupRecord.NewSenderKeyFromBytes(serialized, c.serializer.SenderKeyRecord, c.serializer.SenderKeyState)
	if err != nil {
		c.t.Fatal(err)
	}
	c.bobStore.store[c.bobName] = record
}

func TestWriteGroupVectors(t *testing.T) {
	out := os.Getenv("GROUP_VECTORS")
	if out == "" {
		t.Skip("GROUP_VECTORS not set")
	}
	rand.Reader = &seededStream{seed: []byte("intersyntactic group vectors")}

	var scenarios []*groupScenario

	// The plain case, then the same chain read out of order, with one
	// message delivered twice.
	c := newGroupConversation(t, "in order, then reordered and a duplicate")
	c.bobProcesses(c.distribution())
	sent := c.aliceSends("first", "second", "third", "fourth", "fifth", "sixth")
	c.bobReceives(sent[0])
	c.bobReceives(sent[1])
	c.bobReceives(sent[4])
	c.bobReceives(sent[2])
	c.bobReceives(sent[5])
	c.bobReceives(sent[3])
	c.bobReceives(sent[2])
	scenarios = append(scenarios, c.scenario)

	// Bob joins after Alice has sent three messages: her distribution
	// message starts him at iteration 3, so the earlier ones are behind him.
	c = newGroupConversation(t, "joined after three messages")
	c.distribution()
	early := c.aliceSends("before you joined", "also before", "still before")
	c.bobProcesses(c.distribution())
	late := c.aliceSends("after you joined")
	c.bobReceives(early[1])
	c.bobReceives(late[0])
	scenarios = append(scenarios, c.scenario)

	// The 2000-message limit, from both sides of it: 2001 ahead is refused
	// and changes nothing, 2000 ahead is read, and every skipped key is
	// kept, so the first message still reads afterwards.
	c = newGroupConversation(t, "2000 ahead is the limit")
	c.bobProcesses(c.distribution())
	texts := make([]string, 2002)
	for i := range texts {
		texts[i] = fmt.Sprintf("message %d", i)
	}
	many := c.aliceSends(texts...)
	c.bobReceives(many[2001])
	c.bobReceives(many[2000])
	c.bobReceives(many[0])
	c.bobReceives(many[1999])
	scenarios = append(scenarios, c.scenario)

	// Alice replaces her sender key (someone left); a message under the
	// old key that arrives late still reads.
	c = newGroupConversation(t, "a new sender key, and a late message under the old one")
	c.bobProcesses(c.distribution())
	old := c.aliceSends("old key one", "old key two")
	c.bobReceives(old[0])
	c.bobProcesses(c.newSenderKey())
	renewed := c.aliceSends("new key one", "new key two")
	c.bobReceives(renewed[0])
	c.bobReceives(old[1])
	c.bobReceives(renewed[1])
	scenarios = append(scenarios, c.scenario)

	// A long plaintext: several AES blocks, and the padding WhatsApp adds.
	c = newGroupConversation(t, "a long message")
	c.bobProcesses(c.distribution())
	long := c.aliceSends(fmt.Sprintf("%0300d", 7))
	c.bobReceives(long[0])
	scenarios = append(scenarios, c.scenario)

	data, err := json.MarshalIndent(map[string]any{
		"source":    "go.mau.fi/libsignal v0.2.3, tests/group_vectors_test.go",
		"scenarios": scenarios,
	}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(out, append(data, '\n'), 0o644); err != nil {
		t.Fatal(err)
	}
}
