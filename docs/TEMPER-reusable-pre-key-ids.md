# TEMPER — a budget for directly given pre-keys (task 123)

**Overall verdict:** RECAST (4 of 4 families), round 1 (round 2 follows below)
**Struck:** dt-1796621918, 7 Dec 2026, on docs/given-key-budget-design.md (round 1) with
lib/src/signal/one_time_pre_keys.dart and lib/src/session/retry_receipt_records.dart.
Families seated: Maxwell (Claude) + Noether (DeepSeek V4.1 Flash, high) + Carnot (GPT-6.1, medium)
+ Tesla (Grok, medium). Wu disabled.

> ⚠ **Cited but not sent:** `linked_session.dart`, which the design cites by file name only, so the
> path check could not see it. The strikes reason about `_answerUndecryptable` and `_keep` from the
> design's description of them.

## Per-family verdicts

| Family | Verdict | One line |
|--------|---------|----------|
| Maxwell (Claude) | RECAST | The budget guards a counter that throws because we made it throw; let ids come back and bound keys held instead. |
| Noether (DeepSeek) | RECAST | Moving given-at to now on reuse breaks the 31-day bound on keys held. |
| Carnot (GPT) | RECAST | Reuse with renewal is an unbounded retention path; the shared device budget is a recovery outage anyone with accounts can cause. |
| Tesla (Grok) | RECAST | Reclaim ids after a quarantine and the budgets have nothing to guard; at a refusal, leave the message on the server instead of spending its tries. |

## Fatal flaws (deduped, most severe first)

1. **Id exhaustion is produced by our never-reuse rule, not by the senders.** Maxwell, Tesla;
   Noether and Carnot name the same producer and judge it irremovable. `PreKeyId.next` throws
   because ids never come back; a rate limit only picks the day it throws, and uploads spend the
   same space (all four: "makes exhaustion impossible" is false). Checked after the strike:
   whatsmeow f9f3b1a reuses ids, taking the next as the highest held id plus one
   (`store/sqlstore/store.go:323`). DISPOSITION: fold. Ids wrap past 0xffffff to 1 and skip any id
   still held, for uploads and given keys alike; exhaustion becomes impossible, and the two
   budgets, the made-log, and the clock-window issues go with them.
2. **The shared device budget turns exhaustion into a recovery outage.** Maxwell, Carnot, Tesla.
   A few accounts spend 2,000 a day and every honest sender's keyed retry goes out bare; on a
   restore day legitimate senders trip it themselves. DISPOSITION: dissolved by 1 (no budget).
