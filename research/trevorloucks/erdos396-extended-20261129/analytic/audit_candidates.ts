import fs from 'node:fs';
const candidates=JSON.parse(fs.readFileSync(new URL('./candidate-inputs.json',import.meta.url),'utf8'));
const gcd=(a:number,b:number):number=>b?gcd(b,a%b):a,mod=(a:number,m:number)=>((a%m)+m)%m;
const carry=(r:number,s:number,M:number)=>2*r>M||(2*r===M&&s>0)||(r===0&&s<0);
const disc=(n:number)=>{let x=Math.abs(n),sf=1;for(let p=2;p*p<=x;p++)if(x%p===0){let e=0;while(x%p===0){x/=p;e++;}if(e%2)sf*=p;}sf*=x;if(n<0)sf=-sf;return mod(sf,4)===1?sf:4*sf;};
const jacobi=(a:number,n:number)=>{a=mod(a,n);let s=1;while(a){while(a%2===0){a/=2;if(n%8===3||n%8===5)s=-s;}[a,n]=[n,a];if(a%4===3&&n%4===3)s=-s;a%=n;}return n===1?s:0;};
const integral=(w:number[])=>{let L=0;for(let b=4;b<200;b++){const lo=4/(b+1),hi=4/b,cuts=[lo,...[.5,2/3,.75].filter(a=>lo<a&&a<hi),hi];for(let j=1;j<cuts.length;j++){const a=(cuts[j-1]+cuts[j])/2,f=[.5,2/3,.75].filter(c=>c<a).length;L+=w[f]*2**(-(b-1-f))*Math.log(cuts[j]/cuts[j-1]);}}return L;};
let S=0,E=0;for(let b=4;b<200;b++){let e=2**(1-b)*Math.log(1+1/b);S+=e;if(b<6)E+=e;}
const results=[];
for(const f of candidates){const {A,C0,values,U,B,M,split,miss}=f,z=f.best.z,mb=BigInt(M),roots:number[]=[],qs:any[]=[];
if(!Number.isSafeInteger(M*M))throw Error('Unsafe modular product bound');
const rows=[0,1,2,3].filter(r=>r!==miss);for(let j=0;j<3;j++)if(BigInt(values[j])**2n!==BigInt(C0)+BigInt(rows[j])*mb)throw Error('Invalid pure-row identity');
if(2n*BigInt(B)!==BigInt(U)**2n-2n*BigInt(A))throw Error('Invalid mixed constant');
if(4n*(BigInt(C0)+BigInt(miss)*mb)!==4n*BigInt(U)**2n*BigInt(A)-BigInt(U)**4n)throw Error('Invalid mixed-row identity');
if(((BigInt(z)**2n-BigInt(A))**2n-BigInt(C0))%mb!==0n)throw Error('Nonintegral residue');
for(const d of values)for(const sgn of[-1,1]){const D=A+sgn*d,r=Math.round(Math.sqrt(D));if(r*r===D)roots.push(r,-r);else qs.push({co:mod(mod(z*z-D,M)**2,M),sign:2*D-2*A,disc:disc(D),D});}
for(const sgn of[-1,1])qs.push({co:mod(mod(z*z+sgn*U*z+B,M)**2,M),sign:-sgn,disc:disc(U*U-4*B),sgn});
const coeff=roots.map(r=>{const Z=BigInt(z),R=BigInt(r),T=Z-R,AA=BigInt(A);return{c2:Number(((T*T*(Z*Z+2n*R*Z+3n*R*R-2n*AA))%mb+mb)%mb),c3:Number(((T**3n*(Z+3n*R))%mb+mb)%mb),c4:Number(((T**4n)%mb+mb)%mb),s2:4*r*(r*r-A),s3:6*r*r-2*A,s4:r};});
let units=0;const w=[roots.length,0,0,0],bad=qs.map(()=>0),den=qs.map(()=>0);
for(let v=1;v<M;v++)if(gcd(v,M)===1){units++;const v2=mod(v*v,M),v3=mod(v2*v,M),v4=mod(v3*v,M);
 for(const c of coeff){if(carry(mod(c.c2*v2,M),c.s2,M))continue;w[1]++;if(carry(mod(c.c3*v3,M),c.s3,M))continue;w[2]++;if(carry(mod(c.c4*v4,M),c.s4,M))continue;w[3]++;}
 for(let i=0;i<qs.length;i++){const q=qs[i],wt=M%Math.abs(q.disc)===0?1+jacobi(q.disc,v):1;den[i]+=wt;if(!carry(mod(q.co*v2,M),q.sign,M))bad[i]+=wt;}
}
const wNumerators=w.slice(1),badNumerators=bad.slice(),badDenominators=den.slice();for(let i=1;i<4;i++)w[i]/=units;for(let i=0;i<bad.length;i++)bad[i]/=den[i];
const L=integral(w),smallCost=L+(8-split)*S+(6-split)*E,pureBad=bad.slice(0,-2).reduce((a,b)=>a+b,0),mixedBad=bad.slice(-2).reduce((a,b)=>a+b,0),cost=smallCost+0.5*Math.log(3)*pureBad+0.5*Math.log(4/3)+Math.log(9/8)+Math.log(4/3)*mixedBad;
results.push({miss,A,C0,values,U,B,M,split,z,units,wNumerators,badNumerators,badDenominators,w,L,smallCost,bad,pureBad,mixedBad,cost});
}
results.sort((a,b)=>a.cost-b.cost);console.log(JSON.stringify({status:'HEURISTIC ideal cost; exact full residue counts, unproved prime-weighted equidistribution',S,E,results},null,2));
