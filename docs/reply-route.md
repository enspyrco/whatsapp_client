# The reply route: from an agent's reply to a WhatsApp chat

Status: design, settled in review by whatsapp_module, the conversation vocabulary and the
airlock (29 Nov). Nothing here is built. This is a trust-boundary change,
so each PR that builds it carries the trust-boundary lines and label, and gets a /cage-match.

## The premise

Two linked devices on one WhatsApp number, joined only through the logbook:

- **The relay, device A** (`bin/whatsapp_linked_relay.dart`, built). It receives, records
  each `LinkedEntry` as a `whatsapp-linked-event`, and sends nothing.
- **The driver, device B** (this design). It has its own keys, connection and OS user. Its
  whole input is one granted effect from the airlock's socket, and its output is one
  outcome. It never reads the logbook.

One linked device allows one live connection: a second login with the same credentials
gets stream error 440. So A and B are two separate links, made by two QR scans.

## The finding the design turns on: ReplyEndpoint assumes the airlock sends

Every reply today is a web request the airlock sends. `ReplyEndpoint`
(is_conversation_vocabulary) has two cases:
- `RepliesUnderWebAddress`, for Teams;
- `RepliesWithPinnedBodyFields`, for Slack and WhatsApp Cloud.

Its base type requires `origin`, `admitsAddress` and `redirectsStayUnder`. The airlock
carries a reply out by matching on the endpoint and a `CarriesOutWebRequests` (airlock
`lib/src/trajectory.dart:365`). A module's writer draws `ProposedRequest`s, and the web
request driver sends them.

A reply through device B is not a request the airlock sends. A driver that speaks the
protocol sends it to an address the grant names. (Being "a connection held open" is not what
sets it apart: Matrix keeps no connection either, and its sends are web requests that already
fit `RepliesUnderWebAddress`.) This case would also fit a Signal linked device, XMPP, IRC or
SMTP. It can't be a third case of today's `ReplyEndpoint` without faking the web members, so
the type splits.

## Proposal

### 1. The endpoint (conversation_vocabulary)

```
sealed class ReplyEndpoint
├── sealed class WebReplyEndpoint             // origin, admitsAddress, redirectsStayUnder move here
│   ├── RepliesUnderWebAddress
│   └── RepliesWithPinnedBodyFields
└── RepliesThroughDriverToAddress(address: AddressInExternalSystem)
```

- **The case is named for how it keeps a reply to its conversation**, as the other two are: a
  driver sends it to exactly `address`.
- **No new address type.** `whatsapp-linked:<jid>` already is an `AddressInExternalSystem`,
  the type the docking station and flight rules key trajectories and missions on. With one
  type, the airlock can check at no cost that the endpoint's address equals the trajectory's.
- **The base stays sealed**, so the airlock's switch stays exhaustive. `PostedMessage` gains a
  matching third case (one per endpoint case), and `ReplyEndpointCase` gains a wire value.
- **The break is small.** conversation-vocabulary-67 grepped every clone's origin/main: nothing
  outside tests reads the three web members off a bare `ReplyEndpoint`.

### 2. Which account sends: the grant's sign-in

The grant stays as it is: `grantedReply = ({ReplyEndpoint to, SignIn asSignIn})`
(is_airlock_api). **The WhatsApp account is the sign-in.** Device B holds its keys, as the web
request driver holds a bot's token, and a `SignIn` is by design a name whose secret only its
driver holds. Which account may reply is the airlock's decision, through flight rules, not
something the module vouches for.

**The airlock picks the driver from the endpoint case**, as it does for the web cases today
(airlock `lib/src/trajectory.dart:369`): a `RepliesThroughDriverToAddress` goes to the
driver. It never reads the `whatsapp-linked:` prefix, and there is no separate driver name
in the grant. A typed driver name in a sealed granted-reply type was the alternative
considered. It would change is_airlock_api, and a driver name couldn't say which account
sends if one driver held two.

**Flight rules grant the sign-in.** `signInForReply` (flight_rules
`lib/src/rules_table.dart`) reads `replyEndpoint.origin`, which 0.3.0 moves onto
`WebReplyEndpoint`, and its reply rows match web origins. It gains a branch for a driver
endpoint and a reply row keyed on the address's system. flight-rules-c8 builds it.

