import fs from 'node:fs';
const inputs=JSON.parse(fs.readFileSync(new URL('./even-families.json',import.meta.url),'utf8')).examples.filter((f:any)=>f.split===4);
const gcd=(a:number,b:number):number=>b?gcd(b,a%b):a,mod=(a:number,m:number)=>((a%m)+m)%m;
const carry=(r:number,s:number,M:number)=>2*r>M||(2*r===M&&s>0)||(r===0&&s<0);
const square=(n:number)=>{if(n<0)return null;const r=Math.round(Math.sqrt(n));return r*r===n?r:null;};
const disc=(n:number)=>{let x=Math.abs(n),sf=1;for(let p=2;p*p<=x;p++)if(x%p===0){let e=0;while(x%p===0){x/=p;e++;}if(e%2)sf*=p;}sf*=x;if(n<0)sf=-sf;return mod(sf,4)===1?sf:4*sf;};
const jacobi=(a:number,n:number)=>{a=mod(a,n);let s=1;while(a){while(a%2===0){a/=2;if(n%8===3||n%8===5)s=-s;}[a,n]=[n,a];if(a%4===3&&n%4===3)s=-s;a%=n;}return n===1?s:0;};
const integral=(w:number[])=>{let L=0;for(let b=4;b<200;b++){const lo=4/(b+1),hi=4/b,cuts=[lo,...[.5,2/3,.75].filter(a=>lo<a&&a<hi),hi];for(let j=1;j<cuts.length;j++){const a=(cuts[j-1]+cuts[j])/2,f=[.5,2/3,.75].filter(c=>c<a).length;L+=w[f]*2**(-(b-1-f))*Math.log(cuts[j]/cuts[j-1]);}}return L;};
let S=0,E=0;for(let b=4;b<200;b++){let e=2**(1-b)*Math.log(1+1/b);S+=e;if(b<6)E+=e;}
const families=[];
for(const f of inputs){const A=2*f.A,C0=4*(f.A*f.A-f.C0-3*f.M),M=4*f.M,pure:any[]=[{row:3-f.miss,a:Math.abs(2*f.A-f.U*f.U)}],mixed:any[]=[];
for(let j=0;j<3;j++){const a=f.values[j],row=f.rows[j],ds=[f.A-a,f.A+a],rs=ds.map(square).filter(r=>r!==null);
if(rs.length===2)pure.push({row:3-row,a:2*rs[0]*rs[1]});else if(rs.length===1){const r=rs[0];mixed.push({row:3-row,U:2*r,B:2*(r*r-f.A)});}}
if(pure.length===2&&mixed.length===2)families.push({A,C0,M,pure,mixed,source:f});}
const results=[];
for(const f of families){const{A,C0,M,pure,mixed}=f,mb=BigInt(M),roots:number[]=[],qspec:any[]=[];
for(const{a}of pure)for(const sgn of[-1,1]){const D=A+sgn*a,r=square(D);if(r!==null)roots.push(r,-r);else qspec.push({linear:0,constant:-D,sign:2*D-2*A,disc:disc(D),D});}
for(const{U,B}of mixed)for(const sgn of[-1,1])qspec.push({linear:sgn*U,constant:B,sign:-sgn,disc:disc(U*U-4*B)});
const units=new Set<number>();for(let v=1;v<M&&(M<=20000||units.size<128);v++)if(gcd(v,M)===1)units.add(v);let seed=731;for(let i=0;i<512;i++){seed=(seed*48271)%2147483647;const v=1+seed%(M-1);if(gcd(v,M)===1)units.add(v);}
const us=[...units].map(v=>{const v2=mod(v*v,M),v3=mod(v2*v,M);return{v,v2,v3,v4:mod(v3*v,M)};});
let best:any=null,passed=0;
for(let z=0;z<(M<=20000?M:5000);z++){const t=mod(z*z-A,M);if(mod(t*t-C0,M)!==0)continue;passed++;
const qs=qspec.map(q=>({...q,co:mod(mod(z*z+q.linear*z+q.constant,M)**2,M)}));
const bad=qs.map(q=>{let den=0,num=0;for(const u of us){const wt=M%Math.abs(q.disc)===0?1+jacobi(q.disc,u.v):1;den+=wt;if(!carry(mod(q.co*u.v2,M),q.sign,M))num+=wt;}return num/den;});
const coeff=roots.map(r=>{const Z=BigInt(z),R=BigInt(r),T=Z-R,AA=BigInt(A);return{c2:Number(((T*T*(Z*Z+2n*R*Z+3n*R*R-2n*AA))%mb+mb)%mb),c3:Number(((T**3n*(Z+3n*R))%mb+mb)%mb),c4:Number(((T**4n)%mb+mb)%mb),s2:4*r*(r*r-A),s3:6*r*r-2*A,s4:r};});
const w=[roots.length,0,0,0];for(const u of us)for(const c of coeff){if(carry(mod(c.c2*u.v2,M),c.s2,M))continue;w[1]++;if(carry(mod(c.c3*u.v3,M),c.s3,M))continue;w[2]++;if(carry(mod(c.c4*u.v4,M),c.s4,M))continue;w[3]++;}for(let j=1;j<4;j++)w[j]/=us.length;
const L=integral(w),smallCost=L+5*S+E,pureBad=bad[0],mixedBad=bad.slice(1).reduce((a,b)=>a+b,0),cost=smallCost+0.5*Math.log(3)*pureBad+Math.log(4/3)+2*Math.log(9/8)+Math.log(4/3)*mixedBad;
if(!best||cost<best.cost)best={z,w,L,smallCost,bad,pureBad,mixedBad,cost};}
results.push({...f,roots,qspec,primeClasses:us.length,passed,best});}
results.sort((a,b)=>a.best.cost-b.best.cost);console.log(JSON.stringify({status:'HEURISTIC ideal analytic budgets, not bounds',S,E,results},null,2));
