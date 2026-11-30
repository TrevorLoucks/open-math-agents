import fs from 'node:fs';
import crypto from 'node:crypto';

function prime(n) {
  if(n<2) return false;
  for(let d=2;d*d<=n;d++) if(n%d===0) return false;
  return true;
}
function nextPrime(n) { while(!prime(n)) n++; return BigInt(n); }
function evalPoly(a,x) { let z=0n; for(let k=a.length-1;k>=0;k--)z=z*x+a[k]; return z; }
function legendre(n,p) { let z=0n; for(let q=p;q<=n;q*=p)z+=n/q; return z; }
function payment(n,p) { return legendre(2n*n,p)-2n*legendre(n,p); }
function valuation(n,p) { let z=0n; while(n%p===0n){n/=p;z++;} return z; }
function predicted(a) {
  let b=0,nu=0,r=0;
  for(let k=1;k<a.length;k++) {
    if(a[k]!==0n){ if(!r)r=k; b=a[k]<0n?1:0; }
    if(k<a.length-1)nu+=b;
  }
  return {nu,r};
}
let signedCases=0, zeroCarryObstructionCases=0;
for(let degree=1;degree<=5;degree++) {
  const total=5**(degree-1);
  for(let encoding=0;encoding<total;encoding++) for(const leading of [1n,2n]) {
    let z=encoding; const a=[0n];
    for(let k=1;k<degree;k++){a.push(BigInt(z%5-2));z=Math.floor(z/5);}
    a.push(leading);
    for(const H of [1n,2n,3n]) for(const offset of [0n,1n,2n,3n]) {
      a[0]=offset;
      let max=offset,pow=H;
      for(let k=1;k<a.length;k++,pow*=H){const abs=a[k]<0n?-a[k]:a[k]; if(abs*pow>max)max=abs*pow;}
      const p=nextPrime(Number(2n*max+5n));
      const n=evalPoly(a,H*p), want=predicted(a);
      if(n<=0n || payment(n,p)!==BigInt(want.nu) || valuation(n-offset,p)!==BigInt(want.r))
        throw new Error(JSON.stringify({a:a.map(String),H:String(H),p:String(p),n:String(n),want}));
      signedCases++;
      if(want.nu===0)zeroCarryObstructionCases++;
    }
  }
}
const cheb=[0n,0n,9n,0n,-24n,0n,16n];
const shifted=[1n,18n,105n,224n,216n,96n,16n];
let chebyshevCases=0;
for(let t=-30n;t<=30n;t++){
  const n=evalPoly(cheb,t);
  if(n!==t*t*(4n*t*t-3n)**2n || n-1n!==(t*t-1n)*(4n*t*t-1n)**2n || n!==evalPoly(shifted,t-1n))
    throw new Error('Chebyshev identity mismatch');
  chebyshevCases++;
}
let progressionCases=0;
for(let w=1;w<=12;w++)for(let L=1;L<=16;L++)for(let R=0;R<L;R++)for(let i=0;i<w;i++){
  const p=Number(nextPrime(2*Math.max(w,L)+3));
  let h=1;while((h*p+i-R)%L!==0)h++;
  const n=BigInt(i+h*p);
  if(h>L || payment(n,BigInt(p))!==0n || (n-BigInt(i))%BigInt(p)!==0n || Number(n%BigInt(L))!==R)
    throw new Error('Progression witness mismatch');
  progressionCases++;
}
const self=fs.readFileSync(new URL(import.meta.url));
const result={status:'passed',signedCases,zeroCarryObstructionCases,chebyshevCases,progressionCases,
  sourceSha256:crypto.createHash('sha256').update(self).digest('hex'),
  scope:'Finite exact validation only. Density and polynomial-divisibility theorems have written proofs.'};
console.log(JSON.stringify(result,null,2));
