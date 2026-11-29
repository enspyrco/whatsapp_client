# The reply route: from an agent's reply to a WhatsApp chat

Status: design, for review by whatsapp_module, the airlock, and the conversation
vocabulary. Nothing here is built.

## The premise

Two linked devices on one WhatsApp number, joined only through the logbook:

- **The relay, device A** (`bin/whatsapp_linked_relay.dart`, built). It receives, records
  each `LinkedEntry` as a `whatsapp-linked-event`, and sends nothing.
- **The driver, device B** (this design). It has its own keys, connection and OS user. Its
  whole input is one granted effect from the airlock's socket, and its output is one
  outcome. It never reads the logbook.

One linked device allows one live connection: a second login with the same credentials
gets stream error 440. So A and B are two separate links, made by two QR scans.

## The finding the design turns on: ReplyEndpoint assumes the web

Every reply today is a web request. `ReplyEndpoint` (is_conversation_vocabulary) has two
cases, `RepliesUnderWebAddress` (Teams) and `RepliesWithPinnedBodyFields` (Slack, WhatsApp
Cloud), and its base type requires `origin`, `admitsAddress` and `redirectsStayUnder`. The
airlock carries a reply out by matching on that endpoint and a `CarriesOutWebRequests`
(airlock `lib/src/trajectory.dart:365`). A module's writer (is_reply_requests_api) draws
`ProposedRequest`s, and the web request driver sends them.

A reply through device B is not a web request. Nothing in it has an origin or a path. So
it can't be a third case of today's `ReplyEndpoint` without faking those members. The
type has to split.

## Proposal

### 1. A reply endpoint for a chat on a driver's connection (conversation_vocabulary)

```
sealed class ReplyEndpoint
├── sealed class WebReplyEndpoint        // origin, admitsAddress, redirectsStayUnder move here
│   ├── RepliesUnderWebAddress
│   └── RepliesWithPinnedBodyFields
└── RepliesOverChatConnection(chat: ChatAddress)
```

`RepliesOverChatConnection` means that replies go to one chat, over a connection a driver
holds open. A message on that connection names its chat; there is no address to confine it
by. `ChatAddress` is opaque to the vocabulary, like `AddressInExternalSystem`. For WhatsApp
it is the module's `whatsapp-linked:<jid>`.

Existing code that matches on `RepliesUnderWebAddress` or `RepliesWithPinnedBodyFields`
keeps compiling. Code that reads `origin` off a bare `ReplyEndpoint` has to match on
`WebReplyEndpoint` first. That is a breaking release of the vocabulary, and the
compiler finds every place.

### 2. Confinement by construction, not by check

For web replies, the airlock checks every drawn request against the endpoint
(`admitsAddress`, `admitsBody`). For a chat connection there is something stronger: the
writer never names the chat at all. The writer draws only the content pieces, and the
airlock attaches the chat from its own grant. A reply to a different chat then can't be
built, so nothing has to catch one.

```
abstract interface class WritesChatConnectionReplies   // is_reply_requests_api
  List<ChatSendContent> draw(ReplyContent content);     // text pieces, in order; no chat
  Outcome<SentChatMessage> sent(ChatSendAnswer answer);
```

### 3. The effect and its outcome (is_whatsapp_linked_device_api)

The driver's wire format, in the API's own types (never strings parsed back):

```
LinkedSend { chat: LinkedChat, text: String, quote: LinkedQuote? }
LinkedQuote { id: LinkedMessageId, author: LinkedSender, quotedText: String? }
```

- `chat` comes from the grant's `RepliesOverChatConnection.chat`, changed from
  `whatsapp-linked:<jid>` back into a `LinkedChat`.
- `quote` stays **optional and unset** in the first version. Whether a reply quotes, and
  where the quote lives, is Nick's call with agent-loop and the airlock. It can't live on the
  endpoint: the docking station fixes that when a trajectory starts, so every reply would
  quote the first message. If it comes, it is a field on each reply the loop writes.
  - **Required for a group quote:** `id`, the quoted message's `contextInfo.stanzaID`, and
    `author`, its `contextInfo.participant`. An id alone doesn't say whose message it was.
  - **Optional:** `quotedText`, the quoted message's `contextInfo.quotedMessage`. It only
    makes the quote render; without it, a device that doesn't have the original shows the
    quote as unavailable.