3. **At a refusal, the keyless receipt spends the message's tries and abandons it.** Tesla, Carnot.
   DISPOSITION: dissolved by 1 (minting is never refused). Had a refusal survived, Tesla's answer
   (LeaveOnServer, don't advance the try) is the one to take.
4. **Reuse with given-at renewal.** Noether and Carnot: unbounded retention. Tesla: a key that keeps
   failing never retires, so a later try can never mint; and client acceptance of a repeated id is
   unverified. DISPUTED IN PART: under reuse-first a sender device gets a new key only when it holds
   none, so it holds at most one, and retention is bounded by attacker devices, not time. Tesla's
   wedge and the unverified client behaviour stand. DISPOSITION: fold. Drop reuse entirely; bound
   keys held per sender device by retiring that sender's oldest given key when it makes a new one.
   No repeated id ever goes out, so the client question disappears.
5. **The rolling window trusts the wall clock.** Noether, Carnot. DISPOSITION: dissolved by 1.
6. **Allocation, charging and saving must be one state change.** Carnot. DISPOSITION: already so:
   the key is saved (`_keep`) before its receipt is built, on the session strand. Say so in the
   design.
7. **Numbers 12 / 2,000 / 24h had no workload behind them.** Carnot, Tesla. DISPOSITION: dissolved
   by 1; the recast's one number (keys held per sender device) is tied to tries 2 to 4.

## What holds

- The core diagnosis: a limit on keys held cannot bound keys made while ids never return (all four).
- Given keys stay out of the upload set, so only their sender can name them (Tesla: this is what
  makes reclaiming their ids safe).
- Save before the key reaches the wire (Noether, Tesla).
- Leaving trusted `count` as its own question for task 119 (Noether, Tesla, Carnot).
- The three-case crypto argument for reuse is sound as crypto (all four); it is liveness, not
  secrecy, that was unproven.

## Disposition

RECAST. Folded into docs/reusable-pre-key-ids-design.md (round 2), which replaces the budget design;
re-strike before building.

---

## Strikes, as returned (Noether, Carnot, Tesla in arrival order; Maxwell composed alongside)

## NoetherNullPointer's Design Strike

**Verdict:** RECAST

**Summary:** The design breaks the invariant that a directly given key’s lifetime is bounded by its first giving: by moving `givenAt` to now on every reuse, it lets an adversary keep every key it ever made alive forever, so the 31-day disk bound is no longer conserved.

**Producer first:** The check is the budget (per-account 12/day, device 2000/day) plus the reuse rule. The bad outcome it guards against is id exhaustion: the device spends all 16,777,215 `PreKeyId`s and can make no key, given or uploaded, forcing a re-link. The producer of that outcome is `LinkedSession._answerUndecryptable` calling `OneTimePreKeys.giveDirectly` (now `giveTo`) on every retry receipt, which generates a new `PreKeyId` and key. That producer cannot be deleted without breaking legitimate retry receipts for group parts whose sender key never came, so a rate limit is the right shape. However, the design adds a second producer of a different harm: the reuse rule’s `givenAt` update makes disk exhaustion possible. The producer there is the code that moves `givenAt` to now on reuse; it can be removed (keep the original `givenAt`) and then the 31-day retirement bound holds. No check added for that; it is a design change.

**Fatal flaws:**
- **Unbounded held keys (broken disk invariant).** The design says “Its given-at time moves to now, so the 31-day retirement counts from the latest receipt that carried it, not the first.” This means a key can be held indefinitely if the sender keeps triggering retry receipts. The device budget bounds the rate of new keys (2000/day), but not the total held. Over time, the `_givenDirectly` list grows linearly: 2000/day × days. After a year, 730,000 keys; after 23 years, the entire id space. The problem statement says “Retiring given keys after 31 days (PR 45) bounds what is held (disk)”. This design breaks that bound. The fix: do not move `givenAt` on reuse; keep the original given time. Then a key expires 31 days after first given, bounding the list to at most 2000×31 = 62,000. Alternatively, cap the number of held given keys and refuse to make new ones when full.
- **Unverified assumption about client behavior.** The design admits: “Unverified: that WhatsApp’s clients accept a retry receipt carrying a key id they have seen before. A client that refuses it would treat the receipt as one without keys … which degrades to today’s behaviour for that try, not worse.” This is a fatal gap for a design that relies on reuse as the first rule. If clients refuse reused key ids, the reuse rule does nothing, and every retry still makes a new key until the budget refuses. The design must verify this or provide a fallback that does not depend on it.
- **Device budget does not bound total id consumption.** The design claims “This is the limit that makes exhaustion impossible whatever the senders are”. It is a rate limit, not a bound. 2000/day exhausts the id space in ~23 years. More importantly, uploaded keys also consume the same id space, and the design explicitly leaves uploads out of scope. So the device can still exhaust ids through uploads, and the given-key budget does not make exhaustion impossible. The claim should be “delays exhaustion to ~23 years for given keys, excluding uploads.”
- **Clock-based rolling window is fragile.** The budgets are counted over a rolling 24 hours using wall-clock time. A clock jump (forward or backward) can reset or extend the window. The design does not mention clock handling. This is a missing failure mode: an attacker who can influence the device clock (or a user setting the clock) can bypass the budget. A monotonic counter persisted with a secure time source, or a token bucket with explicit refill, would be more robust.

**What holds:**
- The core idea of bounding keys made per sender account and per device is sound. A rate limit is the right shape for a resource that must be spent to provide functionality.
- The reuse-before-making rule is safe for forward secrecy when it does happen: giving the same key to the same sender again does not reveal it to anyone else, and the session secrets differ by base key.
- The per-account budget correctly shares across an account’s devices, so a single account cannot spend everyone’s share.
- The refusal path (receipt without keys, emit `GivenPreKeyRefused`, advance the try) is a reasonable degradation that preserves the retry protocol and eventually ends `Abandoned`.
- Persisting the log and sender info is necessary; the design correctly identifies that a crash must not reset the budget.
- Leaving counts trusted is acceptable because the budget, not the count, is the bound.

**If RECAST, what to fold back:**
- Change the reuse rule to **not move `givenAt`**. Keep the original given time. A key is retired 31 days after it was first given, regardless of how many times it is reused. This restores the disk bound. If a key is needed after it retires, make a new one (if budget allows). The offline queue margin (31 days) is measured from first giving, which is sufficient because the sender already has the key from the first receipt.
- Add a hard cap on the number of held given keys (e.g., 1000 or 2000) as a second line of defense. When the cap is reached, refuse new keys until some retire or are used. This makes disk exhaustion impossible regardless of clock or reuse.
- Verify the client-acceptance assumption for reused key ids. If clients refuse them, the reuse rule must be removed or changed, and the per-account budget must be lowered to compensate.
- Correct the claim: the device budget does not make id exhaustion impossible; it delays it to ~23 years for given keys, and uploads are still unbounded. Either include uploads in the device budget or explicitly scope the guarantee.
- Specify clock handling: use a monotonic time source where possible, and on restart, treat a backward clock jump as suspicious (e.g., keep the log entries and refuse until time catches up). Document this as a known limitation or fix it with a token bucket that only refills based on observed time.

## CarnotCodeCarver's Design Strike

**Verdict:** RECAST

**Summary:** Budgeting allocations is sound; combining it with renewable key reuse introduces an unbounded retention path and an unverified recovery protocol. Fold back to durable allocation budgets first. No real engine matches the Carnot cycle; a reviewer's job is to say how far short we are. Dijkstra: "Simplicity is prerequisite for reliability."

**Producer first:** The harm is permanent loss of this device's ability to establish sessions after its shared pre-key id space is exhausted. Malicious undecryptable messages and sender-selected counts are triggers. Our producer is giveDirectly allocating and permanently advancing _next for each recovery request; nextUpload consumes the same finite space. Removing fresh recovery keys altogether could prevent direct-path consumption, but the bundle does not establish that broken sessions can recover without them, so that deletion is not justified. A separate harm introduced here is indefinitely growing private-key storage: giveTo renews retirement whenever an attacker requests another receipt. That producer can be deleted by omitting the reuse-and-renewal feature.

**Fatal flaws:**
- Make attacker-renewed, unbounded private-key retention impossible: remove reuse and timestamp renewal from this change; then the reuse lookup and renewal machinery become unnecessary. As written, attackers can keep every accumulated key alive by requesting it again within 31 days, without spending either budget. Additional accounts or device JIDs keep accumulating fresh keys. The 2,000-entry allocation log bounds recent allocations, not the population of retained private keys. This defeats the stated disk-retirement bound.
- The device budget does not make exhaustion impossible. It permits continued consumption of a finite, shared, nonrenewable resource. Approximately 23 years assumes a fresh id space and excludes uploads; a partially depleted device may have far less runway. Uploads also remain an explicitly unbounded consumer. State the guarantee as a bound on direct allocations over time, conditional on the clock and durable accounting, and evaluate remaining ids across both producers.
- The global quota converts resource exhaustion into a shared recovery outage. Enough accounts can spend 2,000 keys and deny fresh recovery keys to every honest sender until allowance returns. Twelve per account likewise allows only three worst-case recoveries across all its devices, with no workload evidence supporting that threshold. The refusal path advances retries and can abandon legitimate messages. This is a material availability tradeoff, not merely a slower attacker.
- The reuse safety argument does not establish interoperability or the claimed fallback. A client rejecting a repeated key id need not behave exactly as though keys were absent. Reusing an offered key also creates the acknowledged race where recovery requests compete for one consumable key. The bundle establishes neither actual client behavior nor the user-visible outcome when concurrent legitimate recoveries collide. This optimization is unnecessary to implement allocation budgets.
- Durability is specified as serialization, but the required transaction is missing. Allocation, advancing _next, recording the budget charge, and saving the held key must commit together before publication. Concurrent requests must consume allowance against one authoritative state. A restart round-trip test does not establish these properties. Likewise, a rolling wall-clock window needs an explicit clock-jump assumption: forward jumps can prematurely expire charges and repeated jumps defeat the advertised rate bound.

**What holds:**
- Counting keys made, including keys subsequently consumed, addresses the actual irreversible cost. A cap on currently held keys cannot do that.
- An aggregate device limit is necessary when attackers can create accounts; per-account limits alone cannot bound aggregate direct allocation.
- Account-level accounting and device-level delivery are distinct concerns. Sharing a budget across devices is reasonable; any later reuse must preserve the actual recipient scope.
- Persisting charges without key material is a small, appropriate accounting representation. Known PN/LID double accounting is correctly disclosed.

**If RECAST, what to fold back:**
- Ship allocation accounting separately from key reuse. Preserve the existing key lifecycle while establishing the budget's actual guarantees.
- Define a single durable state transition for allocation and charging, including serialization of competing allocation requests and crash behavior before and after publication.
- Document the finite-resource consumption bound using remaining ids and upload consumption. Remove the assertion that exhaustion becomes impossible.
- Choose limits against explicit recovery workloads and an accepted shared-outage scenario. Validate receipt-without-keys behavior and message disposition with supported clients before treating refusal as an established fallback.
- Add adversarial design tests for global quota starvation, crash boundaries, competing requests, clock movement, and recovery after allowance returns. Treat trusted retry counts as a separate amplification issue; correcting them does not replace allocation accounting.



## Tesla, the Arc-Prophet's Design Strike

**Verdict:** RECAST

**Summary:** The id space is a string of finite length and `PreKeyId.next` never lets it sound again, so a 24-hour budget only chooses the day the glass shatters — and on that day the refusal walks the message into a plain ack while the key it needed is still in the drawer.

**Producer first:** The harm these checks guard is a device that can never open another session and must re-link. The trigger is an undecryptable stanza; the producer is ours: `PreKeyId.next` in `one_time_pre_keys.dart` tombstones every id, and `giveDirectly` (soon `giveTo`) runs it from `LinkedSession._answerUndecryptable` on a sender-chosen message id. That producer can be removed. `givenKeyLife` already declares a directly given key dead after the offline-queue bound this design trusts (30 days on the server, plus a day); `retireGiven` has by then deleted the only key a stale sender could name. Reclaim never-uploaded ids onto a free list once that quarantine ends, and keep them unissuable during it so a late stanza still fails as an unknown key. The space then breathes, a steady mint-rate cannot fill it forever, and the per-account 12, the device 2,000, and the made-log become unnecessary for exhaustion. A second producer sits in step 3 of "The design" and in the test that says the retry try still advances: a temporary shortage spends `retryReceiptLimit` and ends `Abandoned`, whose stanza is a plain ack, so the message is marked handled and dropped. That producer can be removed too — `LeaveOnServer` already sends nothing and lets the server offer the message again. A third producer is the reuse rule itself: on a new attempt it re-sends a held key and moves `givenAt` to now, which is what keeps `retireGiven` from ever firing. `KeptStanza` already resends the identical receipt for the same copy; cross-attempt reuse is not required once ids return.

**Fatal flaws:**
- Exhaustion stays scheduled, because the tombstone is the oscillator. "Ids are never reused, even after a key is spent, so a stale sender can never name a different key" (`one_time_pre_keys.dart`) is the whole funeral. After `givenKeyLife`, retirement has already made that naming impossible; the burned id protects no decryption the design still honors. "This is the limit that makes exhaustion impossible" in "For the device: 2,000" is the false note: 16,777,215 / 2,000 a day is about 23 years, and only "before uploads are counted." A future input — the device actually living under the cap, or a clock that steps forward and prunes the made-log in "What goes to disk" so the allowance is played again — still ends at `StateError('every pre-key id is used')` and a re-link at 3am. Reclaim after quarantine makes that throw unreachable. Tuning 12 and 2,000 does not.
- The two windows are tuned to different pitches, and the faster one eats the message. The key budget refills in 24 hours. The refusal path (step 3, and the test "the retry record's try still advances") spends the message's tries in the time it takes a sender to answer a keyless receipt, then `Abandoned` plain-acks it. Tomorrow's budget cannot resurrect it. Open question 3 already has the surviving option on the table: leave it on the server. The restore day is the resonant frequency — every stale session asks at once, the device cap trips on legitimate correspondents (a few full groups clear 2,000 senders), and the choir is plain-acked into silence on the day given keys were invented to heal. `GivenPreKeyRefused` only reaches the tools log, so the holes look like delivery.
- Reuse-first wedges the sender it meant to save, and it disarms the 31-day stop. Rule order in "The design" re-sends a held key "whatever the budgets say," and "Its given-at time moves to now" pushes `retireGiven` out another 31 days on every new attempt. The key is deleted on successful decrypt or on retirement; a key that is failing does not decrypt, and the refresh means it does not retire, so a later try can never mint. "Why giving the same key twice is safe" leaves client acceptance unverified and calls a refusal "not worse" than today. Today, and whatsmeow as recalled in "What whatsmeow does" (`GenOnePreKey` every try from the second on), mints a fresh id the client has not seen. A client that will not build a session on a repeated id loops on that id until `Abandoned`. The same section's "one message's worst case is 4 keys" is the frequency of a world without this rule; with the rule a held key collapses four tries into one id, so 12-per-account is a meter for a cost the design just cancelled. The flood test still passes while spending one id, and never hears the wedge.
- The upload path is the harmonic the damper does not touch. `nextUpload` advances the same `_next` as `giveDirectly`. "What this does not change" leaves uploaded keys out of scope while "anyone can fetch our uploaded keys" and we mint more when the server says we are low. The sentence that the device limit makes exhaustion impossible, whatever the senders are, goes false the moment the server's replenishment runs. A reclaim that covers only directly given ids leaves that funeral on the calendar; the claim has to be struck until spent upload ids return under the same quarantine, or the upload rate is actually bounded.

**What holds:**
- A cap on keys held is blind to the consume-then-ask cycle in "Why a limit on held keys is not enough": a real pkmsg runs `without`, the slot opens, the id is still gone. That diagnosis is true for as long as ids do not return.
- Directly given keys stay out of the upload set, so the server cannot hand one to a stranger. That separation is what makes reclaim of those ids thinkable at all.
- The store is saved before a key is shown to the wire, and a crash must not zero the spend. That instinct is right; the record that must survive is the quarantine and the free list, which are the same persistence the made-log was invented for.
- Leaving trusted `count` named for the later cage-match, instead of quietly "fixing" it inside the budget, keeps the two questions from contaminating each other.
- The three cryptographic cases are sound as crypto: a new base key makes a new shared secret, and reuse weakens one-time forward secrecy only toward the sender who already holds the public. Liveness, not secrecy, is what breaks.

**If RECAST, what to fold back:**
- In "The design," delete the rolling 12 and the rolling 2,000 and the `(account, madeAt)` log. Replace them with a free list of never-uploaded given-key ids, returned only after a quarantine of `givenKeyLife` from the moment the key was last actually issued, remaining unissuable until then so a late stanza fails as an unknown key. When the free list is empty, mint nothing.
- At that refusal, do not send a keyless receipt and do not advance the try. Call the existing `LeaveOnServer` path so the server offers the message again when an id exists. Strike the test that requires the try to advance on `Refused`.
- Strike cross-attempt reuse as the thing that saves ids, and strike the `givenAt = now` refresh on a new attempt. Keep `KeptStanza` as the only resend of a receipt already built. Do not ship a repeated prekey id until a real client is shown to accept one; until then a new attempt mints.
- Strike "makes exhaustion impossible." Either spent upload ids rejoin the same quarantine, or the document says exhaustion still arrives through `nextUpload`.
- Leave the numbers 12, 2,000, and 24 hours out. They were derived from "three messages times four keys," which is a different machine from the one the reuse rule builds, and they fire on the restore day the keys exist for.


## MaxwellMergeSlam's Design Strike

**Verdict:** RECAST

**Summary:** The design rate-limits senders to protect a counter that throws because we wrote it to throw; make the counter unable to run out and most of the budget machinery has nothing left to guard.

**Producer first:** The harm: the device can make no more keys and must be linked again. The trigger is external (a sender sending undecryptable stanzas with fresh ids and stamped counts). The PRODUCER is ours: `PreKeyId.next` throws at 0xffffff because ids are a never-reused counter ("so a stale sender can never name a different key"). That rule protects nothing a reused id would break: a stale sender naming a recycled id builds on the wrong public key, our decrypt fails (bad MAC), and the retry path runs, the same thing that happens for any broken session. Signal's own clients wrap pre-key ids (`(id + 1) % Medium.MAX_VALUE`, as I recall libsignal-android's PreKeyUtil; unverified here). So: make exhaustion impossible by letting the next id wrap past 0xffffff to 1 and skip any id still held (in `_keys` or `_givenDirectly`; every id the server could still hand out is in `_keys` until used, so "held" is exactly "might still be named correctly"). Then the device-wide 2,000/day budget and the persisted mint log both lose their reason to exist. What is still produced is HELD keys (disk, and the cost of rewriting the whole credentials file on every save), which a limit on keys held per sender with reuse, the first idea the design threw out, does bound.

