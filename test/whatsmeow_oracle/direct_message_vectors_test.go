package whatsmeow

// Runs whatsmeow's own prepareMessageNode for a text DM, offline: the
// device lists sit in its cache and every session is started beforehand
// from a bundle of fixed keys, so nothing is fetched. Writes the stanza
// as whatsmeow marshals it, the plaintexts marshalMessage made, and the
// private keys of every device it encrypted to, so the Dart side can
// decrypt each part. Copy into a whatsmeow checkout (19d6135) and run,
// from the checkout:
//
//   DM_VECTORS=<this repo>/test/support/direct_message_vectors.json go test -run TestWriteDirectMessageVectors -v .

import (
	"context"
	"encoding/hex"
	"encoding/json"
	"os"
	"testing"

	"go.mau.fi/libsignal/ecc"
	"go.mau.fi/libsignal/keys/identity"
	"go.mau.fi/libsignal/keys/prekey"
	"go.mau.fi/libsignal/session"
	"go.mau.fi/libsignal/util/optional"
	"google.golang.org/protobuf/proto"

	"go.mau.fi/whatsmeow/proto/waAdv"
	"go.mau.fi/whatsmeow/proto/waE2E"
	"go.mau.fi/whatsmeow/store"
	waBinary "go.mau.fi/whatsmeow/binary"
	"go.mau.fi/whatsmeow/types"
	"go.mau.fi/whatsmeow/util/keys"
)

// Sessions and identities in memory; every other store does nothing.
type dmMemoryStore struct {
	*store.NoopStore
	sessions map[string][]byte
}

func (s *dmMemoryStore) PutIdentity(context.Context, string, [32]byte) error { return nil }
func (s *dmMemoryStore) IsTrustedIdentity(context.Context, string, [32]byte) (bool, error) {
	return true, nil
}
func (s *dmMemoryStore) GetSession(_ context.Context, address string) ([]byte, error) {
	return s.sessions[address], nil
}
func (s *dmMemoryStore) HasSession(_ context.Context, address string) (bool, error) {
	_, ok := s.sessions[address]
	return ok, nil
}
func (s *dmMemoryStore) GetManySessions(_ context.Context, addresses []string) (map[string][]byte, error) {
	out := make(map[string][]byte, len(addresses))
	for _, address := range addresses {
		out[address] = s.sessions[address]
	}
	return out, nil
}
func (s *dmMemoryStore) PutSession(_ context.Context, address string, session []byte) error {
	s.sessions[address] = session
	return nil
}
func (s *dmMemoryStore) PutManySessions(_ context.Context, sessions map[string][]byte) error {
	for address, session := range sessions {
		s.sessions[address] = session
	}
	return nil
}
func (s *dmMemoryStore) GetManyLIDsForPNs(context.Context, []types.JID) (map[types.JID]types.JID, error) {
	return map[types.JID]types.JID{}, nil
}

type dmRecipient struct {
	JID            string  `json:"jid"`
	RegistrationID uint32  `json:"registrationId"`
	Identity       string  `json:"identityPrivate"`
	SignedID       uint32  `json:"signedPreKeyId"`
	Signed         string  `json:"signedPreKeyPrivate"`
	PreKeyID       *uint32 `json:"preKeyId"`
	PreKey         string  `json:"preKeyPrivate"`
}

type dmVectors struct {
	ID          string        `json:"id"`
	To          string        `json:"to"`
	PhoneNumber string        `json:"phoneNumber"`
	OwnPN       string        `json:"ownPhoneNumber"`
	OwnLID      string        `json:"ownLid"`
	Account     string        `json:"account"`
	Text        string        `json:"text"`
	Theirs      string        `json:"theirs"`
	Ours        string        `json:"ours"`
	Devices     []string      `json:"devices"`
	Recipients  []dmRecipient `json:"recipients"`
	Node        string        `json:"node"`
}

func dmFixedPair(start byte) *keys.KeyPair {
	var priv [32]byte
	for i := range priv {
		priv[i] = start + byte(i)
	}
	return keys.NewKeyPairFromPrivateKey(priv)
}

