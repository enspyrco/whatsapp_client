package whatsmeow

// Writes a usync reply as whatsmeow marshals it, with what whatsmeow's own
// parseDeviceList, GetUserInfo's LID read and participantListHashV2 make of
// it. Copy into a whatsmeow checkout (19d6135) and run:
//
//   USYNC_VECTORS=<this repo>/test/support/user_sync_vectors.json go test -run TestWriteUserSyncVectors -v .

import (
	"encoding/hex"
	"encoding/json"
	"os"
	"testing"

	waBinary "go.mau.fi/whatsmeow/binary"
	"go.mau.fi/whatsmeow/types"
)

type deviceVector struct {
	User     string `json:"user"`
	RawAgent uint8  `json:"rawAgent"`
	Device   uint16 `json:"device"`
	Server   string `json:"server"`
}

type userVector struct {
	JID     string         `json:"jid"`
	LID     string         `json:"lid"`
	Devices []deviceVector `json:"devices"`
	PHash   string         `json:"phash"`
}

func device(id string, hosted bool) waBinary.Node {
	attrs := waBinary.Attrs{"id": id}
	if hosted {
		attrs["is_hosted"] = "true"
	}
	return waBinary.Node{Tag: "device", Attrs: attrs}
}

func userNode(jid *types.JID, children ...waBinary.Node) waBinary.Node {
	attrs := waBinary.Attrs{}
	if jid != nil {
		attrs["jid"] = *jid
	}
	return waBinary.Node{Tag: "user", Attrs: attrs, Content: children}
}

func devicesNode(devices ...waBinary.Node) waBinary.Node {
	return waBinary.Node{Tag: "devices", Content: []waBinary.Node{
		{Tag: "device-list", Content: devices},
	}}
}

func TestWriteUserSyncVectors(t *testing.T) {
	pn := types.NewJID("61400000001", types.DefaultUserServer)
	lid := types.NewJID("123456789012345", types.HiddenUserServer)
	other := types.NewJID("61400000002", types.DefaultUserServer)
	other2 := types.NewJID("61400000003", types.DefaultUserServer)
	lidAsDevice := types.NewADJID(lid.User, types.LIDDomain, 0)
	reply := waBinary.Node{Tag: "iq", Attrs: waBinary.Attrs{"type": "result"}, Content: []waBinary.Node{
		{Tag: "usync", Content: []waBinary.Node{{Tag: "list", Content: []waBinary.Node{
			userNode(&pn,
				devicesNode(device("0", false), device("4", false), device("99", true), device("x", false),
					waBinary.Node{Tag: "key", Attrs: waBinary.Attrs{"id": "5"}}),
				// whatsmeow marshals device 0 as a plain pair, so the AD_JID the
				// real server writes here is tested on the Dart side only.
				waBinary.Node{Tag: "lid", Attrs: waBinary.Attrs{"val": types.NewADJID(lid.User, types.LIDDomain, 0)}},
			),
			// The bare form, in case the server ever writes it.
			userNode(&other2, waBinary.Node{Tag: "lid", Attrs: waBinary.Attrs{"val": lid}}),
			userNode(&lidAsDevice, devicesNode(device("0", false), device("7", true))),
			// A LID that is not on the LID server: whatsmeow takes it, the Dart side does not.
			userNode(&other, waBinary.Node{Tag: "lid", Attrs: waBinary.Attrs{"val": pn}}),
			userNode(nil, devicesNode(device("1", false))),
			{Tag: "contact", Attrs: waBinary.Attrs{"jid": other}, Content: []waBinary.Node{devicesNode(device("2", false))}},
			{Tag: "side-list"},
		}}}},
	}}
	data, err := waBinary.Marshal(reply)
	if err != nil {
		t.Fatal(err)
	}
	// Read back what was written, as a received stanza is.
	decoded, err := waBinary.Unmarshal(data[1:])
	if err != nil {
		t.Fatal(err)
	}
	list := decoded.GetChildByTag("usync", "list")
	var users []userVector
	var all []types.JID
	for _, user := range list.GetChildren() {
		jid, ok := user.Attrs["jid"].(types.JID)
		if user.Tag != "user" || !ok {
			continue
		}
		devices := parseDeviceList(jid, user.GetChildByTag("devices"))
		all = append(all, devices...)
		vector := userVector{
			JID:     jid.String(),
			LID:     lidOf(user),
			Devices: []deviceVector{},
			PHash:   participantListHashV2(devices),
		}
		for _, d := range devices {
			vector.Devices = append(vector.Devices, deviceVector{d.User, d.RawAgent, d.Device, d.Server})
		}
		users = append(users, vector)
	}
	out, err := json.MarshalIndent(map[string]any{
		"reply":     hex.EncodeToString(data),
		"users":     users,
		"phash":     participantListHashV2(all),
		"emptyHash": participantListHashV2(nil),
	}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(os.Getenv("USYNC_VECTORS"), out, 0o644); err != nil {
		t.Fatal(err)
	}
	t.Logf("%s", out)
}

// GetUserInfo's read of the LID, on an addressable copy of the child.
func lidOf(user waBinary.Node) string {
	lidTag := user.GetChildByTag("lid")
	return lidTag.AttrGetter().OptionalJIDOrEmpty("val").String()
}
