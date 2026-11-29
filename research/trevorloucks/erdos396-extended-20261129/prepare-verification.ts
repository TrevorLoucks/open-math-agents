import { readFileSync, writeFileSync, readdirSync, mkdirSync, copyFileSync } from 'node:fs';
import { resolve, join } from 'node:path';

// Prepare only the dependencies of this research certificate. This does not
// modify or override the official checker and does not constitute acceptance.
const base = import.meta.dir;
const repo = resolve(base, '../../..');
const fc = resolve(process.argv[2] ?? join(repo, '.oma/formal-conjectures'));
const pinned = '9097e2f90e66d2f6244209cb1c07f7120d17ec53';
const head = Bun.spawnSync(['git', '-C', fc, 'rev-parse', 'HEAD']);
if(head.exitCode !== 0 || head.stdout.toString().trim() !== pinned)
  throw new Error(`Expected the pinned formal-conjectures checkout ${pinned}`);
const target = 'OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2';
const modules = new Map<string,string>();
for(const [dir,lib,prefix] of [['reductions','OMAReductions','R_'], ['statements','OMAStatements','S_']]) {
  for(const f of readdirSync(join(repo,dir)).filter(f=>f.endsWith('.lean')).sort()) {
    modules.set(lib+'.'+prefix+f.slice(0,-5).replace(/[^A-Za-z0-9]/g,'_'),join(repo,dir,f));
  }
}
const done = new Set<string>();
function prepare(module:string) {
  if(done.has(module)) return;
  const path = modules.get(module);
  if(!path) throw new Error(`Missing merged dependency ${module}`);
  const source = readFileSync(path,'utf8');
  for(const match of source.matchAll(/^import\s+(OMA(?:Reductions|Statements)\.\S+)/gm))
    prepare(match[1]);
  const [lib,name] = module.split('.');
  mkdirSync(join(fc,lib),{recursive:true});
  writeFileSync(join(fc,lib,name+'.lean'),source);
  done.add(module);
}
prepare(target);
const lakepath=join(fc,'lakefile.toml');
let lake = readFileSync(lakepath,'utf8');
for(const lib of new Set([...done].map(m=>m.split('.')[0]))) {
  if(!lake.includes(`name = "${lib}"`))
    lake+=`\n[[lean_lib]]\nname = "${lib}"\nglobs = ["${lib}.+"]\n`;
}
writeFileSync(lakepath,lake);
for(const f of ['OverlapDisproof.lean','CertificateConsequences.lean'])
  copyFileSync(join(base,f),join(fc,f));
for(const f of readdirSync(join(base,'lemmas')).filter(f=>f.endsWith('.lean')))
  copyFileSync(join(base,'lemmas',f),join(fc,f));
const header = readFileSync(join(base,'OverlapDisproof.lean'),'utf8')
  .match(/^\/-\nCopyright[\s\S]*?-\/\n/)![0];
const audit = header + `import OverlapDisproof

/-! Independent root-qualified target guard and axiom audit. -/

example : ¬ (_root_.OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2.H2) :=
  _root_.OMA.disproof

#print axioms Erdos396OverlapCompact.full_coverage
#print axioms OMA.disproof
`;
writeFileSync(join(fc,'OverlapDisproofAudit.lean'),audit);
console.log(JSON.stringify({fc,target,preparedDependencies:[...done],
  note:'Local research preparation only; official step-disproof gate is unchanged.'},null,2));
