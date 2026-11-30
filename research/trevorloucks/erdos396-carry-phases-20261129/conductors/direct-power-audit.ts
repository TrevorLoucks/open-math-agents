// Independent direct construction and Euclidean polynomial division.
type P=bigint[];
const trim=(a:P)=>{while(a.length>1&&a.at(-1)===0n)a.pop();return a};
function mul(a:P,b:P){let c=Array<bigint>(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)if(a[i])for(let j=0;j<b.length;j++)if(b[j])c[i+j]+=a[i]*b[j];return trim(c)}
function divrem(a:P,b:P){let r=[...a],q=Array<bigint>(Math.max(1,a.length-b.length+1)).fill(0n);for(let i=r.length-b.length;i>=0;i--){const c=r[i+b.length-1];q[i]=c;if(c)for(let j=0;j<b.length;j++)r[i+j]-=c*b[j]}return{q:trim(q),r:trim(r)}}
const cache=new Map<number,P>();
function F(e:number):P{if(cache.has(e))return cache.get(e)!;let a=N(e);for(let d=1;d<e;d++)if(e%d===0){const v=divrem(a,F(d));if(v.r.some(x=>x))throw Error('nonexact cyclotomic division');a=v.q}cache.set(e,a);return a}
function N(e:number){let a=Array<bigint>(e+1).fill(0n);a[0]=a[e]=1n;return a}
function atMinusOne(a:P){let v=0n;for(let k=a.length-1;k>=0;k--)v=-v+a[k];return String(v)}
function summary(a:P){return{degree:a.length-1,lc:String(a.at(-1)),atMinusOne:atMinusOne(a)}}
const rows=[];
for(const e of [195,385,455]){const f=F(e),q=divrem(N(e),f).q,q2=mul(q,q),q3=mul(q2,q),h2=divrem(q2,f).r,h3=divrem(q3,f).r,d=f.length-1;let fj=[1n],remainders=[];for(let j=1;j<=Math.floor(3*e/d)+1;j++){fj=mul(fj,f);if(j<2)continue;const {q,r}=divrem(N(3*e),fj);remainders.push({j,remainder:summary(r),quotient:summary(q)})}rows.push({e,d,h2:summary(h2),h3:summary(h3),remainders})}
for(const g of [105,165,195,1155,1365]){const f=F(g),{q,r}=divrem(N(g),mul(f,f));rows.push({top:g,quotient:summary(q),remainder:summary(r)})}
console.log(JSON.stringify({scope:'Direct polynomial audit for e=195,385,455 with s=3 and five fixed top factors; independent of inverse-series algorithms.',rows},null,2));
