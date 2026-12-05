# TEMPER — one retry try, one recorded fact

**Overall verdict:** RECAST (4 of 4 families; no DISSOLVE)
**Struck:** dt-1796289399, families seated: Maxwell + Noether + Carnot + Tesla  (Wu disabled)

## Per-family verdicts
| Family | Verdict | One-line |
|---|---|---|
| Maxwell (Claude) | RECAST | The disk is justified by a false claim; the receipt is sent again even after a send that succeeded; nothing drives the copy to come again after a failed `_send` |
| Noether (DeepSeek) | RECAST | One try, one key is conserved only if creating R is atomic and a copy's identity is fixed; the receipt can't be rebuilt once the key is spent |
| Carnot (GPT) | RECAST | No hash can tell which receipt a count-less copy answers; deleting R at the end lets the message come back to life; store the whole receipt |
| Tesla (Grok) | RECAST | The single `copy` slot swings between C0 and C1, minting a key on every swing; keep every issuance, plus a tombstone, plus `givenAt` on the key |

## Fatal flaws (deduped, most severe first)
1. **The single `copy` slot swings back and forth** (Tesla; Noether and Carnot from the side). After the receipt for C0 has been sent and the ack has failed, the sender's answer C1 becomes R. The server then sends C0 again, with `c = 0`: its hash misses and it is outside the stale-copy row, so it becomes a new attempt and mints a key. Then C1 again, and so on until the limit. This happens with senders that stamp `count` too. DISPOSITION: fold. R keeps **every issuance** for the message, looked up by hash. A hash that has already been issued for never mints.
2. **No hash can say which receipt a count-less copy answers** (Carnot, Noether). DISPOSITION: fold, as a named limit. The budget counts the receipts *we* issued, not the sender's rounds. With a count-less sender, a duplicate answer uses up an attempt. Fold 3 makes that rare.
3. **We make the duplicate ourselves by sending again after a send that succeeded** (Maxwell, Tesla). DISPOSITION: fold. Each issuance records `handedOff`. A repeated copy whose receipt was handed off successfully gets only the ack.
4. **The receipt can't be rebuilt once the key is spent** (Noether, Carnot). `without(id)` removes the key when a session spends it, and that can happen on another message from the same sender. DISPOSITION: fold. The issuance keeps the public half of the key (32 bytes), so the receipt is built from the issuance alone.
5. **Deleting R at the end brings the message back to life** (Carnot, Tesla). After abandoning it, a copy that comes again starts over at attempt 1. A crash between the ack and the delete leaves a record behind for ever. DISPOSITION: fold. A tombstone is written in the same `_keep`; under a tombstone a copy gets only the ack. It expires with the retention policy.
6. **Retention is part of being correct** (all four). DISPOSITION: fold. `givenAt` goes on the given key, written in the same `_keep` as the key, and one expiry rule covers issuances, tombstones and given keys (merged with task 107).
7. **What counts as "the same copy" is not pinned down** (Tesla, Noether). DISPOSITION: fold. The hash covers the decoded ciphertext of each `<enc>`, in a fixed order. Checking a resent stanza live becomes a precondition of trusting the hash (the Baileys oracle can be used before the phone).
8. **The `MessageAbandoned` event is not exactly-once** (Noether, Carnot). DISPOSITION: fold. It is emitted when the tombstone is written. The event's contract is "at most once per tombstone".
9. **Nothing drives the copy to come again after a failed `_send`** (Maxwell, verified at linked_session.dart:1072). DISPOSITION: fold. A failed send on the retry path ends the connection, so the next login sends the copy again.
10. **Creating R twice at once** (Noether, Carnot). DISPOSITION: **does not apply here.** The read loop `await for`s each node, and `_receive` is awaited on the session strand (linked_session.dart:649, 672). The design states that it relies on this.

## Split decision (for Nick)
- **Disk or memory.** Maxwell: memory, because a restart costs one extra round and at most one orphaned key. Tesla: disk, because a count-less sender keeps its progress across a restart. Noether: count-less senders are broken either way. With folds 1, 5 and 6 the record grows (issuances, tombstones, retention), and the cost of the disk version grows with it.

## What holds (all four)
- Writing the try down before any send, in the same `_keep` as its key, removes the producer behind rounds 1 to 3 of the cage-match on PR 39.
- The receipt is a function of stored facts only.
- Keeping a given key after an uncertain send.
- Deleting `_retries` and its "counts once both sends succeed" rule.

## Disposition
RECAST: fold the flaws above into docs/retry-try-design.md after Nick decides between disk and memory, then strike again (round 2 of at most 3).

<!-- Each section below was written when that family returned. Arrival order, not a ranking. -->

## MaxwellMergeSlam's Design Strike

**Verdict:** RECAST

**Summary:** The core move, a try that is written down before anything is sent and then rebuilt from what was written, is right. But the case for keeping the record on disk rests on a claim about count-less senders that is false. And the rule for spotting stale copies leans on a `count` the phone has never been seen to send.

**Producer first:** The bad outcomes are (a) one try handing the sender two keys, (b) one try being counted twice or not at all, and (c) one message being reported abandoned twice, or before it really is. The trigger, a send or an ack that fails, comes from outside. The producer is ours: in PR 39 the try number is worked out when a copy arrives, from an in-memory counter that moves only when a send succeeds, so what happens on the network decides who the try is. The design removes that producer properly: the try is decided once, written down, and every send is rebuilt from the record. That is a genuine deletion, not a better check. It also creates a new producer of its own. When an ack fails, the design sends the same receipt again, and a sender that doesn't deduplicate (both libraries, by the design's own reading) answers with a second fresh copy. That is what feeds open question 1 and the stale-copy row of the table. Sending again *after a receipt send that succeeded* is the producer here, and it can be removed: see flaw 2.

**Fatal flaws:**
- **Unstated assumption, wrong justification (the "why it is written to disk" section).** The doc says that if R is kept in memory, a count-less sender's copy falls back to attempt 1 after a restart, and "the message can never reach the attempt that sends keys". That is wrong. After a restart the first count-less copy is attempt 1 (no keys) and writes R in memory. The sender's next copy has a different hash, so it becomes attempt 2, with keys. A restart costs one extra round trip, not a stuck message. The only real cost of keeping R in memory is that a key given before the restart is not reused after it: one orphaned key, which task 107's retirement collects anyway. Against that, the disk version pays for a change to the credentials format, a credentials write for every failing copy (keyless ones too), a record that is left behind if the process crashes between the ack and the delete, and a question about growth (open question 4) that exists only because of the disk. The simpler option was dismissed with a false argument.
- **The design makes the duplicate it then has to detect (the "same copy" row).** When the server sends a copy again because our ack failed, the design always sends the receipt again. But in the common partial failure, the receipt went out and only the ack failed, we *know* the receipt left the socket. Resending it makes the sender re-encrypt twice. With a sender that stamps `count`, the stale-copy rule cleans that up; with a count-less one, it skips an attempt. Fix it at the source: R remembers whether its receipt send returned true, and on the same copy we send again only when it didn't. Then open question 1 shrinks to the case where a send threw after its bytes left, which is rare.
- **An unverified premise holds up a whole row (the stale-copy row, `0 < c < R.attempt`).** The phone is the sender that matters for this account, and nobody has seen whether its resent copies carry `count`. If they don't, the row never fires, and everything downstream of it (the ack-only path, its tests) is dead code built for whatsmeow peers. That is acceptable only if the doc says so and the live check (the task 76 sitting) is a stated condition for keeping the row.
- **A missing failure mode (step 3).** "If the receipt failed, don't ack" leaves the copy unacked, so the server sends it again, but only after a reconnect. Checked against the code: `_send` (linked_session.dart:1072) catches the exception, emits `SessionTrouble`, returns false, and leaves the connection open. So after a send fails on a socket that is half-dead but not yet closed, nothing within this connection drives the copy to come again; the message waits until the read loop dies by itself. The "resend until the ack lands" loop has no driver of its own. Either a failed send on this path ends the connection (so the next login sends the copy again), or the design names the driver.

**What holds:**
- Deciding the try once and rebuilding every send from the record is the right structure. It removes the round-1 to round-3 family at its producer instead of adding a fourth check.
- The hash over the ciphertext as the copy's identity is a good find, because it doesn't depend on any sender's `count` behaviour. Re-encrypting moves the Signal counter on, so new ciphertext is guaranteed.
- Abandoning at the limit, idempotently: the same copy hits the limit again, and `MessageAbandoned` is emitted only once an ack is out. That closes round 2's finding.
- Deleting `_retries` along with its "counts once both sends succeed" rule: that rule *was* the producer.

**If RECAST, what to fold back:**
- Keep R in memory, `Map<message, RetryReceiptRecord>` on the session. Rewrite the "why it is written to disk" section with the true cost of a restart (one extra round, at most one orphaned key, which task 107 collects), and delete open question 4.
- Add `receiptSent: bool` to R, set when `_send` returns true. On the same copy, if `receiptSent`, ack only.
- Mark the stale-copy row as resting on the `count` attribute, which only whatsmeow is known to stamp. It is kept and tested against whatsmeow-shaped copies, and it gets a live check of whether the phone stamps `count` (an addition to the task 76 sitting).
- In step 3, say what drives the copy to come again after a receipt send fails: the connection closing and the server sending again on the next login. Check that a failed `_send` closes the connection, and add a test.


