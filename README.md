# is_whatsapp_linked_device

A Dart client of WhatsApp's multi-device protocol. It links to a phone as one of its devices, the way WhatsApp Web does, and holds its own keys, so it can read and send messages in real chats and groups. It's ported from [whatsmeow](https://github.com/tulir/whatsmeow) at the commit pinned in `upstream.json`, and is checked against whatsmeow, [Baileys](https://github.com/WhiskeySockets/Baileys) and Go libsignal.

## "Signal" here means the Signal Protocol

WhatsApp encrypts every message with the Signal Protocol, the scheme the Signal app's makers designed. When this repo says Signal (`lib/src/signal/`, `SignalEncrypter`, `libsignal`), it means that encryption, never the Signal app. The protocol works in three parts:

- Every device publishes a **pre-key bundle**: an identity key, a signed pre-key and some one-time pre-keys.
- A sender uses a bundle to **start a session** with a device. Its first messages are pre-key messages (`pkmsg`) that carry what the receiver needs to arrive at the same secret.
- From then on, both sides **ratchet** the keys forward with every message (`msg`). In groups, each member sends the others a **sender key** and encrypts each group message once with it (`skmsg`).

WhatsApp's own layer sits on top of the encryption: message stanzas, device lists and privacy tokens. That code lives in `lib/src/session/`.

## Where things are

| Folder | What it does |
|---|---|
| `lib/src/noise/` | The encrypted connection to WhatsApp's server (a Noise handshake) |
| `lib/src/binary/` | WhatsApp's binary node format, which every stanza is written in |
| `lib/src/connection/` | The socket, and request/response queries |
| `lib/src/registration/`, `lib/src/pairing/` | Logging in, and linking to the phone by QR code |
| `lib/src/signal/` | The Signal Protocol: sessions, pre-keys, sender keys |
| `lib/src/session/` | A logged-in session: keep-alives, and messages as they arrive (decrypting each part, receipts, acknowledgements) |
| `lib/src/storage/` | Owner-only files for keys and sessions |
| `tool/` | `log_in.dart` (run a linked device), plus code generators and probes |

## Tests

`dart test` runs everything. The Signal tests replay vectors written by Go libsignal. The Go programs that write them are in `test/libsignal_oracle/`, and each one's header says how to run it. The binary-format tests compare against Baileys live: they start the Node program in `test/baileys_oracle/` themselves.
