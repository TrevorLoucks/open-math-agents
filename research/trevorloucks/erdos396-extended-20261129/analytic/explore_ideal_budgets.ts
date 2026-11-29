import fs from 'node:fs';
const families=JSON.parse(fs.readFileSync(new URL('./even-families.json',import.meta.url),'utf8')).examples;
const gcd=(a:number,b:number):number=>b?gcd(b,a%b):a;
const mod=(a:number,m:number)=>((a%m)+m)%m;
const inv=(a:number,m:number)=>{let b=m,x=1,y=0;while(b){const q=Math.floor(a/b);[a,b]=[b,a-q*b];[x,y]=[y,x-q*y];}return mod(x,m);};
const carry=(r:number,s:number,M:number)=>2*r>M||(2*r===M&&s>0)||(r===0&&s<0);
let S=0,E=0;for(let b=4;b<200;b++){let e=2**(1-b)*Math.log(1+1/b);S+=e;if(b<6)E+=e;}
const integral=(w:number[])=>{let L=0;for(let b=4;b<200;b++){
 const lo=4/(b+1),hi=4/b,cuts=[lo,...[.5,2/3,.75].filter(a=>lo<a&&a<hi),hi];
 for(let j=1;j<cuts.length;j++){const a=(cuts[j-1]+cuts[j])/2,f=[.5,2/3,.75].filter(c=>c<a).length;
 L+=w[f]*2**(-(b-1-f))*Math.log(cuts[j]/cuts[j-1]);}}
 return L;};
const disc=(n:number)=>{let x=Math.abs(n),sf=1;for(let p=2;p*p<=x;p++)if(x%p===0){let e=0;while(x%p===0){x/=p;e++;}if(e%2)sf*=p;}sf*=x;if(n<0)sf=-sf;return mod(sf,4)===1?sf:4*sf;};
const jacobi=(a:number,n:number)=>{a=mod(a,n);let s=1;while(a){while(a%2===0){a/=2;if(n%8===3||n%8===5)s=-s;}[a,n]=[n,a];if(a%4===3&&n%4===3)s=-s;a%=n;}return n===1?s:0;};
const results=[];
for(const f of families){const {A,C0,values,U,B,M,split,miss}=f;const mb=BigInt(M);
 const qspec:any[]=[];const roots:number[]=[];
 for(const d of values)for(const sgn of [-1,1]){const D=A+sgn*d,r=Math.round(Math.sqrt(D));
  if(r*r===D){roots.push(r,-r);}else qspec.push({linear:0,constant:-D,sign:2*D-2*A,disc:disc(D)});}
 qspec.push({linear:-U,constant:B,sign:1,disc:disc(U*U-4*B)},{linear:U,constant:B,sign:-1,disc:disc(U*U-4*B)});
 const units=new Set<number>();for(let p=1;p<M&&(M<=10000||units.size<128);p++)if(gcd(p,M)===1)units.add(p);
 let seed=731;for(let i=0;i<512;i++){seed=(seed*48271)%2147483647;const p=1+seed%(M-1);if(gcd(p,M)===1)units.add(p);}
 const us=[...units].map(p=>{const v=inv(p,M),v2=mod(v*v,M),v3=mod(v2*v,M);return {p,v2,v3,v4:mod(v3*v,M)};});
 let best:any=null,passed=0;
 for(let z=0;z<Math.min(M,5000);z++){
  const t=mod(z*z-A,M);if(mod(t*t-C0,M)!==0)continue;
  const qs=qspec.map(q=>({co:mod(mod(z*z+q.linear*z+q.constant,M)**2,M),sign:q.sign,disc:q.disc}));
  const bad=qs.map(q=>{let den=0,num=0;for(const u of us){const wt=M%Math.abs(q.disc)===0?1+jacobi(q.disc,u.p):1;den+=wt;if(!carry(mod(q.co*u.v2,M),q.sign,M))num+=wt;}return num/den;});
  passed++;
  const coeff=roots.map(r=>{const Z=BigInt(z),R=BigInt(r),T=Z-R,AA=BigInt(A);
    const c2=Number(((T*T*(Z*Z+2n*R*Z+3n*R*R-2n*AA))%mb+mb)%mb);
    const c3=Number(((T*T*T*(Z+3n*R))%mb+mb)%mb),c4=Number(((T**4n)%mb+mb)%mb);
    return {c2,c3,c4,s2:4*r*(r*r-A),s3:6*r*r-2*A,s4:r};});
  const w=[roots.length,0,0,0];
  for(const u of us)for(const c of coeff){if(carry(mod(c.c2*u.v2,M),c.s2,M))continue;w[1]++;
   if(carry(mod(c.c3*u.v3,M),c.s3,M))continue;w[2]++;
   if(carry(mod(c.c4*u.v4,M),c.s4,M))continue;w[3]++;}
  for(let j=1;j<4;j++)w[j]/=us.length;
  const L=integral(w),smallCost=L+(8-split)*S+(6-split)*E,pureBad=bad.slice(0,-2).reduce((a,b)=>a+b,0),mixedBad=bad.slice(-2).reduce((a,b)=>a+b,0);const cost=smallCost+0.5*Math.log(3)*pureBad+0.5*Math.log(4/3)+Math.log(9/8)+Math.log(4/3)*mixedBad;
  if(!best||cost<best.cost)best={z,w,L,smallCost,bad,pureBad,mixedBad,cost};
 }
 if(best)results.push({miss,A,C0,values,U,B,M,split,sampledPrimeClasses:us.length,passed,best});
}
results.sort((a,b)=>a.best.cost-b.best.cost);
console.log(JSON.stringify({status:'HEURISTIC cost assumes ideal prime-weighted equidistribution, not a proof bound',S,E,results},null,2));
