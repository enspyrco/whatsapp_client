package whatsmeow

// Builds a group text as whatsmeow's sendGroup does, offline: the device
// lists sit in its cache and every session is started beforehand from a
// bundle of fixed keys. sendGroup itself writes to a live socket, so its
// steps up to the send are repeated here around whatsmeow's own
// prepareMessageNode and participantListHashV2 and libsignal's own group
// code. Writes the stanza as whatsmeow marshals it and the keys of every
// device it encrypted to. Copy into a whatsmeow checkout (c9d56b9) beside
// direct_message_vectors_test.go, whose helpers it uses, and run:
//
//   GROUP_MESSAGE_VECTORS=<this repo>/test/support/group_message_vectors.json go test -run TestWriteGroupMessageVectors -v .

import (
	"context"
	"encoding/hex"
	"encoding/json"
	"os"
	"testing"

	"go.mau.fi/libsignal/ecc"
	"go.mau.fi/libsignal/groups"
	"go.mau.fi/libsignal/keys/identity"
	"go.mau.fi/libsignal/keys/prekey"
	"go.mau.fi/libsignal/protocol"
	"go.mau.fi/libsignal/session"
	"go.mau.fi/libsignal/util/optional"
	"google.golang.org/protobuf/proto"

	waBinary "go.mau.fi/whatsmeow/binary"
	"go.mau.fi/whatsmeow/proto/waAdv"
	"go.mau.fi/whatsmeow/proto/waE2E"
	"go.mau.fi/whatsmeow/store"
	"go.mau.fi/whatsmeow/types"
)

type groupMemoryStore struct {
	*dmMemoryStore
	senderKeys map[string][]byte
}

func (s *groupMemoryStore) PutSenderKey(_ context.Context, group, user string, key []byte) error {
	s.senderKeys[group+" "+user] = key
	return nil
}
func (s *groupMemoryStore) GetSenderKey(_ context.Context, group, user string) ([]byte, error) {
	return s.senderKeys[group+" "+user], nil
}

type groupMessageDevice struct {
	User   string `json:"user"`
	Device uint16 `json:"device"`
	Server string `json:"server"`
}

type groupMessageVectors struct {
	ID           string               `json:"id"`
	Group        string               `json:"group"`
	OwnLID       groupMessageDevice   `json:"ownLid"`
	Account      string               `json:"account"`
	Text         string               `json:"text"`
	Plaintext    string               `json:"plaintext"`
	Distribution string               `json:"distribution"`
	KeyPlaintext string               `json:"keyPlaintext"`
	Listed       []groupMessageDevice `json:"listed"`
	Recipients   []dmRecipient        `json:"recipients"`
	Node         string               `json:"node"`
}

