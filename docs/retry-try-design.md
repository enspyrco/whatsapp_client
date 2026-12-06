# One retry try, one recorded fact

Three rounds of the design-temper (docs/TEMPER-retry-try.md) each returned
RECAST. This version folds in round 3's synthesis and Nick's rulings. It
was built in https://github.com/intersyntactic/whatsapp_linked_device/pull/43,
whose three cage-match rounds changed it in five places, folded in below:
the lease is the session's whole view of the record, `Delivered` is final,
a refused part keeps nothing, the session strand closes before
`SessionEnded`, and a full record leaves the message on the server.

Nick's rulings: the per-message record lives in memory, and only the key's
given-at time goes to disk; a full record sends nothing for a new copy,
so the server keeps it and it comes again at the next login.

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

`start` calls `records.connected()`, which returns a `RetryRecordsLease`
carrying the number of this connection. The record refuses a second lease
while one is open, so a second concurrent `start` with the same record
fails at once, before it connects. The lease is released when the session
ends.

The lease is the only way to read or change the record: `answer`, `ask`,
`finish`, `handedOff`, `pingAnswered` and `offlineQueueEnded` are its
methods, not the record's. Every fact about a send is judged against the
lease's own connection number, so work an old session left queued can
never be read against the next connection's frames. (Round 1 found a ping
answered on an old connection confirming the new connection's frames.)

The lease is reachable only on the session strand (`SessionStrand`). The
strand hands it to each piece of work as an argument, and nothing else
holds it, so no code that runs outside the strand can read or change it.
Copies are handled one at a time on the strand. When the session ends,
`SessionStrand.close()` takes no more work and waits for the work already
taken; only then is the lease released and `SessionEnded` emitted. Work
offered after the close fails with `ConnectionClosed` and runs nothing.

## The record

```
RetryReceiptRecords
  entries:     Map<(chat, sender, id), RetryState>
  capacity:    512

sealed RetryState
  Asking(List<Issuance> issued)            // oldest first, never empty
  Finished(Ending ending, KeptStanza stanza)

Issuance
  attempt:      1 .. retryReceiptLimit-1
  startedBy:    CopyHash     // the copy that made this issuance
  receipt:      KeptStanza

sealed Ending
  Delivered | Refused | Abandoned(RetriesSpent)

KeptStanza
  node:         Node         // built once; every resend is these bytes
  handedOff:    (connection, frame)?   // where its latest send went
  confirmedAt:  DateTime?    // when the server was known to have it
```

The issuance holds the receipt node itself, not the inputs to build it.
The inputs include the signed pre-key and the one-time key, and either can
change after the issuance (a rotation, or `without(id)` spending the key),
so rebuilding could give different bytes. `Finished` holds its node (the
delivery receipt, ack or negative ack) for the same reason: a copy that
comes back gets that same node again, so a refused message's failed
negative ack is resent as a negative ack, never turned into a plain ack.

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
`WhatsAppConnection`, https://github.com/intersyntactic/whatsapp_linked_device/pull/42),
so frame order, Noise nonce order and number order are one order. The
nonce is taken before an awaited encrypt (noise.dart:40). Today's Dart
AES finishes in call order anyway, so the chain makes that order ours,
not the library's. The keep-alive ping (every 20 to 30 seconds,
`LinkedSession._keepAlive`) records its own frame number `p`. When its
answer arrives, the server has read every frame before `p`, since one
WebSocket is one ordered stream. The record then stamps `confirmedAt =
now` on every `HandedOff` of this connection with `frame < p`. No clock
decides what the server has; the clock only measures the grace after.

An entry's **latest frame** is its kept node's `handedOff` when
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
  arrives. At the marker it is stamped confirmed, not dropped, and the
  normal grace then applies, since a sender's late re-encryption may still
  be on its way. This is the one place the unchecked offline-queue claim is
  used, and if it is wrong the cost is a restart's.

**A full map.** A new id that finds the map full is not tracked, and
nothing is sent for it: no retry receipt and no ack. The server keeps the
copy and offers it again at the next login, when the map has usually
drained, so the message is late rather than lost. The session emits
`MessageNotRead(id, retryRecordFull)`, as it does for other messages left
on the server. No existing entry is ever evicted. With the retirement
above, a full map needs more than 512 failing messages inside an hour.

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
| `Finished` | otherwise | send its kept node again |
| `Asking` | `h` is some issuance `I`'s `startedBy` | if `I` was handed off on this connection, ack only; else send `I.receipt` again, then the ack |
| `Asking` | `h` new, `0 < c < latest.attempt` | a late answer to an earlier receipt: ack only |
| `Asking` | `h` new, otherwise | new attempt `max(latest.attempt + 1, c + 1)` |
| none, map full | | send nothing, `MessageNotRead(retryRecordFull)` (see Capacity) |
| none | | new attempt `c + 1` |