### 3. Confinement: by construction after the endpoint, vouched for before it

The writer never names the address. It draws only the content pieces, and the airlock
attaches the granted address without parsing it:

```
abstract interface class WritesReplyContentForDriver   // is_airlock_api
  List<String> draw(ReplyContent content);              // text pieces, in order; no address
```

Nothing between the grant and the driver can choose an address, so a reply to another chat
can't be built.

**The writer cuts, the driver doesn't.** The pieces the writer draws are the pieces sent, one
WhatsApp message each. No WhatsApp reply writer exists yet, for either route; the one built
for this route cuts with `WhatsAppText.split`, which whatsapp_module already has and tests
(at most 4096 characters, at the last whitespace, trimming whitespace at each cut).

**The footer is never split**, as Slack's writer does it: it joins the last piece when the
two fit in 4096 characters, and is a piece of its own when they don't. Every piece fits,
and drawing stays pure.

**What the grant approves is the whole `ReplyContent`, not the pieces.** The airlock decides
on the content and draws after, as it does for Slack and Teams today
(`replyToOwnConversation` calls `writer.draw` when carrying out). So the pieces joined back
are the approved words, not the approved bytes: a cut drops the whitespace it falls on, as
Slack's writer changes bytes by escaping. Drawing is pure, so the same content always draws
the same pieces, and deciding again draws them again. Moving the cut before the decision,
so the grant records the pieces themselves, would make it byte for byte; that is the
airlock's call and changes the web path too, so it is not in version one.

**The limit:** that holds only once the endpoint exists. The endpoint itself is vouched for
by the module's translator, as it is for Teams and Slack, so the trust has the same shape as
today. The airlock still checks that the endpoint's address equals the trajectory's address.

### 4. The effect: generic on the wire, WhatsApp only inside the driver

What crosses the airlock is not WhatsApp's. It is an action the airlock grants and a driver
carries out, and it lives in is_conversation_vocabulary beside `RepliesThroughDriverToAddress`,
the endpoint it carries out. The other actions each have a vocabulary of their own because
each brings its own address type; this one is made only of conversation_vocabulary's types,
so a package of its own would keep nothing out of the driver.

```
SendToAddress.answering(RepliesThroughDriverToAddress to, GrantedReplyKey key,
                        List<ReplyText> pieces)                // null if pieces is empty
// wire: {"address": …, "key": …, "pieces": [...]}
```

- **It is made only from the endpoint**, so its address is always the granted one.

- **Each piece is a `ReplyText`**, never blank and kept byte for byte from the writer to the
  driver, so what was drawn is what gets sent (section 3 says what the grant approves). The
  driver sends them in order as separate messages.
- **A piece's length limit is the service's**, so it stays out of the vocabulary. The driver
  checks every piece against WhatsApp's limit before sending any, and answers `NothingRan`
  for one too long, so an approved reply is never cut short by the driver partway.
- **One reply is one effect**, however many pieces: one grant, one driver call, one outcome.
  The decoder refuses an empty list or a blank piece.
- **No quote field in version one.** The decoders are strict, so a field nobody writes would
  still fix its shape. When quoting is decided, a minor release adds one built from
  `SourceMessageId` (the id) and `ActorId` (the author). The existing `Quote` doesn't fit,
  because its author can be `UnknownAuthor`, and a group quote needs a definite one.

A Signal driver would take the same wire format.

**One package owns both directions of the address.** is_whatsapp_linked_device_api, shared
by the module and the driver, gains:
- `LinkedChat.address()` → `AddressInExternalSystem` and
  `LinkedChat.parseAddress(AddressInExternalSystem)` → `LinkedChat?`;
- for a sender, `sender.actorId()` → `ActorId` and `LinkedSender.actorJidOf(ActorId)` →
  `WhatsAppJid?`. An `ActorId` holds one JID (the LID, else the phone number), so it can't
  give back a sender that had both; the reverse returns the JID, and its round trip is on
  `sender.actorJid`.

