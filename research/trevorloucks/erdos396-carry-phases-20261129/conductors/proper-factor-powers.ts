// Fixed, bounded exact probe: a negative H_e only defeats the cube invariant.
// Integer series at infinity; all bounds and conductors are stated below.
function factors(n:number){const a:number[]=[];for(let p=2;p*p<=n;p++)if(n%p===0){a.push(p);while(n%p===0)n/=p}if(n>1)a.push(n);return a}
function phi(n:number){let r=n;for(const p of factors(n))r=r/p*(p-1);return r}
function divisors(n:number){let a=[1];for(const p of factors(n))a=[...a,...a.map(x=>x*p)];return a.sort((x,y)=>x-y)}
function inverse(e:number,k:number,N:number){const a=Array<bigint>(N+1).fill(0n);a[0]=1n;const r=factors(e).length;for(const d of divisors(e)){if(d>N)continue;const mu=(r-factors(d).length)%2?-1:1;for(let t=0;t<k;t++){if(mu===1){for(let i=d;i<=N;i++)a[i]-=a[i-d]}else{for(let i=N;i>=d;i--)a[i]+=a[i-d]}}}return a}
function leading(e:number,s:number,j:number){const g=e*s,d=phi(e),r=g-j*d;if(r<0)return {j,degree:g,lc:'1'};const b=inverse(e,j,g);for(let k=r+1;k<=g;k++){const c=b[k]+(k===g?1n:0n);if(c!==0n)return{j,degree:g-k,lc:String(c)}}throw Error('unexpected zero remainder')}
const rows=[];for(const e of [105,165,195,385])for(const s of [3,5,7,11]){const out=[];for(let j=2;j<=Math.min(11,Math.floor(e*s/phi(e)));j++)out.push(leading(e,s,j));rows.push({e,s,remainders:out})}
console.log(JSON.stringify({scope:'Sixteen fixed (e,s) pairs, powers 2 through min(11,floor(es/phi(e))); exact BigInt arithmetic.',rows},null,2));
