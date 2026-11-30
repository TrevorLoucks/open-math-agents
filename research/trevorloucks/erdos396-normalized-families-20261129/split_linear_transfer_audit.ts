import { createHash } from "node:crypto";

const gcd=(a:bigint,b:bigint):bigint=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b];}return a;};
const mod=(a:bigint,m:bigint)=>((a%m)+m)%m;
const inv=(a:bigint,m:bigint)=>{let [r0,r1,s0,s1]=[m,mod(a,m),0n,1n];while(r1){const q=r0/r1;[r0,r1]=[r1,r0-q*r1];[s0,s1]=[s1,s0-q*s1];}if(r0!==1n)throw Error("nonunit");return mod(s0,m);};
const pow=(a:bigint,n:number)=>a**BigInt(n);
type Poly=bigint[];
const add=(a:Poly,b:Poly)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n));
const mul=(a:Poly,b:Poly)=>{const c=Array(a.length+b.length-1).fill(0n);a.forEach((x,i)=>b.forEach((y,j)=>c[i+j]+=x*y));return c;};
const scale=(a:Poly,c:bigint)=>a.map(x=>x*c);
const divide=(a:Poly,c:bigint)=>a.map(x=>{if(x%c)throw Error("nonintegral polynomial coefficient");return x/c;});
const equal=(a:Poly,b:Poly)=>{const n=Math.max(a.length,b.length);return Array.from({length:n},(_,i)=>a[i]??0n).every((x,i)=>x===(b[i]??0n));};
const evalP=(a:Poly,x:bigint)=>{let y=0n;for(let i=a.length-1;i>=0;i--)y=y*x+a[i];return y;};
const vp=(a:bigint,p:bigint)=>{let n=0;while(a%p===0n){n++;a/=p;}return n;};
const assert=(b:boolean,msg:string)=>{if(!b)throw Error(msg);};
type Row={coefficient:bigint, roots:bigint[], contents:bigint[]};
const families=[
{name:"quartic-width-two",d:4,m:720n,xOffset:719n,xSlope:720n,kOffset:0n,kStride:720n**7n,
 rows:[{coefficient:1n,roots:[-7n,-4n,4n,7n],contents:[6n,3n,5n,8n]},
       {coefficient:18n,roots:[-8n,-1n,1n,8n],contents:[1n,720n,2n,9n]}] as Row[],
 fixed:[{p:2n,cuts:[1]},{p:3n,cuts:[13,14]}], units:[2n,3n,5n],
 expected:[[0,0,0],[96,48,48],[192,96,32],[96,48,32],[96,48,32],[192,0,0],[0,0,0],[96,48,48]]},
{name:"cubic-width-three",d:3,m:120n,xOffset:1295n,xSlope:2520n,kOffset:126n,kStride:210n**10n,
 rows:[{coefficient:1n,roots:[-8n,3n,5n],contents:[1n,4n,30n]},
       {coefficient:686n,roots:[-7n,0n,7n],contents:[42n,35n,56n]},
       {coefficient:3n,roots:[-5n,-3n,8n],contents:[20n,2n,9n]}] as Row[],
 fixed:[{p:2n,cuts:[2]},{p:3n,cuts:[1]},{p:7n,cuts:[6,7,10]}], units:[2n,3n,5n,7n],
 expected:[[16,8],[16,8],[0,0],[16,8],[0,0],[16,8],[32,16],[16,8],[16,8]]}
];
const reports=[];
let totalResidueChecks=0,totalCoefficientChecks=0;
for(const f of families){
 const X=[f.xOffset+f.xSlope*f.kOffset,f.xSlope*f.kStride];
 let N:Poly;
 if(f.d===4){const X2=mul(X,X);N=divide(mul(add(X2,[-16n]),add(X2,[-49n])),720n);}
 else N=add(divide(add(mul(mul(X,X),X),scale(X,-49n)),120n),[1n]);
 const factors:any[]=[];
 for(let i=0;i<f.rows.length;i++){
  const row=f.rows[i];let product:Poly=[row.coefficient];
  for(let z=0;z<row.roots.length;z++){
   const r=row.roots[z],c=row.contents[z];
   const Q=divide(add(X,[-r]),c);product=mul(product,Q);
   const a=f.d===4
    ?[c*(4n*r**3n-130n*r),c*c*(6n*r*r-65n),4n*r*c**3n,c**4n]
    :[c*(3n*r*r-49n),3n*r*c*c,c**3n];
   let rebuilt:Poly=[BigInt(i)*f.m],Qpow:Poly=[1n];
   for(const x of a){Qpow=mul(Qpow,Q);rebuilt=add(rebuilt,scale(Qpow,x));}
   assert(equal(rebuilt,scale(N,f.m)),"Taylor identity failed");
   assert(Q[1]%f.m===0n&&gcd(Q[0],Q[1])===1n,"progression normalization failed");
   for(const p of f.units)assert(Q[1]%p===0n&&Q[0]%p!==0n,"fixed-prime unit failed");
   factors.push({row:i,r,c,Q,a});
  }
  assert(equal(add(N,[-BigInt(i)]),product),"row product identity failed");
 }
 const fixed=[];
 for(const entry of f.fixed){
  const demand=f.rows.reduce((s,row)=>s+vp(row.coefficient,entry.p),0);
  assert(demand===entry.cuts.length,"demand/cut count mismatch");
  const cuts=entry.cuts.map(j=>{
   const modulus=pow(entry.p,j);
   for(const coefficient of N.slice(1)){assert(coefficient%modulus===0n,"carry not persistent");totalCoefficientChecks++;}
   const residue=mod(N[0],modulus);assert(2n*residue>=modulus,"fixed carry absent");
   return {cut:j,residue:String(residue),modulus:String(modulus)};
  });
  fixed.push({prime:String(entry.p),demand,cuts});
 }
 const census=[];
 for(let index=0;index<factors.length;index++){
  const {Q,a}=factors[index],q0=mod(Q[0],f.m),bad=Array(f.d-1).fill(0),classes=[];
  for(let h=1n;h<f.m;h++){
   if(gcd(h,f.m)!==1n)continue;
   let H=h;while(gcd(H,Q[1])!==1n)H+=f.m;
   const P=mod(Q[0]*inv(H,Q[1]),Q[1])+Q[1]*100000000n;
   const parameter=(P*H-Q[0])/Q[1];
   assert(parameter>0n&&Q[1]*parameter+Q[0]===P*H,"lift invalid");
   const n=evalP(N,parameter),flags=[];
   for(let j=2;j<=f.d;j++){
    let c=0n;
    for(let l=j;l<=f.d;l++)c+=a[l-1]*pow(q0,l-j);
    const r=mod(c*pow(h,j),f.m);
    let lower=0n;for(let l=j-1;l>=1;l--)if(a[l-1]!==0n){lower=a[l-1];break;}
    const predicted=r===0n?lower<0n:2n*r===f.m?lower>0n:2n*r>f.m;
    const modulus=pow(P,j),actual=2n*mod(n,modulus)>=modulus;
    assert(predicted===actual,"finite phase mismatch "+f.name+" factor "+(index+1)+" H="+h+" cut="+j);
    flags.push(actual);totalResidueChecks++;
   }
   for(let z=0;z<bad.length;z++)if(flags.slice(0,z+1).every(x=>!x))bad[z]++;
   classes.push(String(h));
  }
  assert(bad.every((x,z)=>x===f.expected[index][z]),"bad census disagrees");
  census.push({factor:index+1,unitClasses:classes.length,badCounts:bad});
 }
 reports.push({name:f.name,nAtBase:String(N[0]),rowIdentities:f.rows.length,taylorIdentities:factors.length,fixed,census});
}
type Rat={n:bigint,d:bigint};
const rat=(n:bigint,d:bigint=1n):Rat=>{const g=gcd(n,d);return {n:n/g,d:d/g};};
const radd=(a:Rat,b:Rat)=>rat(a.n*b.d+b.n*a.d,a.d*b.d);
const rmul=(a:Rat,b:Rat)=>rat(a.n*b.n,a.d*b.d);
const less=(a:Rat,b:Rat)=>a.n*b.d<b.n*a.d;
const log1pUpper=(den:bigint)=>radd(radd(rat(1n,den),rat(-1n,2n*den*den)),rat(1n,3n*den**3n));
const Iupper=(start:number)=>{let v=rat(0n);for(let k=start;k<=20;k++)v=radd(v,rmul(rat(1n,2n**BigInt(k)),log1pUpper(BigInt(k))));return radd(v,rat(1n,21n*2n**20n));};
assert(less(Iupper(6),rat(43n,10000n)),"I6 bound failed");
assert(less(Iupper(8),rat(84n,100000n)),"I8 bound failed");
for(const [den,num,d] of [[5n,183n,1000n],[9n,106n,1000n],[7n,134n,1000n],[6n,155n,1000n],[8n,118n,1000n],[15n,65n,1000n],[4n,224n,1000n]])assert(less(log1pUpper(den),rat(num,d)),"log bound failed");
let log2=rat(0n);for(let k=0;k<=5;k++)log2=radd(log2,rat(2n,BigInt(2*k+1)*3n**BigInt(2*k+1)));
log2=radd(log2,rat(9n,4n*13n*3n**13n));
assert(less(log2,rat(694n,1000n)),"log2 bound failed");
const I=(z:number)=>{let x=0;for(let k=z;k<200;k++)x+=2**(-k)*Math.log1p(1/k);return x;};
const C4=16*I(8)+Math.log(8/7)/8+Math.log(7/6)/4+3*Math.log(9/8)/8+Math.log(16/15)/2+Math.log(5/4);
const C3=20*I(6)+Math.log(6/5)/2+Math.log(10/9)+Math.log(2);
console.log(JSON.stringify({status:"passed",scope:"exact identities, persistent fixed carries, all finite class flags checked against actual integer-modulus residues; test moduli are not asserted prime; analytic limit theorem is not tested by this program",sourceSha256:createHash("sha256").update(await Bun.file(import.meta.path).text()).digest("hex"),totalResidueChecks,totalCoefficientChecks,families:reports,rationalBounds:{I6:"<43/10000",I8:"<84/100000",quartic:"<37/100",cubic:"<391/400"},floatingDiagnostics:{C4,C3}},null,2));

