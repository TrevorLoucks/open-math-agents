/** Reproduce the five Lean exports in an existing pinned checkout.
 * bun prepare-verification.ts /path/to/formal-conjectures [--check] [--record]
 * Installs nothing and uses a separate CarryPhaseCheck module directory.
 */
import{readFileSync,writeFileSync,mkdirSync,existsSync}from"node:fs";
import{resolve,dirname}from"node:path";import{fileURLToPath}from"node:url";
import{spawnSync}from"node:child_process";import{createHash}from"node:crypto";
const base=fileURLToPath(new URL(".",import.meta.url)),args=process.argv.slice(2),target=args.find(x=>!x.startsWith("--"));
if(!target)throw Error("Pass an existing Formal Conjectures checkout");
if(args.includes("--record")&&!args.includes("--check"))throw Error("--record requires --check");
const fc=resolve(target),stage="CarryPhaseCheck";
const pins={formalConjectures:"9097e2f90e66d2f6244209cb1c07f7120d17ec53",mathlib:"0df444a360eaa60ab8c11dca51a86af692955474",toolchain:"leanprover/lean4:v4.33.1"};
function run(a:string[],cwd=fc){const start=performance.now(),p=spawnSync(a[0],a.slice(1),{cwd,encoding:"utf8",timeout:60000,maxBuffer:2**20});if(p.error||p.status!==0)throw Error(JSON.stringify({command:a,exit:p.status,error:p.error?.message,stdout:p.stdout,stderr:p.stderr}));return{stdout:p.stdout,durationMs:Math.round(performance.now()-start)}}
for(const [dir,pin] of [[fc,pins.formalConjectures],[resolve(fc,".lake/packages/mathlib"),pins.mathlib]])if(run(["git","rev-parse","HEAD"],dir).stdout.trim()!==pin)throw Error("Unexpected source pin: "+dir);
if(readFileSync(resolve(fc,"lean-toolchain"),"utf8").trim()!==pins.toolchain)throw Error("Unexpected Lean toolchain");
const modules=[
{name:"Constructive396CyclotomicDegreeBarrier",source:"../erdos396-extended-20261129/lemmas/Constructive396CyclotomicDegreeBarrier.lean",dependency:true},
{name:"SignIndependentRemainder",source:"cofactor/SignIndependentRemainder.lean",dependency:false},
{name:"ResiduePhaseCarry",source:"algebra/ResiduePhaseCarry.lean",dependency:false},
{name:"Audit",source:"algebra/Audit.lean",audit:true},
];
const exports=[
"Constructive396.binomial_remainder_degree_barrier_of_ne_constant",
"Constructive396.binomial_remainder_half_degree_barrier_of_ne_constant",
"Erdos396ResiduePhase.carry_of_inverse_phase",
"Erdos396ResiduePhase.finite_inverse_phase_carries",
"Erdos396ResiduePhase.prime_power_dvd_of_inverse_phase_carries",
];
const hash=(s:string)=>createHash("sha256").update(s).digest("hex");
const sources=modules.map(m=>{const original=readFileSync(resolve(base,m.source),"utf8"),staged=original.replace(/^import (Constructive396CyclotomicDegreeBarrier|SignIndependentRemainder|ResiduePhaseCarry)$/gm,"import "+stage+".$1"),dest=resolve(fc,stage,m.name+".lean");mkdirSync(dirname(dest),{recursive:true});if(existsSync(dest)&&readFileSync(dest,"utf8")!==staged)throw Error("Different staged source already exists: "+dest);writeFileSync(dest,staged);return{...m,sourceSha256:hash(original),stagedSha256:hash(staged)}});
console.log(JSON.stringify({pins,stagedModules:sources.map(x=>x.name),newPublicTheorems:exports.length}));
if(args.includes("--check")){
 mkdirSync(resolve(fc,".lake/build/lib/lean",stage),{recursive:true});
 const checks=[];let output="";
 for(const m of modules){const command=["lake","env","lean","-DwarningAsError=true"];if(!m.audit)command.push("-o",".lake/build/lib/lean/"+stage+"/"+m.name+".olean");command.push(stage+"/"+m.name+".lean");const r=run(command);checks.push({module:m.name,exitCode:0,durationMs:r.durationMs});if(m.audit)output=r.stdout;console.log(m.name+": checked");}
 const audits=[...output.matchAll(/'([^']+)' depends on axioms: \[([^\]]*)\]/g)].map(m=>({theorem:m[1],axioms:m[2].split(",").map(x=>x.trim())}));
 if(audits.length!==exports.length||exports.some(n=>!audits.some(a=>a.theorem===n))||audits.some(a=>a.axioms.some(x=>!["propext","Classical.choice","Quot.sound"].includes(x))))throw Error("Unexpected axiom audit: "+output);
 const report={scope:"Five kernel-checked local arithmetic and degree-barrier theorems. Spectral, sieve and density arguments remain written mathematics.",checkedAt:new Date().toISOString(),pins,sources,checks,axiomAudits:audits,allPassed:true};
 if(args.includes("--record"))writeFileSync(resolve(base,"validation/lean-reproduction.json"),JSON.stringify(report,null,2)+"\n");
 console.log(JSON.stringify({allPassed:true,newPublicTheoremsAudited:audits.length}));
}
