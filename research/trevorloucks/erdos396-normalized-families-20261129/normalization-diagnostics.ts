import { createHash } from "node:crypto";
import { readFileSync } from "node:fs";

type Poly = bigint[];
const assert = (b: boolean, m: string): void => { if (!b) throw new Error(m); };
const trim = (a: Poly): Poly => { while (a.length > 1 && a.at(-1) === 0n) a.pop(); return a; };
const mul = (a: Poly, b: Poly): Poly => {
  const c = Array<bigint>(a.length + b.length - 1).fill(0n);
  for (let i = 0; i < a.length; i++) for (let j = 0; j < b.length; j++) c[i+j] += a[i]*b[j];
  return trim(c);
};
const divRem = (aa: Poly, b: Poly): [Poly, Poly] => {
  const a = [...aa], q = Array<bigint>(Math.max(1, a.length-b.length+1)).fill(0n);
  assert(b.at(-1) === 1n, "monic divisor required");
  for (let k = a.length-b.length; k >= 0; k--) {
    const z = a[k+b.length-1]; q[k] = z;
    for (let j=0;j<b.length;j++) a[k+j] -= z*b[j];
  }
  return [trim(q), trim(a)];
};
const evalP = (a: Poly, x: bigint): bigint => { let s=0n; for(let k=a.length-1;k>=0;k--)s=s*x+a[k];return s; };
const divisors = (n:number):number[] => { const out=[];for(let d=1;d<=n;d++)if(n%d===0)out.push(d);return out; };
const memo = new Map<number, Poly>();
const cyclo = (n:number):Poly => {
  const old=memo.get(n);if(old)return old;
  let a=Array<bigint>(n+1).fill(0n);a[0]=-1n;a[n]=1n;
  for(const d of divisors(n))if(d<n){const [q,r]=divRem(a,cyclo(d));assert(r.every(x=>x===0n),"cyclotomic exact division");a=q;}
  memo.set(n,a);return a;
};
const mod = (a:bigint,m:bigint):bigint => ((a%m)+m)%m;
const egcd=(a:bigint,b:bigint):[bigint,bigint,bigint]=>{
  let [r0,r1,s0,s1,t0,t1]=[a,b,1n,0n,0n,1n];
  while(r1!==0n){const q=r0/r1;[r0,r1]=[r1,r0-q*r1];[s0,s1]=[s1,s0-q*s1];[t0,t1]=[t1,t0-q*t1];}
  return [r0,s0,t0];
};
const inv=(a:bigint,m:bigint):bigint=>{const[g,s]=egcd(mod(a,m),m);assert(g===1n,"inverse exists");return mod(s,m);};
const powMod=(a:bigint,e:bigint,m:bigint):bigint=>{let r=1n;for(a=mod(a,m);e>0n;e>>=1n,a=a*a%m)if(e&1n)r=r*a%m;return r;};
const val=(a:bigint,p:bigint):number=>{assert(a!==0n,"valuation at zero");let e=0;while(a%p===0n){a/=p;e++;}return e;};
const crt=(a:bigint,m:bigint,b:bigint,n:bigint):[bigint,bigint]=>[mod(a+m*mod((b-a)*inv(m,n),n),m*n),m*n];
const sign=(x:bigint):number=>x<0n?-1:x>0n?1:0;
const bitLength=(x:bigint):number=>(x<0n?-x:x).toString(2).length;

