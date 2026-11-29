/** Stage the three new modules and their already-published dependency in a
 * pinned, already-prepared Formal Conjectures checkout. This installs nothing.
 * bun prepare-verification.ts /path/to/formal-conjectures [--check] [--record]
 */
import { readFileSync, writeFileSync, mkdirSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { resolve, dirname } from 'node:path';
import { spawnSync } from 'node:child_process';
import { createHash } from 'node:crypto';
const base=fileURLToPath(new URL('.',import.meta.url));
const args=process.argv.slice(2), target=args.find(x=>!x.startsWith('--'));
if(!target)throw Error('Pass the existing Formal Conjectures checkout path.');
if(args.includes('--record')&&!args.includes('--check'))throw Error('--record requires --check');
const fc=resolve(target);
const pins={formalConjectures:'9097e2f90e66d2f6244209cb1c07f7120d17ec53',mathlib:'0df444a360eaa60ab8c11dca51a86af692955474',toolchain:'leanprover/lean4:v4.33.1'};
function run(cmd:string[],cwd=fc,timeout=60000){
 const start=performance.now(),p=spawnSync(cmd[0],cmd.slice(1),{cwd,encoding:'utf8',timeout,maxBuffer:8*1024*1024});
 if(p.error||p.status!==0)throw Error(`${cmd.join(' ')}: ${p.error??p.stderr??p.status}\n${p.stdout}`);
 return {stdout:p.stdout,durationMs:Math.round(performance.now()-start)};
}
for(const [path,pin] of [[fc,pins.formalConjectures],[resolve(fc,'.lake/packages/mathlib'),pins.mathlib]]){
 const got=run(['git','rev-parse','HEAD'],path).stdout.trim();if(got!==pin)throw Error(`Unexpected source pin in ${path}: ${got}`);
}
if(readFileSync(resolve(fc,'lean-toolchain'),'utf8').trim()!==pins.toolchain)throw Error('Wrong Lean toolchain');
const sha=(s:string)=>createHash('sha256').update(s).digest('hex');
const modules=[
 {name:'PrimePowerOffsets',source:'../erdos396-20261129/PrimePowerOffsets.lean',dependency:true},
 {name:'PeriodicCoefficientCarry',source:'conditional/PeriodicCoefficientCarry.lean',dependency:false},
 {name:'SuccessorProductCounterexample',source:'fresh/SuccessorProductCounterexample.lean',dependency:false},
 {name:'PrimePowerWindowBarrier',source:'lemmas/PrimePowerWindowBarrier.lean',dependency:false},
];
function stage(name:string,body:string){
 const path=resolve(fc,`FirstPrinciplesCheck/${name}.lean`);mkdirSync(dirname(path),{recursive:true});
 if(existsSync(path)&&readFileSync(path,'utf8')!==body)throw Error(`Refusing to replace different staged source: ${path}`);
 writeFileSync(path,body);
}
const exports=[
 'Erdos396PeriodicCoefficient.carry_of_inverse_period',
 'Erdos396PeriodicCoefficient.carry_of_divisible_perturbation',
 'Erdos396PeriodicCoefficient.finite_periodic_carries',
 'Erdos396PeriodicCoefficient.prime_power_dvd_of_periodic_coefficient',
 'Erdos396SuccessorProduct.starting_value_good',
 'Erdos396SuccessorProduct.rejecting_valuation_23',
 'Erdos396SuccessorProduct.rejecting_valuation_43',
 'Erdos396SuccessorProduct.transformed_value_bad',
 'Erdos396SuccessorProduct.recurrence_counterexample',
 'Erdos396SuccessorProduct.recurrence_not_preserving',
 'Erdos396PrimePowerWindow.cofactor_lower_bound',
 'Erdos396PrimePowerWindow.prime_power_square_bound',
 'Erdos396PrimePowerWindow.prime_power_component_of_window',
];
const sourceHashes=modules.map(m=>{
 const original=readFileSync(resolve(base,m.source),'utf8');
 const staged=original.replace(/^import PrimePowerOffsets$/m,'import FirstPrinciplesCheck.PrimePowerOffsets');
 stage(m.name,staged);
 return {...m,sha256:sha(original),stagedSha256:sha(staged)};
});
const audit=modules.filter(m=>!m.dependency).map(m=>`import FirstPrinciplesCheck.${m.name}`).join('\n')+'\n\n'+exports.map(n=>`#print axioms ${n}`).join('\n')+'\n';
stage('Audit',audit);
console.log(JSON.stringify({stagedModules:sourceHashes,pins,publicTheorems:exports.length},null,2));
if(args.includes('--check')){
 const checks=[];
 mkdirSync(resolve(fc,'.lake/build/lib/lean/FirstPrinciplesCheck'),{recursive:true});
 for(const m of modules){
  const result=run(['lake','env','lean','-DwarningAsError=true','-o',`.lake/build/lib/lean/FirstPrinciplesCheck/${m.name}.olean`,`FirstPrinciplesCheck/${m.name}.lean`]);
  checks.push({module:m.name,exitCode:0,durationMs:result.durationMs});console.log(`${m.name}: checked`);
 }
 const result=run(['lake','env','lean','-DwarningAsError=true','FirstPrinciplesCheck/Audit.lean']);
 const audited=[...result.stdout.matchAll(/'([^']+)' depends on axioms: \[([^\]]*)\]/g)].map(m=>({theorem:m[1],axioms:m[2].split(',').map(x=>x.trim())}));
 if(audited.length!==exports.length||exports.some(n=>!audited.some(a=>a.theorem===n)))throw Error('Missing axiom audit');
 for(const a of audited)if(a.axioms.some(x=>!['propext','Classical.choice','Quot.sound'].includes(x)))throw Error(`Unexpected axiom in ${a.theorem}`);
 const report={scope:'Three new Lean modules and thirteen public theorem audits; joint analytic theorem is not formalized',checkedAt:new Date().toISOString(),pins,sourceHashes,checks,audit:{durationMs:result.durationMs,theorems:audited},allPassed:true};
 if(args.includes('--record'))writeFileSync(resolve(base,'validation/reproduction-lean.json'),JSON.stringify(report,null,2)+'\n');
 console.log(JSON.stringify({allPassed:true,compiledModules:checks.length,newPublicTheoremsAudited:audited.length}));
}
