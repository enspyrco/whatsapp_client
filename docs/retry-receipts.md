# Retry receipts, as built

A message part that won't decrypt is answered the way whatsmeow answers it
(`sendRetryReceipt` in retry.go, called from `decryptMessages` in
message.go): a retry receipt asking the sender to encrypt the message
again, then an ack, so the server drops the copy.

## The count

`LinkedSession` counts tries per message id in memory, for the life of
one connection, as whatsmeow's `messageRetries` map does:

- Each copy that won't decrypt is the next try: 1, 2, 3 and so on.
- On the first copy seen here, a `count` the stanza carries is trusted and
  the try is `count + 1`. That is how a resend picks up where it left off
  after a restart or a new login. After that the stanza's count is
  ignored.
- At try 5 (`retryReceiptLimit`) no receipt goes out, only the ack, and
  `MessageAbandoned` is reported. Every copy past the limit is acked and
  reported the same way.

## Keys

From try 2 on, and at try 1 for a group part whose sender key never came
in a direct part of the same stanza (whatsmeow's `isUnavailable`), the
receipt carries a one-time pre-key made for that sender alone
(`OneTimePreKeys.giveDirectly`), saved before the receipt goes out. With no
pre-key id free, the receipt goes without a key and the trouble is
reported, as whatsmeow's does when `GenOnePreKey` fails.

## Seen live

On 10 Dec 2026 a phone sent a pkmsg naming one-time pre-key 1, which this
device had already used and deleted (`unknownOneTimePreKey`). The box asked
again three times, a second apart, as tries 1, 2 and 3. The fourth copy
decrypted with pre-key 814 and was handed over and receipted.

The device's state afterwards shows which key went where. The uploaded keys
were ids 2 to 812, so the phone could only have had 814 from a retry
receipt. Key 813 was still held, given at the second of try 2. So try 1
carried no key, try 2 carried 813 and try 3 carried 814, as "from try 2 on"
says, and the sender built its new session on the newest key it was given.

Not yet seen live: `MessageAbandoned` at try 5, and a group part getting a
key at try 1.

## What this accepts

- A message still undecryptable after 5 tries is dropped.
- Two senders that pick the same message id share one count.
- A sender can stamp a fresh message with a high `count` and get a key at
  once. Keys given this way are retired after `givenKeyLife`, and ids come
  back (docs/reusable-pre-key-ids-design.md).
- A copy that comes again after a message already decrypted is answered
  as a new try, and a later copy that decrypts is handed over again. The
  receiver already has to take a message twice, since a crash between
  `deliver` and the receipt does the same.

An earlier design kept a record of each copy and of the stanza it was
answered with, so a resent copy got the same bytes. It was cut, because
it went further than whatsmeow or Baileys do.
