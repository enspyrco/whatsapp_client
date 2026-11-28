package whatsmeow

// Writes a pre-key fetch reply as whatsmeow marshals it, with what
// whatsmeow's own fetchPreKeys loop and nodeToPreKeyBundle make of each
// user in it. Copy into a whatsmeow checkout (19d6135) and run, from the
// checkout:
//
//   PREKEY_VECTORS=<this repo>/test/support/pre_key_bundle_vectors.json go test -run TestWritePreKeyBundleVectors -v .

import (
	"encoding/binary"
	"encoding/hex"
	"encoding/json"
	"os"
	"testing"

	waBinary "go.mau.fi/whatsmeow/binary"
	"go.mau.fi/whatsmeow/types"
	"go.mau.fi/whatsmeow/util/keys"
)

type bundleVector struct {
	JID            string  `json:"jid"`
	Error          *string `json:"error"`
	RegistrationID uint32  `json:"registrationId"`
	Identity       string  `json:"identity"`
	SignedID       uint32  `json:"signedPreKeyId"`
	Signed         string  `json:"signedPreKey"`
	Signature      string  `json:"signature"`
	PreKeyID       *uint32 `json:"preKeyId"`
	PreKey         string  `json:"preKey"`
}

func fixedPair(start byte) *keys.KeyPair {
	var priv [32]byte
	for i := range priv {
		priv[i] = start + byte(i)
	}
	return keys.NewKeyPairFromPrivateKey(priv)
}

func registration(id uint32, length int) waBinary.Node {
	var b [4]byte
	binary.BigEndian.PutUint32(b[:], id)
	return waBinary.Node{Tag: "registration", Content: b[4-length:]}
}

// The children of one user's bundle, as the server sends them.
func bundleChildren(identity *keys.KeyPair, signedID, preKeyID uint32, regID uint32, regLength int, tamper bool) []waBinary.Node {
	signed := identity.CreateSignedPreKey(signedID)
	if tamper {
		signed.Signature[0] ^= 1
	}
	children := []waBinary.Node{
		registration(regID, regLength),
		{Tag: "type", Content: []byte{5}},
		{Tag: "identity", Content: identity.Pub[:]},
		preKeyToNode(signed),
	}
	if preKeyID != 0 {
		children = append(children, preKeyToNode(&keys.PreKey{KeyPair: *fixedPair(byte(preKeyID)), KeyID: preKeyID}))
	}
	return children
}

func TestWritePreKeyBundleVectors(t *testing.T) {
	alice := fixedPair(0x10)
	bob := fixedPair(0x40)
	full := types.NewADJID("61400000001", 0, 4)
	phone := types.NewJID("61400000001", types.DefaultUserServer)
	tampered := types.NewADJID("123456789012345", types.LIDDomain, 7)
	refused := types.NewADJID("61400000001", 0, 9)
	shortReg := types.NewADJID("61400000001", 0, 11)
	hosted := types.NewADJID("61400000001", types.HostedDomain, 99)
	reply := waBinary.Node{Tag: "iq", Attrs: waBinary.Attrs{"type": "result"}, Content: []waBinary.Node{
		{Tag: "list", Content: []waBinary.Node{
			{Tag: "user", Attrs: waBinary.Attrs{"jid": full}, Content: bundleChildren(alice, 1, 0x010203, 0x01020304, 4, false)},
			// No one-time pre-key left, and the keys inside <keys>.
			{Tag: "user", Attrs: waBinary.Attrs{"jid": phone}, Content: []waBinary.Node{
				registration(77, 4),
				{Tag: "keys", Content: bundleChildren(bob, 0xfffffe, 0, 77, 4, false)[1:]},
			}},
			{Tag: "user", Attrs: waBinary.Attrs{"jid": tampered}, Content: bundleChildren(alice, 2, 5, 9, 4, true)},
			{Tag: "user", Attrs: waBinary.Attrs{"jid": refused}, Content: []waBinary.Node{
				{Tag: "error", Attrs: waBinary.Attrs{"code": "406", "text": "not-acceptable"}},
			}},
			{Tag: "user", Attrs: waBinary.Attrs{"jid": shortReg}, Content: bundleChildren(bob, 3, 6, 9, 3, false)},
			{Tag: "user", Attrs: waBinary.Attrs{"jid": hosted}, Content: bundleChildren(bob, 4, 0, 12, 4, false)},
			// Device 0 of a LID, which whatsmeow writes as a plain pair.
			{Tag: "user", Attrs: waBinary.Attrs{"jid": types.NewJID("123456789012345", types.HiddenUserServer)}, Content: bundleChildren(alice, 5, 8, 13, 4, false)},
			{Tag: "other", Attrs: waBinary.Attrs{"jid": full}},
		}},
	}}
	data, err := waBinary.Marshal(reply)
	if err != nil {
		t.Fatal(err)
	}
	decoded, err := waBinary.Unmarshal(data[1:])
	if err != nil {
		t.Fatal(err)
	}
	// fetchPreKeys' loop over the reply.
	var users []bundleVector
	list := decoded.GetChildByTag("list")
	for _, child := range list.GetChildren() {
		if child.Tag != "user" {
			continue
		}
		jid := child.AttrGetter().JID("jid")
		bundle, err := nodeToPreKeyBundle(uint32(jid.Device), child)
		vector := bundleVector{JID: jid.ADString()}
		if err != nil {
			text := err.Error()
			vector.Error = &text
		} else {
			sig := bundle.SignedPreKeySignature()
			identity := bundle.IdentityKey().PublicKey().PublicKey()
			signedPub := bundle.SignedPreKey().PublicKey()
			vector.RegistrationID = bundle.RegistrationID()
			vector.Identity = hex.EncodeToString(identity[:])
			vector.SignedID = bundle.SignedPreKeyID()
			vector.Signed = hex.EncodeToString(signedPub[:])
			vector.Signature = hex.EncodeToString(sig[:])
			if id := bundle.PreKeyID(); id != nil && !id.IsEmpty {
				value := id.Value
				vector.PreKeyID = &value
				pub := bundle.PreKey().PublicKey()
				vector.PreKey = hex.EncodeToString(pub[:])
			}
		}
		users = append(users, vector)
	}
	out, err := json.MarshalIndent(map[string]any{
		"reply": hex.EncodeToString(data),
		"users": users,
	}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(os.Getenv("PREKEY_VECTORS"), out, 0o644); err != nil {
		t.Fatal(err)
	}
	t.Logf("%s", out)
}
