// Entry program for the make.fun bounty "Send X to @hammsyyh_"
// (u-hamsyh-send-x-to-hammsyyh-257cec1c), Node 22, standard library only.
//
// The entry itself is a public X post carrying a native video that recommends
// following @hammsyyh_ for AI agents, Web3 and crypto insights. The house reads
// the post through FxTwitter and ranks entries on its counted views. This
// program's only job is to copy POST.json from the repository root into the
// output directory, where the gate reads the post's address.
//
// Paths: the grader mounts the repository at /bot and collects /output.
// MAKEFUN_BOT_DIR / MAKEFUN_OUTPUT_DIR override both for local runs:
//   mkdir -p out && MAKEFUN_BOT_DIR=. MAKEFUN_OUTPUT_DIR=out node main.ts

import { copyFileSync, mkdirSync } from 'node:fs';
import { join } from 'node:path';

const BOT_DIR = process.env.MAKEFUN_BOT_DIR ?? '/bot';
const OUTPUT_DIR = process.env.MAKEFUN_OUTPUT_DIR ?? '/output';

mkdirSync(OUTPUT_DIR, { recursive: true });
try {
  copyFileSync(join(BOT_DIR, 'POST.json'), join(OUTPUT_DIR, 'POST.json'));
  console.log('POST.json copied to output');
} catch (err) {
  console.error(`POST.json could not be copied from ${BOT_DIR}: ${(err as Error).message}`);
  process.exit(1);
}
