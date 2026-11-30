# The reply route: from an agent's reply to a WhatsApp chat

Status: design, settled in review by whatsapp_module, the conversation vocabulary and the
airlock (29 Nov); one linked device rather than two, built as a Baileys-like library used by whatsapp_module, and the driver's "sent" entries,
from Nick (30 Nov). Nothing here is built. This is a trust-boundary change,
so each PR that builds it carries the trust-boundary lines and label, and gets a /cage-match.

## The premise

**One linked device**, built from two packages:

- **whatsapp_linked_device** (this repo) stays a general WhatsApp Web client, usable the way
  Baileys is: pairing, the connection, Signal, receiving and `sendText`. It knows nothing
  of the logbook or the airlock. The intersyntactic code here today moves out:
  `bin/whatsapp_linked_relay.dart`, `lib/src/relay/linked_entry_recording.dart`, the
  mapping in `lib/src/session/linked_entries.dart` and their tests, and with them the
  dependencies on `is_docking_station_api`, `is_logbook_client` and
  `is_whatsapp_linked_device_api`.
- **whatsapp_module** takes it, beside what it already has: the translator and the WhatsApp
  Cloud relay (`bin/whatsapp_relay.dart`, webhooks in, logbook entries out). It gains two
  programs:
  - **the linked relay** holds the session, records what arrives as `whatsapp-linked-event`,
    and sends what the driver hands it over a local socket;
  - **the driver** is the airlock's driver. Its whole input is one granted effect from the
    airlock's socket, and its output is one outcome, plus a "sent" entry per piece
    (section 6). It holds no session.

With this repo no longer using it, is_whatsapp_linked_device_api is used only by
whatsapp_module and can fold into it.

**The docking station keeps out the heavy code by file, not by package.** It depends on
whatsapp_module for the translator, so whatsapp_linked_device and its crypto packages enter
its dependencies. Dart compiles only what an import reaches, so the module's main library
must not export the linked relay or the driver; they live behind their own files. Their
version ranges still constrain the docking station's, and keeping is_whatsapp_linked_device_api apart would not change that: the cost comes from the module depending on this library.

WhatsApp gives a link no roles: any linked device can both receive and send. And one link
allows one live connection, since a second login with the same credentials gets stream
error 440. So exactly one process, the relay, holds the session, and the driver is its
client. (A second process opening the same state would also fork the Signal sessions: the
library's file store has no lock, so it needs one; see section 5.)

**Two processes, two OS users.** The driver could live inside the relay's process, but
apart it keeps the code that reads the airlock's orders in a process that can't write a
faked incoming message (section 5).

## The finding the design turns on: ReplyEndpoint assumes the airlock sends

Every reply today is a web request the airlock sends. `ReplyEndpoint`
(is_conversation_vocabulary) has two cases:
- `RepliesUnderWebAddress`, for Teams;
- `RepliesWithPinnedBodyFields`, for Slack and WhatsApp Cloud.

Its base type requires `origin`, `admitsAddress` and `redirectsStayUnder`. The airlock
carries a reply out by matching on the endpoint and a `CarriesOutWebRequests` (airlock
`lib/src/trajectory.dart:365`). A module's writer draws `ProposedRequest`s, and the web
request driver sends them.

A reply through the linked device is not a request the airlock sends. A driver that speaks the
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
(is_airlock_api). **The WhatsApp account is the sign-in.** The linked device holds its keys, as the web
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
Slack's `postedMessages` reads its pieces. The driver stops at the first piece that isn't acknowledged:

- `Ran(ids)`: the server acknowledged every piece, with these ids, in order.
- `NothingRan(why)`: nothing went out. For example the device was removed, the address
  doesn't parse, it is a group, the device lookup was refused, or the first piece was
  refused.
- `StoppedPartway(why, done)`: `done` is the ids of the pieces acknowledged before the stop,
  an empty list when none was (is_outcome_vocabulary keeps null for "which finished isn't known"), so
  the logbook records which part of the reply went out. The piece it stopped on may or may
  not have gone out, for example
  when the connection drops between the send and the server's acknowledgement.

### 5. The relay and the driver

**The driver**:

- **A Unix socket only the airlock's user may call** (`SocketUserCheck.only`, as in
  web_request_driver). One `SendToAddress` in, one `Outcome` line out, then close.
- It checks the pieces and parses the address (section 4), hands each piece to the relay in
  order, and writes a "sent" entry for each one the relay reports acknowledged (section 6).
- If the relay isn't running, it answers `NothingRan('relay not running')`.

**The relay** serves a second Unix socket, which only the driver's
user may call. One `LinkedSend` in, one answer out: the message id once the server
acknowledges it, or why it wasn't sent. The library's own other-device copies come with it:
each send also goes to the account's other devices as `deviceSentMessage`, which the DM path
already does, so the phone shows the reply as sent. Group send must do the same, with a test.

