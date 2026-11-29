import { readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

// Assemble the checked components without changing their mathematical content.
// Only imports, module banners, print commands, and whitespace are normalized.
const base = import.meta.dir;
const parts = [
  'OverlapMask.lean', 'OverlapSound.lean',
  'FiniteWindowCertificateCoverCompute.lean', 'OverlapExactBridge396.lean',
  'FiniteWindowCertificateCoverChecked.lean',
];
const target = 'OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2';
const first = readFileSync(join(base, 'certificate', parts.at(-1)!), 'utf8');
const copyright = first.match(/^\/-\nCopyright[\s\S]*?-\/\n/)?.[0];
if (!copyright) throw new Error('Expected Apache copyright banner');

function wrap(text: string): string {
  return text.split('\n').flatMap(line => {
    if (line.length <= 98) return [line];
    const indent = line.match(/^\s*/)?.[0] ?? '';
    const continuation = indent + (line.trimStart().startsWith('--') ? '-- ' : '  ');
    const out: string[] = [];
    let rest = line;
    while (rest.length > 98) {
      const candidates = [...rest.slice(0, 98).matchAll(/\s|,/g)];
      const cut = candidates.at(-1);
      if (!cut || cut.index! <= continuation.length) break;
      const n = cut.index! + (cut[0] === ',' ? 1 : 0);
      out.push(rest.slice(0, n).trimEnd());
      rest = continuation + rest.slice(n).trimStart();
    }
    out.push(rest);
    return out;
  }).join('\n');
}
const bodies = parts.map(name => {
  let source = readFileSync(join(base, 'certificate', name), 'utf8');
  source = source.replace(/^\/-\nCopyright[\s\S]*?-\/\n/, '');
  source = source.replace(/\/-![\s\S]*?-\//g, '');
  source = source.split('\n').filter(line =>
    !/^import\s/.test(line) && !/^#print axioms\s/.test(line)
  ).join('\n').trim();
  return `-- Component: ${name}\n\n${wrap(source)}`;
});
const source = copyright + `import ${target}\nimport Mathlib\n\n` +
`/-!
Exact refutation of the registered Y-uniform even/full nine-offset comparison.
This is not a refutation or a proof of the main Erdos 396 conjecture.

The rough-row covering soundness proof is by @mv2sa (desk notes 462105,
462524, 462528). The Y=359 witness and compact generated cover were developed
in @TrevorLoucks's research session. See README.md for attribution and scope.
Each finite obligation is checked by the Lean kernel; no generator correctness
assumption, additional axiom, or native evaluator is used.
-/\n\n-- uses note #462105\n-- uses note #462524\n-- uses note #462528\n\n` + bodies.join('\n\n') + '\n';
const output = process.argv[2] ?? join(base, 'OverlapDisproof.lean');
writeFileSync(output, source);
console.log(JSON.stringify({ output, bytes: Buffer.byteLength(source),
  sha256: new Bun.CryptoHasher('sha256').update(source).digest('hex'),
  maxLineLength: Math.max(...source.split('\n').map(l => l.length)),
  components: parts }, null, 2));
