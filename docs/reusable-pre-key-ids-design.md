# Pre-key ids that come back, and a limit on keys given per sender

Task 123. Three design-temper rounds (docs/TEMPER-reusable-pre-key-ids.md):
round 1 (a daily budget on keys made) and round 2 (limits paid for by
retiring keys) were struck RECAST by all four families; round 3 was
RECAST 3 to 1 on narrow points, folded in here (deferred copies resume on
the same connection, no empty upload batch, two claims corrected). Nick's
three rulings are under "Rulings". Built as designed, with these
departures:

- A sender is counted by its `SignalAddress` (the Signal session's
  address, which already keeps a phone number and a LID apart), not the
  raw JID, so `one_time_pre_keys.dart` stays in the Signal layer.
- `giveTo` returns a sealed `KeyOffer` (`KeyGiven` or `KeyNotGiven` with a
  `GivenKeyRefusal`: `senderLimit`, `deviceLimit`, `idsFull`) rather than
  null, so the caller knows which reason to report; `refusalFor` is the
  one place the rule lives, and the deferred list checks it before
  answering a copy again.
- The limits are a `GivenKeyLimits` record passed to `giveTo` and to
  `LinkedSession.start`, not a store constructor argument, since the store
  is rebuilt from JSON.
- The credentials file goes to format 3 and only format 3 is read.

## The problem

A retry receipt from the second try on (or at the first, for a group part
whose sender key never came) carries a one-time pre-key made for that one
sender: `OneTimePreKeys.giveDirectly`, called from
`LinkedSession._answerUndecryptable` (linked_session.dart:1009). Each call
takes the next `PreKeyId`. Ids run 1 to 0xffffff and are never reused;
`PreKeyId.next` throws once they are spent, after which this device can
make no key, given or uploaded, and must re-link.

A sender can make us call it fast: the retry record trusts the stanza's
`count` (retry_receipt_records.dart:241, 244), so a fresh message stamped
`count=3` goes straight to try 4 with a key, and a message id is the
sender's choice, so every stanza can be a fresh message. The record's 512
entries, each freed 10 minutes after its answer is confirmed, let through
about 9,000 keys an hour, whoever the senders are. That spends the id space
in about 77 days, and holds up to ~7 million keys for the 31 days PR 45
(https://github.com/intersyntactic/whatsapp_linked_device/pull/45) keeps
them.

Two harms: **ids run out** (the device dies), and **keys held grow** (disk,
and every save rewrites the whole credentials file).

## Ids come back

Ids run out because `PreKeyId.next` is a counter that never comes back
round. That rule protects nothing a reused id would break:

- **Retired, not yet reissued:** a sender naming it fails
  `unknownOneTimePreKey`, as today, until the counter has walked every
  other id. How long that lap takes is set by how fast keys are made, and
  the limits below don't bound that (a sender can use a key and ask
  again, and uploads refill a drained server), so a lap can finish while
  an old receipt still waits in an offline queue. That is safe by the
  next case.
- **Reissued to a new key:** the sender builds on the wrong public key.
  `_receiverSession` agrees on the wrong secret, the MAC fails in
  `_decryptInState` (signal_decrypter.dart:124), and it throws before
  `Decrypted` is returned, so `keep` never runs: no session saved, no key
  marked used, no `IdentityChanged`. A pkmsg whose base key matches an
  existing session never looks up the pre-key at all (signal_decrypter.dart:114),
  so it cannot consume the new occupant either. The new key is spent only
  by a message that decrypts with it.

whatsmeow (f9f3b1a, `store/sqlstore/store.go:323`) already reuses ids: its
next id is the highest it holds, plus one.

So: **the next id wraps from 0xffffff to 1 and skips any id still held**,
uploaded or given. Every id a sender could still name correctly is held,
so no live id is ever issued twice. When no id is free the allocator says
so (`null`), and the caller mints nothing: no throw, no spin.

Wrapping makes task 122 load-bearing: retiring an uploaded key now means
"its id may be reissued", so task 122 must retire only keys the server no
longer holds, or a sender fetching the old public half fails with a bad
MAC (self-healing through retries, but avoidable). The server accepting a
re-uploaded id is unverified here; whatsmeow does it routinely, whenever
its highest key is used and `MAX(key_id)+1` comes back down.

That makes running out of ids the same event as holding 16,777,215 keys.
The limits below bound **given** keys only; uploaded keys a sender fetched
and never used are held until used, which may be never (Rulings, 2).

## Keys held: limits that refuse, never retire

