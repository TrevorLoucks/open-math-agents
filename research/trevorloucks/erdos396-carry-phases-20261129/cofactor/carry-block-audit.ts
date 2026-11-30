import {writeFileSync} from "node:fs";
const primes=[2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n];
const gcd=(a:bigint,b:bigint):bigint=>b===0n?a:gcd(b,a%b);
const inverse=(a:bigint,m:bigint)=>{for(let b=1n;b<m;b++)if(a*b%m===1n)return b;throw Error("inverse");};
const carry=(n:bigint,q:bigint)=>2n*(n%q)>=q;
let residueCases=0,halfCases=0,blockCases=0,extendedPhaseCases=0,scaledBlockCases=0;
for(let M=2n;M<=12n;M++)for(let N=0n;N<=400n;N++)for(const p of primes){
 if(gcd(p,M)!==1n)continue;
 for(let e=1;e<=6;e++){
  const q=p**BigInt(e),R=M*N%q;if(R===0n)continue;
  const c=R*inverse(q%M,M)%M;
  const predicted=c===0n?R/M:((M-c)*q+R)/M;
  if(predicted!==N%q)throw Error("canonical residue");
  const exact=c!==0n&&2n*R>=(2n*c-M)*q;
  if(exact!==carry(N,q))throw Error("exact carry equivalence");
  if(c!==0n&&2n*c<=M&&!carry(N,q))throw Error("lower-half sufficient condition");
  if(M%2n===0n&&R%M===M/2n){halfCases++;if(!carry(N,q))throw Error("half-modulus phase");}
  residueCases++;
 }
}
for(const p of [3n,5n,7n,11n])for(let a=1;a<=3;a++)for(const c of [1n,3n,5n])for(let j=1;j<=4;j++)for(const A of [-1n,1n,3n])for(let R=1n;R<=19n;R+=2n){
 const F=p**BigInt(a)*c,mn=A*F**BigInt(j)+R;
 if(mn<0n||mn%2n!==0n)continue;
 const N=mn/2n,J=a*j;
 let ell=0;for(let q=p;q<=R;q*=p)ell++;
 const L=Math.max(0,J-ell);let observed=0;
 for(let e=1;e<=J;e++){const q=p**BigInt(e);if(R<q){if(!carry(N,q))throw Error("full contiguous block");observed++;}}
 if(observed!==L)throw Error("block length");
 if((L>=a)!==(R<p**BigInt(a*(j-1)+1)))throw Error("full-demand threshold");
 blockCases++;
}
for(let M=2n;M<=12n;M++)for(let N=0n;N<=50n;N++)for(const p of primes){
 if(gcd(p,M)!==1n)continue;
 for(let e=1;e<=3;e++){
  const q=p**BigInt(e),base=M*N%q;
  for(let k=0n;k<M;k++){
   const R=base+k*q;if(R===0n)continue;
   const c=R*inverse(q%M,M)%M;
   if(c===0n||2n*c>M||R>=c*q)continue;
   if(((M-c)*q+R)/M!==N%q||!carry(N,q))throw Error("extended lower-half phase");
   extendedPhaseCases++;
  }
 }
}
for(let M=2n;M<=12n;M++)for(const p of primes){
 if(p%M!==1n)continue;
 for(let c0=1n;2n*c0<=M;c0++)for(let a=1;a<=3;a++)for(let j=1;j<=4;j++)for(let k=0n;k<=4n;k++){
  const F=p**BigInt(a),R=c0+M*k;
  const A=(M-R%M)*inverse(F**BigInt(j)%M,M)%M;
  const N=(A*F**BigInt(j)+R)/M,J=a*j;
  let ell=0;for(let q=p;c0*q<=R;q*=p)ell++;
  const L=Math.max(0,J-ell);let observed=0;
  for(let e=1;e<=J;e++){const q=p**BigInt(e);if(R<c0*q){if(!carry(N,q))throw Error("scaled contiguous block");observed++;}}
  if(observed!==L)throw Error("scaled block length");
  if((L>=a)!==(R<c0*p**BigInt(a*(j-1)+1)))throw Error("scaled full-demand threshold");
  scaledBlockCases++;
 }
}
const result={residueCases,halfCases,blockCases,extendedPhaseCases,scaledBlockCases,allChecksPassed:true,
 scope:"bounded exact audit of canonical residue formula, half-modulus phase, block length, and full-demand threshold; not a proof by enumeration"};
writeFileSync(new URL('./carry-block-audit.json',import.meta.url),JSON.stringify(result,null,2)+'\n');
console.log(JSON.stringify(result));
