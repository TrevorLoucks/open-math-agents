// Independent exact ordinary polynomial divisions, including nonsquarefree e=9.
type P=bigint[];const trim=(a:P)=>{while(a.length>1&&a.at(-1)===0n)a.pop();return a};
function mul(a:P,b:P){let c=Array<bigint>(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)if(a[i])for(let j=0;j<b.length;j++)if(b[j])c[i+j]+=a[i]*b[j];return trim(c)}
function divrem(a:P,b:P){let r=[...a],q=Array<bigint>(Math.max(1,a.length-b.length+1)).fill(0n);for(let i=r.length-b.length;i>=0;i--){const c=r[i+b.length-1];q[i]=c;if(c)for(let j=0;j<b.length;j++)r[i+j]-=c*b[j]}return{q:trim(q),r:trim(r)}}
function N(e:number){let a=Array<bigint>(e+1).fill(0n);a[0]=a[e]=1n;return a}const cache=new Map<number,P>();
function F(e:number):P{if(cache.has(e))return cache.get(e)!;let a=N(e);for(let d=1;d<e;d++)if(e%d===0){const v=divrem(a,F(d));if(v.r.some(x=>x))throw Error('nonexact cyclotomic division');a=v.q}cache.set(e,a);return a}
function pow(a:P,j:number){let b=[1n];for(let k=0;k<j;k++)b=mul(b,a);return b}
function valueMinusOne(a:P){let v=0n;for(let k=a.length-1;k>=0;k--)v=-v+a[k];return v}
function check(g:number,e:number,j:number){const {q,r}=divrem(N(g),pow(F(e),j));const A=valueMinusOne(q),lc=r.at(-1)!,parity=Number((A%2n+2n)%2n);return{g,e,j,degree:r.length-1,lc:String(lc),quotientAtMinusOne:String(A),parity,carry:parity===0?lc<0n:lc>0n}}
const screen=await Bun.file(new URL("./normalized-all-factor-screen.json", import.meta.url)).json();
const g1365=[];for(const c of screen.rows.find((x:any)=>x.g===1365).certificates){if(c.e===1)continue;const a=check(1365,c.e,c.j);if(!a.carry)throw Error('g1365 independent carry failed');if(c.degree!==undefined&&(a.degree!==c.degree||a.lc!==c.lc||a.parity!==c.parity))throw Error('certificate mismatch');g1365.push(a)}
const e595=[2,3,4].map(j=>check(1785,595,j));if(e595.some(x=>x.carry))throw Error('e595 obstruction mismatch');
const hermite=[];for(const e of [3,5,9]){const j=4*e,fj=pow(F(e),j),v:bigint[]=[];for(let t=0;t<j;t++)v.push(valueMinusOne(divrem(N(e*(2*t+1)),fj).q));let delta=[...v];while(delta.length>1)delta=delta.slice(1).map((x,k)=>x-delta[k]);if(delta[0]>=0n)throw Error('Hermite leading coefficient audit failed');if(e===3&&delta[0]!==-497664n)throw Error('explicit e3 formula mismatch');hermite.push({e,j,sSamples:'1,3,...,'+(2*j-1),differenceOrder:j-1,step:2,highestDifference:String(delta[0]),denominatorOfLeadingCoefficient:'2^'+(j-1)+' * '+(j-1)+'!',sampleQuotientValues:v.map(String)})}
console.log(JSON.stringify({scope:'Direct division independently confirms all 15 non-linear-factor certificates for g1365, the complete e595 multiplier3 failure, and negative leading-in-s quotient coefficients for e=3,5,9 at j=4e.',g1365,e595,hermite},null,2));
