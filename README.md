# whatsapp_client

A Dart client of WhatsApp's multi-device protocol. It links to a phone as one of its devices, the way WhatsApp Web does, and holds its own keys, so it can read and send messages in real chats and groups. It's ported from [whatsmeow](https://github.com/tulir/whatsmeow) at the commit pinned in `upstream.json`, and is checked against whatsmeow, [Baileys](https://github.com/WhiskeySockets/Baileys) and Go libsignal.

## Warning: using this can get a WhatsApp account banned

This is an unofficial client. It is not affiliated with, authorized or endorsed by WhatsApp or Meta.

[WhatsApp's Terms of Service](https://www.whatsapp.com/legal/terms-of-service) say you must not "directly, indirectly, through automated or other means, access, use, copy, adapt" the service in the ways they list. They also say that if you break them, WhatsApp "may take action with respect to your account, including disabling or suspending your account". Running an unofficial client, and having a program send messages through it, can lead to that.

- Link only a number you can afford to lose, never your main one.
- Never send bulk or unsolicited messages.
- Read the terms for your own region first. These quotes are from the general terms, effective January 4, 2021. The [European Region](https://www.whatsapp.com/legal/terms-of-service-eea) and the [UK](https://www.whatsapp.com/legal/terms-of-service-uk) have their own, and in Australia extra provisions override parts of the general ones.

## Using it from another package

Depend on it by git, pinned to a tag, the newest of those listed at https://github.com/enspyrco/whatsapp_client/tags:

```yaml
dependencies:
  whatsapp_client:
    git:
      url: https://github.com/enspyrco/whatsapp_client
      ref: v0.1.3
```

Import `package:whatsapp_client/whatsapp_client.dart` for the client, and the protobufs with a prefix: `package:whatsapp_client/wa_e2e.dart` for the message a `ReceivedMessage` carries, `package:whatsapp_client/wa_history_sync.dart` for history. Nothing under `lib/src/` is meant to be imported. `tool/link_device.dart` and `tool/log_in.dart` use only these libraries, so they show how to link a device and receive.

## "Signal" here means the Signal Protocol

WhatsApp encrypts every message with the Signal Protocol, the scheme the Signal app's makers designed. When this repo says Signal (`lib/src/signal/`, `SignalEncrypter`, `libsignal`), it means that encryption, never the Signal app. The protocol works in three parts:

- Every device publishes a **pre-key bundle**: an identity key, a signed pre-key and some one-time pre-keys.
- A sender uses a bundle to **start a session** with a device. Its first messages are pre-key messages (`pkmsg`) that carry what the receiver needs to arrive at the same secret.
- From then on, both sides **ratchet** the keys forward with every message (`msg`). In groups, each member sends the others a **sender key** and encrypts each group message once with it (`skmsg`).

WhatsApp's own layer sits on top of the encryption: message stanzas, device lists and privacy tokens. That code lives in `lib/src/client/`.

## Where things are

| Folder | What it does |
|---|---|
| `lib/src/noise/` | The encrypted connection to WhatsApp's server (a Noise handshake) |
| `lib/src/binary/` | WhatsApp's binary node format, which every stanza is written in |
| `lib/src/connection/` | The socket, and request/response queries |
| `lib/src/registration/`, `lib/src/pairing/` | Logging in, and linking to the phone by QR code |
| `lib/src/signal/` | The Signal Protocol: sessions, pre-keys, sender keys |
| `lib/src/client/` | `Client`, a logged-in device: keep-alives, and messages as they arrive (decrypting each part, receipts, acknowledgements) |
| `lib/src/storage/` | Owner-only files for keys and sessions |
| `tool/` | `log_in.dart` (run a linked device), plus code generators and probes |

## Tests

`dart test` runs everything. The Signal tests replay vectors written by Go libsignal. The Go programs that write them are in `test/libsignal_oracle/`, and each one's header says how to run it. The binary-format tests compare against Baileys live: they start the Node program in `test/baileys_oracle/` themselves.