## NoetherNullPointer's Design Strike

**Verdict:** RECAST

**Summary:** The design's central conserved quantity is "one try ⇒ one key," and it is conserved only if (a) creating the record is atomic against a second copy of the same message and (b) a copy's identity is a function of the copy alone — the design quietly stops conserving both, and re-opens the very symmetry it was built to restore.

**Producer first:** The check under review is the whole `RetryReceiptRecord` apparatus: the R-existence test, the `R.copy == hash(C)` equality, the `0 < c < R.attempt` comparison, and the `n >= retryReceiptLimit` gate. The harm it exists to prevent: a message that won't decrypt gets its *try* re-identified by how the network behaved, so the device mints a second fresh direct key for one try (draining `_givenDirectly`, and letting the sender start a second conflicting session), and/or abandons a still-recoverable message early — the message is lost. The producer in the code being replaced is named exactly in `retry-context.md`: `_askForRetry` computed `tries` from `_retries[key]` and only wrote it back *after* both `_send`s returned success, so the increment was a function of send outcome. **The design deletes that producer** — R is written before the receipt is built — and that deletion is the good part of this design; no better guard is needed there.

But the design leaves one producer of the *same harm* standing, and it is ours. `_askForRetry` still does read(R) → decide(n) → `await giveDirectly()` → `await _keep(...)`, with the decision on one side of the awaits and the write on the other. Two copies of one message interleave in that gap and both see "no R," both compute `n = c+1`, both mint a key, both write R. The second write wins; the first key is orphaned in `_givenDirectly`. This producer is removable — serialize per `(chat, sender, id)`, or make R creation a get-or-create CAS in the credentials store, or key the minted key on the deterministic `(message, attempt)` so minting is idempotent — and once it is removed, the existence test stops being load-bearing. The count-less branch ("different copy, c = 0 ⇒ new attempt") is a second producer of the same harm and is discussed below.

**Fatal flaws:**

- **Non-atomic check-and-create (concurrency / TOCTOU).** §"The record" and new-attempt step 2. "There is at most one record per message" is asserted, not enforced. The read of R and the `_keep` that writes it are separated by two awaits (`giveDirectly`, `_keep`). Concurrent duplicate delivery of one copy — or the same copy processed twice — produces two records-worth of intent and two minted keys. Invariant broken: *at most one key per try.* Class: missing concurrency model / lost update.

- **Count-less senders re-open the exact symmetry the design claims to close (wrong option-frame).** §"What the senders do" and open q1. The headline claim is "No send's outcome decides anything any more." For Baileys (no `count`), a receipt sent twice yields two copies with different ciphertext and `c = 0`; the second matches neither `R.copy` nor `0 < c < R.attempt`, so it takes "otherwise" and mints a *second* key for one try. The try number is again a function of how many copies came back — the original defect. The disk-write motivation ("would break across a restart… Baileys' count-less copies the attempt drops back to 1") is therefore *not* discharged by writing to disk: the count-less case is broken with or without persistence. Class: stated invariant not conserved for an in-scope sender.

- **Unbounded persistent growth from unauthenticated input (under-counted blast radius).** Open q4, plus step 2 ("With no key, R is still written"). Every first failure writes an R; every attempt `> 1` mints a key that "stays" until task 107 exists. An attacker who sends messages that never decrypt, and never answers, leaves one persisted R per message and one persisted direct key per attempt, forever. The in-memory `_retries` map was bounded by restart; disk is not. The doc says "failing copies are rare," but a failing copy is exactly what an adversary can manufacture. Class: unbounded resource from external trigger with no producer-side bound.

- **Receipt reproducibility depends on a store that another process mutates (coupling that should be removed).** §"The record": "The receipt is built only from the record, so building it twice gives the same bytes." False. The record stores `key: PreKeyId?`, but the bytes need the public key material in `OneTimePreKeys._givenDirectly`, and `without(id)` deletes from `_givenDirectly` when the sender spends the key. The design also says "Its key stays, because the sender may have started a session with it" — but nothing prevents `without` from removing it. Rebuilding the "same" receipt after a session is established is not possible. Class: false invariant / hidden coupling to key-store lifecycle.

- **Load-bearing assumption left as an open question (unverified premise).** Open q2. The whole "same copy" row hinges on `<enc>` ciphertext being byte-identical across a server resend. If the server re-wraps (offline flag aside, any re-serialization), `R.copy` never matches, every resend takes "otherwise," attempts advance, and messages are abandoned early with key churn — the precise failure the design set out to kill. A design may not rest its main diagonal on a "has not been checked live." Class: unverified assumption / wrong invariant.

- **`MessageAbandoned` is not exactly-once (broken event invariant).** §new-attempt step 1. R is deleted only "once the ack is sent," and the send is treated as failed unless `_send` returns success — but a failed `_send` may still have landed. A landed ack that reports failure leaves R on disk and never emits `MessageAbandoned`. The event can be zero times, not once; and R leaks (see growth flaw). Class: sentinel/emit coupled to a send outcome the design elsewhere declares unknowable.

**What holds:**

- Writing the try before anything is sent deletes the send-outcome coupling that caused rounds 1–3. This is the right move and should survive.
- Key and R in one `_keep` is the correct atomic pairing, provided `_keep` is a single-writer blob write.
- Building the receipt from R (rather than re-deriving from live state) makes receipt resend idempotent in intent.
- The `0 < c < R.attempt ⇒ ack only` row correctly absorbs whatsmeow's double re-encryption (two fresh ciphertexts with the same `count`); the count comparison is doing real work.
- Keeping a directly-given key after decrypt (never break a session the sender may have started) is the right conservation law for keys.

**If RECAST, what to fold back:**

- Add a concurrency invariant to §"The record": *R is created by a get-or-create that is atomic against concurrent delivery of the same message* — serialize per `(chat, sender, id)`, or make the credentials store expose compare-and-set on R, or make the minted key a pure function of `(message, attempt)`. State that "at most one record per message" is enforced by the write, not assumed.
- Resolve open q1 in the design, not the backlog: keep a bounded set of copy-hashes (or the receipt-sent time) on R so that *every* answer to one sent receipt — count-bearing or not — maps to the same attempt. The invariant to state: *a copy is recognized as an answer to a receipt we sent, independent of `count`.*
- Bound growth in the design: give R and its direct key a producer-side expiry (or a cap on R count / `_givenDirectly` count) so unauthenticated undecryptable traffic cannot grow persistent state without limit. Task 107 can retire keys; the record must not wait for it.
- Move the key material's lifetime out of the receipt path: either store the public prekey bytes on R (so the receipt is truly rebuildable from R alone), or state explicitly that a directly-given key is exempt from `without` until task 107 retires it, and make `without` honor that.
- Promote open q2 to a precondition: verify `<enc>` ciphertext byte-stability against the live server (or the Baileys oracle) before this design is buildable; if it does not hold, the "same copy" row needs a different identity (e.g., stanza id + timestamp) and the design changes shape.
- Decide the `MessageAbandoned` contract: either accept and document "emitted at most once, possibly never," or key deletion/emission off the record's own state rather than a send return value, so a landed-but-reported-failed ack cannot strand R.

## CarnotCodeCarver's Design Strike

**Verdict:** RECAST

**Summary:** Persisting retry intent is sound; the proposed state machine is not. It cannot identify count-less responses, forgets terminal outcomes, and has not specified enough durable data to replay a receipt. No real engine matches the Carnot cycle; a reviewer's job is to say how far short we are. Here, ambiguous network outcomes still create irreversible local decisions.

**Producer first:** The harms are premature abandonment of recoverable messages, repeated abandonment events, and retry receipts that cannot be reproduced after key consumption or rotation. Dropped sends, duplicate responses, and crashes are triggers. Our producers are the distinct-ciphertext-to-next-attempt transition, deletion of terminal state, and reconstruction of receipts through mutable credential state. Receipt reconstruction can be removed by persisting its immutable payload. Attempt promotion needs a different contract for count-less senders. Terminal deletion needs replacement with retained completion state. Receipt retransmission itself cannot be made exactly once by this receiver: after an ambiguous send, it cannot know whether the sender acted, and these senders provide no deduplication.

**Fatal flaws:**
- make replay dependent on missing or changed key material impossible: persist the immutable receipt payload in the same commit that initially saves its private key; then replay-time key-existence and credential-version checks become unnecessary. R currently stores only a key ID, while without(id) deletes consumed keys. Specify every receipt field, including timestamps and other credential material, rather than asserting that reconstruction produces identical bytes.
- Different ciphertext does not establish a new retry round. With count-less senders, two responses to one receipt are indistinguishable from responses to successive receipts. The proposed transition turns duplicate work into budget consumption and premature abandonment. Neither a previous hash nor a timestamp supplies the missing causal identifier. Even with counts, c == R.attempt can be another answer to the same duplicated receipt.
- Deleting R after a successful local ack send destroys the claimed terminal behavior. The ack can still be lost, so a replay sees no R. A counted copy can emit MessageAbandoned again; a count-less copy can restart at attempt 1. Clearing R after successful decryption similarly lets a delayed failing copy reopen recovery unless another durable completion mechanism suppresses it.
- Atomic persistence does not establish exclusive ownership. Two handlers can read the same R, mint competing keys, overwrite each other's record, and send different receipts for one attempt. The design must identify the existing serialization guarantee or require one owner for each message and coordinated credential updates.
- The abandonment event has an unresolved crash boundary. A crash after deleting R but before emitting loses the event; a restart or replay can duplicate it under other orderings. A durable terminal result with an event outbox, or an explicitly weaker event-delivery contract, is required.
- Retention is part of correctness, not a later housekeeping question. Replacing R loses the association with earlier keys, successful delivery removes askedAt, and unanswered records accumulate indefinitely. Expiring records also reopens old retries. Record retention, consumed-key replay, private-key retirement, and terminal-state retention need one coherent policy before implementation.

