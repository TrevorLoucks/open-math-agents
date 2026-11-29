import { readFileSync, writeFileSync } from 'node:fs';
const all=JSON.parse(readFileSync(new URL('./profiles.json',import.meta.url),'utf8'));
const w=all.find((r:any)=>r.name==='width18');
const n=BigInt(w.n),q=341614073503n,t=120n*q-5n;
if(n!==600n*q*q-50n*q+2n||24n*n!==t*t+23n)throw new Error('Identity failure');
const primes:bigint[]=w.profiles.map((p:any)=>BigInt(p.p));
const components=[];
for(let i=0n;i<18n;i++){
 const D=24n*i-23n;if(D<0n)continue;let s=0n;while(s*s<D)s++;if(s*s!==D)continue;
 for(const sign of [-1n,1n]){
  const F=t+sign*s,E=-2n*sign*s*F+24n*i,a=F*F%24n;
  const stableCarry=a===16n || (a===12n&&E>=0n) || (a===0n&&E<0n);
  let rem=F;const factors=[];
  for(const p of primes){let e=0;while(rem%p===0n){rem/=p;e++;}if(!e)continue;
   const profile=w.profiles.find((x:any)=>x.p===String(p));
   let classificationChecked=false;
   if(p>3n&&p*p>(E<0n?-E:E)){
    const observed=2n*(n%(p*p))>=p*p;
    if(observed!==stableCarry)throw new Error('Stable carry classification failed');
    classificationChecked=true;
   }
   const forbiddenIfBad=p>2n*i&&p*p>(E<0n?-E:E)&&p*p*p>2n*n;
   if(!stableCarry&&p>3n&&forbiddenIfBad)throw new Error('A forbidden prime appears in a valid witness');
   factors.push({p:String(p),e,levels:profile.levels,stableClassificationChecked:classificationChecked});
  }
  if(rem!==1n)throw new Error('Incomplete component factorization');
  components.push({row:Number(i),s:String(s),sign:Number(sign),linearValue:String(F),cofactorSquareResidue:Number(a),error:String(E),stableCarry,factors});
 }
}
const next=[{width:17,n:'20021368432952099',offset:17,factors:['2','3','7','39679','12013892699']},{width:18,n:String(n),offset:18,factors:['2','3','311','4817','7789946459403533897']}].map(r=>{
 const N=BigInt(r.n),primes=r.factors.map(BigInt);if(primes.reduce((x,y)=>x*y,1n)!==N-BigInt(r.offset))throw new Error('Next row factor product mismatch');
 const p=primes.at(-1)!;if(p<=2n*BigInt(r.offset)||p*p<=2n*N||2n*(N%p)>=p)throw new Error('Next row obstruction mismatch');
 return {...r,rejectingPrime:String(p),primeSquaredExceeds2n:true,centralBinomialCarriesAtPrime:0,primeStatus:'GNU factor numeric primality; width18 prime also recorded as proven in desk note469395'};
});
const out={identity:{n:String(n),q:String(q),t:String(t),formula:'n = 600q^2 - 50q + 2 = (t^2 + 23)/24, t=120q-5'},splitRows:[...new Set(components.map(c=>c.row))],components,nextRowObstructions:next};
writeFileSync(new URL('./quadratic-structure.json',import.meta.url),JSON.stringify(out,null,2)+'\n');
console.log(JSON.stringify({splitRows:out.splitRows,components:components.map(c=>({row:c.row,sign:c.sign,s:c.s,residue:c.cofactorSquareResidue,stableCarry:c.stableCarry,largest:c.factors.at(-1)})),next},null,2));
