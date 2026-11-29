// Exact first-principles checks for the companion research report.
// Run with Bun. All rational operations below use normalized BigInt pairs.
import { writeFileSync } from 'node:fs';
type Q = {n: bigint, d: bigint};
const gcd=(a:bigint,b:bigint):bigint=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b];}return a;};
const q=(n:bigint,d=1n):Q=>{if(!d)throw Error('zero denominator');if(d<0n){n=-n;d=-d;}const g=gcd(n,d);return {n:n/g,d:d/g};};
const add=(a:Q,b:Q)=>q(a.n*b.d+b.n*a.d,a.d*b.d);
const mul=(a:Q,b:Q)=>q(a.n*b.n,a.d*b.d);
const eq=(a:Q,b:Q)=>a.n===b.n&&a.d===b.d;
const B:bigint[]=[1n];for(let n=1;n<=80;n++)B[n]=B[n-1]*2n*BigInt(2*n-1)/BigInt(n);
const choose=(n:number,k:number)=>{let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n-j+1)/BigInt(j);return c;};
const fact=(n:number)=>{let f=1n;for(let j=2;j<=n;j++)f*=BigInt(j);return f;};
const sqrt:Q[]=Array.from({length:81},(_,n)=>n===0?q(1n):q(-2n*B[n-1],BigInt(n)));
const log:Q[]=Array.from({length:81},(_,n)=>n===0?q(0n):q(B[n],2n*BigInt(n)));
let logIdentityCases=0;
const denominatorPrimeChecks:number[]=[];
for(let k=0;k<=10;k++){
  const L:Q[]=Array.from({length:k+1},()=>q(0n));
  const R:Q[]=Array.from({length:Math.max(1,k)},()=>q(0n));
  for(let r=0;r<=k;r++){
    const sign=(k-r)%2?-1n:1n;
    L[r]=q(2n*sign*choose(k,r)*B[r],fact(k));
    for(let j=1;j<=r;j++)R[r-j]=add(R[r-j],q(-sign*choose(k,r)*B[r],fact(k)*BigInt(j)*B[j]));
  }
  for(const c of [...L,...R]){
    let d=c.d;for(let p=2n;p*p<=d;p++)if(d%p===0n){if(p>BigInt(Math.max(2,2*k)))throw Error('unexpected coefficient prime');while(d%p===0n)d/=p;}
    if(d>BigInt(Math.max(2,2*k)))throw Error('unexpected final coefficient prime');
  }
  denominatorPrimeChecks.push(k);
  for(let n=k+1;n<=80;n++){
    let rhs=q(0n);
    for(let r=0;r<L.length;r++)rhs=add(rhs,mul(L[r],log[n-r]));
    for(let r=0;r<R.length;r++)rhs=add(rhs,mul(R[r],sqrt[n-r]));
    let falling=1n;for(let r=0;r<=k;r++)falling*=BigInt(n-r);
    if(!eq(rhs,q(B[n],falling)))throw Error('log formula failed k='+k+' n='+n);
    logIdentityCases++;
  }
}
const factor=(n:number):[number,number][]=>{const out:[number,number][]=[];for(let p=2;p*p<=n;p++)if(n%p===0){let e=0;while(n%p===0){n/=p;e++;}out.push([p,e]);}if(n>1)out.push([n,1]);return out;};
const digits=(n:number,p:number)=>{const out:number[]=[];while(n){out.push(n%p);n=Math.floor(n/p);}return out;};
const carries=(n:number,p:number)=>{let incoming=0,count=0;while(n||incoming){const x=n%p;const z=2*x+incoming;incoming=z>=p?1:0;count+=incoming;n=Math.floor(n/p);}return count;};
const cutValuation=(n:number,p:number)=>{let count=0;for(let pp=p;pp<=2*n;pp*=p)if(2*(n%pp)>=pp)count++;return count;};
const good=(n:number)=>factor(n).every(([p,e])=>carries(n,p)>=e);
const rejects=(n:number)=>factor(n).filter(([p,e])=>carries(n,p)<e).map(([p,e])=>({p,e,valuation:carries(n,p),digitsLittleEndian:digits(n,p)}));
let firstRecurrenceFailure:unknown;
for(let m=1;m<=2000;m++)if(good(m)&&!good(m*(m+1))){firstRecurrenceFailure={m,n:m*(m+1),start:factor(m).map(([p,e])=>({p,e,valuation:carries(m,p)})),rejects:rejects(m*(m+1))};break;}
if((firstRecurrenceFailure as {m:number}).m!==988)throw Error('first recurrence failure changed');
let independentCarryCases=0;
for(let n=1;n<=5000;n++)for(const p of [2,3,5,7,11,13,19,23,43]){
  if(carries(n,p)!==cutValuation(n,p))throw Error('carry implementations differ');independentCarryCases++;
}
let negativeCoefficientCases=0;
for(let p=3;p<=200;p+=4)if(factor(p).length===1&&factor(p)[0][1]===1){
  const h=(p-3)/4,x=p*(p+1)/2,n=x*(x-1);
  if(carries(n,p)!==0||n/p!==(h+1)*p*p+h*p+(2*h+1))throw Error('negative coefficient family failed');negativeCoefficientCases++;
}
const result={logIdentityCases,denominatorPrimeChecks,firstRecurrenceFailure,independentCarryCases,negativeCoefficientCases};
writeFileSync(new URL('./alternative_routes_checks.json', import.meta.url),JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result));
