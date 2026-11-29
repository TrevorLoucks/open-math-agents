// Independent verifier: accepts only full recursive Lucas certificates, then
// checks every numerical assertion used in the cyclotomic carry obstruction.
// It does not use probable-prime tests, Pollard rho, or the generator's residues.
type Cert={n:string,base?:boolean,factors?:string[],generator?:string};
const source=await Bun.file(new URL('./order-obstruction-certificate.json',import.meta.url)).json();
function assert(ok:boolean,label:string):asserts ok {if(!ok)throw Error(label);}
function modPower(a:bigint,e:bigint,m:bigint):bigint {
  if(e===0n)return 1n%m;
  const h=modPower(a,e/2n,m),s=h*h%m;
  return e%2n===0n?s:s*(a%m)%m;
}
function hcf(a:bigint,b:bigint):bigint {a=a<0n?-a:a;b=b<0n?-b:b;return b===0n?a:hcf(b,a%b);}
const certs=new Map<string,Cert>();
for(const c of source.certificates as Cert[]){assert(!certs.has(c.n),'duplicate certificate');certs.set(c.n,c);}
const proved=new Set<string>(),active=new Set<string>();let modularChecks=0;
function verifyPrime(s:string):void {
  if(proved.has(s))return;
  assert(!active.has(s),'cyclic certificate');active.add(s);
  const c=certs.get(s);assert(!!c,'missing certificate '+s);const q=BigInt(s);
  if(q===2n){assert(c.base===true,'base certificate');}
  else {
    assert(q>2n&&q%2n===1n&&!!c.factors&&!!c.generator,'certificate shape');
    const fs=c.factors.map(BigInt);assert(fs.reduce((a,b)=>a*b,1n)===q-1n,'full factorization '+s);
    for(const f of fs){assert(f>=2n&&f<q,'strict recursive descent');verifyPrime(String(f));}
    const g=BigInt(c.generator);assert(g>1n&&g<q,'generator range');
    assert(modPower(g,q-1n,q)===1n,'Fermat '+s);modularChecks++;
    for(const f of new Set(fs)){assert(hcf(modPower(g,(q-1n)/f,q)-1n,q)===1n,'Lucas gcd '+s);modularChecks++;}
  }
  active.delete(s);proved.add(s);
}
const p=BigInt(source.prime);verifyPrime(String(p));
const n=6n**105n+1n;assert(String(n)===source.n,'N value');
assert(n%p===0n&&n%(p*p)!==0n,'denominator valuation 1');
const digits:bigint[]=[];let q=n;while(q>0n){digits.push(q%p);q/=p;}
assert(digits.map(String).join(',')===source.digits.join(','),'base-p digit values');
assert(digits.every(d=>2n*d<p),'all doubled digits below base');
let valuation=0n;for(let power=p;power<=2n*n;power*=p)valuation+=(2n*n)/power-2n*(n/power);
assert(valuation===0n&&source.v===0&&source.demand===1,'Legendre supply zero');
assert(modPower(6n,210n,p)===1n,'order divides 210');
for(const ell of [2n,3n,5n,7n])assert(modPower(6n,210n/ell,p)!==1n,'order exactly 210');
const ds=[1,3,5,7,15,21,35,105],cyclotomic=new Map<number,bigint>();
for(const d of ds){const numerator=6n**BigInt(d)+1n,denominator=[...cyclotomic].filter(([e])=>d%e===0).reduce((a,[,b])=>a*b,1n);assert(numerator%denominator===0n,'cyclotomic division');cyclotomic.set(d,numerator/denominator);}
assert(cyclotomic.get(105)===71191n*p,'Phi_210 factorization');
assert([...cyclotomic.values()].reduce((a,b)=>a*b,1n)===n,'all cyclotomic factors multiply to N');
const universalBound=7n**48n;
assert([...cyclotomic.values()].every(v=>v>0n&&v<=universalBound),'all cyclotomic factors bounded');
assert(universalBound*universalBound<2n*n,'every prime factor below sqrt(2N)');
console.log(JSON.stringify({status:'verified',certificateRule:'full recursive Lucas primality criterion',prime:String(p),certifiedPrimes:proved.size,modularChecks,n:String(n),demand:1,centralBinomialValuation:String(valuation),digits:digits.map(String),order:210,cyclotomicFactors:ds.map(d=>({index:2*d,value:String(cyclotomic.get(d))})),universalFactorBound:String(universalBound),universalBoundSquaredBelow2N:true},null,2));