const phaseRecords:unknown[]=[];
let canonicalChecks=0;
for(const [g,u,theta] of [[105,210n,1],[165,330n,-1]] as const){
  const M=u**BigInt(g)+1n;
  const N=Array<bigint>(g+1).fill(0n);N[0]=1n;N[g]=1n;
  const b=theta===1?1n:M-1n;
  let productFixed=1n;
  const factors:{e:number,F:Poly,A:Poly,R:Poly,j:number,f:bigint,k:bigint}[]=[];
  for(const e of divisors(g)){
    const F=cyclo(2*e);let power=[1n] as Poly;let chosen=false;
    for(let j=1;j<=8 && j*(F.length-1)<g;j++){
      power=mul(power,F);if(j<2)continue;
      const[A,R]=divRem(N,power);
      if(sign(R.at(-1)!)!==theta)continue;
      const f=evalP(F,u),k=BigInt(theta)*evalP(R,u);
      assert(k>0n&&2n*k<M,"base remainder phase bounds");
      assert(evalP(A,u)*f**BigInt(j)+evalP(R,u)===M,"base identity");
      assert(mod(b*evalP(A,u)*f**BigInt(j),M)===M-k,"quotient phase");
      productFixed*=f;factors.push({e,F,A,R,j,f,k});chosen=true;break;
    }
    assert(chosen,`same-sign certificate g=${g}, e=${e}`);
  }
  assert(productFixed===M,"fixed factors multiply to denominator");
  const cuts:unknown[]=[];
  for(const t of [1n,2n,3n]){
    const x=u+M*t,n=b*(x**BigInt(g)+1n)/M;let qp=1n;
    for(const z of factors){
      const Fx=evalP(z.F,x);assert(Fx%z.f===0n,"normalized factor integer");
      const q=Fx/z.f,modulus=q**BigInt(z.j),r=n%modulus;
      const candidate=((M-z.k)*modulus+b*evalP(z.R,x))/M;
      assert(candidate===r,"canonical residue identity");
      assert(2n*r>=modulus&&r<modulus,"upper-half normalized-factor residue");
      qp*=q;canonicalChecks++;
    }
    assert(b*qp===n,"exact normalized row factorization");
    cuts.push({parameterMultiplier:t.toString(),endpointBits:bitLength(n),checkedFactors:factors.length});
  }
  const top=factors.find(z=>z.e===g)!;
  if(g===105)assert(evalP(top.A,-1n)===0n,"old zero-quotient example retained");
  phaseRecords.push({g,u:u.toString(),theta,denominator:M.toString(),topQuotientAtMinusOne:evalP(top.A,-1n).toString(),factors:factors.map(z=>({e:z.e,j:z.j,remainderDegree:z.R.length-1,remainderLeading:z.R.at(-1)!.toString(),basePhaseNumerator:z.k.toString()})),cuts});
}