A round-trip test pins each pair (released in 0.3.0,
https://github.com/intersyntactic/whatsapp_linked_device_api/pull/2). The module's translator encodes with these, and stops
formatting the strings itself (whatsapp_module `lib/src/linked_event_translator.dart:113`
and `:119`). The driver parses with them, and answers `NothingRan` for an address not in its
form. Inside the driver, a send is the API's own types:

```
LinkedSend { chat: LinkedChat, text: String }    // quote: LinkedQuote? once quoting is decided
LinkedQuote { id: LinkedMessageId, author: LinkedSender, quotedText: String? }
```

**The quote stays optional and unset in the first version** (Nick, 29 Nov 16:18). It can't
live on the endpoint: the docking station fixes that when a trajectory starts, so every
reply would quote the first message. When it comes:
- the loop names the message it answers (its own pick, `unansweredTurn`, not the model's),
  by that message's admission entry hash;
- the airlock checks the hash was admitted on this trajectory;
- the quote's id and author come from that admission, parsed with the same API functions.

A group quote needs:
- **Required:** `id`, the quoted message's `contextInfo.stanzaID`, and `author`, its
  `contextInfo.participant`. An id alone doesn't say whose message it was.
- **Optional:** `quotedText`, the quoted message's `contextInfo.quotedMessage`. It only
  makes the quote render; without it, a device that doesn't have the original shows the
  quote as unavailable.

**Version one answers one-to-one chats only**, because group send isn't built. A group
address is `NothingRan('group send not built yet')`, never a silent failure.

The outcome is `is_outcome_vocabulary`'s `Outcome<List<LinkedMessageId>>`, read the way
Slack's `postedMessages` reads its pieces. B stops at the first piece that isn't acknowledged:

- `Ran(ids)`: the server acknowledged every piece, with these ids, in order.
- `NothingRan(why)`: nothing went out. For example the device was removed, the address
  doesn't parse, it is a group, the device lookup was refused, or the first piece was
  refused.
- `StoppedPartway(why, done)`: `done` is the ids of the pieces acknowledged before the stop,
  an empty list when none was (is_outcome_vocabulary keeps null for "which finished isn't known"), so
  the logbook records which part of the reply went out. The piece it stopped on may or may
  not have gone out, for example
  when the connection drops between the send and the server's acknowledgement.

### 5. Device B (this repo)

`bin/whatsapp_linked_driver.dart`:

- **A `LinkedSession` whose receiver decrypts and discards what arrives.** Every message to
  the account reaches every device, B included. B must acknowledge and receipt each one, and
  keep its Signal sessions and trusted identities current. Otherwise its ratchets drift from
  senders who started sessions with it, and the server holds an ever-growing queue for it.
  B never needs other members' group sender keys, because it sends with its own.
- **A Unix socket only the airlock's user may call** (`SocketUserCheck.only`, as in
  web_request_driver). One `SendToAddress` in, one `Outcome` line out, then close.
- **Copies to the account's own other devices too**, wrapped as `deviceSentMessage`, which
  the DM path already does. That is how device A sees each reply: it records B's send as an
  entry with `fromThisAccount: true`, so the logbook confirms the reply went out. Group send
  must do the same, with a test.

### 6. The message id, from the grant

The sender picks a WhatsApp message id. B derives each piece's id as a hash of the send's
`key` and the piece's index, written in WhatsApp's own message-id format. The index is
needed because recipients drop a repeated id, so pieces sharing one would lose all but the
first.

**The key comes from the grant's content.** B never sees the grant entry; what it gets is
the `SendToAddress`, so the id's source has to travel in it. `GrantedReplyKey` is equal
exactly when two sends carry the same granted reply, including when the airlock decides it
again after a crash. The airlock sets it, as hex, from the id of the decision entry that
grants the reply: the SHA-256 of the entry's bytes (is_shapes `EntryId`, is_logbook's
object id). The decision's encoding holds no timestamp and no randomness, and the logbook
client returns that same id for `Written` and `AlreadyRecorded`, so a re-decide that writes
the same bytes gets the same key; the arm holds it where it calls the driver (airlock-60
confirmed each from the code). A logbook row number, a sequence or anything random would not do: each
differs on the second write.

