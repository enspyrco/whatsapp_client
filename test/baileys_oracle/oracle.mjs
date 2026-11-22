// Runs the reference client's binary node codec for
// test/baileys_differential_test.dart. One JSON request per stdin line, one
// JSON reply per stdout line:
//
//   {"encode": node}  -> {"hex": "..."}
//   {"decode": "hex"} -> {"node": node}
//   {"tables": true}  -> {"single": [...], "double": [[...], ...]}
//   any failure       -> {"error": "..."}
//
// node = {"tag", "attrs": [[key, value], ...], "content"}, content = null |
// {"bytes": hex} | {"children": [node]} | {"text": string}.
//
// argv[2] is the reference client's lib/WABinary directory.
import { createInterface } from 'node:readline';
import { pathToFileURL } from 'node:url';
import { join } from 'node:path';

const dir = process.argv[2];
const load = (file) => import(pathToFileURL(join(dir, file)).href);
const { encodeBinaryNode } = await load('encode.js');
const { decodeBinaryNode } = await load('decode.js');
const constants = await load('constants.js');

const toBaileys = ({ tag, attrs, content }) => ({
  tag,
  attrs: Object.fromEntries(attrs),
  content:
    content === null ? undefined
    : 'bytes' in content ? Buffer.from(content.bytes, 'hex')
    : 'children' in content ? content.children.map(toBaileys)
    : content.text,
});

const fromBaileys = ({ tag, attrs, content }) => ({
  tag,
  attrs: Object.entries(attrs),
  content:
    content === undefined ? null
    : Buffer.isBuffer(content) ? { bytes: content.toString('hex') }
    : Array.isArray(content) ? { children: content.map(fromBaileys) }
    : { text: content },
});

const answer = async (request) => {
  if ('encode' in request) {
    return { hex: encodeBinaryNode(toBaileys(request.encode)).toString('hex') };
  }
  if ('decode' in request) {
    const node = await decodeBinaryNode(Buffer.from(request.decode, 'hex'));
    return { node: fromBaileys(node) };
  }
  return {
    single: constants.SINGLE_BYTE_TOKENS,
    double: constants.DOUBLE_BYTE_TOKENS,
  };
};

for await (const line of createInterface({ input: process.stdin })) {
  let reply;
  try {
    reply = await answer(JSON.parse(line));
  } catch (e) {
    reply = { error: String(e) };
  }
  process.stdout.write(JSON.stringify(reply) + '\n');
}
