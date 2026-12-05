# One retry try, one recorded fact

Three rounds of the design-temper (docs/TEMPER-retry-try.md) each returned
RECAST. This version folds in round 3's synthesis and Nick's rulings, and
is built without a fourth round: the strike on the build is `/cage-match`
on its PR. Fold 1 (entry lifetime, under "Capacity") is the one mechanism
no round has struck.

Nick's rulings: the per-message record lives in memory, and only the key's
given-at time goes to disk; a full record acks the copy and says so loudly
(`MessageAbandoned`), rather than leaving it on the server.

## The question to start from

Who makes the doubt? A send. When `_send` fails, the receipt may still have
reached the sender. When an ack fails, the server sends the same copy again,
at the next login. PR 39
(https://github.com/intersyntactic/whatsapp_linked_device/pull/39) worked
out each try from an in-memory counter that moved only when sends
succeeded, so the network decided which try a copy belonged to.

The fix: a try is decided once, when its copy first arrives, and written
down before anything is sent. Every later send of it is the same bytes, and
a copy we have already answered is never answered with anything new.

## What the senders do (whatsmeow 19d6135, Baileys in test/baileys_oracle)

- **They do not deduplicate.** whatsmeow's `handleRetryReceipt` re-encrypts
  and resends for every retry receipt it gets, up to 10 per message.
- **whatsmeow marks the copy with the try it answers.** It reads `count`
  from our receipt (retry.go:216), stamps the same number on its copy
  (`encrypted.Attrs["count"]`, retry.go:366), and its own receiver uses
  `count + 1` (retry.go:484). Baileys' `sendMessagesAgain` does not stamp
  it. The phone is unchecked (task 110).
- A sender's re-encryption always has new ciphertext, because the Signal
  counter has moved on. Whether a server resend keeps the ciphertext
  byte-identical is unchecked (task 110, a gate; see "Copy identity").
- The server marks the end of its offline queue with
  `<ib><offline count=N/></ib>` (whatsmeow connectionevents.go:87,
  `OfflineSyncCompleted`). That a stanza left unacked on one connection
  comes in the next login's offline queue is **unchecked** (task 110). The
  design leans on it in one place only (an entry whose frames were never
  confirmed, under "Capacity"), and there a wrong guess costs what a
  restart costs.

## Who owns the record

`RetryReceiptRecords` is an object of its own. `LinkedSession.start` takes
one as an argument, with a fresh one by default. A caller that logs in
again in the same process passes the same object, so a copy resent at the
next login finds the try it already had. Nothing in this repo logs in
again today (the tools exit on `SessionEnded`); the argument is the shape
whatsapp_module copies. Process death forgets the record: a named
tradeoff, with its own test.

`start` calls `records.connected()`, which returns a lease carrying the
number of this connection. The record refuses a second lease while one is
open, so a second concurrent `start` with the same record fails at once,
before it connects. The lease is released when the session ends.

The record is reachable only on the session strand. `_withSessions` hands
it to its action as an argument, and nothing else holds it, so no code
that runs outside the strand can read or change it. Copies are handled one
at a time on the strand already (`_readNodes` awaits each node and
`_receive` runs awaited inside `_withSessions`, linked_session.dart:649,
672).

## The record

```
RetryReceiptRecords
  entries:     Map<(chat, sender, id), RetryState>
  connection:  int          // number of the current connection

sealed RetryState
  Asking(List<Issuance> issued)   // oldest first, never empty
  Finished(Terminal terminal)

Issuance
  attempt:      1 .. retryReceiptLimit-1
  startedBy:    CopyHash     // the copy that made this issuance
  receipt:      Node         // built once; every resend is these bytes
  handedOff:    HandedOff?   // where the latest send of it went

Terminal
  how:          delivered | abandoned(AbandonReason)
  node:         Node         // the delivery receipt, ack or negative ack
  handedOff:    HandedOff?

HandedOff
  connection:   int          // connection whose send of it succeeded
  frame:        int          // that connection's frame number for it
  confirmedAt:  DateTime?    // when the server was known to have it
```

The issuance holds the receipt node itself, not the inputs to build it.
The inputs include the signed pre-key and the one-time key, and either can
change after the issuance (a rotation, or `without(id)` spending the key),
so rebuilding could give different bytes. `Finished` holds its terminal
node for the same reason: a copy that comes back gets that same node
again, so a failed negative ack is resent as a negative ack, never turned
into a plain ack.

`handedOff.connection` answers "has this gone out on the connection we are
on now?" A successful send means the bytes were queued on that socket, not
that they arrived. If the socket died after queueing them, the copy comes
back at the next login. By then the connection number has moved on, so
the node goes out again. Nothing has to reset a flag when a connection
closes.

## Capacity

At most 512 entries. Memory per entry is bounded by the attempt limit:
one hash and one receipt per issuance.

**Confirmation.** `WhatsAppConnection` numbers the frames it writes, one
counter per connection, incremented where the frame goes to the socket.
`send` returns that number. Sends run one after another (a chain inside
`WhatsAppConnection`): today the Noise nonce is taken before an awaited
encrypt (noise.dart:40), so two overlapping sends, such as a ping off the
strand and a receipt on it, could reach the socket out of nonce order.
With the chain, frame order, nonce order and number order are one order.
The keep-alive ping (every 20 to 30 seconds,
linked_session.dart:1054) records its own frame number `p`. When its
answer arrives, the server has read every frame before `p`, since one
WebSocket is one ordered stream. The record then stamps `confirmedAt =
now` on every `HandedOff` of this connection with `frame < p`. No clock
decides what the server has; the clock only measures the grace after.

An entry's **latest frame** is its terminal node's `HandedOff` when
`Finished`, and its latest issuance's when `Asking`. The ack for the copy
follows the receipt on the same strand, so its frame is later. The
latest frame's `HandedOff` is stamped at the ack, not at the receipt.

**Retirement**, checked whenever a ping's answer arrives:

- A `Finished` entry whose latest frame was confirmed more than
  `finishedGrace` (10 minutes) ago is dropped. Confirmation rules out a
  server resend on this connection; the grace covers a sender's late
  re-encryption still in flight.
- An `Asking` entry whose latest frame was confirmed more than
  `askingGrace` (1 hour) ago is dropped. Nothing is pending on the server
  for it, only a sender who has not answered. A later answer that fails
  then becomes attempt `c + 1`, the restart cost already named; one that
  decrypts needs no entry.
- An entry whose latest frame was handed off on an earlier connection and
  never confirmed stays until its copy comes back (it is resent, and
  confirmed on this connection) or until this connection's offline marker
  arrives. At the marker it counts as confirmed. This is the one place the
  unchecked offline-queue claim is used, and if it is wrong the cost is a
  restart's.

**A full map.** A new id that finds the map full is not tracked. Its copy
is acked, and `MessageAbandoned(id, RecordFull())` is emitted: a loss the
caller can see, never a stanza left stalling on the server. No existing
entry is ever evicted. With the retirement above, a full map needs more
than 512 failing messages inside an hour.

## Copy identity

`CopyHash` is SHA-256 over the sorted SHA-256s of each `<enc>` child's
decoded ciphertext. Sorting makes it independent of the children's order;
the attributes (offline flag, count) are left out.

This identity needs a server resend to keep the ciphertext unchanged. That
is a gate before shipping: task 110 checks it at the phone. If it fails,
the design stops and a new identity is derived. The stanza's `t` is not a
fallback: a sender's re-encryption keeps `t`, so it would file a new try
under the old one.

## What happens to a copy C that won't decrypt

`h = CopyHash(C)`; `c` = C's `count` (0 when absent); `S` = the entry.

| S | Condition | Action |
|---|---|---|
| `Finished` | its node handed off on this connection | ack only |
| `Finished` | otherwise | send its terminal node again |
| `Asking` | `h` is some issuance `I`'s `startedBy` | if `I` was handed off on this connection, ack only; else send `I.receipt` again, then the ack |
| `Asking` | `h` new, `0 < c < latest.attempt` | a late answer to an earlier receipt: ack only |
| `Asking` | `h` new, otherwise | new attempt `max(latest.attempt + 1, c + 1)` |
| none, map full | | ack, `MessageAbandoned(RecordFull)` (see Capacity) |
| none | | new attempt `c + 1` |

A new attempt `n`:

1. If `n >= retryReceiptLimit`: build the ack, store `S =
   Finished(abandoned(RetriesSpent), ack)`, then send it. When the send
   succeeds, `MessageAbandoned` is emitted, once, at that first handoff.
2. Otherwise, if `n > 1` or the copy needs keys now, `giveDirectly` mints
   a key and `_keep` saves it with its `givenAt`. The receipt node is
   built, and the issuance `{n, h, receipt, handedOff: null}` is appended
   to `S` before anything is sent.
3. Send the receipt. When it succeeds, set `handedOff` and emit
   `RetryReceiptSent`, then send the ack.

When a message that has an entry decrypts, its delivery receipt is built
and stored as `Finished(delivered, receipt)` before it is sent (a message
that never failed gets no entry). Keys given for it stay held: the sender
may have started a session with one.

`MessageAbandoned` carries a sealed reason: `RetriesSpent(error)`,
`NodeUnsendable(error)` or `RecordFull()`.

## When a send fails

Every send on this path (receipt, ack, terminal node) returns a sealed
outcome, not a bool:

```
sealed SendOutcome
  Sent(int frame)
  ConnectionGone()          // the connection is closed or closing
  NodeUnsendable(Object error)
```

`Connection.send` encodes the node before it touches the Noise transport.
That order decides the kind:

- **Encoding threw: `NodeUnsendable`.** The same node would fail the same
  way at every login, so closing the connection would loop. Action: a
  negative ack (a new `NackReason.unhandledError`, 500, as whatsmeow's
  `NackUnhandledError`) is stored as `Finished(abandoned(NodeUnsendable),
  nack)` and sent like any terminal node. If that send fails, the
  connection is closed; the copy comes back and gets the same negative ack.
- **Anything after encoding: `ConnectionGone`.** Encryption advances the
  Noise counter, so a failure there leaves the connection unusable, and a
  closed socket's sink throws `StateError`, which is not an `Exception`.
  Today that `StateError` escapes `_send` and ends the read loop as
  `SessionFailed` (linked_session.dart:632, task 112). Action: close the
  connection and change nothing in the record. The copy comes back at the
  next login.

## On disk

Only `givenAt` is new: each entry in `OneTimePreKeys._givenDirectly`
records when it was given, written in the same `_keep` as the key. An
entry saved before this change reads as given at load time.

`givenAt` is the moment the public half was offered, not an expiry. Task
107, which retires these keys, must keep each one through a grace period
covering a sender who holds it and has not written back yet. Nothing in
this design reads `givenAt`; it is written from the first key on, because
a key given before task 107 lands would otherwise have no birth time.

## Named tradeoffs

- **Process death forgets the record** (Nick's ruling). After a restart, a
  resent copy finds no entry and becomes attempt `c + 1`, possibly minting
  a second key for a try that already had one: at most one extra key per
  message per restart, for task 107 to retire. A count-less sender drops
  back to attempt 1, which costs rounds but cannot stick the message: each
  new process takes it a step further. A forgotten `Finished(delivered)`
  can deliver a message twice, which `LinkedSession.start`'s doc comment
  already allows (at-least-once).
- **Retirement costs what a restart costs.** An entry dropped by the
  graces, or by the offline marker, behaves for a later copy as if the
  process had restarted.
- **A receipt can reach the sender twice** when its socket died after
  queueing the bytes and the copy comes back at the next login. For a
  count-stamped sender the second answer is a late answer, ack only. For a
  count-less sender it becomes a new attempt, with a key. Bounded by the
  limit.
- **Count-less senders can spend attempts on duplicates** (Carnot). With
  no `count`, nothing says which receipt a new copy answers.
- **A full map loses the new message, loudly** (Nick's ruling): ack and
  `MessageAbandoned(RecordFull)`.

## Tests (using task 108's fake that can fail a send)

- C0 issued, its ack fails, the sender's C1 makes attempt 2, then C0
  arrives again: ack only, no new key.
- Same records object across two logins: the receipt send fails with
  `ConnectionGone`, the connection closes; at the next login C0 gets the
  same receipt bytes and the same key id.
- The twin: a new records object (a new process), the same C0: attempt
  `c + 1`, a new key id.
- Handed off on connection 1, the ack fails: C0 on connection 1 again gets
  only the ack; C0 on connection 2 gets the receipt again, same bytes.
- Two count-stamped answers to one receipt: the second is ack only.
- A count-less copy after attempt 1 becomes attempt 2, with keys.
- At the limit with a failed ack: no `MessageAbandoned`, connection
  closed. At the next login, after the ack goes out: exactly one. The same
  copy again: ack only.
- A negative ack that fails to send: at the next login the same copy gets
  the negative ack again, never a plain ack.
- After the message decrypts, a late failing copy: ack only.
- Confirmation: a ping sent after the ack confirms the entry; a ping sent
  before it does not, even if its answer arrives after the ack went out.
- Retirement on one connection: 2,000 failing messages over simulated
  hours (fake clock and pings), and the map never fills.
- An unconfirmed entry from connection 1 is dropped at connection 2's
  offline marker, and not before.
- A full map: a new id gets an ack and `MessageAbandoned(RecordFull)`;
  existing entries stay.
- An encoding failure on the receipt: a negative ack, `MessageAbandoned
  (NodeUnsendable)`, the connection stays open. An encryption failure:
  the connection closes and the record is unchanged.
- `StateError` from a closed sink comes back as `ConnectionGone`, not
  `SessionFailed`.
- A second `start` with a record whose lease is open fails before
  connecting.
- The receipt resent after `without(id)` spent its key and after a signed
  pre-key rotation: the same bytes.
- `givenAt` survives a save and reload; an entry without it loads.
- Each rule mutation-tested, as in PR 39.