**What holds:**
- Saving retry intent and its newly allocated key before sending removes dependence on send success within that transition.
- Retaining a private key after an ambiguous receipt send is necessary because the sender may already have used it.
- Ciphertext fingerprints can recognize exact copy replays if the transport preserves those bytes; they cannot establish which receipt caused a newly encrypted response.
- The proposed failure-injection tests cover useful boundaries, but the duplicate-response test is not supported by the count-less transition table.

**If RECAST, what to fold back:**
- Keep the durable intent, but persist the complete replayable receipt and give each message a serialized state-machine owner.
- Separate exact-copy replay identity, retry budget, and terminal outcome. Retain terminal outcomes long enough to cover the supported replay horizon.
- For count-less peers, explicitly abandon causal attribution. Define a bounded recovery policy whose budget measures locally issued recovery actions, with documented behavior under ambiguous sends. If accurate round attribution is required, obtain a protocol identifier; additional hashes cannot manufacture it.
- Test duplicate count-less responses through exhaustion, lost terminal acks, crashes around terminal events, concurrent handlers, and replay after key consumption or rotation.
- Verify ciphertext stability against real server replays before making it a correctness premise.
- Dijkstra: "Simplicity is prerequisite for reliability." Delete the claim that each new ciphertext identifies progress; that inference is the wasted machinery.


## Tesla, the Arc-Prophet's Design Strike

Tesla: "If you want the secrets of the universe, think in energy, frequency and vibration."

**Verdict:** RECAST

**Summary:** Writing the try before the send is the true note, and the single `copy` slot is tuned to the wrong one — the original ciphertext, the answer, and the original again — so the record rings back and forth between two hashes until it has minted a key per swing and acked the message out of the world.

**Producer first:** The new record is a check. It grants one attempt or denies it: same hash repeats the receipt, `0 < c < R.attempt` acks and stays silent, any other hash mints, and `n >= retryReceiptLimit` acks so the server can drop the copy. The harm is a lost message, or a one-time pre-key handed to the sender and then orphaned, so the session that key was meant to start never stands. The trigger is external and stays: a dropped ack, a `_send` that returns before the stanza has a fate, a sender that emits one new ciphertext per retry receipt it is handed. The producer is ours. `giveDirectly` and the new attempt run because the one stored hash differs from the hash that just arrived. Our own rule feeds it: a receipt handoff that returns failure must not be acked, so the server is obliged to bring the original ciphertext back, and that original carries count 0. A second producer is handing the same receipt to `_send` again after a reported-success handoff whose only failure was the ack; a sender that does not deduplicate (the Baileys case this disk record exists for, and whatsmeow when the receipt arrives twice) then emits a second ciphertext, and we mint for it. A third producer is deleting the live record once `_send(ack)` returns true, so a later copy finds nothing and opens attempt 1 after `MessageAbandoned`. A fourth is storing the only clock, `askedAt`, on that same record, which the decrypt path and the abandon path both destroy while the key is required to live. The minting producer can be removed: an issued retry is immutable and is found by the ciphertext hash it was issued for, every issued hash remains until the message is finished, and `giveDirectly` runs once, at issuance. The table rows then have nothing left to decide. The extra-ciphertext producer narrows with the same shape: a second handoff of a receipt already handed off with a success return is our act, so it stops; further hashes stick to the issuance already written and do not mint. Their handler remaining non-idempotent is external residue and is why the aliases live on the issuance. Resurrection is removed by a tombstone in that same `_keep`, so a copy always finds a live issuance or a tombstone. The clock is removed by writing `givenAt` on the directly-given key in that same `_keep`. One producer cannot be removed: an ack whose matching retry receipt died after `_send` returned success. They are two stanzas, and the server drops the only stored copy on the ack. No arrangement of our records makes that loss impossible. The rule already in the design — hand the receipt off before the ack, and withhold the ack when that handoff returns failure — stays, and I am not stacking another guard on it.

**Fatal flaws:**
- Make a second key and a burned attempt impossible: keep every issued retry for the message, each addressed by the ciphertext it answers, and run `giveDirectly` only when issuing. The case table in "What happens to a copy C that won't decrypt", the single `copy` field under "The record", and step 2 of "A new attempt n" then become unnecessary. As specified, one slot is overwritten with the answer's hash. The original stanza has count 0 ("0 when it has none"). The leftover row requires `0 < c < R.attempt`, so it is deaf to that stanza. The don't-ack rule in step 3 is what forces the server to resend it. Order is ordinary sequential handling, not a race: answer `C1` is stored as the new `R`, then the resent original `C0` misses the hash, misses the count row, and falls through to `max(R.attempt + 1, c + 1)`. That mints. Point the slot back at `C0` and a resent `C1` does the same in reverse. The record oscillates between the two hashes, one new key per half-cycle, until the computed attempt crosses `retryReceiptLimit` and an ack drops the message. This is the counted sender too. Open question 1 frames it as a Baileys quirk of two count-less answers, and the remedies it offers (one previous hash, or the time the receipt was sent) are still one slot and a clock. The tests listed at the end all strike a single generation of ciphertext, so they stay green while this cycle is free to run.
- Make resurrection after abandon impossible: the limit arm in "A new attempt n" deletes `R` once the abandon ack's handoff returns true and emits `MessageAbandoned` from memory. A copy that comes back anyway — the handoff returned true and the server still has the stanza — finds no record and takes the `no R` row, a fresh attempt 1, after the user-facing event already said the message was gone. A crash between the ack and the delete leaves the opposite ghost: a live `R` forever and no abandon event. Write a tombstone in the same `_keep` that ends the live issuances; while it stands, every copy of that message is ack-only, one abandon, no new key.
- Make an untimed key impossible: "When the message decrypts" deletes `R`, and the limit arm deletes `R`, and both leave the directly-given key in `_givenDirectly` with ids that are never reused. `askedAt` dies with `R`. The paragraph says task 107 needs a given-at on the key, and open question 4 then asks whether `R` should expire. The pile that grows is the keys, and the success path destroys the only timestamp this design would have written. Keys minted here, before a later task adds a field, have no birth time to migrate. `givenAt` belongs on the key, in the `_keep` that already stores `giveDirectly`'s result.
- The identity of "the same copy" is unspecified, and open question 2 parks the live check beside the naming question. "SHA-256 over the `<enc>` ciphertexts" names no canonical order, no decoded-versus-wire spelling, no rule when several `<enc>` children are present. A server resend that reorders those children hashes as a new copy and re-enters the minting path above. The hash is the address of the immutable issuance; an unchecked address is the design still depending on the network's spelling.

**What holds:**
- The try is written before any send, in the same `_keep` as the key it names, so a crash between the write and the send rebuilds the same receipt and the same key id. That kills the three rounds described at the top, including the round that deleted a key whose receipt may already have reached the sender.
- Receipt bytes as a pure function of stored facts: a repeated send of one issuance does not invent a new count or a new key id. `_retries` advancing only after both sends returned is the right thing to delete.
- While the slot still points at a ciphertext, a byte-identical server resend takes the same-attempt row. The ack-lost case inside one generation is real and is covered.
- A keyless attempt 1 is still persisted, so a count-less sender can reach the attempt that carries keys across a restart. Memory cannot do that, and the "Why it is written to disk" section is right about it.
- Directly-given keys stay out of the upload set. Open question 3's instinct holds: one fact, the issuance, points at the key. Splitting attempt onto the key and a side record for the keyless try would fork the fact.
- Abandon is withheld when the ack handoff returns false, so a single failed ack does not emit `MessageAbandoned`.

**If RECAST, what to fold back:**
- In "The record", replace `copy` with the issuances still open for that message: each is `{attempt, hash, key id?, handedOff}`, immutable, written before its send. Lookup is by hash. A hash already issued never calls `giveDirectly`. Delete the four-row table. Peer `count` is the number written on the receipt we send, and a seed only in the `no R` case on first sight. It does not allocate attempts.
- In "A new attempt n", a new issuance happens for the first ciphertext hash this message has never had an issuance for. Further new hashes, with no new issuance of ours in between, attach to the current issuance as aliases and are ack-only. Hand the receipt bytes to `_send` again only when that issuance has never had a handoff that returned success; when the handoff returned success and the ack failed, hand the ack alone.
- On the limit arm, the same `_keep` that drops the live issuances writes a tombstone for `(chat, sender, id)`. A copy under a tombstone is ack-only. `MessageAbandoned` is emitted from the tombstone's appearance, once. Decrypt deletes live issuances and writes no path back to attempt 1.
- On `giveDirectly`'s stored key, add `givenAt`, written in that same `_keep`. Expiry of unanswered issuances and of tombstones reads the key's clock and the issuance's clock. Strike open question 4's "wait for task 107" as an option for this timestamp.
- Replace open question 2 with the canonical bytes: the decoded ciphertext of each `<enc>`, ordered by recipient and enc type. The live check of a server resend becomes a precondition of trusting the address, stated in "The record", not an open question next to the name.
- Add the three tests the current list cannot hear: `C1` stored, then the original `C0` resent, and the attempt and the key id stay put; two distinct count-less answers after one successful handoff, one `giveDirectly`; abandon ack accepted, the same copy delivered again, one `MessageAbandoned` and no new attempt. Keep the name. `RetryReceiptRecord` is fine once the record is the issuance and not a single oscillating slot.