A given key leaves only two ways: a message decrypts with it (`without`),
or it has been held `givenKeyLife` (PR 45's `retireGiven`). Its receipt can
wait 30 days in the sender's offline queue, so retiring it earlier to make
room breaks a promise already on the wire, and the message that comes back
on it fails, spends a try, and can end `Abandoned`. Round 2 did that; this
draft doesn't.

Instead, when a try needs a key and a limit is reached, **nothing is minted
and nothing is retired**. The copy is **deferred**: no receipt, no ack, no
`ask`, so the try does not advance and the server still holds the copy.
The session keeps the deferred copy in memory, at most as many as the retry
record's capacity (512), and when `without` or `retireGiven` frees a given
key, it answers the deferred copies again, oldest first, on the strand,
resuming at the retry answer: parts already delivered from that copy are
not delivered again. Past 512, or when the connection or process ends, the
memory goes and the server offers the copy at the next login, as
`LeaveOnServer` does today for a full record.

- **Per sender device: 8 held** (Rulings, 1). Counted by the full device
  JID (`message.sender`); a phone-number and a LID form of one device count
  separately until tasks 50 and 57.
- **For the device: 16,384 held** (Rulings, 1).

A sender at its own limit defers only its own messages. The harm left is
the device-wide limit: senders with enough devices between them fill the 16,384,
and every honest keyed retry is deferred until their keys age out, up to
31 days, or until they stop. Each attacker device holds at most 8, so
filling it takes 2,048 devices (about 400 accounts), halved by PN/LID doubling.

A deferred copy's sender sees no receipt until a key frees. Without the
in-memory resume, a key freed at noon would wait for the next login, and a
connection can last days (Tesla, round 3).

The per-device limit bounds keys **held**, not made: a sender can use each
key and ask again. What that costs is CPU and credentials rewrites, owned
by task 119 (trusted counts), not ids or disk.

Weighed and not taken (Noether, round 3): no device-wide limit at all,
given keys in a file of their own so saves stay small. That removes the
shared deferral but leaves disk bounded only by attacker devices times 8.
Ruling 1 keeps the 16,384.

## The changes

In `OneTimePreKeys`:

- Allocation steps from `_next`, wrapping, past held ids, and returns null
  when none is free. `PreKeyId.next` no longer throws. `nextUpload` makes
  as many as it can and returns null when it can make none, so a batch is
  never empty.
- `_keys` is kept in the order made, not by id. Which keys the server has
  is a flag on each key, set by `uploaded(batch)`; the `_uploadedThrough`
  id comparison can't survive a wrap. `fromJson` checks ids are distinct.
- `GivenKey` gains `sender`. `giveDirectly(now)` becomes
  `giveTo(sender, now)`, returning the new store and key, or null when a
  limit or the id space says no.
- Both limits are constructor arguments, defaulting to 8 and 16,384.
- **The reader does not migrate** (Rulings, 3): it requires each key's
  `uploaded` flag and each given key's `sender` and `givenAt`, and throws
  on today's form. PR 45's fallback for a missing `givenAt` goes too.

In `LinkedSession._answerUndecryptable`: a `NewAttempt` that needs a key
and gets null from `giveTo` takes the `LeaveOnServer` arm, and the record
is left as it was (no `ask`); the copy is deferred as above. It emits
`MessageNotRead` with a new reason: `givenKeyLimit` naming which limit
(these age out), or `preKeyIdsFull` when no id is free (this does not age
out; the way back is task 122 or a re-link).

In `_uploadBatch`: a null from `nextUpload` sends no upload, marks nothing,
emits `SessionTrouble` ("no pre-key id free"), and login goes on to mark the device active. Today an empty batch
would reach `batch.last`, throw a `StateError`, and escape `_trying`, which
catches only `Exception` (Carnot, Tesla). `PreKeysUploaded` carries the
count and the ids, not a first-to-last range, which a wrap makes false.

Allocate, save, then build the receipt, all on the session strand, as now.

## What this does not change

- **Counts are still trusted.** They now cost CPU and saves (~2.5 key
  makes and credentials rewrites a second under a flood; the per-device
  limit stops a sender only while it holds its 8, not one that uses each
  key and asks again), not ids. Named for task 119's cage-match; with this
  design, a stanza stamped at the last count reaches `GiveUp` at once,
  which deferral doesn't touch.
- **A refused first-contact pkmsg** keeps an uploaded key (task 122).

## Rulings (Nick, 7 Dec 2026)

1. **Limits: 8 per sender device, 16,384 for the device.** 8 is two full
   runs of tries 1 to 4 from one device, a small backlog after a broken
   session. 16,384 is ~1.8 MB of key JSON; filling it takes ~2,048
   devices, ~400 accounts, ~200 with PN/LID doubling.
2. **Uploaded keys held are bounded in task 122, not here**, widened to
   "retire uploaded keys the server no longer has": telling which ones it
   has needs its own design, since the server reports only a count. Until
   then a fetcher who never writes leaves a key held, at whatever rate
   WhatsApp lets anyone fetch our bundle (unknown).
3. **No migration of the credentials file.** A credentials file lives as
   long as its link, so the "no backward compatibility" rule applies: the
   one install (the VF2 box) re-links once when main is deployed there,
   which already waits on task 110.

## Tests that would show it works

- Wrap: with `_next` at 0xffffff, the next two ids are 0xffffff then 1;
  with 1 and 2 held, the next after 0xffffff is 3; with every id held,
  allocation returns null and `nextUpload` returns a short batch.
- A held id is never allocated again; a used one is, once the counter
  comes round.
- Key 9 to one device: null, and that device's 8 keys are all still
  held; another device still gets one.
- Key 16,385 overall: null, every held key still there; after one ages out,
  the next succeeds.
- Session: a refused key gives no receipt and no ack, `MessageNotRead`
  with `givenKeyLimit`, and the record unchanged; the same copy at the next
  login, after a key is freed, gets its try with a key.
- Recycled id, reissued: a pkmsg on the old public key fails `badMac` and
  the new occupant is still held; with a matching base key it decrypts in
  the existing session and the new occupant is still held.
- Upload marking survives a wrap.
- The reader throws on a key without `uploaded` and a given key without
  `sender` or `givenAt`.
- Resume: one device holds 8, the ninth key is refused and its copy
  deferred; one of the eight is used; the ninth is answered on the same
  connection with no reconnect, and earlier parts are not delivered again.
- Deferred copies past 512 are left for the next login; a session end
  drops the deferred list.
- Full id space: `nextUpload` returns null; `_uploadBatch` sends nothing,
  emits `SessionTrouble`, and login still marks the device active;
  `giveTo` returns null and the reason is `preKeyIdsFull`.
- The flood: 10,000 fresh ids at counts 1 to 3 from one device hold 8
  given keys, and allocation still succeeds for others.
