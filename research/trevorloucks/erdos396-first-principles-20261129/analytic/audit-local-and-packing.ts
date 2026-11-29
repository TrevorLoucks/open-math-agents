/** Exact arithmetic diagnostics for local-carries-smooth-blocks.md. */
function assert(ok: boolean, message: string): asserts ok {
  if (!ok) throw new Error(message);
}
function primesTo(B: number): bigint[] {
  const out: bigint[]=[];
  for(let p=2;p<=B;p++) {
    let prime=true;
    for(let q=2;q*q<=p;q++) if(p%q===0) {prime=false;break;}
    if(prime) out.push(BigInt(p));
  }
  return out;
}
function vp(n:bigint,p:bigint):number {
  assert(n>0n,"vp requires positive n");
  let a=0;while(n%p===0n){n/=p;a++;}return a;
}
function vpFactorial(n:bigint,p:bigint):bigint {
  let a=0n;while(n>0n){n/=p;a+=n;}return a;
}
function factorial(n:number):bigint {
  let f=1n;for(let i=2;i<=n;i++)f*=BigInt(i);return f;
}
let endpoints=0,primeChecks=0,lowestSlack:bigint|undefined;
const examples:unknown[]=[];
for(let w=1;w<=40;w++)for(const B of [2,3,5,11,31]) {
  const primes=primesTo(B),fact=factorial(w);
  const M=fact*primes.reduce((a,p)=>a*p,1n);
  assert(M>BigInt(w),"modulus must exceed width");
  for(const m of [1n,2n,3n,7n,19n,101n]) {
    const n=M*(m+1n)-1n;endpoints++;
    for(const p of primes) {
      const expected=vp(fact,p);
      let demand=0;
      for(let i=0;i<w;i++)demand+=vp(n-BigInt(i),p);
      const supply=vpFactorial(2n*n,p)-2n*vpFactorial(n,p);
      const e=vp(M,p);
      assert(demand===expected,"full product demand differs from w!");
      assert(e===expected+1,"wrong primorial exponent");
      assert(supply>=BigInt(e),"insufficient carries");
      const slack=supply-BigInt(demand);
      lowestSlack=lowestSlack===undefined||slack<lowestSlack?slack:lowestSlack;
      primeChecks++;
      if(w===18&&B===31&&m===1n)examples.push({p:String(p),demand,supply:String(supply),guaranteed:e});
    }
  }
}
function pack(factors:bigint[],C:bigint,Y:bigint) {
  const x=factors.reduce((a,p)=>a*p,1n);
  assert(C>=2n&&Y>=2n*C**3n&&x>=Y**3n,"invalid packing input");
  assert(factors.every(p=>p>=2n&&p<=C),"factor outside bound");
  let pos=0;const parts:bigint[]=[];
  for(let j=0;j<3;j++) {
    let a=1n;
    while(pos<factors.length&&a*factors[pos]<=Y)a*=factors[pos++];
    assert(a<=Y&&a*C>Y,"bounded-divisor lemma failed");parts.push(a);
  }
  const abc=parts.reduce((a,p)=>a*p,1n);
  assert(x%abc===0n&&abc>2n*Y**2n,"packing conclusion failed");
  if(x<=2n*Y**3n)assert(x/abc<=Y,"fourth factor bound failed");
  return {x,parts,abc,remaining:x/abc};
}
let packChecks=0,withUpperBound=0;
for(const Cn of [2,3,5]) {
  const primes=primesTo(Cn),C=BigInt(Cn),Y=2n*C**3n;
  const visit=(ix:number,fs:bigint[])=>{
    if(ix===primes.length){
      const x=fs.reduce((a,p)=>a*p,1n);
      if(x>=Y**3n){pack(fs,C,Y);packChecks++;if(x<=2n*Y**3n)withUpperBound++;}
      return;
    }
    for(let count=0;count<=15;count++)visit(ix+1,[...fs,...Array(count).fill(primes[ix])]);
  };visit(0,[]);
}
let seed=0x3962026;
const next=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;};
for(let test=0;test<1000;test++){
  const Cn=[2,3,5,7,11,13][next()%6],C=BigInt(Cn),primes=primesTo(Cn);
  const Y=2n*C**3n+BigInt(next()%100),fs:bigint[]=[];let x=1n;
  while(x<Y**3n){const p=primes[next()%primes.length];fs.push(p);x*=p;}
  pack(fs,C,Y);packChecks++;if(x<=2n*Y**3n)withUpperBound++;
}
console.log(JSON.stringify({arithmetic:"BigInt",local:{widths:[1,40],cutoffs:[2,3,5,11,31],parameters:[1,2,3,7,19,101],endpoints,primeChecks,lowestSlack:String(lowestSlack),exampleWidth18Cutoff31:examples},packing:{packChecks,withUpperBound,exhaustiveFactorMultiplicityRange:[0,15],exhaustiveBounds:[2,3,5],randomTests:1000,randomSeed:"0x3962026"},scope:"Checks only finite-prime arithmetic and divisor packing; no computation or proof of the Balog-Wooley theorem or moving-prime carries."},null,2));
