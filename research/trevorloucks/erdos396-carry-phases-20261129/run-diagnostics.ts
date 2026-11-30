/** Run the thirteen bounded exact diagnostics and compare the mathematical outputs.
 * bun run-diagnostics.ts [--record]
 * This is neither an unbounded witness search nor a proof of an asymptotic claim.
 */
import{readFileSync,writeFileSync}from"node:fs";import{resolve}from"node:path";
import{fileURLToPath}from"node:url";import{spawnSync}from"node:child_process";
import{createHash}from"node:crypto";
const base=fileURLToPath(new URL(".",import.meta.url));
const jobs=[
["conductors/proper-factor-powers.ts","conductors/proper-factor-powers.json",false],
["conductors/quartic-criterion-probe.ts","conductors/quartic-criterion-probe.json",false],
["conductors/direct-power-audit.ts","conductors/direct-power-audit.json",false],
["conductors/normalized-all-factor-screen.ts","conductors/normalized-all-factor-screen.json",false],
["conductors/top-quotient-values.ts","conductors/top-quotient-values.json",false],
["conductors/rough-top-audit.ts","conductors/rough-top-audit.json",true],
["conductors/normalized-and-hermite-audit.ts","conductors/normalized-and-hermite-audit.json",false],
["conductors/cofactor-positivity-check.ts","conductors/cofactor-positivity-check.json",false],
["analytic/check_cofactor_obstruction.ts","analytic/cofactor_obstruction_checks.json",false],
["analytic/check_linear_phase.ts","analytic/linear_phase_checks.json",false],
["cofactor/carry-block-audit.ts","cofactor/carry-block-audit.json",true],
["cofactor/pell-doubling-audit.ts","cofactor/pell-doubling-audit.json",true],
["algebra/eventual-remainder-diagnostics.ts","algebra/eventual-remainder-diagnostics.json",true],
] as const;
const ignored=new Set(["elapsedMs","peakRSSBytes","durationMs","checkedAt","createdAt"]);
function canonical(x:any):any{if(Array.isArray(x))return x.map(canonical);if(x&&typeof x==="object")return Object.fromEntries(Object.keys(x).sort().filter(k=>!ignored.has(k)).map(k=>[k,canonical(x[k])]));return x}
const digest=(s:string)=>createHash("sha256").update(s).digest("hex");
const checks=[];
for(const [script,json,selfWrites]of jobs){
 const expected=JSON.parse(readFileSync(resolve(base,json),"utf8"));
 const start=performance.now(),p=spawnSync("bun",[resolve(base,script)],{cwd:base,encoding:"utf8",timeout:60000,maxBuffer:8*2**20});
 if(p.error||p.status!==0)throw Error(JSON.stringify({script,status:p.status,error:p.error?.message,stderr:p.stderr,stdout:p.stdout.slice(-2000)}));
 const actual=selfWrites?JSON.parse(readFileSync(resolve(base,json),"utf8")):JSON.parse(p.stdout);
 if(JSON.stringify(canonical(expected))!==JSON.stringify(canonical(actual)))throw Error("Mathematical output mismatch: "+script);
 const mathematicalSha256=digest(JSON.stringify(canonical(actual)));
 checks.push({script,sourceSha256:digest(readFileSync(resolve(base,script),"utf8")),mathematicalSha256,exitCode:0,durationMs:Math.round(performance.now()-start)});
 console.log(script+": exact output matched");
}
const report={checkedAt:new Date().toISOString(),scope:"Thirteen fixed bounded diagnostics; timing/RSS excluded from exact comparison; no infinite or asymptotic theorem verified by enumeration",checks,allPassed:true};
if(process.argv.includes("--record"))writeFileSync(resolve(base,"validation/diagnostic-reproduction.json"),JSON.stringify(report,null,2)+"\n");
console.log(JSON.stringify({allPassed:true,diagnostics:checks.length}));
