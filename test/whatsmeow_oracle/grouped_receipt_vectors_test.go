package whatsmeow

// Writes group receipts as whatsmeow marshals them, with the receipts its
// own parseReceipt and handleGroupedReceipt dispatch for each. Copy into a
// whatsmeow checkout (c9d56b9) and run:
//
//   GROUPED_RECEIPT_VECTORS=<this repo>/test/support/grouped_receipt_vectors.json go test -run TestWriteGroupedReceiptVectors -v .

import (
	"encoding/hex"
	"encoding/json"
	"os"
	"testing"

	waBinary "go.mau.fi/whatsmeow/binary"
	"go.mau.fi/whatsmeow/store"
	"go.mau.fi/whatsmeow/types"
	"go.mau.fi/whatsmeow/types/events"
)

type dispatchedReceipt struct {
	Type    string   `json:"type"`
	Chat    string   `json:"chat"`
	Sender  string   `json:"sender"`
	IDs     []string `json:"ids"`
	Seconds int64    `json:"seconds"`
}

type groupedReceiptVector struct {
	Name     string              `json:"name"`
	Node     string              `json:"node"`
	Receipts []dispatchedReceipt `json:"receipts"`
}

func TestWriteGroupedReceiptVectors(t *testing.T) {
	path := os.Getenv("GROUPED_RECEIPT_VECTORS")
	if path == "" {
		t.Skip("GROUPED_RECEIPT_VECTORS not set")
	}
	ownPN := types.NewADJID("61400000001", 0, 7)
	cli := NewClient(&store.Device{ID: &ownPN, LID: types.NewADJID("100000000000001", 1, 7)}, nil)
	var dispatched []dispatchedReceipt
	cli.AddEventHandler(func(evt any) {
		receipt := evt.(*events.Receipt)
		dispatched = append(dispatched, dispatchedReceipt{
			string(receipt.Type), receipt.Chat.String(), receipt.Sender.String(),
			receipt.MessageIDs, receipt.Timestamp.Unix(),
		})
	})

	group := types.NewJID("120363000000000000", types.GroupServer)
	phone := types.NewADJID("200000000000002", 1, 0)
	laptop := types.NewADJID("200000000000002", 1, 28)
	other := types.NewADJID("300000000000003", 1, 0)
	user := func(attrs waBinary.Attrs) waBinary.Node {
		return waBinary.Node{Tag: "user", Attrs: attrs}
	}
	participants := func(attrs waBinary.Attrs, users ...waBinary.Node) waBinary.Node {
		return waBinary.Node{Tag: "participants", Attrs: attrs, Content: users}
	}
	cases := []struct {
		name  string
		attrs waBinary.Attrs
		nodes []waBinary.Node
	}{
		{"delivered to two people", waBinary.Attrs{}, []waBinary.Node{
			participants(waBinary.Attrs{"key": "3EB0AA"},
				user(waBinary.Attrs{"jid": phone, "t": "1795442801"}),
				user(waBinary.Attrs{"jid": laptop, "t": "1795442802"}),
				user(waBinary.Attrs{"jid": other, "t": "1795442803"})),
		}},
		{"read, with the id under message_id", waBinary.Attrs{"type": "read"}, []waBinary.Node{
			participants(waBinary.Attrs{"message_id": "3EB0BB"},
				user(waBinary.Attrs{"jid": phone, "t": "1795442801"})),
		}},
		{"each with its own type", waBinary.Attrs{}, []waBinary.Node{
			participants(waBinary.Attrs{"key": "3EB0CC"},
				user(waBinary.Attrs{"jid": phone, "t": "1795442801", "type": "read"}),
				user(waBinary.Attrs{"jid": laptop, "t": "1795442802", "type": "delivery"}),
				user(waBinary.Attrs{"jid": other, "t": "1795442803", "type": "inactive"})),
		}},
		{"a type of delivery leaves the receipt's own type", waBinary.Attrs{"type": "read"}, []waBinary.Node{
			participants(waBinary.Attrs{"key": "3EB0DD"},
				user(waBinary.Attrs{"jid": phone, "t": "1795442801", "type": "delivery"})),
		}},
		{"two messages at once", waBinary.Attrs{"type": "read"}, []waBinary.Node{
			participants(waBinary.Attrs{"key": "3EB0EE"}, user(waBinary.Attrs{"jid": phone, "t": "1795442801"})),
			participants(waBinary.Attrs{"key": "3EB0FF"}, user(waBinary.Attrs{"jid": other, "t": "1795442802"})),
		}},
		{"a child that is not a user, and users with no jid or time", waBinary.Attrs{}, []waBinary.Node{
			participants(waBinary.Attrs{"key": "3EB0AB"},
				waBinary.Node{Tag: "other", Attrs: waBinary.Attrs{"jid": phone, "t": "1795442801"}},
				user(waBinary.Attrs{"t": "1795442801"}),
				user(waBinary.Attrs{"jid": phone}),
				user(waBinary.Attrs{"jid": other, "t": "1795442802"})),
		}},
	}
	var vectors []groupedReceiptVector
	for _, c := range cases {
		c.attrs["from"] = group
		c.attrs["id"] = "stanza-1"
		c.attrs["t"] = "1795442800"
		data, err := waBinary.Marshal(waBinary.Node{Tag: "receipt", Attrs: c.attrs, Content: c.nodes})
		if err != nil {
			t.Fatal(err)
		}
		// Read back what was written, as a received stanza is.
		decoded, err := waBinary.Unmarshal(data[1:])
		if err != nil {
			t.Fatal(err)
		}
		receipt, grouped, err := cli.parseReceipt(decoded)
		if err != nil || grouped == nil {
			t.Fatalf("%s: not a grouped receipt: %v", c.name, err)
		}
		dispatched = []dispatchedReceipt{}
		for _, p := range grouped {
			cli.handleGroupedReceipt(*receipt, &p)
		}
		vectors = append(vectors, groupedReceiptVector{c.name, hex.EncodeToString(data), dispatched})
	}
	out, err := json.MarshalIndent(map[string]any{"stanzas": vectors}, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(path, append(out, '\n'), 0o644); err != nil {
		t.Fatal(err)
	}
}
