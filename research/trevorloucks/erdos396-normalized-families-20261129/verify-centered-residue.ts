import { createHash } from 'node:crypto';
import { existsSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const arg = process.argv.slice(2).find(x => !x.startsWith('--'));
if (!arg) throw new Error('Usage: bun verify-centered-residue.ts /path/to/prepared/formal-conjectures [--record]');
const fc = resolve(arg);
const pins = {
  formalConjectures: '9097e2f90e66d2f6244209cb1c07f7120d17ec53',
  mathlib: '0df444a360eaa60ab8c11dca51a86af692955474',
  toolchain: 'leanprover/lean4:v4.33.1',
};
function run(cmd: string[], cwd=fc) {
  const start=Date.now();
  const z=Bun.spawnSync({cmd,cwd,stdout:'pipe',stderr:'pipe'});
  const stdout=new TextDecoder().decode(z.stdout);
  const stderr=new TextDecoder().decode(z.stderr);
  if(z.exitCode!==0) throw new Error(cmd.join(' ')+'\n'+stdout+'\n'+stderr);
  return {stdout,stderr,exitCode:z.exitCode,durationMs:Date.now()-start};
}
function hash(s: string) { return createHash('sha256').update(s).digest('hex'); }
if(run(['git','rev-parse','HEAD']).stdout.trim()!==pins.formalConjectures)throw new Error('Unexpected Formal Conjectures revision');
if(run(['git','rev-parse','HEAD'],resolve(fc,'.lake/packages/mathlib')).stdout.trim()!==pins.mathlib)throw new Error('Unexpected Mathlib revision');
if(readFileSync(resolve(fc,'lean-toolchain'),'utf8').trim()!==pins.toolchain)throw new Error('Unexpected Lean toolchain');
const stage=resolve(fc,'SignedTaylorCheck');
mkdirSync(stage,{recursive:true});
mkdirSync(resolve(fc,'.lake/build/lib/lean/SignedTaylorCheck'),{recursive:true});
const sources=[];
for(const name of ['CenteredResidueCarry.lean','CenteredResidueAudit.lean']){
  const source=readFileSync(resolve(here,name),'utf8');
  const staged=resolve(stage,name);
  if(existsSync(staged)&&readFileSync(staged,'utf8')!==source)throw new Error('Conflicting staged source: '+staged);
  writeFileSync(staged,source);
  sources.push({name,sourceSha256:hash(source),stagedSha256:hash(readFileSync(staged,'utf8'))});
}
const commands=[
  ['lake','env','lean','-DwarningAsError=true','-o','.lake/build/lib/lean/SignedTaylorCheck/CenteredResidueCarry.olean','SignedTaylorCheck/CenteredResidueCarry.lean'],
  ['lake','env','lean','-DwarningAsError=true','SignedTaylorCheck/CenteredResidueAudit.lean'],
];
const checks=[];let audit='';
for(const command of commands){const z=run(command);checks.push({command,exitCode:z.exitCode,durationMs:z.durationMs});audit+=z.stdout;}
const axiomAudits=[...audit.matchAll(/'([^']+)' depends on axioms:\s*\[([^\]]*)\]/g)]
  .map(m=>({theorem:m[1],axioms:m[2].split(',').map(a=>a.trim())}));
if(axiomAudits.length!==2||axiomAudits.some(x=>x.axioms.some(a=>!['propext','Classical.choice','Quot.sound'].includes(a))))
  throw new Error('Unexpected axiom audit: '+audit);
const receipt={scope:'Two local exact carry/count equivalences. Taylor coefficient bounds and density claims remain written proofs.',
  checkedAt:new Date().toISOString(),pins,sources,checks,axiomAudits,allPassed:true};
if(process.argv.includes('--record'))writeFileSync(resolve(here,'centered-residue-lean-receipt.json'),JSON.stringify(receipt,null,2)+'\n');
console.log(JSON.stringify({allPassed:true,sources:sources.length,theorems:axiomAudits.length}));