---

# Round 2

**Struck:** dt-1796302383 · landed so far: Maxwell

## MaxwellMergeSlam's Design Strike (round 2)

**Verdict:** RECAST

**Summary:** The ruling put the record in memory on `LinkedSession`, and a `LinkedSession` lives for exactly one connection. But the server sends an unacked copy again on the *next* connection. So the rows built for "the same copy again" (`handedOff`, the swinging fix) guard a case the record never lives long enough to see.

**Producer first:** The bad outcomes are still (a) a second key for one try, (b) a message acked away before its sender ever got a receipt, and (c) a message abandoned twice. The trigger is a dead or dying socket. Two producers are ours. The first is the design treating `_send`'s `true` as "the receipt left". `Connection.send` (connection.dart:188-191) encodes, encrypts and calls `_socket.send(...)` without awaiting delivery, so `true` means "queued in this process". A socket that dies a moment later still returned `true`. `handedOff` then makes the copy's next arrival ack-only, and if that arrival is in the same connection, the message is acked away though its receipt never left the machine: outcome (b), produced by our own flag. The second producer is the map's lifetime: it is per connection, so it cannot be the producer-side fix for anything that crosses connections. Both can be removed by redrawing which failures this record handles, not by adding a check.

**Fatal flaws:**
- **Wrong frame: the record is per connection, and redelivery crosses connections** (unstated assumption, the "on disk"/"named tradeoffs" sections). `_retryReceipts` is a field of `LinkedSession`, and one `LinkedSession` is one connection: nothing in this repo logs in again (tool/log_in.dart:180 and the others exit on `SessionEnded`). The server keeps an unacked stanza and sends it at the next login. As far as anyone has seen, it does not resend it within the connection where the ack failed. So the same-copy row, `handedOff`, and the test "C0 issued, its ack fails, C1, then C0 arrives again" describe a sequence that, under Nick's memory ruling, cannot happen inside one record's lifetime. The "restart" tradeoff is not an edge case: it is what *every* failed ack leads to. Make the design say that, and delete the rows that need the record to cross connections, or say what makes the server resend within one connection.
- **`handedOff` trusts a `true` that only means "queued"** (missing failure mode, step 3). See producer first. If a same-connection resend does exist, `handedOff` turns a socket that died after queueing into an ack-only answer, and the message is lost. Whichever way the first flaw is resolved, `handedOff` should go.
- **Closing the connection on a failed send turns a deterministic failure into a loop** (under-counted blast radius, step 3). `send` throws mainly when encoding or encryption throws, and that is deterministic for the same node. Closing the connection means every login meets the same copy, builds the same receipt, fails the same way, and closes again. Every other message waits behind it in the same offline queue. A socket that is truly dead already ends the read loop by itself. Close only on errors that say the transport is gone, and treat an encoding failure like `refused`: a negative ack, so the server stops sending it.
- **`StateError` escapes `_send`** (missing failure mode; context, not the design). `_send` catches `Exception`. A send on a closed socket sink may throw `StateError`, which is an `Error`, so it would escape `_send` and end the read loop as `SessionFailed`. The design's step 3 assumes a failed send comes back as `false`. The "close the connection" fold depends on knowing which way it comes back.

**What holds:**
- Within one connection, the issuance list still does real work. The late-answer row stops whatsmeow's duplicate copies from minting keys, the `Finished` tombstones stop a late failing copy of a delivered or abandoned message from starting a new round, and the receipt is rebuilt from the issuance, not from the key pool.
- `givenAt` on the key: small, on disk, exactly what task 107 needs.
- The bound with eviction, and its honest cost.
- Stating the one-at-a-time guarantee the record relies on.

**If RECAST, what to fold back:**
- Say in the record's section that it lives for one connection, and that a copy sent again because its ack failed arrives at the next login with an empty map. Delete `handedOff`, the "same copy again" row and its test, or keep the row only for an `h` that already has an issuance, and then always resend that issuance's receipt (one duplicate at most, absorbed by the late-answer row for count-stamped senders).
- Step 3: on a failed send, close the connection only when the error says the transport is gone. An encoding error gets a negative ack.
- Make `_send` catch the `StateError` a closed sink throws, or say why it can't happen, before step 3 relies on `false`.
- Check live, at the task 76 sitting, whether the server ever sends an unacked stanza again within the same connection.


## NoetherNullPointer's Design Strike

**Verdict:** RECAST

**Summary:** The design conserves "one issuance per copy" by an in-memory, hash-keyed record — but it stops conserving "one delivery per message" the instant that record is evicted or forgotten, because the guard is bounded by a *count* while the hazard it guards against is bounded by *time*.

**Producer first:** The bad outcome is a message the user has already seen being decrypted and delivered a **second** time, and (for a mid-retry message) a second one-time key minted and a retry budget spent for a try that already existed. The trigger is external and unpreventable — a lost ack makes the server re-deliver a copy. The **producer is ours**: the eviction policy ("oldest `Finished` first, then oldest `Asking`, at 512 entries") plus the in-memory-only record drops the guard while copies can still be in flight. Make it impossible: evict by *age measured from the login boundary the tombstone must survive* ("copies come within one login"), not by entry count; or persist a compact delivered/answered marker keyed by message id; then the "re-delivery looks new" path cannot be produced and no extra check is required. This producer is removable.

**Fatal flaws:**

- **Eviction is by count, the tombstone's safety condition is temporal — the guard is the wrong shape (BROKEN INVARIANT / under-counted blast radius).** The doc says a tombstone "only has to outlive the copies still queued on the server, and those come within one login," yet eviction fires "when it holds more than 512 entries." A burst of >512 undecryptable messages inside a single login evicts a tombstone whose copy is still queued: the re-delivered copy finds no record, becomes a new attempt, mints a key, is re-encrypted, re-decrypted, and **re-delivered**. The same cap evicts live `Asking` entries of *unrelated* messages, so one sender's flood spends other messages' retry budget and mints keys for them — a cross-message blast radius the doc prices as "the same as a restart." Restarts are rare and self-inflicted; a 512-message flood is attacker-triggered. **Fold back:** evict by age past the login boundary (or persist a delivered marker); never let one message's flood evict another's live state.