func TestWriteGroupMessageVectors(t *testing.T) {
	path := os.Getenv("GROUP_MESSAGE_VECTORS")
	if path == "" {
		t.Skip("GROUP_MESSAGE_VECTORS not set")
	}
	ctx := context.Background()
	ownPN := types.NewADJID("61400000001", 0, 7)
	ownLID := types.NewADJID("100000000000001", 1, 7)
	group := types.NewJID("120363000000000000", types.GroupServer)
	member := types.NewJID("200000000000002", types.HiddenUserServer)
	account := &waAdv.ADVSignedDeviceIdentity{
		Details:             []byte{0x08, 0x01, 0x10, 0x07},
		AccountSignatureKey: make([]byte, 32),
		AccountSignature:    make([]byte, 64),
		DeviceSignature:     make([]byte, 64),
	}
	memory := &groupMemoryStore{
		dmMemoryStore: &dmMemoryStore{NoopStore: &store.NoopStore{}, sessions: map[string][]byte{}},
		senderKeys:    map[string][]byte{},
	}
	device := &store.Device{
		IdentityKey:    dmFixedPair(0x01),
		RegistrationID: 4242,
		ID:             &ownPN,
		LID:            ownLID,
		Account:        account,
		Identities:     memory,
		Sessions:       memory,
		PreKeys:        memory,
		SenderKeys:     memory,
		AppStateKeys:   memory,
		AppState:       memory,
		Contacts:       memory,
		ChatSettings:   memory,
		MsgSecrets:     memory,
		PrivacyTokens:  memory,
		NCTSalt:        memory,
		EventBuffer:    memory,
		LIDs:           memory,
		Container:      memory,
	}
	cli := NewClient(device, nil)

	memberDevices := []types.JID{
		types.NewADJID(member.User, 1, 0),
		types.NewADJID(member.User, 1, 3),
		{User: member.User, Device: 99, Server: types.HostedLIDServer},
	}
	ownDevices := []types.JID{types.NewADJID(ownLID.User, 1, 0), ownLID}
	// GetUserDevices returns the cache's own slice, which prepareMessageNode
	// then deletes from, so the list is copied first.
	var listed []groupMessageDevice
	for _, jid := range append(append([]types.JID{}, memberDevices...), ownDevices...) {
		listed = append(listed, groupMessageDevice{jid.User, jid.Device, jid.Server})
	}
	cli.userDevicesCache[member] = deviceCache{devices: memberDevices}
	cli.userDevicesCache[ownLID.ToNonAD()] = deviceCache{devices: ownDevices}

	var recipients []dmRecipient
	start := byte(0x10)
	for i, jid := range []types.JID{memberDevices[0], memberDevices[1], ownDevices[0]} {
		identityPair := dmFixedPair(start)
		signed := dmFixedPair(start + 0x20)
		start += 0x40
		signedID := uint32(10 + i)
		bundle := prekey.NewBundle(
			uint32(1000+i), uint32(jid.Device), optional.NewEmptyUint32(), signedID,
			nil, ecc.NewDjbECPublicKey(*signed.Pub), *identityPair.Sign(signed),
			identity.NewKey(ecc.NewDjbECPublicKey(*identityPair.Pub)),
		)
		builder := session.NewBuilderFromSignal(device, jid.SignalAddress(), pbSerializer)
		if err := builder.ProcessBundle(ctx, bundle); err != nil {
			t.Fatalf("bundle for %s: %v", jid, err)
		}
		recipients = append(recipients, dmRecipient{
			JID:      jid.String(),
			Identity: hex.EncodeToString(identityPair.Priv[:]),
			SignedID: signedID,
			Signed:   hex.EncodeToString(signed.Priv[:]),
		})
	}

	// From here on, sendGroup.
	const text = "hello group, from device 7"
	const id = "3EB0A1B2C3D4E5F60719"
	message := &waE2E.Message{Conversation: proto.String(text)}
	plaintext, _, err := marshalMessage(group, message)
	if err != nil {
		t.Fatal(err)
	}
	builder := groups.NewGroupSessionBuilder(device, pbSerializer)
	senderKeyName := protocol.NewSenderKeyName(group.String(), ownLID.SignalAddress())
	distribution, err := builder.Create(ctx, senderKeyName)
	if err != nil {
		t.Fatal(err)
	}
	keyPlaintext, err := proto.Marshal(&waE2E.Message{
		SenderKeyDistributionMessage: &waE2E.SenderKeyDistributionMessage{
			GroupID:                             proto.String(group.String()),
			AxolotlSenderKeyDistributionMessage: distribution.Serialize(),
		},
	})
	if err != nil {
		t.Fatal(err)
	}
	encrypted, err := groups.NewGroupCipher(builder, senderKeyName, device).Encrypt(ctx, padMessage(plaintext))
	if err != nil {
		t.Fatal(err)
	}
	node, allDevices, err := cli.prepareMessageNode(
		ctx, group, id, message, []types.JID{member, ownLID.ToNonAD()},
		keyPlaintext, nil, &MessageDebugTimings{},
		nodeExtraParams{addressingMode: types.AddressingModeLID},
	)
	if err != nil {
		t.Fatal(err)
	}
	node.Attrs["phash"] = participantListHashV2(allDevices)
	node.Content = append(node.GetChildren(), waBinary.Node{
		Tag:     "enc",
		Content: encrypted.SignedSerialize(),
		Attrs:   waBinary.Attrs{"v": "2", "type": "skmsg"},
	})

	marshalled, err := waBinary.Marshal(*node)
	if err != nil {
		t.Fatal(err)
	}
	accountBytes, err := proto.Marshal(account)
	if err != nil {
		t.Fatal(err)
	}
	out, err := json.MarshalIndent(groupMessageVectors{
		ID:           id,
		Group:        group.String(),
		OwnLID:       groupMessageDevice{ownLID.User, ownLID.Device, ownLID.Server},
		Account:      hex.EncodeToString(accountBytes),
		Text:         text,
		Plaintext:    hex.EncodeToString(plaintext),
		Distribution: hex.EncodeToString(distribution.Serialize()),
		KeyPlaintext: hex.EncodeToString(keyPlaintext),
		Listed:       listed,
		Recipients:   recipients,
		Node:         hex.EncodeToString(marshalled),
	}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(path, append(out, '\n'), 0o644); err != nil {
		t.Fatal(err)
	}
}
