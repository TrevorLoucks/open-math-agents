// Exact exploratory Aurifeuillian calculations. No unproved primality assumptions.
const gcd=(a:bigint,b:bigint):bigint=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};
class Q {
 n:bigint; d:bigint;
 constructor(n:bigint|number,d:bigint|number=1n){this.n=BigInt(n);this.d=BigInt(d);if(this.d===0n)throw Error('zero denominator');if(this.d<0n){this.d=-this.d;this.n=-this.n}let g=gcd(this.n,this.d);this.n/=g;this.d/=g}
 add(b:Q){return new Q(this.n*b.d+b.n*this.d,this.d*b.d)}
 mul(b:Q){return new Q(this.n*b.n,this.d*b.d)}
 neg(){return new Q(-this.n,this.d)}
 div(b:Q){return new Q(this.n*b.d,this.d*b.n)}
}
const z=()=>new Q(0);const one=()=>new Q(1);
function trim(a:Q[]){while(a.length>1&&!a.at(-1)!.n)a.pop();return a}
function mul(a:Q[],b:Q[]){const r=Array.from({length:a.length+b.length-1},z);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]=r[i+j].add(a[i].mul(b[j]));return trim(r)}
function divrem(a:Q[],b:Q[]){const r=a.slice(),q=Array.from({length:Math.max(1,a.length-b.length+1)},z);while(r.length>=b.length&&r.at(-1)!.n){const i=r.length-b.length,c=r.at(-1)!.div(b.at(-1)!);q[i]=c;for(let j=0;j<b.length;j++)r[i+j]=r[i+j].add(c.mul(b[j]).neg());trim(r)}return {q:trim(q),r:trim(r)}}
function pf(n:number){const out:number[]=[];for(let p=2;p*p<=n;p++)if(n%p===0){out.push(p);while(n%p===0)n/=p}if(n>1)out.push(n);return out}
function phi(n:number){let r=n;for(const p of pf(n))r=r/p*(p-1);return r}
function jacobi(a:number,n:number){a=((a%n)+n)%n;let t=1;while(a){while(a%2===0){a/=2;if(n%8===3||n%8===5)t=-t} [a,n]=[n,a];if(a%4===3&&n%4===3)t=-t;a%=n}return n===1?t:0}
function ramanujan(d:number,h:number){let r=1;for(const p of pf(d))r*=h%p===0?p-1:-1;return r}
const cycCache=new Map<number,Q[]>();
function cyclo(n:number):Q[]{if(cycCache.has(n))return cycCache.get(n)!;let f=Array.from({length:n+1},z);f[0]=new Q(-1);f[n]=one();for(let e=1;e<n;e++)if(n%e===0){const v=divrem(f,cyclo(e));if(v.r.some(x=>x.n))throw Error('cyclotomic division');f=v.q}cycCache.set(n,f);return f}
function aurifeuillian(d:number){const deg=phi(d),es:Q[]=[one()],ss:Q[]=[z()];for(let k=1;k<=deg;k++){const h=Math.floor(k/2),den=BigInt(-d)**BigInt(h);ss[k]=k%2?new Q(-jacobi(k,d),den):new Q(ramanujan(d,h),den);let e=z();for(let i=1;i<=k;i++)e=e.add(es[k-i].mul(ss[i]).mul(new Q(i%2?1:-1)));es[k]=e.div(new Q(k))}const lc=BigInt(d)**BigInt(deg/2),f=es.map(x=>x.mul(new Q(lc))).reverse();if(f.some(x=>x.d!==1n))throw Error('nonintegral Aurifeuillian coefficient');const g=f.map((x,i)=>i%2?x.neg():x),fg=mul(f,g),target=Array.from({length:2*deg+1},z);const base=cyclo(2*d);for(let i=0;i<base.length;i++)target[2*i]=base[i].mul(new Q(BigInt(d)**BigInt(i)));if(fg.length!==target.length||fg.some((x,i)=>x.n!==target[i].n||x.d!==target[i].d))throw Error('factor identity failed');return {f,g,deg}}
function evalMod(f:Q[],y:bigint,m:bigint){let r=0n;for(let i=f.length-1;i>=0;i--){if(f[i].d!==1n)throw Error('nonintegral quotient');r=(r*y+f[i].n)%m}return(r+m)%m}
function fastQuotient(d:number){
 const h=d-phi(d),max=2*h+1,beta:bigint[]=[1n],sigma:bigint[]=[0n],D=BigInt(d);
 for(let n=1;n<=max;n++){
  const j=Math.floor(n/2),sign=j%2?-1:1;
  sigma[n]=BigInt(n%2?-sign*jacobi(n,d):sign*ramanujan(d,j));
  let sum=0n;
  for(let k=1;k<=n;k++)sum+=BigInt(k%2?-2:2)*sigma[k]*beta[n-k]*(n%2===0&&k%2===1?D:1n);
  if(sum%BigInt(n))throw Error('scaled recurrence not integral at '+d+','+n);
  beta[n]=sum/BigInt(n);
 }
 const q=beta.slice(0,2*h+1).map((b,j)=>new Q(b*D**BigInt(h+1-Math.floor(j/2)))).reverse();
 let A=0n,B=0n;
 for(let r=0;r<=h;r++)A+=BigInt((h-r)%2?-1:1)*beta[2*r];
 for(let r=0;r<h;r++)B+=BigInt((h-r-1)%2?-1:1)*beta[2*r+1];
 A*=D;B*=D*D;
 return {q,leadingRSign:beta[max]>0n?1:beta[max]<0n?-1:0,h,A,B};
}
if(Bun.argv.includes('--search')){
 const out=[];
 for(const [M,y,a,L] of [[72,13,23,4],[360,61,119,5],[720,7,191,6]]){
  const maxIndex=400,hCap=600,counts={tested:0,nonsquarefree:0,lowTotient:0,degreeSkipped:0,good:0,bad:0},hits:any[]=[],run:any[]=[];
  for(let i=0;i<maxIndex;i++){
   const d=a+M*i,fac=pf(d),ph=phi(d),h=d-ph;let good=false,row:any={i,d,primeFactors:fac};
   if(fac.some(p=>d%(p*p)===0))counts.nonsquarefree++;
   else if(3*ph<=2*d)counts.lowTotient++;
   else if(h>hCap)counts.degreeSkipped++;
   else {
    const v=fastQuotient(d),mod=BigInt(M),u=((v.A+v.B*BigInt(y))%mod+mod)%mod,w=((v.A-v.B*BigInt(y))%mod+mod)%mod;
    if(u!==evalMod(v.q,BigInt(y),mod)||w!==evalMod(v.q,BigInt(-y),mod))throw Error('reduced quotient mismatch');
    good=2n*u>mod&&2n*w>mod;row={...row,h,u:String(u),v:String(w)};counts.tested++;counts[good?'good':'bad']++;
   }
   if(good)run.push(row);else run.length=0;
   if(run.length>=L){const tail=run.slice(-L);if(tail.some(r=>r.primeFactors.length>1))hits.push({startIndex:i-L+1,coefficients:tail});}
  }
  out.push({M,y,a,L,maxIndex,hCap,counts,hits});
 }
 console.log(JSON.stringify({scope:'Bounded coefficient-band search; skipped rows are unknown, no main #396 witnesses',out},null,2));
}else if(Bun.argv.includes('--coefficients')){
 const out=[];
 for(const [M,y,a,L] of [[10320,7,3791,4],[59040,11,7319,4],[114360,13,34511,4]]){
  for(let j=0;j<L;j++){
   const d=a+M*j,fac=pf(d);if(fac.some(p=>d%(p*p)===0)){out.push({M,y,d,j,squarefree:false});continue;}
   const h=d-phi(d);if(h>3000){out.push({M,y,d,j,squarefree:true,primeFactors:fac,h,skipped:'h>3000'});continue;}
   const v=fastQuotient(d),u=evalMod(v.q,BigInt(y),BigInt(M)),w=evalMod(v.q,BigInt(-y),BigInt(M));
   const goodL=2n*u>BigInt(M)||(2n*u===BigInt(M)&&v.leadingRSign>0)||(u===0n&&v.leadingRSign<0);
   const goodR=2n*w>BigInt(M)||(2n*w===BigInt(M)&&v.leadingRSign<0)||(w===0n&&v.leadingRSign>0);
   out.push({M,y,d,j,squarefree:true,primeFactors:fac,h,leadingRSign:v.leadingRSign,u:String(u),v:String(w),good:goodL&&goodR,reducedA:String(v.A),reducedB:String(v.B),reducedBandChecked:((v.A+v.B*BigInt(y))%BigInt(M)+BigInt(M))%BigInt(M)===u});
  }
 }
 console.log(JSON.stringify({scope:'Exact top-factor quotient bands only; skipped conductors explicit',out},null,2));
}else{
const rows=[];
for(const d of [3,7,11,15,35,39,55,87,95,119,143]){
 const {f,g,deg}=aurifeuillian(d),n=Array.from({length:2*d+1},z);n[0]=new Q(d);n[2*d]=new Q(BigInt(d)**BigInt(d+1));
 const dl=divrem(n,mul(f,f)),dm=divrem(n,mul(g,g)),fast=fastQuotient(d);
 if(fast.q.length!==dl.q.length||fast.q.some((x,i)=>x.n!==dl.q[i].n||x.d!==dl.q[i].d))throw Error('independent quotient mismatch at '+d);
 if(dl.q.some(x=>x.d!==1n)||dm.q.some(x=>x.d!==1n))throw Error('nonintegral quotient at '+d);
 const samples=[];
 for(let y=1;y<=15;y+=2)for(let M=4;M<=5000;M+=4){if((d*y*y+1)%M)continue;const u=evalMod(dl.q,BigInt(y),BigInt(M)),v=evalMod(dm.q,BigInt(y),BigInt(M));const goodL=2n*u>BigInt(M)||(2n*u===BigInt(M)&&dl.r.at(-1)!.n>0n)||(u===0n&&dl.r.at(-1)!.n<0n);const goodM=2n*v>BigInt(M)||(2n*v===BigInt(M)&&dm.r.at(-1)!.n>0n)||(v===0n&&dm.r.at(-1)!.n<0n);if(goodL&&goodM)samples.push({y,M,u:String(u),v:String(v),a:d%M,lowerHalf:2*(d%M)<M});}
 rows.push({d,primeFactors:pf(d),degree:deg,totientRatio:[deg,d],identityChecked:true,quotientDegree:dl.q.length-1,remainderDegree:dl.r.length-1,leadingRSign:dl.r.at(-1)!.n>0n?1:-1,integralQuotients:true,goodBandExamples:samples.slice(0,8),goodBandExamplesWithLowerCoefficient:samples.filter(s=>s.lowerHalf).slice(0,8),countGoodBands:samples.length,reducedA:String(fast.A),reducedB:String(fast.B),Adivd2:String(fast.A/BigInt(d*d)),Bdivd2:String(fast.B/BigInt(d*d))});
}
console.log(JSON.stringify({scope:'Finite exact polynomial identities and quotient-band tests, not a theorem for arbitrary conductors',rows},null,2));
}
