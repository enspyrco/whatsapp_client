package whatsmeow

// Writes replies to a group info query as whatsmeow marshals them, with the
// addressing mode and members whatsmeow's own parseGroupNode reads from
// each. Copy into a whatsmeow checkout (c9d56b9) and run:
//
//   GROUP_MEMBER_VECTORS=<this repo>/test/support/group_member_vectors.json go test -run TestWriteGroupMemberVectors -v .

import (
	"encoding/hex"
	"encoding/json"
	"os"
	"testing"

	waBinary "go.mau.fi/whatsmeow/binary"
	"go.mau.fi/whatsmeow/types"
	waLog "go.mau.fi/whatsmeow/util/log"
)

type groupMemberVector struct {
	JID string `json:"jid"`
	LID string `json:"lid"`
}

type groupVector struct {
	Name           string              `json:"name"`
	Reply          string              `json:"reply"`
	AddressingMode string              `json:"addressingMode"`
	Members        []groupMemberVector `json:"members"`
}

func TestWriteGroupMemberVectors(t *testing.T) {
	path := os.Getenv("GROUP_MEMBER_VECTORS")
	if path == "" {
		t.Skip("GROUP_MEMBER_VECTORS not set")
	}
	lid1 := types.NewJID("123456789012345", types.HiddenUserServer)
	lid2 := types.NewJID("100000000000009", types.HiddenUserServer)
	pn1 := types.NewJID("61400000001", types.DefaultUserServer)
	pn2 := types.NewJID("61400000002", types.DefaultUserServer)
	participant := func(attrs waBinary.Attrs) waBinary.Node {
		return waBinary.Node{Tag: "participant", Attrs: attrs}
	}
	around := func(participants ...waBinary.Node) []waBinary.Node {
		children := []waBinary.Node{
			{Tag: "description", Attrs: waBinary.Attrs{"id": "D1", "participant": lid1, "t": "1700000000"},
				Content: []waBinary.Node{{Tag: "body", Content: []byte("about us")}}},
			{Tag: "member_add_mode", Content: []byte("all_member_add")},
		}
		return append(append(children, participants...), waBinary.Node{Tag: "ephemeral", Attrs: waBinary.Attrs{"expiration": "86400"}})
	}
	groups := []struct {
		name  string
		attrs waBinary.Attrs
		nodes []waBinary.Node
	}{
		{"addressed by LID", waBinary.Attrs{"addressing_mode": "lid"}, around(
			participant(waBinary.Attrs{"jid": lid1, "phone_number": pn1, "type": "superadmin"}),
			participant(waBinary.Attrs{"jid": lid2}),
		)},
		{"addressed by phone number", waBinary.Attrs{"addressing_mode": "pn"}, around(
			participant(waBinary.Attrs{"jid": pn1, "lid": lid1, "type": "admin"}),
			participant(waBinary.Attrs{"jid": pn2}),
		)},
		{"no addressing mode", waBinary.Attrs{}, around(
			participant(waBinary.Attrs{"jid": pn1}),
		)},
		{"nobody", waBinary.Attrs{"addressing_mode": "lid"}, around()},
	}
	cli := &Client{Log: waLog.Noop}
	var vectors []groupVector
	for _, group := range groups {
		group.attrs["id"] = "120363000000000000"
		group.attrs["subject"] = "Test group"
		data, err := waBinary.Marshal(waBinary.Node{
			Tag:     "iq",
			Attrs:   waBinary.Attrs{"type": "result"},
			Content: []waBinary.Node{{Tag: "group", Attrs: group.attrs, Content: group.nodes}},
		})
		if err != nil {
			t.Fatal(err)
		}
		// Read back what was written, as a received stanza is.
		decoded, err := waBinary.Unmarshal(data[1:])
		if err != nil {
			t.Fatal(err)
		}
		node := decoded.GetChildByTag("group")
		info, err := cli.parseGroupNode(&node)
		if err != nil {
			t.Fatal(err)
		}
		vector := groupVector{
			Name:           group.name,
			Reply:          hex.EncodeToString(data),
			AddressingMode: string(info.AddressingMode),
			Members:        []groupMemberVector{},
		}
		for _, p := range info.Participants {
			vector.Members = append(vector.Members, groupMemberVector{p.JID.String(), p.LID.String()})
		}
		vectors = append(vectors, vector)
	}
	out, err := json.MarshalIndent(map[string]any{"groups": vectors}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(path, append(out, '\n'), 0o644); err != nil {
		t.Fatal(err)
	}
}
