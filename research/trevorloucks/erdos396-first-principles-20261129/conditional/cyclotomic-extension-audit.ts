// Independent bounded polynomial audit: construct Phi_{2e} by exact division,
// then compute Euclidean remainders. No inverse-series routine is reused.
type P=bigint[];
const trim=(a:P)=>{while(a.length>1&&a.at(-1)===0n)a.pop();return a};
function mul(a:P,b:P){let c=Array<bigint>(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}
function divrem(a:P,b:P){let r=[...a],q=Array<bigint>(Math.max(1,a.length-b.length+1)).fill(0n);for(let i=r.length-b.length;i>=0;i--){const c=r[i+b.length-1];q[i]=c;for(let j=0;j<b.length;j++)r[i+j]-=c*b[j]}return{q:trim(q),r:trim(r)}}
const cache=new Map<number,P>();
function F(e:number):P{if(cache.has(e))return cache.get(e)!;let a=Array<bigint>(e+1).fill(0n);a[0]=a[e]=1n;for(let d=1;d<e;d++)if(e%d===0){const v=divrem(a,F(d));if(v.r.some(x=>x))throw Error('nonexact cyclotomic division');a=v.q}cache.set(e,a);return a}
function N(e:number){let a=Array<bigint>(e+1).fill(0n);a[0]=a[e]=1n;return a}
function summary(a:P){return{degree:a.length-1,leadingCoefficient:String(a.at(-1))}}
const base=[];for(const e of [1,3,5,11,15,33,55,165]){const f=F(e),q=divrem(N(e),f).q,h=divrem(mul(q,q),f).r,j=e===165?2:3;let fj=[1n];for(let k=0;k<j;k++)fj=mul(fj,f);const r=divrem(N(165),fj).r;if(r.at(-1)!>=0n)throw Error('bad base remainder');base.push({e,phi:f.length-1,H:summary(h),j,remainderOfX165Plus1:summary(r)})}
const failedUniformH=[195,385].map(e=>{const f=F(e),q=divrem(N(e),f).q,h=divrem(mul(q,q),f).r;return{e,H:summary(h)}});
console.log(JSON.stringify({scope:'Independent exact polynomial division for the finite base and two failures of uniform H positivity',base,failedUniformH},null,2));
