function pm(a:bigint,e:bigint,m:bigint){let r=1n;for(;e;e>>=1n,a=a*a%m)if(e&1n)r=r*a%m;return r;}
function gcd(a:bigint,b:bigint){while(b)[a,b]=[b,a%b];return a;}
function probable(n:bigint){if(n<2n)return false;for(const p of [2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n]){if(n===p)return true;if(n%p===0n)return false;}let d=n-1n,s=0;while(!(d&1n)){d>>=1n;s++;}for(let a of [2n,325n,9375n,28178n,450775n,9780504n,1795265022n]){a%=n;if(a===0n)continue;let x=pm(a,d,n);if(x===1n||x===n-1n)continue;let pass=false;for(let j=1;j<s;j++){x=x*x%n;if(x===n-1n){pass=true;break;}}if(!pass)return false;}return true;}
let steps=0;const budget=5_000_000;
function rho(n:bigint){for(let c=1n;c<10n;c++){let x=2n,y=2n,q=1n;for(let i=0;i<200000&&steps<budget;i++){x=(x*x+c)%n;y=(y*y+c)%n;y=(y*y+c)%n;steps++;q=q*(x>y?x-y:y-x)%n;if(i%64===63){const d=gcd(q,n);if(d>1n){if(d<n)return d;break;}q=1n;}}if(steps>=budget)break;}return undefined;}
const small:number[]=[];for(let i=2;i<=1000;i++)if(small.every(p=>i%p!==0))small.push(i);
function partial(n:bigint):bigint[]{const out:bigint[]=[];for(const p0 of small){const p=BigInt(p0);while(n%p===0n){out.push(p);n/=p;}}function rec(x:bigint):bigint[]{if(x===1n)return[];if(probable(x))return[x];const d=rho(x);if(!d)throw Error("bounded rho exhausted for "+x);return[...rec(d),...rec(x/d)];}return [...out,...rec(n)];}
function vpF(n:bigint,p:bigint){let a=0n;while(n){n/=p;a+=n;}return a;}
const p=271613602977153099649378586566681n;
const certs=new Map<string,unknown>();
function certify(q:bigint){const key=String(q);if(certs.has(key))return;if(q===2n){certs.set(key,{n:"2",base:true});return;}const fs=partial(q-1n);if(fs.reduce((a,b)=>a*b,1n)!==q-1n)throw Error("factor product");for(const f of fs)certify(f);const uniq=[...new Set(fs)];let generator:bigint|undefined;for(let a=2n;a<=2000n;a++)if(pm(a,q-1n,q)===1n&&uniq.every(r=>gcd(pm(a,(q-1n)/r,q)-1n,q)===1n)){generator=a;break;}if(!generator)throw Error("no Lucas witness");certs.set(key,{n:key,factors:fs.map(String),generator:String(generator),residues:uniq.map(r=>({q:String(r),residue:String(pm(generator!,(q-1n)/r,q)),gcd:String(gcd(pm(generator!,(q-1n)/r,q)-1n,q))}))});}
certify(p);
const n=6n**105n+1n;
const digits:bigint[]=[];for(let q=n;q;q/=p)digits.push(q%p);
console.log(JSON.stringify({prime:String(p),n:String(n),v:Number(vpF(2n*n,p)-2n*vpF(n,p)),demand:n%p===0n&&n%(p*p)!==0n?1:null,digits:digits.map(String),doubleDigitsBelowBase:digits.every(d=>2n*d<p),orderChecks:[1n,2n,3n,5n,7n].map(q=>({exponent:String(210n/q),residue:String(pm(6n,210n/q,p))})),cyclotomicCoFactor:"71191",factorProduct:String(71191n*p),certificates:[...certs.values()],rhoSteps:steps},null,2));
