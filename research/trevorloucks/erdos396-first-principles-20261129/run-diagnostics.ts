/** Reproduce bounded diagnostics and compare with the checked-in exact outputs.
 * Run from any cwd: bun /path/to/run-diagnostics.ts [--record]
 * No network, dependency installation, Lean build, or conjecture-wide search.
 */
import { readFileSync, writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { resolve } from 'node:path';
import { spawnSync } from 'node:child_process';
import { createHash } from 'node:crypto';
import { isDeepStrictEqual } from 'node:util';
const base=fileURLToPath(new URL('.',import.meta.url));
const sha=(s:string)=>createHash('sha256').update(s).digest('hex');
type Check={script:string,args?:string[],output:string,mode:'stdout'|'file'};
const checks:Check[]=[
 {script:'fresh/small_prime_counts.ts',output:'fresh/small_prime_counts_results.json',mode:'file'},
 {script:'fresh/alternative_routes_checks.ts',output:'fresh/alternative_routes_checks.json',mode:'file'},
 {script:'fresh/split_cubic_search.ts',args:['800'],output:'fresh/split_cubic_search_800.json',mode:'file'},
 {script:'conditional/composite-conductor.ts',output:'conditional/composite-conductor.json',mode:'stdout'},
 {script:'conditional/composite-conductor.ts',args:['--coefficients'],output:'conditional/coefficient-bands.json',mode:'stdout'},
 {script:'conditional/composite-conductor.ts',args:['--search'],output:'conditional/composite-coefficient-search.json',mode:'stdout'},
 {script:'conditional/coefficient-band-audit.ts',output:'conditional/coefficient-band-audit.json',mode:'stdout'},
 {script:'conditional/modulus-independent-check.ts',output:'conditional/modulus-independent-check.json',mode:'file'},
 {script:'conditional/cyclotomic-extension.ts',output:'conditional/cyclotomic-extension.json',mode:'stdout'},
 {script:'conditional/cyclotomic-extension-audit.ts',output:'conditional/cyclotomic-extension-audit.json',mode:'stdout'},
 {script:'analytic/audit-local-and-packing.ts',output:'analytic/local-and-packing-audit.json',mode:'stdout'},
 {script:'analytic/verify-order-obstruction.ts',output:'analytic/order-obstruction-verification.json',mode:'stdout'},
 {script:'analytic/cyclotomic-remainder-probe.ts',output:'analytic/cyclotomic-remainder-probe.json',mode:'stdout'},
 {script:'witnesses/profile-witnesses.ts',output:'witnesses/profiles.json',mode:'file'},
 {script:'witnesses/quadratic-structure.ts',output:'witnesses/quadratic-structure.json',mode:'file'},
];
const results=[];
for(const c of checks){
 const source=readFileSync(resolve(base,c.script),'utf8');
 const expectedText=readFileSync(resolve(base,c.output),'utf8');
 const expected=JSON.parse(expectedText);
 const start=performance.now();
 const p=spawnSync(process.execPath,[resolve(base,c.script),...(c.args??[])],{cwd:base,encoding:'utf8',timeout:60000,maxBuffer:16*1024*1024});
 if(p.error||p.status!==0)throw Error(`${c.script}: ${p.error??p.stderr??p.status}`);
 const observedText=c.mode==='stdout'?p.stdout:readFileSync(resolve(base,c.output),'utf8');
 const actual=JSON.parse(observedText);
 if(!isDeepStrictEqual(actual,expected))throw Error(`Output differs from reference: ${c.script} ${c.args??''}`);
 const entry={...c,sourceSha256:sha(source),referenceSha256:sha(expectedText),exitCode:p.status,durationMs:Math.round(performance.now()-start),result:'passed'};
 results.push(entry);console.log(`${c.script} ${(c.args??[]).join(' ')}: passed`);
}
const report={scope:'Bounded reproducible diagnostics; finite checks do not prove analytic limits or Erdős 396',checkedAt:new Date().toISOString(),runtime:process.version,bun:Bun.version,checks:results,allPassed:true};
if(process.argv.includes('--record'))writeFileSync(resolve(base,'validation/diagnostics.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({allPassed:true,checks:results.length,totalDurationMs:results.reduce((s,r)=>s+r.durationMs,0)}));