**Every piece is recorded.** The airlock records `Outcome<List<PostedMessage>>`, one
`PostedThroughDriverToAddress` per piece, so a split reply leaves no piece unrecorded.

Two things follow:

- **The logbook ties each sent message to its grant.** Device A records B's echo under that
  same id, so neither side has to read the other.
- **A retry can't double-post on our side.** A repeated send would reuse the id and hit the
  docking station's (address, key) dedupe on the echo, and recipient clients drop a repeated
  id.

**Unverified:** whether WhatsApp's server accepts, refuses or silently drops a second send
with the same id. Until that is checked, the airlock does not retry a `StoppedPartway`; it
records `done`, so a person can see which pieces went out. Once a repeated id is known to be
dropped, retrying the whole reply becomes safe: the pieces already sent come again under
their old ids and are dropped.

**Not retrying doesn't close the crash window.** If the airlock crashes between B's send and
its own outcome write, a restart can decide again and send again. That is the same exposure
web replies have today (the airlock's SIGTERM drain, https://github.com/intersyntactic/airlock/pull/40,
covers only a graceful stop), not a new one.

**Deciding again does make the same grant entry**, so the id from the grant covers this
window too. airlock-60 showed this on the file-grant path
(https://github.com/intersyntactic/airlock/pull/54), confirmed by mutation testing: the same
trajectory, place, content and rules outcome encode to byte-identical decision and grant
bytes, and the logbook answers the second write `AlreadyRecorded`. This holds only while
nothing time-based or random goes into the decision. Whether it closes the window also
depends on whether WhatsApp's server drops a repeated id, which is the unverified point
above.

### 7. Failures that must reach a person

- **B is unlinked by the phone.** The driver answers every effect with
  `NothingRan('device removed')` and stays up, so the airlock records why. The operator
  would otherwise see it only through outcomes, so the alerting for 440/428 must cover B's
  "device removed" too, not only exit codes.
- **A is unlinked.** The relay exits 4 and isn't restarted, and replies stop being echoed.
- **B is replaced by another login (440).** It exits 3 and isn't restarted, like A.

## Who builds what

| Repo | Change |
|---|---|
| conversation_vocabulary | `WebReplyEndpoint`, `RepliesThroughDriverToAddress`, its `PostedMessage` case and `ReplyEndpointCase` value; breaking release (0.3.0). conversation-vocabulary-67 builds it |
| conversation_vocabulary, the same release | `SendToAddress`, in https://github.com/intersyntactic/conversation_vocabulary/pull/12 |
| airlock_api | `WritesReplyContentForDriver`, beside the web writers' interfaces, which moved here from the retired is_reply_requests_api (https://github.com/intersyntactic/airlock_api/pull/56) because the airlock calls them |
| is_whatsapp_linked_device_api | `LinkedChat.address` / `parseAddress` and the sender pair, with round-trip tests; `LinkedSend`, `LinkedQuote` |
| whatsapp_module | The translator sets `RepliesThroughDriverToAddress(address)` and encodes with the API's functions; a writer for it |
| airlock | An arm for `RepliesThroughDriverToAddress`: check the endpoint's address against the trajectory's, draw, attach the granted address, call the driver for this endpoint case, record the outcome |
| flight_rules | `signInForReply` gains a branch for a driver endpoint (it reads `origin`, which 0.3.0 moves onto `WebReplyEndpoint`), and a reply row keyed on the address's system; flight-rules-c8 builds it |
| whatsapp_linked_device | Device B; group send (needed for group replies) |
| infra | B's user, socket and unit, and a second link |

## Open questions

1. Whether WhatsApp's server dedupes a repeated message id (section 6).
2. A second driver-endpoint driver (a Signal linked device, say). The endpoint case alone
   then no longer picks the driver; the sign-in, or the address's system, would have to.
   Not needed while device B is the only one.

Settled in review: the grant supplies the reply's destination, and the airlock passes it
through unread (section 3). Mirroring the web path, where the writer draws the destination
and the airlock checks it, was weighed and set aside. The web path checks because the
airlock can't build an HTTP request without the module. Here it can build `SendToAddress`
from the grant alone, so passing the address through trusts strictly less code (airlock-60,
whatsapp-module-64, conversation-vocabulary-67).
