// Runs the reference client's protobuf schemas for
// test/baileys_proto_differential_test.dart. One JSON request per stdin line,
// one JSON reply per stdout line:
//
//   {"type": "Message", "hex": "..."} -> {"hex": "...", "leaves": [...]}
//       decoded and re-encoded; leaves are every number, string, bool and
//       bytes value it decoded, in no particular order: 64-bit numbers as
//       decimal strings, bytes as base64, enums by name (or number, for one
//       it has no name for).
//   {"paths": true}                   -> {"paths": ["Message", ...]}  every type
//   a type it does not have           -> {"missing": true}
//   any other failure                 -> {"error": "..."}
//
// A nested type is named by its path, as "NoiseCertificate.Details".
//
// argv[2] is the reference client's WAProto directory.
import { createInterface } from 'node:readline';
import { pathToFileURL } from 'node:url';
import { join } from 'node:path';

const { proto } = await import(pathToFileURL(join(process.argv[2], 'index.js')).href);

const reply = (handle) => {
  try {
    return handle();
  } catch (e) {
    return { error: String(e?.message ?? e) };
  }
};

const leaves = (value) =>
  Array.isArray(value) ? value.flatMap(leaves)
  : value !== null && typeof value === 'object' ? Object.values(value).flatMap(leaves)
  : [value];

const isType =(v) => typeof v === 'function' && typeof v.decode === 'function';
const paths = (at, prefix) =>
  Object.entries(at)
    .filter(([, v]) => isType(v))
    .flatMap(([k, v]) => [prefix + k, ...paths(v, `${prefix}${k}.`)]);

for await (const line of createInterface({ input: process.stdin })) {
  const { type, hex, paths: wantsPaths } = JSON.parse(line);
  const out = reply(() => {
    if (wantsPaths) return { paths: paths(proto, '') };
    const schema = type.split('.').reduce((at, name) => at?.[name], proto);
    if (typeof schema?.decode !== 'function') return { missing: true };
    const decoded = schema.decode(Buffer.from(hex, 'hex'));
    const view = schema.toObject(decoded, { longs: String, bytes: String, enums: String });
    return {
      hex: Buffer.from(schema.encode(decoded).finish()).toString('hex'),
      leaves: leaves(view),
    };
  });
  process.stdout.write(JSON.stringify(out) + '\n');
}