A new attempt `n`:

1. If `n >= retryReceiptLimit`: build the ack, store `S =
   Finished(Abandoned(RetriesSpent), ack)`, then send it. When the send
   succeeds, `MessageAbandoned` is emitted, once, at that first handoff.
2. Otherwise, if `n > 1` or the copy needs keys now, `giveDirectly` mints
   a key and `_keep` saves it with its `givenAt`. The receipt node is
   built, and the issuance `{n, h, receipt, handedOff: null}` is appended
   to `S` before anything is sent.
3. Send the receipt. When it succeeds, set `handedOff` and emit
   `RetryReceiptSent`, then send the ack.

When a message that has an entry decrypts, its delivery receipt is built
and stored as `Finished(Delivered, receipt)` before it is sent; one that
decrypts but is refused (an invalid protobuf) stores its negative ack as
`Finished(Refused, nack)` (a message that never failed gets no entry).
Keys given for it stay held: the sender may have started a session with
one.

**`Delivered` is final.** A sender re-encrypts once per retry receipt it
gets, and does not deduplicate, so two copies can both decrypt. The
second keeps its Signal session (the sender's ratchet moved), is counted
under `again` rather than handed over, and is answered with the first
receipt. A message `Refused` or `Abandoned` can still end `Delivered`, if
a sender's later copy decrypts. Every ending was crossed with every kind
of later copy (won't decrypt, duplicate, new decrypt), and this was the
only case that changed an outcome.

**A refused part keeps nothing.** No Signal session and no used pre-key is
saved for it, so its copy is refused the same way every time, across
logins and restarts. This differs from whatsmeow, which saves the session
on a 491: a resent copy would then decrypt as a duplicate and be receipted
as delivered. Cost: a refused first-contact pkmsg leaves its one-time
pre-key held until task 107 retires it.

`MessageAbandoned` carries `RetriesSpent(retries, error)`.

## When a send fails

A send fails one way only: the connection is gone. Every send on this path
(receipt, ack, ending node) returns its frame number, or null when the
connection is gone.

Round 3 had a second kind, a node that can't be encoded, answered with a
negative ack. It cannot happen: `encodeBinaryNode` throws no `Exception`,
because `Node`'s constructor already refuses what the encoding can't
carry. Its only throw is an `ArgumentError` for a length over 32 bits, a
programming bug, and bugs are not caught here.

`WhatsAppConnection.send` throws `ConnectionClosed` when the connection
has ended, and when encrypting or writing fails, which ends it (the Noise
counter may have moved). A closed socket throws `SocketClosed`, not the
`StateError` that used to end the session as `SessionFailed` (task 112,
https://github.com/intersyntactic/whatsapp_linked_device/pull/42).
Action: change nothing in the record. The copy comes back at the next
login.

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
- **A full map delays the new message** (Nick's ruling): nothing is sent,
  and it comes again at the next login. If the map stays full, the server
  keeps offering the same messages, as it does for any message left
  unread.

## Tests (using task 108's fake that can fail a send)

- C0 issued, its ack fails, the sender's C1 makes attempt 2, then C0
  arrives again: ack only, no new key.
- Same records object across two logins: the receipt send fails with
  `ConnectionClosed`, the connection closes; at the next login C0 gets the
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
- A refused message whose negative ack fails to send: at the next login
  the same copy gets the negative ack again, never a plain ack.
- After the message decrypts, a late failing copy: ack only.
- Confirmation: a ping sent after the ack confirms the entry; a ping sent
  before it does not, even if its answer arrives after the ack went out.
- Retirement on one connection: 2,000 failing messages over simulated
  hours (fake clock and pings), and the map never fills.
- An unconfirmed entry from connection 1 is confirmed at connection 2's
  offline marker, not before, and gone once the grace after it passes.
- A full map: a new id gets nothing sent and
  `MessageNotRead(retryRecordFull)`; existing entries stay.
- A sender's second re-encryption of a delivered message is not handed
  over again.
- Work offered to a closed session strand fails and runs nothing.
- A send that fails (the fake socket's `failNextSend`): the connection
  closes and the record is unchanged.
- A second `start` with a record whose lease is open fails before
  connecting.
- The receipt resent after `without(id)` spent its key and after a signed
  pre-key rotation: the same bytes.
- `givenAt` survives a save and reload; an entry without it loads.
- Each rule mutation-tested, as in PR 39.
