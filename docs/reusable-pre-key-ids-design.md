# Pre-key ids that come back

Task 123. Three design-temper rounds (docs/TEMPER-reusable-pre-key-ids.md)
and two cage-match rounds on
https://github.com/intersyntactic/whatsapp_linked_device/pull/46 shaped a
larger design: ids that come back, plus limits on keys given per sender and
for the device, with copies refused a key deferred in memory and answered
when one freed. Every defect both cage-match rounds found was in the
limits and the deferred list, a mechanism neither whatsmeow nor Baileys
has; both make a key for every retry that needs one and set no limit.

On 8 Dec 2026 Nick cut the design down to what whatsmeow does: ids that
come back and a per-key upload flag. The limits and the deferred list are
gone. What a sender flooding retries can still cost is accepted, as
whatsmeow accepts it: retries are counted as whatsmeow counts them, which
trusts the stanza's `count` on a message's first copy
(docs/retry-receipts.md).

## The problem

A retry receipt from the second try on (or at the first, for a group part
whose sender key never came) carries a one-time pre-key made for that one
sender (`OneTimePreKeys.giveDirectly`, called from
`LinkedSession._answerUndecryptable`). Each call took the next `PreKeyId`.
Ids run 1 to 0xffffff and were never reused; `PreKeyId.next` threw once
they were spent, after which this device could make no key, given or
uploaded, and had to re-link.

A sender can make us call it fast: the retry record trusts the stanza's
`count`, so a fresh message stamped `count=3` goes straight to try 4 with a
key, and a message id is the sender's choice. The record's 512 entries let
through about 9,000 keys an hour, which spends the id space in about 77
days.

## Ids come back

Ids ran out because `PreKeyId.next` was a counter that never came back
round. That rule protects nothing a reused id would break:

- **Retired, not yet reissued:** a sender naming it fails
  `unknownOneTimePreKey`, as before, until the counter has walked every
  other id. A lap can finish while an old receipt still waits in an
  offline queue; that is safe by the next case.
- **Reissued to a new key:** the sender builds on the wrong public key.
  `_receiverSession` agrees on the wrong secret, the MAC fails in
  `_decryptInState`, and it throws before `Decrypted` is returned, so
  `keep` never runs: no session saved, no key marked used, no
  `IdentityChanged`. A pkmsg whose base key matches an existing session
  never looks up the pre-key at all, so it cannot consume the new occupant
  either. The new key is spent only by a message that decrypts with it.

whatsmeow (f9f3b1a, `store/sqlstore/store.go:323`) already reuses ids: its
next id is the highest it holds, plus one.

So **the next id wraps from 0xffffff to 1 and skips any id still held**,
uploaded or given. Every id a sender could still name correctly is held,
so no live id is ever issued twice. With every id held, nothing is made.

Wrapping makes task 122 load-bearing: retiring an uploaded key now means
"its id may be reissued", so task 122 must retire only keys the server no
longer holds, or a sender fetching the old public half fails with a bad
MAC (self-healing through retries, but avoidable). The server accepting a
re-uploaded id is unverified here; whatsmeow does it routinely, whenever
its highest key is used and `MAX(key_id)+1` comes back down.

Given keys are bounded by PR 45's 31-day life: at 9,000 an hour that is
about 6.7 million held, under the 16,777,215 ids, so a flood alone does not
fill the id space. It does grow the credentials file, which task 119
answers at its root.

## The changes

In `OneTimePreKeys`:

- Allocation steps from `_next`, wrapping, past held ids. `PreKeyId.next`
  is gone. `nextUpload` makes as many as there are free ids and returns
  null when it can send none, so a batch is never empty. `giveDirectly`
  returns null when every id is held.
- `_keys` is kept in the order made, not by id. Which keys the server has
  is a flag on each key, set by `uploaded(ids)`; the `_uploadedThrough` id
  comparison can't survive a wrap. `fromJson` checks ids are distinct.
- **The reader does not migrate** (Rulings, 3): it requires each key's
  `uploaded` flag and each given key's `givenAt`, and throws on the old
  form. The credentials file goes to format 3, the only format read.

In `LinkedSession._answerUndecryptable`: a `NewAttempt` that needs a key
when every id is held asks nothing and acks nothing, so the try does not
advance and the server keeps the copy for the next login, and emits
`MessageNotRead` with `preKeyIdsFull`.

In `_uploadBatch`: a null from `nextUpload` sends no upload, emits
`SessionTrouble` (`PreKeyIdsFull`), and login goes on to mark the device
active. Before, an empty batch reached `batch.last`, threw a `StateError`,
and escaped `_trying`, which catches only `Exception`. `PreKeysUploaded`
carries the ids, not a first-to-last range, which a wrap makes false.

## Rulings (Nick, 7 Dec 2026)

1. Limits of 8 per sender device and 16,384 for the device: withdrawn on
   8 Dec with the rest of the limits.
2. **Uploaded keys held are bounded in task 122, not here**: telling which
   ones the server still has needs its own design, since the server
   reports only a count.
3. **No migration of the credentials file.** A credentials file lives as
   long as its link, so the one install (the VF2 box) re-links once when
   main is deployed there, which already waits on task 110.

## Tests

- Wrap: with `_next` at 0xffffff the next two ids are 0xffffff then 1;
  with 1 and 2 held, the next after 0xffffff is 3.
- A held id is never allocated again; a used one is, once the counter
  comes round.
- With every id held, `nextUpload` comes up short, then returns null, and
  `giveDirectly` returns null.
- Upload marking survives a wrap.
- A reissued id: a pkmsg on the old public key fails `badMac`; a pkmsg on
  an existing session never looks the pre-key up.
- The reader refuses a key without `uploaded`, a given key without
  `givenAt`, an id held twice, and any format but 3.
- Session: with every id held, the upload is skipped with `SessionTrouble`
  and the device is still marked active; a copy whose try needs a key gets
  neither a receipt nor an ack, and its next copy, after a key is used,
  takes the freed id.