**What keeps a faked incoming message out.** The logbook writer's sender table allows kinds
per OS user:

- the relay's user may write only `whatsapp-linked-event`;
- the driver's user may write only `whatsapp-linked-reply-sent`.

So the code that parses the airlock's orders runs in a process that can't record something
no person said. Inside the relay, the receiving code is handed only the `deliver` callback
and an event-only writer, and the code serving the driver's socket only a narrow sending
function. That guards against mistakes in our own code; the users guard against a
compromised process.

**The limit:** the relay can still send anything to anyone, as any WhatsApp client can. A
compromised relay could also write a faked event, as it always could. What is new on the
trust boundary is that the relay now sends at all, but only what the driver's user asks.

**The state takes a lock.** A second process opening the relay's state folder would fork its
Signal sessions without either noticing: `OwnerOnlyFiles.replace` saves through a fixed
`<file>.new` name with no file lock, and the only thing keeping writes in turn is the
session's in-memory queue. The library takes an exclusive lock on the state folder when a
session starts, and refuses to start if another process holds it.

**The relay drops this device's own sends if WhatsApp hands them back.** The library's send
addresses every device of the person and of this account except itself
(`directMessageRecipients`), so its own send should never come back. That is unverified. If
it did come back, recording it would admit the agent's reply as a message from a person. So
the relay drops a message whose sender is this device: the same user *and* this device's
number. It must not drop on `fromThisAccount`, which is also true for what Nick types on
the phone, and those are real messages. One test: a phone-sent message is recorded, a
self-sent one is not.

**Sends and receiving share one lock.** A message is decrypted, delivered and its session
saved while sends wait (`MessageReceiver`'s note in `linked_session.dart`), and `deliver`
waits for the logbook. A logbook write can't hang: `LogbookWriter.write` gives up after 10
seconds (is_logbook_client 0.4.0) and answers `Unanswered`. So a send waits behind at most
one part's delivery, about 10 seconds at worst. Two rules keep this from becoming a
deadlock:

- `deliver` never waits on a send;
- "sent" entries are written by the driver, in its own process, so never while the
  relay's queue is held.

**A send during a reconnect fails fast.** With no live connection, the relay answers
`NothingRan('not connected')` at once rather than waiting for the next login. The airlock
records why, and nothing went out.

### 6. The message id, from the grant

The sender picks a WhatsApp message id. The driver derives each piece's id as a hash of the send's
`key` and the piece's index, written in WhatsApp's own message-id format. The index is
needed because recipients drop a repeated id, so pieces sharing one would lose all but the
first. The driver hands the id to the relay with each piece, so the library's `sendText`
takes the id as an argument (Baileys allows the same); today it always makes a random one
(`newMessageId`).

**The key comes from the grant's content.** The driver never sees the grant entry; what it gets is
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

**The driver records each piece it sent.** Once the relay reports that WhatsApp's server
acknowledged a piece, the driver writes one entry of kind `whatsapp-linked-reply-sent`, holding:

- the `GrantedReplyKey`;
- the piece's index;
- the address;
- the piece's message id.

These are not `whatsapp-linked-event`s: nothing in them is something a person said, and the
docking station never admits them. Every field is fixed by the send, with no time and
nothing random, so writing the same piece again makes the same bytes and the logbook
answers `AlreadyRecorded`. The airlock's own outcome record stays as it is. If the write
fails after the piece went out, the outcome still says the piece went out (it did), and the
sender logs the failed write.

Three things follow:

- **The logbook ties each sent message to its grant**, written by the part that knows it
  went out.
- **A crash no longer hides a send.** If the airlock crashes between the send and its
  outcome write, the "sent" entries show that the reply, or which part of it, went out.
- **A retry can't double-post on our side.** A repeated send reuses the ids, recipient
  clients drop a repeated id, and the sent entries say which pieces already went.

**Who reads the sent entries** is open (open question 3). Either the airlock reads them for
the key before calling the driver again, or the driver checks for its own entry before each
piece and skips the ones already sent. The second keeps the airlock unchanged and needs no
new reader there, because the driver already knows each piece's id from (key, index).
That is the one to build, if the driver can find its entry: `LogbookReader.get` looks an
entry up by its id, and whether that id can be worked out before the entry is read back
is not yet checked. Either way, the logbook writer's table must let the relay's user write
the new kind.

**Unverified:** whether WhatsApp's server accepts, refuses or silently drops a second send
with the same id. Until that is checked, the airlock does not retry a `StoppedPartway`; it
records `done`, so a person can see which pieces went out. Once a repeated id is known to be
dropped, retrying the whole reply becomes safe: the pieces already sent come again under
their old ids and are dropped.

**The sent entries narrow the crash window; they don't shut it.** A gap is left between the
server's acknowledgement and the driver's write: a crash there sends a piece that no entry
records, and a restart can decide again and send it again. Before, the gap ran all the way
to the airlock's outcome write, the same exposure web replies have today (the airlock's
SIGTERM drain, https://github.com/intersyntactic/airlock/pull/40, covers only a graceful
stop).