func TestWriteDirectMessageVectors(t *testing.T) {
	ctx := context.Background()
	ownPN := types.NewADJID("61400000001", 0, 7)
	ownLID := types.NewADJID("100000000000001", 1, 7)
	to := types.NewJID("200000000000002", types.HiddenUserServer)
	phoneNumber := types.NewJID("61400000002", types.DefaultUserServer)

	account := &waAdv.ADVSignedDeviceIdentity{
		Details:             []byte{0x08, 0x01, 0x10, 0x07},
		AccountSignatureKey: make([]byte, 32),
		AccountSignature:    make([]byte, 64),
		DeviceSignature:     make([]byte, 64),
	}
	for i := range account.AccountSignatureKey {
		account.AccountSignatureKey[i] = byte(0xa0 + i)
	}
	for i := range account.DeviceSignature {
		account.DeviceSignature[i] = byte(i)
	}

	memory := &dmMemoryStore{NoopStore: &store.NoopStore{}, sessions: map[string][]byte{}}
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

	theirDevices := []types.JID{
		types.NewADJID(to.User, 1, 0),
		types.NewADJID(to.User, 1, 3),
	}
	ownDevices := []types.JID{
		types.NewADJID(ownLID.User, 1, 0),
		ownLID,
		types.NewADJID(ownLID.User, 1, 2),
	}
	cli.userDevicesCache[to] = deviceCache{devices: theirDevices}
	cli.userDevicesCache[ownLID.ToNonAD()] = deviceCache{devices: ownDevices}

	var recipients []dmRecipient
	start := byte(0x10)
	for i, jid := range []types.JID{theirDevices[0], theirDevices[1], ownDevices[0], ownDevices[2]} {
		identityPair := dmFixedPair(start)
		signed := dmFixedPair(start + 0x20)
		oneTime := dmFixedPair(start + 0x40)
		start += 0x60
		registration := uint32(1000 + i)
		signedID := uint32(10 + i)
		recipient := dmRecipient{
			JID:            jid.String(),
			RegistrationID: registration,
			Identity:       hex.EncodeToString(identityPair.Priv[:]),
			SignedID:       signedID,
			Signed:         hex.EncodeToString(signed.Priv[:]),
		}
		preKeyID := optional.NewEmptyUint32()
		var preKeyPublic ecc.ECPublicKeyable
		// The second device has no one-time pre-keys left.
		if i != 1 {
			id := uint32(500 + i)
			preKeyID = optional.NewOptionalUint32(id)
			preKeyPublic = ecc.NewDjbECPublicKey(*oneTime.Pub)
			recipient.PreKeyID = &id
			recipient.PreKey = hex.EncodeToString(oneTime.Priv[:])
		}
		bundle := prekey.NewBundle(
			registration, uint32(jid.Device), preKeyID, signedID,
			preKeyPublic, ecc.NewDjbECPublicKey(*signed.Pub), *identityPair.Sign(signed),
			identity.NewKey(ecc.NewDjbECPublicKey(*identityPair.Pub)),
		)
		builder := session.NewBuilderFromSignal(device, jid.SignalAddress(), pbSerializer)
		if err := builder.ProcessBundle(ctx, bundle); err != nil {
			t.Fatalf("bundle for %s: %v", jid, err)
		}
		recipients = append(recipients, recipient)
	}

	const text = "hello from device 7"
	const id = "3EB0A1B2C3D4E5F60718"
	message := &waE2E.Message{Conversation: proto.String(text)}
	plaintext, dsm, err := marshalMessage(to, message)
	if err != nil {
		t.Fatal(err)
	}
	node, allDevices, err := cli.prepareMessageNode(
		ctx, to, id, message, []types.JID{to, ownLID.ToNonAD()},
		plaintext, dsm, &MessageDebugTimings{},
		nodeExtraParams{peerRecipientPN: phoneNumber},
	)
	if err != nil {
		t.Fatal(err)
	}
	marshalled, err := waBinary.Marshal(*node)
	if err != nil {
		t.Fatal(err)
	}
	accountBytes, err := proto.Marshal(account)
	if err != nil {
		t.Fatal(err)
	}
	var devices []string
	for _, jid := range allDevices {
		devices = append(devices, jid.String())
	}
	out, err := json.MarshalIndent(dmVectors{
		ID:          id,
		To:          to.String(),
		PhoneNumber: phoneNumber.String(),
		OwnPN:       ownPN.String(),
		OwnLID:      ownLID.String(),
		Account:     hex.EncodeToString(accountBytes),
		Text:        text,
		Theirs:      hex.EncodeToString(plaintext),
		Ours:        hex.EncodeToString(dsm),
		Devices:     devices,
		Recipients:  recipients,
		Node:        hex.EncodeToString(marshalled),
	}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(os.Getenv("DM_VECTORS"), append(out, '\n'), 0o644); err != nil {
		t.Fatal(err)
	}
}