const exponentRecords:unknown[]=[];
let finitePrimeCarryChecks=0;
let denominatorUnitChecks=0;
for(const theta of [1n,-1n]){
  const gamma=[3n,5n],D=15n,u=30n,M=u**D+1n;
  const privatePrimes=[7n,17n];let T=0n,Tmod=1n;
  for(let i=0;i<2;i++){
    const p=privatePrimes[i],p2=p*p;
    assert(M%p!==0n&&D%p!==0n,"private prime outside conductor and denominator");
    const ti=mod((p-M*BigInt(i)-theta)*inv(M,p2),p2);
    [T,Tmod]=crt(T,Tmod,ti,p2);
  }
  if(T===0n)T+=Tmod;
  const b=[M*T+theta,M*(T+1n)+theta];
  const E=[55n,36n];
  assert((E[0]+E[1])%2n===1n,"odd total exponent");
  const C=b[0]**E[0]*b[1]**E[1];
  const a=gamma.map((g,i)=>b[0]**((E[0]-(i===0?1n:0n))/g)*b[1]**((E[1]-(i===1?1n:0n))/g));
  for(let i=0;i<2;i++){
    assert(C/b[i]===a[i]**gamma[i],"common power identity");
    assert(a[i]%M===1n,"parity gives every root coefficient residue one");
    assert(val(b[i],privatePrimes[i])===1,"private valuation one");
    assert(b[1-i]%privatePrimes[i]!==0n,"private prime not shared");
    assert(val(a[1-i],privatePrimes[i])%Number(gamma[i])!==0,"irreducibility valuation certificate");
  }
  assert(mod(C,M)===mod(theta,M),"common C residue");
  const localChecks:unknown[]=[];
  for(const p of [2n,3n,5n,7n,17n,19n,23n]){
    const H=val(b[0],p)+val(b[1],p);if(H===0)continue;
    const vC=val(C,p),vD=val(D,p),aa=Math.max(2,vD+1),k0=vC+aa+vD;
    assert(a.every(ai=>ai%p===0n),"all variable factors units at fixed coefficient prime");
    const modulus=p**BigInt(k0+H),p0=p**BigInt(k0),pH=p**BigInt(H);
    const nBase=mod((C+b[1])*inv(M,modulus),modulus);
    const target=nBase%p0+(pH-1n)*p0;
    const Gtarget=mod(((target-nBase)/p0)*M*inv(C/p**BigInt(vC),pH),pH);
    const pa=p**BigInt(aa),den=p**BigInt(aa+vD);
    const G=(z:bigint)=>((1n+pa*z)**D-1n)/den;
    let z=0n,pk=1n;
    for(let k=0;k<H;k++){
      const next=pk*p;let matches=0,chosen=0n;
      for(let digit=0n;digit<p;digit++)if(mod(G(z+digit*pk)-Gtarget,next)===0n){matches++;chosen=z+digit*pk;}
      assert(matches===1,"unique finite Hensel digit");z=chosen;pk=next;
    }
    const xp=1n+pa*z;
    const nResidue=mod((C*powMod(xp,D,modulus)+b[1])*inv(M,modulus),modulus);
    assert(nResidue===target,"forced target digits");
    for(let k=k0+1;k<=k0+H;k++){
      const cut=p**BigInt(k);assert(2n*(nResidue%cut)>=cut,"fixed-prime carry");finitePrimeCarryChecks++;
    }
    localChecks.push({p:p.toString(),demand:H,carryLevels:[k0+1,k0+H],xResidue:xp.toString(),xModulus:(p**BigInt(aa+H)).toString()});
  }
  const denominatorChecks:unknown[]=[];
  const nAtBase=(C*u**D+b[1])/M;
  assert((C*u**D+b[1])%M===0n,"basepoint endpoint integrality");
  for(const p of [11n,13n,31n,67n]){
    assert(M%p===0n,"selected denominator prime");
    const derivative=mod(C*D*powMod(u,D-1n,p),p);
    const lift=mod((-1n-nAtBase)*inv(derivative,p),p);
    const x=u+M*lift,n=(C*x**D+b[1])/M;
    assert(mod(n,p)===p-1n,"denominator-prime Hensel target");
    for(let i=0;i<2;i++)for(const e of divisors(Number(gamma[i]))){
      const F=cyclo(2*e),Gamma=D/gamma[i];
      const f=evalP(F,u**Gamma),Fx=evalP(F,a[i]*x**Gamma);
      assert(Fx%f===0n,"normalized denominator factor integrality");
      assert((Fx/f)%p!==0n,"every normalized factor unit at denominator prime");
      denominatorUnitChecks++;
    }
    denominatorChecks.push({p:p.toString(),valuationInM:val(M,p),lift:lift.toString(),endpointResidue:mod(n,p).toString()});
  }
  exponentRecords.push({theta:theta.toString(),gamma:gamma.map(String),M:M.toString(),T:T.toString(),coefficients:b.map(String),exponents:E.map(String),privateValuations:privatePrimes.map((p,j)=>({p:p.toString(),otherRowExponent:val(a[1-j],p)})),localChecks,denominatorChecks});
}

const result={status:"passed",scope:"Finite exact checks of normalization, parity compatibility, private-prime valuations, and finite carry preparation; no prime values or asymptotic theorem asserted.",sourceSha256:createHash("sha256").update(readFileSync(import.meta.filename)).digest("hex"),canonicalChecks,finitePrimeCarryChecks,denominatorUnitChecks,phaseRecords,exponentRecords};
console.log(JSON.stringify(result,null,2));