**Deciding again does make the same grant entry**, so the id from the grant covers this
window too. airlock-60 showed this on the file-grant path
(https://github.com/intersyntactic/airlock/pull/54), confirmed by mutation testing: the same
trajectory, place, content and rules outcome encode to byte-identical decision and grant
bytes, and the logbook answers the second write `AlreadyRecorded`. This holds only while
nothing time-based or random goes into the decision. Whether it closes the window also
depends on whether WhatsApp's server drops a repeated id, which is the unverified point
above.

### 7. Failures that must reach a person

There is one failure domain now: whatever stops the linked device stops both receiving and
replying.

- **The device is unlinked by the phone.** The relay exits 4 and isn't restarted. A send in
  flight answers `NothingRan('device removed')`. After the exit, the driver finds no relay
  and answers `NothingRan('relay not running')`, which the airlock records.
- **The device is replaced by another login (440).** The relay exits 3 and isn't restarted,
  so replies stop too. Before, only receiving stopped. That makes alerting on these exits
  (task "440 and 428 reach a person" in this repo's backlog) more urgent: an exit is now
  silent on both directions.

## Who builds what

| Repo | Change |
|---|---|
| conversation_vocabulary | `WebReplyEndpoint`, `RepliesThroughDriverToAddress`, its `PostedMessage` case and `ReplyEndpointCase` value; breaking release (0.3.0). conversation-vocabulary-67 builds it |
| conversation_vocabulary, the same release | `SendToAddress`, in https://github.com/intersyntactic/conversation_vocabulary/pull/12 |
| airlock_api | `WritesReplyContentForDriver`, beside the web writers' interfaces, which moved here from the retired is_reply_requests_api (https://github.com/intersyntactic/airlock_api/pull/56) because the airlock calls them |
| is_whatsapp_linked_device_api, until it folds into whatsapp_module | `LinkedChat.address` / `parseAddress` and the sender pair, with round-trip tests; `LinkedSend`, `LinkedQuote` |
| whatsapp_module | The translator sets `RepliesThroughDriverToAddress(address)` and encodes with the API's functions; a writer for it; and the linked relay (moved from whatsapp_linked_device) with the mapping from a decoded message to `LinkedEntry`, its driver-only send socket and the self-send drop; and the driver, with the airlock-only socket and the sent entries. Neither is exported from the main library |
| airlock | An arm for `RepliesThroughDriverToAddress`: check the endpoint's address against the trajectory's, draw, attach the granted address, call the driver for this endpoint case, record the outcome |
| flight_rules | `signInForReply` gains a branch for a driver endpoint (it reads `origin`, which 0.3.0 moves onto `WebReplyEndpoint`), and a reply row keyed on the address's system; flight-rules-c8 builds it |
| whatsapp_linked_device | Stays a general client: `sendText` takes a message id; the state-folder lock; group send (needed for group replies). The intersyntactic code moves out to whatsapp_module |
| infra | Two users and two units, the relay's and the driver's, on one link; the logbook writer's table lets the relay's user write `whatsapp-linked-event` and the driver's `whatsapp-linked-reply-sent`. No second link |
| airlock | If open question 3 goes that way: read the sent entries for a key before sending again |

## Open questions

1. Whether WhatsApp's server dedupes a repeated message id (section 6).
2. A second driver-endpoint driver (a Signal linked device, say). The endpoint case alone
   then no longer picks the driver; the sign-in, or the address's system, would have to.
   Not needed while the WhatsApp linked device is the only one.
3. Who reads the `whatsapp-linked-reply-sent` entries before a send is repeated: the driver
   (preferred, section 6) or the airlock.
4. Whether WhatsApp ever delivers a linked device's own send back to it (section 5). The
   drop is built either way.
5. Whether is_whatsapp_linked_device_api folds into whatsapp_module and is retired (recommended by its session, whatsapp-linked-device-api-a7; Nick to confirm).

Settled in review: the grant supplies the reply's destination, and the airlock passes it
through unread (section 3). Mirroring the web path, where the writer draws the destination
and the airlock checks it, was weighed and set aside. The web path checks because the
airlock can't build an HTTP request without the module. Here it can build `SendToAddress`
from the grant alone, so passing the address through trusts strictly less code (airlock-60,
whatsapp-module-64, conversation-vocabulary-67).