**Fatal flaws:**
- Wrong option-frame (producer first): make id exhaustion impossible: let `PreKeyId.next` wrap and skip held ids; then the device-wide budget, the 24-hour mint log on disk, and the "Refused(device)" arm become unnecessary. The design's "Why a limit on held keys is not enough" section is right only inside the never-reuse frame: with wrapping ids, the use-then-re-ask loop just churns ids harmlessly, and the held count is what matters.
- Under-counted blast radius of the device-wide budget: 2,000 a day shared by all senders means a handful of attacker accounts (2,000 / 12 = 167, or far fewer if PN and LID forms double each) spend it, and then every legitimate sender's keyed retry goes out without keys for the rest of the day. The design swaps "device dies in 77 days" for "anyone with a few accounts can switch off retry recovery for everyone, daily". Smaller harm, but the design never names it.
- Missing failure mode, the cost the design doesn't price: every given key is saved by rewriting the whole credentials JSON (`_keep`). Today that is fine; with 7M held keys it is ~700MB per save. The budget bounds this to 12 per account per day held for 31 days (~372 keys per attacker account), and a wrap-ids design needs an explicit held bound to do the same. Either way, the bound on HELD keys should be stated as the design's real guarantee, with its number.
- Unstated assumption: "Reuse before making" refreshes given-at, so a sender who keeps failing can keep one key alive indefinitely. Harmless (one key), but the reasoning in "Why giving the same key twice is safe" doesn't mention that re-giving extends retirement, which is the only thing PR 45's 31 days was for.
- Unverified premise, carried as a footnote: whatsmeow's behaviour is recalled, not read. If whatsmeow wraps ids or bounds GenOnePreKey, that's the precedent to copy; check before building.

**What holds:**
- The core finding: a limit on keys HELD at once doesn't bound keys MADE when ids never come back, because a real client can use a key and ask again. Correct in its frame.
- Reuse of a held key to the same sender device is safe by the three-case argument; I see no case it misses, given only S can name K.
- "Receipt without keys" at the limit degrades to the existing Abandoned path rather than inventing a new ending.
- Counting by account (user + server) rather than device is the right grain against an attacker; devices per account are few.

