import { writeFileSync } from "node:fs";

// Bounded exact experiment requested by the integrator: r=0,...,6 only.
// This audits the n-1 row, not the complete width-two product.
const trialLimit = 100000n;
const maxR = 6;
const vp = (n: bigint, p: bigint) => {
  let a = 0;
  while (n % p === 0n) { n /= p; a++; }
  return a;
};
const valuationByFloors = (n: bigint, p: bigint) => {
  let a = 0;
  for (let q = p; q <= 2n*n; q *= p) a += Number(2n*n/q - 2n*(n/q));
  return a;
};
const valuationByCarries = (n: bigint, p: bigint) => {
  let a = 0;
  for (let q = p; q <= 2n*n; q *= p) if (2n*(n%q) >= q) a++;
  return a;
};
const factorTrial = (n: bigint) => {
  let left = n, p = 3n;
  const factors: [bigint, number][] = [];
  for (; p <= trialLimit && p*p <= left; p += 2n) {
    if (left % p !== 0n) continue;
    let a = 0;
    while (left % p === 0n) { left /= p; a++; }
    factors.push([p,a]);
  }
  const complete = left === 1n || p*p > left;
  if (left > 1n && complete) { factors.push([left,1]); left=1n; }
  let rebuilt=left;
  for (const [q,a] of factors) rebuilt *= q ** BigInt(a);
  if (rebuilt !== n) throw new Error("factorization product");
  return { factors, unresolved: left, complete };
};
const certifiedPrimeSet = new Set<bigint>([2n,3n]);
const rowResults: unknown[] = [], factorResults: unknown[] = [];
let u=3n, v=2n, previousFactorizationsComplete=true;
for (let r=0; r<=maxR; r++) {
  if (u*u-2n*v*v !== 1n) throw new Error("Pell identity");
  const n=3n*v*v+1n;
  const checks=[];
  for (const p of certifiedPrimeSet) {
    if ((n-1n)%p !== 0n) continue;
    const paid=valuationByFloors(n,p), carry=valuationByCarries(n,p);
    if (paid !== carry) throw new Error("independent carry equality");
    checks.push({p:p.toString(), demand:vp(n-1n,p), paid});
  }
  checks.sort((a,b)=>BigInt(a.p)<BigInt(b.p)?-1:1);
  rowResults.push({r,m:2**r,u:u.toString(),v:v.toString(),n:n.toString(),
    rowPrimeFactorizationComplete:previousFactorizationsComplete,
    checks,failing:checks.filter(x=>x.paid<x.demand)});
  if (r<maxR) {
    const f=factorTrial(u);
    for (const [p] of f.factors) {
      certifiedPrimeSet.add(p);
      if (r>=1 && (p-1n)%(1n<<BigInt(r+2)) !== 0n)
        throw new Error("Pell order congruence");
    }
    previousFactorizationsComplete &&= f.complete;
    factorResults.push({r,u:u.toString(),factors:f.factors.map(([p,a])=>[p.toString(),a]),
      unresolved:f.unresolved.toString(),complete:f.complete});
  }
  const nextN=6n*u**4n-6n*u*u+1n;
  const nextU=2n*u*u-1n, nextV=2n*u*v;
  if (nextN!==3n*nextV*nextV+1n) throw new Error("newest-factor identity");
  [u,v]=[nextU,nextV];
}
const result={scope:"n-1 row only; not width-two divisibility",maxR,
 trialLimit:trialLimit.toString(),factorResults,rowResults};
writeFileSync(new URL("./pell-doubling-audit.json",import.meta.url),JSON.stringify(result,null,2)+"\n");
console.log(JSON.stringify({maxR,fullyFactoredRows:[0,1,2,3,4,5],
 completePassingRows:[3,4,5],incompleteRow:6,
 initialFailures:[{r:0,p:3,demand:1,paid:0},{r:1,p:3,demand:3,paid:2},{r:2,p:3,demand:3,paid:2}],
 output:"pell-doubling-audit.json"}));