- **The primary identity is an unverified precondition, and it is load-bearing exactly at `c == 0` (WRONG OPTION-FRAME / unstated assumption).** The `c == 0` copy is simultaneously the most common re-delivery (the original that failed to decrypt) *and* the count-less re-encryption; `CopyHash` is the only thing that tells them apart, because the late-answer rule (`0 < c < latest.attempt`) deliberately excludes `c == 0`. The doc then concedes the hash may not survive a server re-send ("Unchecked… if the ciphertext changed, the same copy would look new and become a new attempt") — which is the round-1 swinging bug, reintroduced on the common path — and the stated fallback (`t`) is equally unverified. Correctness resting on an experiment not yet run is a plan, not a design. **Fold back:** make hash stability a blocking gate before build, or add a stable server-assigned identity (stanza `t`, or the server's message id) as primary now, with the content hash only as a count-less tiebreak.

- **Forgetting a *delivered* record is priced as "one orphaned key"; the harm is duplicate user-visible delivery (under-counted blast radius).** The doc accounts only the key cost ("at most one orphaned key per message per restart"). A forgotten `Finished(delivered)` entry turns a re-delivered copy into a full new round ending in a second delivery of a message the user already saw. Either state and rely on a delivery-layer dedupe by `(chat, sender, id)`, or keep a persisted delivered marker. Silent reliance on a layer the design never mentions is the invariant to name.

- **Serialized copy handling is a code-comment invariant, not an enforced one (coupling that should be removed rather than guarded).** The record is a read-modify-write map that is correct only because `_receive` runs "awaited on the session strand." A refactor to process `_readNodes` concurrently — the obvious optimization — corrupts it with nothing in the types or API to stop it. **Fold back:** make serialization structural (single-consumer queue / an actor owning the map).

- **`_connection.close()` on any retry send failure tears down the whole session (under-counted blast radius).** One message's receipt or ack failing ends the read loop and emits `SessionEnded` for *every* chat, forcing a full re-login for a per-message problem. If a failed `_send` does not actually imply a dead socket, a dropped stanza becomes a session-wide outage. **Fold back:** scope recovery to the message; close only on a genuine write/transport error.

**What holds:**
- The core inversion is right: the try is chosen on the copy's first arrival and the send is rebuilt from the record, so a recognized copy is answered with nothing new. Receipt-before-ack ordering and the `handedOff` gate are correct.
- `Finished`-first in the decision table, ack-only afterwards, and the limit transition (`abandoned` emitted once, at the ack-succeeds transition) are consistent and idempotent.
- Holding the key in the issuance (id + public half) so the receipt rebuilds byte-identically after `without(id)` spends the private half is a genuinely good invariant, and the same-bytes test is the right test.
- `givenAt` written in the same `_keep` as the key, with a legacy default at load, is fine.

**If RECAST, what to fold back:**
- Replace count-based eviction with age-based eviction relative to the login the tombstone must outlive, or persist a minimal delivered/answered marker by message id; state the delivery-layer dedupe assumption if you lean on it.
- Make the copy identity a stable, server-assigned value (or promote CopyHash stability to a blocking precondition) before trusting it at `c == 0`; keep the content hash only as a count-less tiebreak.
- Enforce single-threaded record access structurally rather than by doc comment.
- Scope `_connection.close()` to transport failures, not any per-message send failure.
- Add tests: a 512-entry flood evicting a live tombstone *and* a live `Asking` entry; a re-delivered original with mutated ciphertext bytes; a forgotten delivered record producing a second delivery.

## CarnotCodeCarver's Design Strike

**Verdict:** RECAST

**Summary:** The issuance record fixes the original send-dependent attempt counter, but the memory bound is false, terminal send failure escapes recovery, and eviction invalidates the advertised replay guarantee. No real engine matches the Carnot cycle; a reviewer's job is to say how far short we are. Here, forgetting state creates protocol entropy that the stated cost model does not account for. Dijkstra: "Simplicity is prerequisite for reliability."

**Producer first:** The harm is premature abandonment of a recoverable message, repeated key issuance, or a message stranded until another connection failure. The triggers are duplicate ciphertext, ambiguous sends, and reconnects. Our producers are the transition that turns a previously unseen ciphertext into another attempt, deletion of the record that makes replay stable, and the terminal branch that leaves a failed ack on the current connection. Retry issuance cannot simply be deleted while preserving recovery: the sender must re-encrypt, its protocol provides no deduplication guarantee, and local send success cannot establish remote receipt. Some correlation state is therefore justified. However, retaining every late answer's hash is removable machinery; it produces unbounded memory without changing the count-based decision.

**Fatal flaws:**
- make unbounded retry-record memory impossible: stop adding hashes for count-stamped answers already classified as late; then per-copy membership checks for those answers become unnecessary. As written, 512 entries is no memory bound: arbitrarily many distinct ciphertexts with the same old positive count accumulate in one issuance's copies set without advancing the attempt or adding an entry. Keeping only the hashes that originate issuances gives a bound tied to the attempt limit.
- The abandonment branch omits connection closure after a failed ack. Step 1 leaves state unchanged and assumes the copy returns; step 3 explicitly closes the connection to make that happen. The terminal branch retains the same stranded-copy failure that motivated closing the connection elsewhere. Route its failed send through the same connection-failure transition.
- Eviction is a protocol reset, not merely a memory policy. After 512 newer entries, replaying an evicted count-less copy can mint another key and restart its budget; repeating that sequence defeats any per-message attempt bound within one login. Evicting Finished entries likewise permits an already delivered or abandoned message to start again. The design acknowledges restart equivalence but still claims that answered copies never receive anything new. Those promises cannot coexist with arbitrary eviction and in-memory-only identity.
- The identity precondition remains unresolved, and the proposed fallback is not established. Nothing in the bundle shows that stanza t distinguishes independent re-encryptions while remaining stable on server replay. A timestamp collision could suppress a needed retry; a changed timestamp could consume another attempt. The live check must establish both properties, including behavior across supported senders, before either identity is accepted.

**What holds:**
- Recording an immutable issuance before sending removes network success from attempt assignment.
- Keeping the public key material in the issuance allows reconstruction after its private key has been consumed.
- Count-stamped late answers can be classified without advancing the retry budget.
- Closing the connection after an ambiguous send provides a concrete recovery path, provided reconnect preserves the record when replay stability is promised.
- The supplied sequential receive path supports serialized state transitions; its preservation should remain an explicit implementation invariant.
- Persisting key allocation and givenAt together supports later retirement without pretending that local send failure revokes a key already exposed to a sender.

**If RECAST, what to fold back:**
- Remove historical late-answer hash accumulation and state an actual bound on retained hashes and issuance material.
- Use one send-failure transition for receipt sends, ordinary acks, terminal acks, and delivery-receipt handling where applicable. Add the terminal failed-ack recovery case to the tests.
- Choose an explicit overload contract consistent with in-memory-only records. For example, retain admitted records and decline new retry work at capacity, with defined recovery behavior. If eviction remains, narrow the replay and attempt guarantees and account for repeated resets and persistent key growth.
- Distinguish reconnect on the same LinkedSession from recreation of LinkedSession. The same-receipt-after-next-login test requires retained state; a recreated session explicitly cannot promise it.
- Enumerate every input needed to reproduce receipt bytes and retain immutable values for any input that can change. Holding the one-time key alone does not establish byte-for-byte replay.
- Complete the identity experiment before implementation acceptance. If neither ciphertext nor t has the required properties, revisit the correlation contract rather than substituting another unverified sentinel.


## Tesla, the Arc-Prophet's Design Strike

**Verdict:** RECAST

**Summary:** The issuance is tuned and struck before the send, then the failure path rings session-death at that same pitch, so the record shatters on the beat the replay needs.

Tesla: "If you want the secrets of the universe, think in energy, frequency and vibration."

**Producer first:** A replayed stanza is the trigger. The harm is a second retry receipt and a second one-time pre-key for one copy: the sender answers twice, the budget climbs, the message is abandoned or stuck. The producer is the new-attempt branch (`giveDirectly`, `_keep`, a fresh issuance) firing for bytes we already answered. Replay and a true re-encryption both arrive from outside, and only the ciphertext separates them, so that branch cannot be deleted. The hash membership stays.

The harm `handedOff` guards is those two answers. The producer is a second `_send` of the receipt after the first write may already have left the socket. `_send` returning false is a liar, and whatsmeow answers every receipt it hears, so a later attempt on a new connection cannot be made incapable of doubling. Within one connection the second call can be deleted: one issuance is sent at most once there. `handedOff` stays as that latch. The count-join row has to keep absorbing the doubled ciphertext.

The harm the `Finished` tombstone guards is a fresh round for a message already delivered or already abandoned. The producer is `none → new attempt`. The first copy of a new id still needs that path, and a late failing stanza is still untrusted input, so the tombstone stays.

The harm the limit guards is unbounded receipts and pre-keys from a peer who keeps minting ciphertexts. That peer is outside us. The limit stays.

The 512 cap guards unbounded memory. The producer of the memory is insert-without-bound. The producer of the worse harm — an in-flight message forgetting its try, a delivered id growing a new round — is the eviction itself. Eviction can be deleted. A full map refuses the new id and leaves every `Asking` and `Finished` entry in place. The new id then takes the already-specified untracked path. No second guard.

The close-on-failed-send is a fallback. The harm it was added to catch is one copy stuck on a half-dead socket. The producer of that stuckness is the handler returning with no ack and no dropped socket, so nothing ever forces the server to hand the stanza over again. Dropping the socket can stay. Destroying the `LinkedSession` that holds `_retryReceipts` is a second producer, and it is ours: it turns "the write failed" into "delete the write-ahead issuance." That one can be removed, and it is the first flaw.

**Fatal flaws:**
- Make "a failed ack rebirths the try" impossible: `_retryReceipts` lives in a process-lifetime object that `SessionEnded` does not drop, and the socket may still close. The issuance is appended before the send, in "What happens to a copy," and the recovery in that same step is `_connection.close()`, which ends the read loop and emits `SessionEnded`. The map is specified, in "The record, in memory," as a field on `LinkedSession`. The only disk fact is `givenAt`, and "On disk" says nothing in this design reads it. So the next login, built from disk, finds `S = none` and takes `new attempt c + 1`. For a counted sender the wire count still climbs. For a count-less sender (Baileys, and the phone if the sitting shows it stamps nothing) `c` is 0, so the attempt is 1 again. The "one extra round" sentence in "Named tradeoffs" is true only while the record survives to see the new ciphertext as `latest + 1`. On the path this design itself takes on every failed `_send`, that record is gone: attempt 1 forever, `MessageAbandoned` unreachable, and when the first try is also the key-carrying try (`n > 1` is never reached, `withKeys` false) the sender is never offered a key. The message sits on the broken session. When `withKeys` is true, each manufactured death mints another `giveDirectly` key onto `_givenDirectly` with no bound in this design. The test "after the next login, C0 gets the same receipt bytes and the same key id" describes the world where the map survived. The tradeoff describes the world where it did not. Same failure, two futures. I have not seen the runtime, and the bundle never names the owner: I would bet `SessionEnded` builds a new session from disk, because that is the only store the design admits. The thin ice is a `LinkedSession` that quietly reconnects in place. Either reading, the doc currently scores both, and the night will play one of them.
- Make "load forgets an in-flight try" impossible: delete eviction. "The record, in memory" says a tombstone only has to outlive the copies still queued on the server, and that those copies come within one login — then says that past 512 the oldest `Finished` go, then the oldest `Asking`. An offline drain is that queue. Past 512, the oldest tombstone is gone while a duplicate of an early message is still coming, `S` is `none`, and a message we already decrypted is issued a new receipt and a new key. The oldest `Asking` is the one most likely still waiting on a slow sender. The cap and the lifetime are one chord played in two keys. Refusing new ids once full keeps the bound and leaves the live entries sounding.
- The precommitted identity swap in "Named tradeoffs" will stick a message the day the hash precondition fails. Copy identity is "decoded ciphertext, attributes left out," and the doc says that stability is unchecked until the task 76 phone sitting. The fallback already written there — same shape, identity becomes the stanza's `t` — inverts the predicate. A sender's re-encryption is a new ciphertext of the same message and keeps the message time, so `t` files it under the issuance we already answered and the ladder never climbs. Two different messages inside one second share a `t`, and one of them is swallowed. If the hash is unstable under a server resend, stop and re-derive an identity that a resend cannot change and a re-encryption must change. The shape does not stay.
- `givenAt` is birth, and the safety proof treats it as a death certificate. Every double-mint this design accepts (process death, an untracked id, a hash miss up to `retryReceiptLimit`) is declared cheap because "task 107 retires keys by this time." The same doc says keys given for a message stay held, because the sender may have started a session with one, and that a failed send is kept for that reason. A reaper that reads `givenAt` as expiry eats the private half while the peer is still encrypting to the public half. This design never states a grace. The orphan story resolves on a clock that cannot hear the session still ringing.

**What holds:**
- Inside one live process, deciding the attempt before the send, and rebuilding every later send from that issuance, stops the network from naming the try. That is the swing three cage-matches kept finding in the old counter, which moved only after both sends returned true.
- Filing by ciphertext hash, with a count-stamped late answer joined onto the issuance for `c + 1`, holds for an echo-count sender while the record lives. Two answers to one receipt become one ack, no second key.
- `Finished(delivered)` on a message that already has a record, set when the delivery receipt goes out, keeps a late failing copy from opening a round. The receipt rebuilt from the issuance's id and public half still matches after `without(id)`.
- Abandonment only on the transition where the limit-ack actually went out, so a failed abandon-ack does not emit `MessageAbandoned`, holds on a record that is still there for the next copy.
- One-at-a-time handling on the session strand holds for a single read loop. `giveDirectly` staying out of the upload pool holds, and is the reason a minted key must be saved before it is sent.

**If RECAST, what to fold back:**
- In "The record, in memory" and in step 3 of "What happens to a copy": name the owner. The map is process-lifetime. `_connection.close()` drops the socket and ends this read loop. It does not drop `_retryReceipts`. The supervisor hands that same map to the next login in-process. The old handler finishes the `handedOff` write before any new read loop touches the map, so the single-strand proof survives the handoff. Close is scheduled so the handler is not joined by the loop it is still inside. Process death is the only restart.
- In "Named tradeoffs," split the restart bullet in two. Connection close keeps the issuance, so the resent copy replays those bytes and that key id. Process death forgets the map: at most one orphaned key per message, attempt `c + 1`, and a count-less sender starts again at 1. State the consequence the current sentence hides: if close were a restart, a count-less sender would stay at attempt 1 and a no-key first try would never grow a key.
- Rewrite the test "receipt send fails… same key id" so the owner of the map is the subject of the sentence. Add the twin: a new process, the same `C0`, a new key id, attempt `c + 1`. The two worlds stop sharing one claim.
- Delete the `t` fallback from the unchecked tradeoff. Leave the phone check as a gate. If ciphertext identity moves under a pure server resend, the identity is redesigned before this ships.
- Replace the eviction sentence. At 512, new ids are not inserted and take the untracked path. `Asking` and `Finished` entries from this process stay until process death.
- Under "On disk," one constraint for the reaper: `givenAt` is the moment the public half was offered, and a key stays decryptable through a grace that covers a sender who has it and has not written back yet. "Task 107 retires them" is not, by itself, the proof that a second mint is cheap.


## Round 2 synthesis

**Overall verdict:** RECAST (4 of 4; no DISSOLVE). The core still holds in all four. The flaws have narrowed to four themes that every family converged on.

| Family | Verdict | One-line |
|---|---|---|
| Maxwell | RECAST | The record lives for one connection, while redelivery crosses connections; `handedOff` trusts a `true` that only means queued |
| Noether | RECAST | Eviction by count can't keep a promise that depends on time; the hash is load-bearing exactly at `c = 0` |
| Carnot | RECAST | Late-answer hashes grow without bound; a failed abandon ack is stranded; eviction resets the protocol |
| Tesla | RECAST | Name the owner: the map must outlive `LinkedSession`; refuse new ids rather than evict; the `t` fallback is backwards |

### Fatal flaws (deduped)
1. **Who owns the record** (Maxwell, Tesla, Carnot). `_retryReceipts` on `LinkedSession` dies with the connection that every failed send closes. DISPOSITION: fold. `LinkedSession.start` takes the record store as an argument, with a fresh one by default. A caller that logs in again in the same process passes the same store. Process death is the only thing that forgets it, and that is a named tradeoff, with its own test.
2. **Eviction** (Noether, Carnot, Tesla). DISPOSITION: fold. At capacity, new ids are not tracked (they take the untracked path); existing entries stay. Store only the hashes that started an issuance, plus a count-stamped late answer's join, which is counted rather than hashed. That bounds memory by the limit.
3. **Copy identity** (all four). DISPOSITION: fold. Delete the `t` fallback (Tesla: a re-encryption keeps `t`). Hash stability under a server resend is a gate before shipping: the live check at the task 76 sitting.
4. **Closing the connection on failure** (Maxwell, Noether, Carnot). DISPOSITION: fold. One send-failure transition for every send on this path, including the abandon ack. Close only when the error says the transport is gone; an encoding error gets a negative ack. `_send` catches the `StateError` from a closed sink.
5. **`handedOff` trusts "queued"** (Maxwell; Tesla keeps it as a latch). DISPOSITION: needs a decision. Within one connection it is a latch; across a close it must reset, so a resent copy gets its receipt again.
6. **A reaper that reads `givenAt` as expiry** (Tesla). DISPOSITION: a constraint handed to task 107: a grace period covering a sender who holds the key.
7. **Duplicate delivery after forgetting** (Noether). DISPOSITION: named tradeoff. The receiver already promises at-least-once (see the doc comment on `LinkedSession.start`), so this is within contract.


---

# Round 3

**Overall verdict:** RECAST (3 of 3 seated families; no DISSOLVE). This was the third and last round the skill allows, so the design stands as UN-TEMPERED (provisional): the round-3 folds below have not been struck.
**Struck:** dt-1796348240, families seated: Maxwell + Noether + Carnot, in arrival order Maxwell, Carnot, Noether (Wu disabled). Tesla dark: Grok returned HTTP 402, "usage balance exhausted". Bundle: docs/retry-try-design.md (round 3) plus a code-context file (the round-2 excerpts, plus the doc comment on `start`, the read loop end, `_send`, `Connection.send`, and the StateError check). Cited-but-not-sent check: 0 not sent.

## MaxwellMergeSlam's Design Strike

**Verdict:** RECAST

**Summary:** The round-3 record finally has an owner and a lifetime, but the lifetime is keyed to a reconnect this repo never performs, so on the one deployment that matters (a box that stays logged in for weeks) the tombstones never retire and "refuse when full" becomes "refuse forever".

**Producer first:** The checks here are the `Finished` tombstone, the issuance lookup by `startedBy`, `handedOffOn`, the capacity refusal and the send-failure split.
- Tombstone. Harm: a message already delivered, or already abandoned, starts a fresh round and is delivered twice or re-keyed. Trigger: a late copy (a server resend, or a sender's re-encryption still in flight). Producer: ours, the `none -> new attempt` row. It cannot be deleted, because the first copy of a new id needs that row and the late copy is untrusted input. The tombstone stays; its lifetime is the question (flaw 1).
- Issuance lookup and `handedOffOn`. Harm: one try answered twice with different keys. Producer: rebuilding a receipt from current state. The design already removes it structurally, since the issuance holds the built node. Good: that is the producer deleted, not guarded.
- Capacity refusal. Harm: memory without bound from a peer minting ciphertexts. Producer: inserting without bound. Refusing rather than evicting is the right shape, but its own producer of harm (a refused copy left unacked on a live connection) is new and unpriced (flaw 2).
- Send-failure split. Harm: a deterministic failure looping across logins. Producer: closing the connection on every failure. Removed by the split. Holds.

**Fatal flaws:**
- **Tombstones retire only on a reconnect that never comes (wrong option-frame / missing failure mode, "Capacity").** A `Finished` entry is dropped "when a later connection's offline queue ends". The design itself says nothing in this repo logs in again, and the deployment is a long-running Linux box. One connection that stays up for a week never sees a later offline marker, so every message that ever failed to decrypt leaves a tombstone that lives until the process dies. After 512 of them the map is full of the dead, and every new failure takes the untracked path for the rest of the process. The bound holds, and the feature quietly switches itself off. The frame was "a login boundary", borrowed from Noether's round-2 fold; the boundary that matters is "the server has my ack", and TCP gives that inside one connection: the server's answer to any frame sent after the ack (a keep-alive pong, an iq reply) proves the ack arrived, because one WebSocket is one ordered stream. That retires a tombstone against server resends. A sender's late re-encryption is a different trigger with a time shape (whatsmeow answers each receipt once, promptly), so it needs its own stated grace. Make the retirement rule say which trigger each condition covers.
- **A refused copy is left unacked on a live connection, and nobody knows what that does (unstated assumption, "Capacity").** "Neither receipted nor acked; the server keeps it and sends it again at the next login." Two assumptions. First, that there is a next login (see above). Second, that an unacked stanza does not hold up the stanzas behind it. whatsmeow acks everything, so no reference client shows what the server does with a client that leaves some stanzas unacked: it may stall the offline drain, or the server may resend it within the connection after a timeout, which the design says it does not. Either state the refusal as "ack and emit `MessageAbandoned(overloaded)`", which loses the message loudly and is honest about it, or add the unacked-stanza behaviour to task 110's checks. As written, overload turns into an unobserved protocol experiment.
- **"A stanza left unacked on one connection is part of the next login's offline queue" is stated as fact (unstated assumption, "What the senders do").** whatsmeow shows the `offline` marker exists; nothing in the bundle shows that an unacked stanza is counted in that queue rather than delivered after the marker. The tombstone-retirement rule rests on it. Mark it unchecked, and put it in task 110's sitting alongside hash stability.
- **The send-failure split classifies by where the error came from, but `Connection.send` mixes two sources (missing failure mode, "When a send fails").** `Connection.send` does `encodeBinaryNode` (node-specific, deterministic) and then `_transport.encrypt` (Noise state, per connection, not per node). An encrypt failure is a broken connection, not an unsendable node, yet "encoding or encryption threw" files both under nack-and-abandon. Split them in the type: `encodeBinaryNode` failures are `NodeUnsendable`; everything after it is `ConnectionClosed`. Otherwise a Noise fault abandons whichever message happened to be in flight.

**What holds:**
- The owner is named and passed in; the twin tests separate "same records, new connection" from "new process" honestly.
- Holding the built receipt node removes the rebuild producer outright, including the signed-pre-key rotation round 2 never saw.
- `handedOffOn` as a connection number removes the reset step instead of guarding it.
- Strand-only reachability (the record is an argument to the strand's action) makes the one-at-a-time rule structural rather than a doc comment.
- Refusing instead of evicting keeps every promise made to an admitted entry.
- The `t` fallback is gone and hash stability is a gate.

**If RECAST, what to fold back:**
- Replace "dropped when a later connection's offline queue ends" with two conditions, each named for its trigger: server resends are covered once the server has answered a frame sent after the entry's ack on the same connection (or a later connection's offline queue has ended); sender re-encryptions are covered after a stated grace. Drop the entry when both hold. Add a test: one long connection, 600 failures over time, the map never fills.
- Decide the overload behaviour: ack plus `MessageAbandoned(overloaded)`, or a checked "unacked stanzas don't stall the queue" in task 110. Don't leave the copy unacked on an unverified premise.
- Mark the offline-queue membership of an unacked stanza as unchecked and add it to task 110.
- Split `Connection.send`'s failures by stage: encode failure is the node's, everything after it is the connection's.


## CarnotCodeCarver's Design Strike

**Verdict:** RECAST

**Summary:** The issuance record fixes the original accounting error, but transport failure handling, record ownership, and capacity recovery remain unsound. No real engine matches the Carnot cycle; a reviewer's job is to say how far short we are.

**Producer first:** The harm is wasted recovery rounds and keys, followed by premature message abandonment. A dropped connection is the trigger; our original _askForRetry produces the harm by assigning attempts from successful sends. Recording an issuance before sending removes that coupling. Receipt replay still produces duplicate sender responses, but cannot be eliminated locally: the sender lacks deduplication, socket handoff cannot establish receipt, and recovery still needs a resend. Other producers introduced here are continuing after transport encryption fails, admitting multiple sessions to shared mutable records, and permanently denying admission when Asking entries fill the map. These are addressed below.

**Fatal flaws:**
- Make continued use of a cryptographic transport with uncertain state impossible: retire the connection after transport encryption or framing fails; then the node-poison classification and negative-ack fallback become unnecessary for those failures. The proposed transition groups encoding and encryption together and assumes both failures are deterministic properties of a node. That is unproved. Encryption may have advanced transport state before failing; keeping the connection open can affect every subsequent message. Encode before transport mutation, and reserve any local rejection policy for failures established to occur before that mutation.
- The shared record has no exclusive owner. Passing an object into start leaves the caller holding it, and two sessions have separate strands. Concurrent starts can advance the shared connection number and mutate issuances while another session awaits a send. Completion can then record a handoff against the wrong connection, suppressing a necessary receipt. Make ownership structural: transfer an exclusive lease to one active session, or put connection allocation and all record operations behind one owner. Session-local serialization does not establish this invariant.
- The capacity recovery claim is false when 512 entries are Asking. Those entries never expire, and their senders may never answer. Reconnecting drops no such entries, so every subsequent new failure can remain unhandled indefinitely. The producer is admission refusal combined with permanent retention, not server replay. Bounded memory, indefinite replay history, and admission progress cannot all be guaranteed for arbitrarily many unfinished messages. Choose which guarantee yields and define its observable consequence; another reconnect is not a recovery policy.
- The negative-ack failure path can record abandonment without completing the disposition. The text makes S Finished and emits MessageAbandoned, then closes if the negative ack fails. At the next login Finished sends an ordinary ack, losing the intended negative acknowledgement and contradicting the successful-handoff rule used for limit abandonment. Represent the terminal response as a recorded pending disposition, replay that response after uncertain handoff, and commit the terminal event at an explicitly defined successful transition.

**What holds:**
- Recording the attempt and cached receipt before sending removes the original dependence on network success. Keeping the private key before offering its public half is necessary.
- Connection-scoped handoff markers avoid resetting every issuance after disconnect, provided record ownership is exclusive.
- Ciphertext stability is explicitly a shipping gate. Keep that gate: the proposed copy identity has no demonstrated correctness without it.
- The process-death tradeoff is explicit and consistent with the stated allowance for duplicate delivery.
- Dijkstra: "Simplicity is prerequisite for reliability." The cached issuance is useful simplification; failure-specific terminal machinery currently adds entropy.

**If RECAST, what to fold back:**
- Separate local encoding from transport mutation, and make transport retirement unconditional after an uncertain encryption or framing failure.
- Give RetryReceiptRecords one active owner and document its account/device scope.
- Resolve the bounded-memory versus indefinite-retention conflict, then test capacity consisting entirely of unanswered Asking entries across repeated logins.
- Specify one terminal-disposition lifecycle covering ordinary abandonment and negative acknowledgements, including failed handoff and reconnect.
- Add tests for concurrent record reuse, failure after transport state advances, and negative-ack failure. Complete task 110 before treating the identity and offline-queue assumptions as established.


## NoetherNullPointer's Design Strike

**Verdict:** RECAST

**Summary:** The design conserves "one try per copy" by keying on the ciphertext hash — but it quietly stops conserving *capacity*: it creates a persistent `Asking` entry per undecryptable copy and refuses to ever evict one, so the 512-slot map can be filled by `Asking` entries that the offline-marker GC (which drops only `Finished`) can never reclaim, after which the record denies receipt *and* ack to every new copy, from every sender, until the process dies.

**Producer first:** The check under review is `RetryReceiptRecords` — a record that grants/denies permission to mint a one-time pre-key, append an issuance, and advance the attempt. The harm it exists to catch: a server-resent copy (same message, same ciphertext, the offline-queue replay) gets answered as a *fresh* try — a new key is minted and spent, the attempt advances, and the sender is driven toward the limit for a message that only needed a re-ack. The producer is ours: the code that turns "an undecryptable copy arrived" into "mint key + append issuance + advance attempt," with no memory that this exact ciphertext was already answered. For the resend case the design *removes* that producer correctly — `CopyHash` + the stored receipt node make a replayed copy a re-ack, not a new try; no extra guard is needed there. But the design then introduces a **new** producer of a different harm: "create a persistent `Asking` entry per undecryptable copy, and never evict." That producer is ours and is removable (expire/evict `Asking`), so it belongs in Fatal flaws, not in "named tradeoff." The 512 cap is a guard wrapped around a producer that should not persist at all.

**Fatal flaws:**

- **Under-counted blast radius (Capacity section).** `Asking` entries "stay until it finishes or the process ends." Only `Finished` entries are dropped, and only "at a later connection's offline queue end." Therefore a sender that emits ≥512 distinct `(chat, sender, id)` copies that never decrypt fills the map with `Asking` entries. From then on "a new id is not tracked: its copy is neither receipted nor acked" — for *every* sender, not just the culprit. The stated relief ("sends it again at the next login, when tombstones have been dropped") is **false for `Asking` entries**: the offline marker drops nothing, so the map stays full across logins. One sender disables retry handling client-wide for the life of the process. This breaks the invariant the Capacity section assumes — "the map is bounded *and self-healing across logins*."
- **Missing failure mode / unstated assumption (Capacity + "Who owns the record").** The only GC is the `<offline count=N/>` marker. If a connection is long-lived, `Finished` entries are never dropped (no "later connection" ever arrives), so even the self-cleaning class accumulates to 512 and blocks. The design asserts "the server marks the end of its offline queue" but does not state that a marker is guaranteed on *every* connection; if it is not, no entry is ever reclaimed.
- **Wrong-shape guard (What happens to a copy / "The connection is gone").** The transition is defined to "sort the failure into one of two kinds" by exception type (`ConnectionClosed` vs encoding/encryption throw), but the existing send helper `_send` catches `Exception` and returns a bare `bool`, discarding the kind. The design does not say the retry-path sends bypass `_send`. As written, "this node can't be sent" (abandon, keep connection) and "the connection is gone" (close, change nothing) are indistinguishable at the call site. That is a missing failure-mode wire, not a prose nit.
- **Unstated assumption / load-bearing unchecked convention (Copy identity + table).** The whole table rests on "copy with `count` c → attempt `c+1`," and the late-answer threshold is `0 < c < latest.attempt`. Task 110 gates only the *ciphertext-identity* assumption ("the server keeps resend ciphertext byte-identical"); the *count-convention* assumption (whatsmeow's `retryCount` maps to our attempt index this way, and Baileys' count-less copies fall to `c=0`) is equally load-bearing and equally unchecked. If it is off by one, a replayed copy advances the attempt (wasted key) or a genuine new try is filed as a late answer (message stuck). Same class of gate, not gated.
- **Coupling to be removed, not guarded (On disk).** `givenAt` is written to disk and "Nothing in this design reads it." Persisting a field for a future task, with a load-time default for old entries, is speculative coupling: it adds a write and a migration path with zero current consumer. Either name the reader (task 107) and pin its contract now, or leave the field out until task 107 lands.
- **Non-conserved count (late answers).** `lateAnswers` is incremented for copies "whose hashes are not kept." A server resend of a late-answer copy is `h`-new again, so it is re-counted. The counter is therefore not a conserved quantity — it is a drift-prone tally with no reader. Either keep the hashes (making the count exact) or delete the field; do not carry a number that means nothing.

**What holds:**

- Given the server-resend identity gate (task 110), `CopyHash` over sorted `<enc>` ciphertext hashes correctly makes a replayed copy a re-ack rather than a new try — the central symmetry ("one copy ⇒ one try") is genuinely enforced.
- Storing the receipt *node* (not its inputs) makes resends byte-identical across signed-pre-key rotation and `without(id)` key spend; the test "the same bytes" is the right test for this invariant.
- `handedOffOn` as a per-issuance connection number, with no reset-on-close, correctly distinguishes "already queued on this socket" from "comes back at the next login," without a teardown hook.
- Strand confinement of the record holds for the single-session case (`_withSessions` is the only holder; `_readNodes` awaits each node).
- The two-way failure taxonomy (connection gone ⇒ close, change nothing; node unencodable ⇒ negative ack + abandon) is the right *split*; turning the `StateError` from a closed sink into `ConnectionClosed` correctly stops it from ending the read loop as `SessionFailed`.

**If RECAST, what to fold back:**

- Give `Asking` a lifetime, so the map self-heals: drop an `Asking` entry at a later connection's offline marker when it was handed off on an earlier connection and drew no answer in that queue; and/or age-out `Asking` entries by `givenAt`. State explicitly that the map's bound must hold across logins and on a single long-lived connection — not merely "at most 512, no eviction."
- State the offline-marker guarantee as an assumption; if it is not guaranteed on every connection, add an age-based sweep for `Finished` as well.
- Specify that the retry-path sends (receipt, ack, abandon-ack, delivery receipt) go through a transition that observes the exception *type* — i.e., that they do not route through the bool-returning `_send`.
- Add a task-110-class gate for the `count → attempt` convention at the phone, alongside the ciphertext-identity gate.
- Drop `givenAt` from disk (or pin its reader/contract), and drop `lateAnswers` (or store the hashes it counts) so no non-conserved quantity is carried.

## Round 3 synthesis

**Overall verdict:** RECAST (3 of 3 seated; Tesla dark on billing). Round budget spent: UN-TEMPERED (provisional). The core held for the third round running: every seated family again kept "decide the try before sending, and resend the stored receipt node". What remains is how long the record's entries live, plus wiring.

| Family | Verdict | One-line |
|---|---|---|
| Maxwell | RECAST | Tombstones retire only on a reconnect this repo never makes, so on one long connection "refuse when full" becomes "refuse forever" |
| Carnot | RECAST | An encryption failure is the connection's, not the node's; two sessions can share one record; a failed negative ack becomes a plain ack |
| Noether | RECAST | 512 `Asking` entries that never answer fill the map across every login; the send transition needs the failure's type, which `_send`'s bool throws away |
| Tesla | dark | Grok HTTP 402, usage balance exhausted |

### Fatal flaws (deduped, most severe first)
1. **The map never heals** (all three). `Asking` entries never expire (Carnot, Noether), and `Finished` entries expire only at a later connection's offline marker, which a long-lived connection never reaches (Maxwell, Noether). Once full, every new failure from every sender goes unhandled for the rest of the process. DISPOSITION: fold. Give both states a lifetime that runs inside one connection. A `Finished` entry is safe from server resends once the server has answered any frame sent after its ack: one WebSocket is one ordered stream. It is safe from a sender's late re-encryption after a stated grace. An `Asking` entry whose receipt went out and whose copy was acked has nothing pending on the server, so after a grace with no answer it can be dropped. A late answer then costs what a restart costs (a named tradeoff already). Test: one connection, failures well past 512 spread over time, and the map never fills.
2. **A refused copy left unacked** (Maxwell). Untested server behaviour, and it relied on a next login. DISPOSITION: decision for Nick, once flaw 1 makes a full map rare: ack plus `MessageAbandoned(overloaded)` (loud loss), or check at task 110's sitting that unacked stanzas don't stall the queue.
3. **Encryption failure filed as the node's fault** (Maxwell, Carnot). `Connection.send` encodes (node-specific) and then Noise-encrypts (connection state). DISPOSITION: fold. Encode before anything touches the transport. An encode failure is `NodeUnsendable` (negative ack); any failure after that point closes the connection.
4. **The transition needs the failure kind; `_send` returns a bool** (Noether). DISPOSITION: fold. Sends on the retry path return a sealed outcome (`Sent | ConnectionGone | NodeUnsendable`), not a bool.
5. **A failed negative ack turns into a plain ack at the next login** (Carnot). DISPOSITION: fold. `Finished` holds its terminal response node (ack or negative ack) and its own `handedOffOn`, and a copy under it gets that node again, the same way an issuance's receipt is resent. `MessageAbandoned` fires when the terminal node is first handed off.
6. **Two live sessions sharing one record** (Carnot). DISPOSITION: fold. `connected()` returns a lease, and the record refuses a second lease while one is open, so a second concurrent `start` with the same record fails at once.
7. **Offline-queue membership of an unacked stanza is unchecked** (Maxwell, Noether). DISPOSITION: if flaw 1's fold lands, retirement no longer depends on it. Otherwise it goes to task 110.
8. **The `count` → attempt rule is unchecked** (Noether). DISPOSITION: dismissed for whatsmeow, checked against source: it reads `count` from our receipt (retry.go:216) and stamps the same number on its copy (retry.go:366), and its own receiver uses `count + 1` (retry.go:484). For the phone it is already part of task 110.
9. **`lateAnswers` is not a conserved count** (Noether). A resent late answer is counted twice. DISPOSITION: fold. Delete the field: nothing reads it.
10. **`givenAt` written with no reader** (Noether). DISPOSITION: dismissed. Nick ruled it in, and it has to be written from the first key on: a key given before task 107 lands has no birth time otherwise, and task 107 would have to guess.

### What holds (three rounds running)
- Deciding the try before any send, and resending the stored receipt node: byte-identical across key spend and signed-pre-key rotation.
- `handedOffOn` as a connection number, with no reset step.
- The record as an argument, reachable only on the strand.
- Hash stability as a gate (task 110), with no `t` fallback.
- The `StateError` fix: a closed sink comes back as `ConnectionClosed`, not `SessionFailed`.

### Disposition
The round budget is spent. Folds 1, 3, 4, 5, 6 and 9 are mechanical or lifetime fixes inside a shape every family has accepted. Fold 1 is the only new mechanism and has not been struck. Options for Nick: fold and build, with `/cage-match` on the implementation PR as the next strike; or a fourth round, beyond the skill's budget, on fold 1 alone.

## Rulings after round 3 (Nick, 5 Dec 2026)

- **Fold and build.** No fourth round; `/cage-match` on the implementation PR is the next strike. Folds 1, 3, 4, 5, 6 and 9 are in docs/retry-try-design.md.
- **Flaw 2: ack plus `MessageAbandoned(RecordFull)`.** A full map loses the new message loudly; nothing is left unacked on the server.
- **Fold 1 as built:** the server's confirmation is the answer to a keep-alive ping whose frame number is later than the entry's latest frame (one WebSocket is one ordered stream), with no clock involved; graces (10 minutes `Finished`, 1 hour `Asking`) run from confirmation. An entry never confirmed on its own connection counts as confirmed at a later connection's offline marker, the only remaining use of flaw 7's unchecked claim, at a restart's cost if wrong.
- **Found while folding:** `WhatsAppConnection.send` does not serialise sends, and the Noise nonce is taken before an awaited encrypt (noise.dart:40), so a ping and a receipt could reach the socket out of nonce order. The design now requires a send chain; filed as its own fix.
- **Found while building (https://github.com/intersyntactic/whatsapp_linked_device/pull/42):** fold 3's encode-failure branch cannot happen. `encodeBinaryNode` throws no `Exception`, since `Node`'s constructor refuses what the encoding can't carry, so `NodeUnsendable` and its negative ack are gone; a send now fails one way (connection gone) and returns a frame number or null. The nonce reorder is latent, not live: the Dart AES finishes in call order even for a 4 MB frame, so the send chain is defence. A peer-initiated close was confirmed to throw `StateError` too, and `readyState` stays open after our own close.
