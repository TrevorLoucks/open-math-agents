function factors(n:number){const a:number[]=[];for(let p=2;p*p<=n;p++)if(n%p===0){a.push(p);while(n%p===0)n/=p}if(n>1)a.push(n);return a}
function phi(n:number){let r=n;for(const p of factors(n))r=r/p*(p-1);return r}
function divisors(n:number){let a=[1];for(const p of factors(n))a=[...a,...a.map(x=>x*p)];return a}
function inverse(e:number,N:number){const a=Array<bigint>(N+1).fill(0n);a[0]=1n;const r=factors(e).length;for(const t of divisors(e)){if(t>N)continue;const mu=(r-factors(t).length)%2?-1:1;for(let c=0;c<2;c++){if(mu===1){for(let i=t;i<=N;i++)a[i]-=a[i-t]}else{for(let i=N;i>=t;i--)a[i]+=a[i-t]}}}return a}
const old=await Bun.file(new URL("./normalized-all-factor-screen.json", import.meta.url)).json();
const extras=[3*5*7*11*17,3*5*7*11*19,3*5*7*11*23,3*5*7*13*17,3*5*7*13*19,3*5*7*13*23,3*5*11*13*17,3*7*11*13*17,5*7*11*13*17*19*37];
const gs=[...new Set([...old.rows.map((x:any)=>x.g),...extras])].sort((a,b)=>a-b),rows=[];
for(const g of gs){const d=phi(g),r=g-2*d;if(r<0)continue;const b=inverse(g,r+1);let atMinusOne=0n;for(let k=0;k<=r;k++)atMinusOne+=(k%2===0?-b[k]:b[k]);rows.push({g,primeFactors:factors(g),d,r,mu:factors(g).length%2?-1:1,quotientAtMinusOne:String(atMinusOne),firstRemainderCoefficient:String(b[r+1]),strictNegativeQuotient:atMinusOne<0n})}
console.log(JSON.stringify({scope:'The 38 earlier low-totient exponents, eight fixed five-prime exponents, and one specified least-prime-5 exponent; only top quotient values are asserted.',rows},null,2));