The outcome, as `is_outcome_vocabulary`'s `Outcome<LinkedMessageId>`:

- `Ran(id)`: the server acknowledged the send with id `id`.
- `NothingRan(why)`: nothing went out. For example the device was removed, the chat is not a
  LID or group jid, or the device lookup was refused.
- `StoppedPartway(why)`: it can't be told whether it went out, for example when the
  connection drops between the send and the server's acknowledgement.

### 4. Device B (this repo)

`bin/whatsapp_linked_driver.dart`:

- A `LinkedSession` whose receiver decrypts and **discards** what arrives. Every message to
  the account reaches every device, B included. B must acknowledge and receipt each one, and
  keep its Signal sessions and trusted identities current. Otherwise its ratchets drift from
  senders who started sessions with it, and the server holds an ever-growing queue for it.
  B never needs other members' group sender keys, because it sends with its own.
- A Unix socket only the airlock's user may call (`SocketUserCheck.only`, as in
  web_request_driver). One `LinkedSend` in, one `Outcome` line out, then close.
- Sends to the account's own other devices too, wrapped as `deviceSentMessage`, which the
  DM path already does. **That is how device A sees each reply**: it records B's send as an
  entry with `fromThisAccount: true`, so the logbook confirms the reply went out. Group send
  (not built yet) must do the same, with a test.

### 5. The message id, chosen so a retry can't double-post

The sender picks a WhatsApp message id. If B derived it from the granted effect (a hash of
the grant's entry id, in WhatsApp's id format), an airlock retry after a `StoppedPartway`
would reuse the id. Recipient clients drop a repeated id. **Unverified:** I have not checked
whether WhatsApp's server accepts, refuses or silently drops a second send with the same id.
Until that is checked, the airlock does not retry a `StoppedPartway`.

### 6. Failures that must reach a person

- **B is unlinked by the phone.** The driver answers every effect with
  `NothingRan('device removed')` and stays up, so the airlock records why. It must not exit
  silently.
- **A is unlinked.** The relay exits 4 and isn't restarted, and replies stop being echoed.
  The 440/428 alerting task covers both.
- **B is replaced by another login (440).** It exits 3 and isn't restarted, like A.

## Who builds what

| Repo | Change |
|---|---|
| conversation_vocabulary | `WebReplyEndpoint` and `RepliesOverChatConnection`; breaking release |
| reply_requests_api | `WritesChatConnectionReplies` |
| is_whatsapp_linked_device_api | `LinkedSend`, `LinkedQuote` (unused at first) |
| whatsapp_module | The translator sets `RepliesOverChatConnection(chat)`; a writer for it; `whatsapp-linked:<jid>` back into `LinkedChat` |
| airlock | An arm for `RepliesOverChatConnection`: draw, attach the granted chat, call the driver, record the outcome |
| whatsapp_linked_device | Device B; group send (needed for group replies) |
| infra | B's user, socket and unit, and a second link |

## Open questions

1. **Who turns `whatsapp-linked:<jid>` back into a `LinkedChat`?** whatsapp_module makes the
   string, so it should parse it back (one package owns both directions, and a test pins the
   round trip). The cost: the airlock has to call a module-provided step to build the
   `LinkedSend`, where today it calls a pure writer. I lean towards keeping that step in the
   module's writer: `draw` returns `LinkedSend`s built from the grant's chat, and the airlock
   compares the chat each one names with the grant's, through the module's own
   `linkedAddress`. That gives up section 2's "by construction" for a check. **This is the
   one I'm least sure of.**
2. Is `RepliesOverChatConnection` general enough for a Signal or Matrix linked device later,
   or is it the WhatsApp case under a general name? Its definition (a chat named on a
   connection a driver holds) fits both.
3. Section 5: whether the server dedupes a repeated id.
