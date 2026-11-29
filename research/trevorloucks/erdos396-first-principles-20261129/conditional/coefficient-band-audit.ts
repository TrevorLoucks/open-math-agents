// Independent audit: construct truncated Gauss-factor coefficients by Newton identities,
// then perform ordinary polynomial long division modulo M. This does not use the
// logarithmic reciprocal-square recurrence from composite-conductor.ts.
function factors(n:number){const a:number[]=[];for(let p=2;p*p<=n;p++)if(n%p===0){a.push(p);while(n%p===0)n/=p}if(n>1)a.push(n);return a}
function gcd(a:bigint,b:bigint):bigint{while(b)[a,b]=[b,a%b];return a<0n?-a:a}
function inv(a:bigint,m:bigint){let x=1n,y=0n,b=m;while(b){const q=a/b;[a,b]=[b,a-q*b];[x,y]=[y,x-q*y]}if(a!==1n)throw Error('nonunit');return(x%m+m)%m}
function pow(a:bigint,n:number,m:bigint){let r=1n;while(n){if(n%2)r=r*a%m;a=a*a%m;n=Math.floor(n/2)}return r}
function phi(n:number){let a=n;for(const p of factors(n))a=a/p*(p-1);return a}
function character(a:number,ps:number[]){let c=1;for(const p of ps){if(a%p===0)return 0;const r=pow(BigInt(a%p),(p-1)/2,BigInt(p));c*=r===1n?1:-1}return c}
function ramanujan(d:number,n:number,ps:number[]){let sum=0;for(let mask=0;mask<2**ps.length;mask++){let r=1,count=0;for(let i=0;i<ps.length;i++)if(mask&(1<<i)){r*=ps[i];count++}if(n%r===0)sum+=r*((ps.length-count)%2?-1:1)}return sum}
function mod(n:bigint,m:bigint){return(n%m+m)%m}
function audit(d:number,M:number,y:number){
 const ps=factors(d),ph=phi(d),h=d-ph,N=2*h,D=BigInt(d),m=BigInt(M);
 if(ps.reduce((a,p)=>a*p,1)!==d)throw Error('not squarefree');
 const al:bigint[]=[1n],ss:bigint[]=[0n];
 for(let n=1;n<=Math.min(N,ph);n++){
  const half=Math.floor(n/2),sign=half%2?-1:1;
  ss[n]=BigInt(n%2?-sign*character(n,ps):sign*ramanujan(d,half,ps));
  let r=0n;for(let j=1;j<=n;j++)r+=BigInt(j%2?1:-1)*ss[j]*al[n-j]*(n%2===0&&j%2===1?D:1n);
  if(r%BigInt(n))throw Error('Newton coefficient not integral');al[n]=r/BigInt(n);
 }
 const f=Array.from({length:N+1},(_,j)=>j<=ph?mod(al[j]*pow(D,ph/2-Math.floor(j/2),m),m):0n);
 const g=Array<bigint>(N+1).fill(0n);for(let i=0;i<=N;i++)for(let j=0;i+j<=N;j++)g[i+j]=(g[i+j]+f[i]*f[j])%m;
 const q=Array<bigint>(N+1).fill(0n),g0inv=inv(g[0],m);
 for(let n=0;n<=N;n++){let r=n===0?pow(D,d+1,m):0n;for(let j=1;j<=n;j++)r-=g[j]*q[n-j];q[n]=mod(r*g0inv,m)}
 function ev(v:bigint){let r=0n;for(const c of q)r=mod(r*v+c,m);return r}
 return {d,primeFactors:ps,h,u:String(ev(BigInt(y))),v:String(ev(BigInt(-y))),method:'Newton Gauss coefficients plus ordinary long division modulo M'};
}
const base=new URL('.',import.meta.url),source=await Bun.file(new URL('composite-coefficient-search.json',base)).json(),out=[];
for(const cfg of source.out)for(const hit of cfg.hits){
 const rows=hit.coefficients.map((r:any)=>{const check=audit(r.d,cfg.M,cfg.y);if(check.u!==r.u||check.v!==r.v)throw Error('quotient-band mismatch');return {...check,match:true}});
 for(let i=0;i<rows.length;i++)for(let j=0;j<i;j++)if(gcd(BigInt(rows[i].d),BigInt(rows[j].d))!==1n)throw Error('coefficient gcd');
 const support=factors(cfg.M);if(factors(phi(cfg.M)).some(p=>!support.includes(p)))throw Error('totient support');
 if(rows.some(r=>3*phi(r.d)<=2*r.d||2n*BigInt(r.u)<=BigInt(cfg.M)||2n*BigInt(r.v)<=BigInt(cfg.M)))throw Error('bad sufficient condition');
 out.push({M:cfg.M,y:cfg.y,a:cfg.a,L:cfg.L,startIndex:hit.startIndex,pairwiseCoprime:true,totientSupport:true,allStrictBands:true,rows});
}
console.log(JSON.stringify({scope:'Independent exact finite algebraic checks, no main divisibility witnesses or prime polynomial values',out},null,2));