**If RECAST, what to fold back:**
- Lead with: ids wrap at 0xffffff and skip held ids (fix `PreKeyId.next`, the `fromJson` "ids rising and below next" check, and `nextUpload`'s ordering assumption). This removes exhaustion as a failure mode for uploaded keys as well as given ones.
- Replace the two rate budgets with one bound on HELD given keys: at most N per sender device (reuse at the limit, N=1 may be enough given reuse is safe) and a device-wide held ceiling M (at the ceiling: reuse if the sender has one, else receipt without keys). Drop the persisted mint log.
- If a rate limit is kept at all, make it per account only, and name what it is for (CPU and bandwidth, not ids).
- Name the device-wide starvation harm and its owner if any shared budget survives.
- Read whatsmeow's GenOnePreKey and its id allocation before building, and say what it does.

---

# Round 2 — docs/reusable-pre-key-ids-design.md

**Overall verdict:** RECAST (4 of 4 families), round 2 (round 3 follows below)
**Struck:** dt-1796622519, 7 Dec 2026. Bundle: the recast design, this file's round 1, one_time_pre_keys.dart,
retry_receipt_records.dart, signal_decrypter.dart. Seated: Maxwell + Noether + Carnot + Tesla.
`linked_session.dart` again not sent (Carnot, Tesla note it).

| Family | Verdict | One line |
|--------|---------|----------|
| Maxwell (Claude) | RECAST | Wrap holds; "limits make 16.7M held impossible" covers given keys only; 3 per device is the wrong quantum. |
| Noether (DeepSeek) | RECAST | Eviction breaks "a given key lives until answered or 31 days"; uploaded keys unbounded; strict reader forces a re-link. |
| Carnot (GPT) | RECAST | Forced eviction moves round 1's outage, not dissolves it; defer at capacity without advancing the try. |
| Tesla (Grok) | RECAST | The refusal survived under the name "retire"; reader must migrate; recycled-id epochs misstated. |

## Fatal flaws (deduped)

1. **Retiring an issued key to stay under a limit is the refusal, moved.** Noether, Carnot, Tesla. The key's
   receipt may sit 30 days in the sender's offline queue; retiring it produces `unknownOneTimePreKey`, a spent
   try, and `Abandoned`. Round 1 dispositions 2, 3 and 7 were overstated. DISPOSITION: fold. A given key leaves
   only by use or by `givenKeyLife`. At a limit, mint nothing and answer `LeaveOnServer` without advancing the
   try. The device-wide size is Nick's call (see design, "Decisions").
2. **3 per sender device is one message's quantum, not a device's backlog.** All four. DISPOSITION: fold;
   number is Nick's call.
3. **"The limits make 16.7M held impossible" covers given keys only.** All four. Uploaded keys a sender
   fetched and never used are held forever. DISPOSITION: fold as a corrected claim; the allocator returns
   "no id free" instead of throwing or spinning; bounding uploaded keys is Nick's call (here or task 122).
4. **The strict reader re-links every existing install.** Noether, Tesla. Maxwell misapplied the "no backward
   compatibility" rule, whose reason is logs read only by the lifetime that wrote them; credentials outlive
   upgrades, and PR 45's reader already migrates a missing `givenAt`. DISPOSITION: fold as a migration on read,
   with the reason stated in the PR as the rule asks.
5. **Recycled-id epochs misstated.** Tesla, Carnot. A retired id not yet reissued fails `unknownOneTimePreKey`;
   only after the counter comes round does it fail with a bad MAC. The existing-base-key branch bypasses the
   pre-key lookup, so it can't consume a new occupant's key. DISPOSITION: fold the correction.
6. **Device-wide "oldest" picks the quiet correspondent** (Tesla), and the 14-minute / 136-account figures
   used the old machine's rate (Tesla, Carnot). DISPOSITION: dissolved by 1 (no eviction).
7. **Send `linked_session.dart` next time.** Carnot, Tesla. DISPOSITION: round 3 bundle includes it.

## What holds (all four)

Wrapping past held ids; the per-key `uploaded` flag and made-order; dropping reuse and the given-at refresh;
allocate-and-save as one state change on the strand; trusted counts kept as task 119's question.

## Round 2 strikes, as returned

## NoetherNullPointer's Design Strike

**Verdict:** RECAST

**Summary:** The recast conserves the id space by letting ids wrap, but it quietly stops conserving the invariant that an active given key survives until its sender answers, and it leaves the uploaded-key population outside the very limits it claims make exhaustion impossible.

**Producer first:** The change adds two checks: (1) wrap allocation that skips held ids, guarding the harm “device cannot make keys, must re-link”; its producer was `PreKeyId.next` throwing because ids never return — removed by wrapping. (2) held-key limits that retire oldest given keys, guarding “credentials file grows without bound”; its producer was `giveTo` appending without a bound — removed for given keys, but not for uploaded keys. The new retirement policy itself produces a new harm: an honest sender’s key can be retired before the sender answers, so the message loses its key and may end `Abandoned`. That producer is the eviction rule on the device-wide and per-sender ceilings. It cannot be deleted without another bound on disk, but it can be restructured: do not evict a key younger than `givenKeyLife`; if the ceiling is reached with only young keys, leave the message on the server instead of evicting an active key. The design instead admits the harm and moves on.

**Fatal flaws:**
- **The shared device ceiling still converts a coordinated flood into an honest-sender outage.** The design says round 1’s shared-budget outage is “dissolved by 1 (no budget),” but the recast replaces it with a device-wide held-key ceiling of 2,048 that retires the oldest given key, whoever holds it. Under a many-account flood, an honest sender’s key can be retired before they answer, and their message may run out of tries and end `Abandoned` — the design itself says this is “the one harm left.” The invariant “a given key lives until its sender answers or 31 days” is not conserved. The producer is the eviction policy. It can be restructured: at the ceiling, do not evict a key younger than `givenKeyLife`; instead, if the sender has no key, use `LeaveOnServer`. That trades disk bound for availability, but it removes the eviction of active keys.
- **The per-sender limit of 3 assumes one message per sender.** The design says 3 covers “one message’s whole run” (tries 2, 3, 4). But a sender device can have multiple concurrent messages in the retry record (capacity 512). A fourth key for a different message retires the oldest key for the first message. If the sender answers the first message after that, its key is gone, and the message can be delayed or abandoned. The producer is the per-sender eviction rule. It can be fixed by binding keys to the retry record key (sender + message id) rather than only to the sender device, or by raising the per-sender limit to cover a reasonable number of concurrent messages and adjusting the device limit accordingly.
- **Uploaded keys are not bounded, contradicting the “limits below make [exhaustion] impossible” claim.** The design says ids cannot run out unless 16,777,215 keys are held at once, “which the limits below make impossible.” But the limits below only bound given keys (`_givenDirectly`). Uploaded keys in `_keys` are still held until used, and nothing in the design bounds their count. A device that uploads many keys (or a server replenishment loop) can hold more than 2,048, so total held keys can exceed the limits. The producer is `nextUpload` generating fresh keys without a cap. The design should either bound uploaded keys with the same held-key limit or correct the claim to scope the guarantee to given keys.
- **No backward compatibility forces a re-link on upgrade.** The design says the reader requires `sender` and `uploaded` and “no older form is read.” Existing credentials files lack these fields, so the reader will throw. The device cannot load its keys and must re-link — the exact harm the design is trying to avoid. The producer is the strict reader. It can be removed by providing a migration that reads old files (e.g., treat all given keys as legacy with no sender, or retire them) or by explicitly stating that no existing data must be preserved. The design does not state the assumption.
- **Open question 3 leaves the id-ordering blast radius unchecked.** The design changes `_keys` from id-sorted to made-order and drops `_uploadedThrough`. Any code that assumes ids rise (logs, `OneTimePreKeyUsed`, tools) may break. The design lists this as an open question rather than resolving it. The producer is the changed ordering. It can be removed by enumerating and fixing all consumers. Until then, the design is incomplete.

**What holds:**
- The core diagnosis: a limit on keys made cannot bound keys made while ids never return; wrapping ids and bounding held keys is the right shape.
- The crypto argument for recycled ids is sound: a stale sender naming a recycled id fails with bad MAC, no session is saved.
- Dropping reuse avoids the unverified client-acceptance question and the given-at renewal retention problem.
- The single state change (allocate, retire, save) on the session strand is correct.
- Trusted counts left for task 119 is a reasonable scope cut.

**If RECAST, what to fold back:**
- Bound uploaded keys as well, or correct the exhaustion claim to exclude uploads. State the maximum total held keys (given + uploaded) and how it is enforced.
- Replace the per-sender limit’s eviction of active keys with a per-message key binding, or raise the per-sender limit to at least the retry record capacity and adjust the device limit accordingly. Do not retire a key that is still within its `askingGrace`.
- At the device ceiling, do not evict an active key younger than `givenKeyLife`; either leave the message on the server (if the sender has no key) or reuse a held key for the same sender (if client acceptance can be verified). If eviction must happen, name the exact attacker cost and accept the abandonment harm explicitly as a design tradeoff.
- Add a migration for the JSON format or explicitly document that all existing devices must re-link on upgrade. If the latter, state why that is acceptable.
- Resolve open question 3 by auditing all uses of `PreKeyId.compareTo`, `_uploadedThrough`, and any log/tool that assumes rising ids, and update them in the design.
- Add a test that a sender with multiple concurrent messages (e.g., 4 messages, each at try 2) does not lose the first message’s key before it is answered.

## CarnotCodeCarver's Design Strike (round 2)

**Verdict:** RECAST

**Summary:** Wrapping ids removes the original irreversible cost. Forced eviction introduces a different irreversible cost: losing messages whose recovery keys we already issued. Round 1's shared recovery outage was moved, not dissolved. No real engine matches the Carnot cycle; a reviewer's job is to say how far short we are. Dijkstra: "Simplicity is prerequisite for reliability."

**Producer first:** The user harms are permanent inability to establish sessions, excessive credentials storage, and abandoned legitimate messages. Malicious retry traffic is the trigger. Our never-wrapping allocator produces permanent exhaustion; wrapping and skipping held ids removes that producer while free ids remain. Our unconditional allocation and retention produce storage growth; finite storage requires admission control because legitimate recovery needs fresh keys and requests are untrusted. The proposed giveTo eviction produces premature invalidation of already-issued keys, and retry advancement followed by Abandoned turns that invalidation into message loss. Delete that eviction producer by preserving admitted keys until use or lifecycle retirement and deferring additional recovery when capacity is unavailable. Held-id collision checks cannot be deleted: a finite wire namespace must distinguish simultaneously live keys. Distinct-id validation likewise protects the persisted representation.

**Fatal flaws:**
- Make premature invalidation of issued recovery keys impossible: preserve admitted keys through their supported lifetime; then per-sender and global eviction rules become unnecessary. At capacity, defer new recovery without advancing its attempt or acknowledging it as handled. A hard resource bound remains necessary, but destroying an outstanding recovery capability is an avoidable producer of message loss.
- Three keys cover one message's attempts, not one sender device's outstanding workload. Two simultaneous messages, delayed responses, or receipts queued while a sender is offline can exceed three without any attacker. The fourth issuance deletes a key belonging to another legitimate recovery. This availability regression requires neither 136 accounts nor the global ceiling, and no workload evidence justifies it.
- The claimed bound covers directly given keys, not all held keys. nextUpload retains uploaded keys until without removes them; the design explicitly leaves refused first-contact retention to task 122. No upload population bound or server reconciliation rule is supplied. Consequently, neither bounded credentials storage nor impossibility of holding all 16,777,215 ids follows from these limits. Wrapping cannot manufacture a free slot in a full namespace.
- Round-1 dispositions 2, 3 and 7 are overstated. Global eviction still lets other accounts disrupt honest recovery, and failed recovery can still spend tries into Abandoned. The recast also introduces two limits, including an unexplained 2,048 ceiling. Its 136-account estimate assumes nearly empty honest occupancy, distinct device identities, and no PN/LID multiplication; it is not a lower bound on the attack cost.
- The stale-id safety argument is narrower than the stated conclusion. The supplied decrypter supports failure without committing a newly constructed session when MAC verification fails, but decryptPreKeyMessage first takes an existing-base-key branch that bypasses pre-key lookup. Also, the session integration containing keep, identity events, and publication is absent again. This does not establish an exploit, but the claimed complete path audit and durable transaction remain unverified.

**What holds:**
- Wrapping while excluding every held upload and directly given id removes permanent id consumption. Allocation must also exclude fresh keys reserved earlier in the same upload batch.
- Explicit upload flags and creation order remove the existing numeric-order coupling. Distinct ids must be checked across both collections.
- Dropping cross-attempt reuse and timestamp renewal removes the renewal wedge and the repeated-held-key interoperability dependency.
- Saving before publication and serializing state transitions are the correct invariants; the design now states them.
- For a newly constructed receiver session using the wrong recycled key, the supplied immutable decrypter fails before returning state to commit. Existing-session decryption does not consume the currently held replacement key.
- Separating retry-count amplification from id recycling is reasonable, provided CPU and save costs remain explicit limitations.

**If RECAST, what to fold back:**
- Keep wrapping allocation, explicit upload status, and creation order. Specify bounded allocation failure when no free id exists, including batch reservation semantics.
- Replace forced eviction with bounded admission that preserves outstanding keys. Define how deferred recovery avoids advancing tries, survives reconnects, and eventually resumes; use LeaveOnServer where its actual lifecycle supports that behavior.
- State separate bounds for directly given keys and uploaded keys. Either resolve uploaded-key accumulation here or narrow the storage and exhaustion guarantees and specify full-store behavior.
- Replace the one-message rationale with concurrent and offline recovery workloads. Correct the round-1 disposition record to acknowledge the remaining shared-capacity tradeoff.
- Include the session allocation, save, upload acknowledgement, and decrypt commit paths in the next bundle. Verify crash boundaries and serialization across upload and direct issuance, not merely across retry answers.
- Add design tests for overlapping recoveries from one device, honest occupancy before a flood, PN/LID multiplication, outstanding uploads approaching capacity, and stale recycled ids with both new and existing base keys.


## Tesla, the Arc-Prophet's Design Strike

**Verdict:** RECAST

**Summary:** The id-string can ring again, yet the new caps keep time by cutting the oldest key still asleep in the thirty-day queue, while the fourteen-minute reckoning is the old nine-thousand-an-hour tone humming in a machine that no longer plays it. Tesla: "If you want the secrets of the universe, think in energy, frequency and vibration."

**Producer first:** Three checks are new, and one old producer is finally made unable. Id exhaustion (this device can never open another session and must re-link) is produced by `PreKeyId.next` throwing at `0xffffff`, triggered by stanzas that call `giveDirectly` and by `nextUpload`. Skip-and-wrap makes that throw unable to fire while any id is free. Keep that. The disk checks (3 held per sender device, 2,048 held on the device, both paid by retiring the oldest given key) guard a credentials file that grows by one private key per fresh message id for `givenKeyLife`, because `giveTo` appends and only `retireGiven` removes. The trigger is the stanza. The producer is the append. That producer can be made unable to pass a ceiling without retirement: do not append. Retirement is a second producer, ours, of a worse outcome: a key whose public half may already sit in the server's offline queue is deleted, the later pkmsg fails `unknownOneTimePreKey`, the retry arm advances, and the message can end `Abandoned`. Round 1's disposition said that if a refusal survived, the answer was `LeaveOnServer` and do not advance the try. The refusal survived under the name "retire." Remove the retirement and both cap-retirement rules are unnecessary. The reader check (require `sender` and `uploaded`, reject any older file) guards an uncounted key and an upload mark that a wrap would forge. The forge is today's id-ordered `uploadedThrough`. It can be migrated on read. The throw produces a re-link on the morning of the upgrade. Remove the throw. No replacement check belongs in either empty socket.

**Fatal flaws:**
- Make `Abandoned` by our own hand impossible: in "The second harm" and "The changes," both ceilings are enforced by deleting a given key inside `givenKeyLife` to fund a newer mint. That key was already promised. Its receipt can sit in the offline queue for 30 days, which is why `givenKeyLife` is 31. Deleting it is the producer of `unknownOneTimePreKey`, a fresh try, and, while the table stays full, `Abandoned`. The per-sender rule and the device rule then have nothing left to do. Disposition 2 ("dissolved, no budget") and disposition 3 ("dissolved, minting is never refused") are not folded. 2,048 with a victim is the shared budget, and eviction is the refusal, aimed at whoever cannot refresh.
- The youth potion, in "The second harm." A sender already at 3 retires their own oldest and the global count does not move, so one device at the old flood rate of ~9,000 keys an hour does not turn the pool over. The flood test even says 10,000 stanzas from one device leave 3 keys. Global eviction fires only on a net-new key. Self-churn keeps the attacker's remaining keys youngest, so "oldest" is the correspondent who has not spoken: the offline device PR 45 (https://github.com/intersyntactic/whatsapp_linked_device/pull/45) holds a key for. The resonant input is the restore morning, when the choir of stale sessions is the occupancy and the first string cut is the one that has waited longest. The fourteen-minute figure divides the new amplitude by the previous machine's frequency. The "about 136 accounts" line never folds the PN/LID doubling the same paragraph already admits, which halves that comfort.
- "Ids can't run out unless 16,777,215 keys are held at once, which the limits below make impossible," in "The producer of the first harm is ours," is the round-1 false note transposed. The limits retire given keys only. `_keys` is outside both ceilings, and `nextUpload` still appends whatever count the server asks. A server that forever answers "low," and never causes `without`, fills the id space with uploads. The allocator "steps from `_next`, wrapping, past held ids" then has no rest position: it spins, or the device re-links, which is the funeral this round claimed to bury. Every one of those mints still rewrites the whole credentials file, so "nothing is ever refused" keeps the 2.5 Hz save tone after the id tombstone is gone. Disposition 1 folded the wrap and over-claimed the bound.
- The quantum of 3 is three tries of one message, fastened onto the whole sender device ("Tries 2, 3 and 4… so 3 covers one message's whole run," and disposition 7). The fourth message id from that device retires the first message's key before any receipt is read. The design's own threat model says the message id is the sender's choice. That is also a normal backlog: one broken session, several queued messages, a group of parts whose sender key never came. The test "Fourth key to one sender device retires that sender's first" records the device cutting its own earlier promise and calls that success. `GivenPreKeysRetired`, the same event PR 45 uses for a natural 31-day death, so the log line reads as old age.
- Open question 1 is the load-bearing joint, and the paper both asserts it and leaves it open. In the decrypter that was actually sent, a recycled id that we still hold builds a receiver session on the new public key and throws `badMac` inside `_decryptInState`, before `Decrypted` is returned, so this file does not keep a session or a `usedPreKey`. A key that was only retired, and not yet reissued, is `unknownOneTimePreKey` instead, because a freed id stays behind `_next` until the counter has walked a full cycle: ~77 days at the flood, and years at a quiet mint rate. The sentence "a sender naming a key that old gets a bad MAC, not unknown key; that difference reaches only the log" is the wrong epoch for every harm this design actually produces. The burn-the-id and `IdentityChanged` behavior lives in `_answerUndecryptable`, which this bundle still does not contain, so any caller that drops the named prekey on the attempt rather than on a returned `usedPreKey` lets a stale sender consume the new occupant's key. Trusted `count`, explicitly left for task 119, now touches this harm: a stanza stamped at the last count turns one lost key into `GiveUp` on the first bounce. "What this does not change" is no longer a clean separation.
- "The reader requires `sender` and the `uploaded` flag; no older form is read," in "The changes." Today's `toJson` writes `uploadedThrough` and given keys with `givenAt` and no `sender`, and today's `fromJson` already migrates a missing `givenAt` to load time. The new reader throws on that file. The device cannot open its credentials, and the re-link this task exists to prevent arrives once, for every already-linked install, at whatever hour the upgrade runs. The missing fields are a migration. The throw is the outage.

**What holds:**
- Striking the throw in `PreKeyId.next` and never issuing an id that is still held. A stale sender who names a held id must fail the MAC on the wrong public key, and the decrypter returns no new session when the MAC fails. Double-issue of a live id is made unable. That is the producer round 1 actually named.
- Dropping cross-attempt reuse and the `givenAt = now` refresh. A failing key can no longer be kept alive forever, and no client is asked to accept a repeated id. Disposition 4 is really folded. The three cryptographic cases from round 1 stay sound as crypto.
- An `uploaded` flag on each key, made-order instead of id-order, and `fromJson` checking distinct rather than "ids rising and below next." `_isUploaded`'s compare against `_uploadedThrough` cannot survive a wrap. This is the cut the code forces.
- Allocating, retiring, and saving as one immutable state change on the session strand, saved before the receipt is built. Disposition 6 is folded. The clock-window budget is actually gone. Disposition 5 is folded.
- Given keys stay out of the upload set in the store this design extends, so the server still cannot hand a directly given key to a stranger. That separation is what makes a later return of those ids thinkable.
- Leaving the stanza's `count` named for its own cage-match, rather than quietly "fixing" it inside the cap. The naming still holds. The contamination is the eviction, above, not the decision to keep the questions apart.

**If RECAST, what to fold back:**
- In "The second harm" and "The changes," delete both retire-on-cap rules and the `GivenPreKeysRetired` emission for cap victims. A given key leaves only through `without` (a sender used it) or `retireGiven` (`givenKeyLife`). When a mint would exceed what that sender device already holds unused, or the device ceiling, `giveTo` does not mint and does not delete. The session answers with the existing `LeaveOnServer` and does not advance the try. Rewrite "Fourth key… retires that sender's first" and "Key 2,049 retires the oldest" to expect the earlier keys still held and no new id issued.
- Retie the 3. It counts tries 2–4 of a single message. A mint-gate on a sender device has to be sized for a backlog of message ids from that device, or keyed per message id. Say so, and drop the claim that one message's run is the device's population.
- In "The producer of the first harm is ours," replace the sentence that the limits make a full id space impossible. Put `_keys` under a fixed upload pool, named as the caller's cap on `nextUpload`, or the guarantee is only about given keys. When no id is free the allocator stops: no batch, no spin, no `StateError` that re-links.
- Delete the fourteen-minute turnover and the 136-account comfort. If any eviction remains, write the real selector in one sentence: the key that has not been refreshed is the one that is cut, and that is the correspondent who has not spoken. Add the test the flood fixture cannot hear: sender A holds a key inside `givenKeyLife`, other devices arrive until the ceiling is full, A's key is still there, and A's pkmsg still decrypts.
- Close open question 1 in the body, in two epochs. Recycled and still held: `badMac`, no `Decrypted`, and the session layer may burn that id only from a returned `usedPreKey`, with no `IdentityChanged`. Freed and not yet reissued: `unknownOneTimePreKey`, which is the path until the counter has walked a full cycle. Delete "that difference reaches only the log" until `_answerUndecryptable` is quoted showing `badMac` and `unknownOneTimePreKey` enter the same arm.
- In "The changes," the reader migrates. Every id at or below `uploadedThrough` becomes `uploaded: true`. A given key with no `sender` does not throw: retire it, or park it in a bucket that cannot collide with a live device JID. A file written by the current `toJson` must load.
- Correct the disposition record in the round-2 preamble. 4, 5, and 6 are folded. 1 is folded only as wrap-and-skip. 2, 3, and 7 moved: the shared outage and the spent try are still in the paper, and the new number is tied to the wrong quantum.


## MaxwellMergeSlam's Design Strike (round 2)

**Verdict:** RECAST

**Summary:** Wrapping ids removes the producer of exhaustion cleanly, but the claim that the held limits make 16.7M held keys impossible covers only given keys; uploaded keys a sender fetches and never uses are held forever, and the per-device limit of 3 has the same no-workload number problem round 1 was struck for.

**Producer first:** Harm 1 (ids run out): producer was `PreKeyId.next` throwing; the recast deletes it by wrapping past held ids. Removed, not guarded. Harm 2 (keys held grow): producer is `giveTo` storing a private half for every key made; it cannot be removed, because a given key has to be held until its sender can use it, so a bound on holding is the right shape. Harm 2b, not named by the design: an uploaded key fetched by a sender who never writes is held forever; the producer is that nothing retires uploaded keys (`_keys` drops a key only in `without(used)`). It can be made unable to grow without bound by retiring uploaded keys the server no longer has, which is task 122's territory.

**Fatal flaws:**
- Under-counted scope: "Ids can't run out unless 16,777,215 keys are held at once, which the limits below make impossible." The limits bound given keys only. Uploaded keys are topped up at each login when the server count falls below `preKeyRefillBelow` (`_afterLogin`), and a key the server handed out is held here until used, which a fetcher who never writes never does. Growth is gated by WhatsApp's own limit on bundle fetches (unverified), not by us. Wrapping still makes exhaustion need ~16.7M held, which is a disk failure long before an id failure, so the id fix stands; but the sentence is false, and harm 2 has an unbounded second producer. Fold: say so, and name retiring uploaded keys the server no longer holds as the bound, owned by task 122 (widened).
- Wrong number: "Per sender device: 3 held" is derived from one message. A group part with no sender key gets a key at try 1, then tries 2 to 4: that is 4 for one message, so the fourth retires the try-1 key while the sender may still be answering try 1 with it. Two messages from one device failing at once (a group burst after a broken session) take 6 to 8. Retiring an in-flight key costs that message a try. Fold: per device 8, enough for two full runs; it changes the attacker arithmetic only by a constant (one account at 5 devices holds 40).
- Missing failure mode, small: the device-wide ceiling retires "the oldest given key, whoever holds it". Under a many-account flood an honest key lasts ~14 minutes. Prefer retiring from the sender device holding the most keys first (ties by age): one sender's flood then retires its own keys, and an honest sender holding 1 to 3 is touched only when every holder is at or below it. Cheap with 2,048 entries.

**What holds:**
- Wrapping past held ids: the bad-MAC argument checks out in code (signal_decrypter.dart: the wrong key fails the MAC before `keep`), and whatsmeow f9f3b1a reuses ids already.
- Dropping reuse: no repeated id goes to a client, so the unverified client behaviour is gone, not deferred.
- Nothing is ever refused, so round 1's starvation, clock and abandon-on-refusal flaws are dissolved, not moved.
- Upload marking as a per-key flag instead of an id comparison: necessary once ids wrap, and the design caught it.

**If RECAST, what to fold back:**
- Strike "which the limits below make impossible"; say given keys are bounded here and uploaded keys held are not, and widen task 122 to retiring uploaded keys the server no longer has.
- Per sender device 8, with the arithmetic shown.
- Device-wide ceiling retires from the largest holder first, then oldest.

---

# Round 3 — the last round the skill allows

**Overall verdict:** RECAST 3 to 1 (Maxwell SOUND; Noether, Carnot, Tesla RECAST), on narrow points, all
folded. Not a survived SOUND: by the skill's rule the design is **UN-TEMPERED (provisional)** after three
rounds. Building it is Nick's call; the PR's cage-match would be the next strike, on code.
**Struck:** dt-1796635651, 7 Dec 2026. Bundle (148 KB): the design with rulings, rounds 1 and 2,
one_time_pre_keys.dart, retry_receipt_records.dart, signal_decrypter.dart, linked_session.dart.

| Family | Verdict | One line |
|--------|---------|----------|
| Maxwell (Claude) | SOUND | Every named producer removed or bounded; state the task 122 coupling and the upload evidence. |
| Noether (DeepSeek) | RECAST | Uploads still unbounded; device-wide limit is a shared outage; the per-device limit doesn't bound mints. |
| Carnot (GPT) | RECAST | One hole: an exhausted allocator hands `_uploadBatch` an empty batch, which crashes past `_trying`. |
| Tesla (Grok) | RECAST | A deferred copy waits for the next login even after a key frees; empty batch crash; "77 days" is the old machine. |

## Fatal flaws (deduped)

1. **Empty upload batch crashes the login path.** Carnot, Tesla. Verified: `_uploadBatch` reads `batch.last`
   (linked_session.dart:1179), an empty list throws `StateError`, and `_trying` catches only `Exception`
   (:1240). FOLDED: `nextUpload` returns null instead of an empty batch; `_uploadBatch` skips and reports.
2. **Deferral waits for a login even when a key frees on this connection.** Tesla. FOLDED: deferred copies are
   kept in memory (at most 512) and answered again when `without` or `retireGiven` frees a key; past 512, or on
   session end, the server's re-offer at next login stands.
3. **"77 days at the flood's rate" assumed the old, uncapped machine.** Tesla. The caps bound keys held, not how
   fast ids are walked (use-then-ask, upload refills). FOLDED: the claim is gone; a fast lap is safe by the
   reissued-id case. The same correction to "until the per-device limit stops that sender" (Noether): FOLDED.
4. **Same null, two causes.** Tesla. FOLDED: `givenKeyLimit` (ages out) vs `preKeyIdsFull` (doesn't).
5. **Uploads unbounded, so the id space can still fill.** Noether. Ruling 2 (task 122); the design already
   says running out is the same event as holding every id. NAMED TRADEOFF, owner task 122.
6. **The device-wide limit is a shared deferral.** Noether. Weighed: drop it and keep given keys in a file of
   their own. NAMED TRADEOFF under ruling 1; written into the design as weighed and not taken.
7. **Strict reader's blast radius.** Noether. Ruling 3 states it: one install, re-link with task 110.
8. **Wrap makes task 122 load-bearing; server acceptance of re-uploaded ids.** Maxwell. FOLDED as notes, with
   whatsmeow's `MAX(key_id)+1` as the evidence.
9. **`PreKeysUploaded` reads as a range.** Maxwell. FOLDED: carries the ids.
10. **Allocation should be O(1) when full.** Noether. Not taken: the scan only walks consecutive held ids, and a
    full space is the task 122 failure, not a hot path. Implementation detail for the PR.

## What holds (all four)

Wrap past held ids; the two recycled-id epochs, checked against the decrypter and `_receive`; refuse, never
retire; no `ask` on the refusal path; per-key `uploaded` flag and made-order; no reuse; allocate-save-build on
the strand.

## Round 3 strikes, as returned

## NoetherNullPointer's Design Strike

**Verdict:** RECAST

**Summary:** The design lets ids wrap, but it quietly stops conserving the invariant that every id a sender can still name is held and bounded: uploaded keys can hold the id space forever, and the device-wide limit on given keys turns a finite resource into a shared outage.

**Producer first:**
- The wrap-and-skip allocator guards “device cannot mint keys, must re-link” from id exhaustion. Its producer was `PreKeyId.next` throwing because ids never reused. That producer is removed: ids now wrap and skip held ids. But the remaining producer of exhaustion is `nextUpload`: uploaded keys a fetcher never uses are held until used, may be never, and the design defers their bound to task 122. So the check cannot make exhaustion impossible while uploads are unbounded.
- The per-sender and device-wide limits guard “credentials file grows without bound” from `giveTo` appending. The limits bound given keys. The producer of unbounded disk growth also lives in `nextUpload` for uploaded keys; deferred to task 122. The device-wide limit itself produces a shared recovery outage: any set of senders that fills 16,384 held keys defers every honest keyed retry. That producer is the global cap; it can be removed or raised, or the storage can be split so the main credentials file does not grow with given keys.
- The per-sender limit 8 guards one device from filling the global cap. But it does not bound the rate of key mints if the sender uses each key: using a key frees a slot, so the sender can mint again. The producer of unbounded CPU/save cost is that use-then-ask cycle; the limit cannot stop it. The design’s claim “until the per-device limit stops that sender” is false.
- The strict reader guards against misreading old credentials. Its producer is the format change; it throws on today’s form and forces a re-link. The owner ruled one install, so this is not fatal if the premise holds.

**Fatal flaws:**
- **Uploaded keys still unbounded, so id exhaustion is not made impossible.** The design says “The limits below bound given keys only; uploaded keys ... are held until used, which may be never (Rulings, 2).” But `nextUpload` uses the same id space. A fetcher who never writes can cause the device to upload and hold keys until all 16,777,215 ids are held. Then `giveTo` returns null forever, and keyed retries are deferred indefinitely. The wrap-and-skip allocator cannot skip past a held set that never shrinks. This is the original harm (device cannot mint) surviving through a different producer. Fix: bound uploaded keys here, or explicitly accept that id exhaustion via uploads remains possible and the device will eventually be unable to mint keys.
- **The device-wide limit is a shared recovery outage.** The design acknowledges: senders with enough devices fill 16,384 and every honest keyed retry is deferred up to 31 days. 2,048 devices (~400 accounts, ~200 with PN/LID doubling) is a moderate attacker. The global cap converts a per-sender problem into a shared DoS. The disk cost of 16,384 keys is ~1.8 MB; the cap is not needed to prevent disk exhaustion at that scale. A simpler design: remove the device-wide limit, keep the per-sender limit, and store given keys separately so the main credentials file does not rewrite. Or set the global cap orders of magnitude higher and accept larger disk.
- **Per-sender limit 8 does not bound key mints under a use-then-ask flood.** The design says counts are still trusted and now cost CPU/saves “until the per-device limit stops that sender”. But a sender can use each given key (decrypts, `without` deletes it) and then ask again. The slot frees, the limit never stops them, and the device mints and rewrites credentials indefinitely. The per-sender limit bounds held keys, not made keys. The CPU/save cost is unbounded in time. Either add a rate limit on mints per sender, or correct the claim and own the cost in task 119.
- **The strict reader forces a re-link on every existing install if the “one install” premise is false.** Ruling 3 says no migration; the reader throws on today’s form. If the VF2 box is truly the only install, this is a one-time cost. If not, it is the exact harm the design exists to prevent. The blast radius is not checked.

**What holds:**
- Wrap-and-skip for given keys is sound. The crypto argument for recycled ids is correct: stale sender names a held id → bad MAC, no session saved; freed id → `unknownOneTimePreKey`; existing base key bypasses pre-key lookup.
- No eviction: a given key leaves only by use or `givenKeyLife`. This preserves the promise to senders and removes round 2’s premature invalidation.
- `LeaveOnServer` at a limit without advancing the try is the right degradation. It avoids spending tries and `Abandoned`.
- Per-key `uploaded` flag and made-order is necessary once ids wrap; `_uploadedThrough` cannot survive a wrap.
- Dropping reuse and the `givenAt = now` refresh removes unbounded retention and the unverified client-acceptance dependency.
- Allocate, save, then build receipt on the session strand is the correct state transition.

**If RECAST, what to fold back:**
- Bound uploaded keys in this design: either retire uploaded keys the server no longer holds (needs a way to tell, but that is the missing piece), or cap the number of uploaded keys held, or explicitly state that id exhaustion via uploads remains possible and the device will eventually stop minting. Do not claim ids come back while an unbounded held set can exist.
- Remove the device-wide limit or raise it orders of magnitude. Keep the per-sender limit for fairness. Store given keys in a separate file so the main credentials file does not rewrite on every mint; then the global cap is not needed to protect the main file.
- Correct the flood claim: per-sender limit bounds held keys, not mints. If CPU/save cost must be bounded, add a per-sender mint rate limit (token bucket) or own the cost explicitly in task 119.
- If the one-install premise is not guaranteed, add a migration for the credentials reader. If it is guaranteed, state the blast radius and the re-link cost explicitly.
- Use a free list or bitmask for allocation so returning null when the id space is full is O(1), not a 16.7M-step scan.

## CarnotCodeCarver's Design Strike (round 3)

**Verdict:** RECAST

**Summary:** The major flaws are folded: wrapping removes permanent id consumption, and admission replaces eviction without spending retries. One integration hole remains: an exhausted allocator can hand the upload path an empty batch that it cannot handle. No real engine matches the Carnot cycle; a reviewer's job is to say how far short we are. Here the remaining entropy is at that interface. Dijkstra: "Simplicity is prerequisite for reliability."

**Producer first:** The harms are permanent inability to create sessions, excessive credentials storage, and lost recovery messages. Untrusted retry traffic triggers them. Our never-wrapping counter produced permanent id exhaustion; wrapping removes that producer while free ids exist. Unconditional key retention produces storage growth; given-key admission cannot disappear because fresh recovery keys require retained private halves and storage is finite. Outstanding-key eviction produced avoidable message loss; this draft deletes it. Held-id exclusion and distinct-id validation remain necessary because simultaneously live keys share a finite wire namespace. Uploaded-key accumulation remains explicitly assigned to task 122 by the owner. A newly exposed producer remains ours: _uploadBatch unconditionally publishes and dereferences a batch even when allocation now permits no work.

**Fatal flaws:**
- Make failure on an exhausted upload allocation impossible: represent upload work as absent or a nonempty batch, and let only nonempty work enter the upload and acknowledgement path; then batch-existence checks inside that path become unnecessary. The design permits nextUpload to return zero keys but does not fold that outcome through _uploadBatch. That method still sends preKeyUpload, then accesses batch.last and batch.first. An accepted empty upload therefore reaches a RangeError, which _trying does not catch because it catches Exception. At login this also prevents _afterLogin from reaching markActive. Ruling 2 explicitly permits uploaded keys to fill the namespace, so this is a supported boundary condition, not an objection to the owner's scope decision.

**What holds:**
- Round 2's eviction flaw is removed: capacity refusal preserves issued keys, sends neither receipt nor ack, and leaves the retry record unchanged.
- The supplied session code confirms that failed decryption never invokes keep: a stale recycled key cannot consume its replacement or emit IdentityChanged. The existing-base-key branch returns usedPreKey: null.
- Wrapping, creation order, per-key upload flags, and distinct ids remove the numeric-order coupling. Upload acknowledgement must continue to update the current store on the strand.
- Cross-attempt reuse, timestamp renewal, rolling budgets, and premature retirement are gone. Save-before-publication and serialization are supported by the supplied session code.
- The three owner rulings are explicit tradeoffs: the limits cover two recovery runs, uploaded retention belongs to task 122, and the sole existing install deliberately re-links. None is independently fatal here.
- Shared-capacity starvation, PN/LID multiplication, and reconnect-only resumption are now disclosed rather than described as dissolved.

**If RECAST, what to fold back:**
- Specify an explicit no-upload-work result and its session behavior: no upload request, no upload acknowledgement update, no PreKeysUploaded event, and login continues to markActive.
- Extend the full-namespace test through LinkedSession._uploadBatch and _afterLogin. Also test a nonempty short batch through publication and uploaded(batch), retaining concurrent direct allocations and consumed-key removals.




## MaxwellMergeSlam's Design Strike (round 3)

**Verdict:** SOUND

**Summary:** With ids that come back and limits that defer rather than retire, every harm the design names has its producer removed or bounded; what is left are two couplings to write down, not flaws.

**Producer first:** Id exhaustion: producer `PreKeyId.next`'s throw, removed by wrap-past-held; the allocator returning null when every id is held is not a check on a producer we can delete, since a full namespace of live keys is a real state. Keys held growing: producer is holding every key made; bounded at 8 per device and 16,384 overall by refusing to mint, never by retiring, so no issued key is broken to pay for a new one. The refusal itself produces deferral, not loss: `LeaveOnServer` sends nothing, so the server keeps the copy (the path a full record already takes, `linked_session.dart:1043`). Uploaded keys held: producer named, owned by task 122 (ruling 2).

**Fatal flaws:**
- None fatal. Two couplings to state:
- Wrapping makes task 122's correctness load-bearing. If task 122 ever retires an uploaded key the server still holds, its id can be reissued; a sender fetching the old public half then fails with a bad MAC instead of `unknownOneTimePreKey`. Self-healing through retries, but task 122's design must know retiring an uploaded key is now "this id may be reused", not just "this key is gone". Fold: one line in the design and in task 122.
- The server's acceptance of a reused id on upload is unverified here, but whatsmeow does it routinely: its next id is `MAX(key_id)+1` over held keys (store.go:323), so whenever the highest key is used, the next upload reuses its id. Fold: cite this as the evidence.
- Small: `PreKeysUploaded(count, first, last)` (linked_session.dart:1183) reads as a range; after a wrap, first > last. Tools only print it (tool/log_in.dart), so it is a log-reading hazard, not a bug. Fold: say so, or carry the ids.

**What holds:**
- The two recycled-id epochs, now stated correctly and checked against the decrypter, including the existing-base-key branch.
- Refuse-never-retire: the round 2 flaw (retiring a promised key) is gone, not moved; `LeaveOnServer` is an existing, already-ruled path.
- No migration, per ruling 3, with the VF2 re-link gated on task 110 anyway.
- Nothing in tool/ assumes ids rise beyond the event above.

**If RECAST, what to fold back:**
- (SOUND; folds are notes) The task 122 coupling, the whatsmeow upload evidence, and the `PreKeysUploaded` range.
