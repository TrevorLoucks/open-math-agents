// Exact independent check of the finite phase formula; bounded, no external packages.
function assert(x:boolean,msg:string){if(!x)throw Error(msg)}
function prime(n:number){if(n<2)return false;for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true}
function choose(m:number,k:number){let r=1n;for(let j=1;j<=k;j++)r=r*BigInt(m-j+1)/BigInt(j);return r}
function mod(x:bigint,c:bigint){return (x%c+c)%c}
function inverse(a:bigint,c:bigint){if(c===1n)return 0n;for(let x=1n;x<c;x++)if(a*x%c===1n)return x;throw Error("nonunit")}
function valuation(n:bigint,p:bigint){let a=0;while(n%p===0n){a++;n/=p}return a}
function carryVal(n:bigint,p:bigint){let count=0,carry=0n;while(n>0n||carry>0n){const digit=n%p;carry=(2n*digit+carry)/p;count+=Number(carry);n/=p}return count}
function legendre(n:bigint,p:bigint){let sum=0n;while(n>0n){n/=p;sum+=n}return sum}
const primes:number[]=[];for(let p=300001;p<=301000;p+=2)if(prime(p))primes.push(p);
let tested=0,equalityCuts=0,adverse=0;
const example:Record<string,unknown>[]=[];
for(let m=1;m<=6;m++)for(let c0=1;c0<=12;c0++)for(let H0=1;H0<=3;H0++)for(const p0 of primes){
 const c=BigInt(c0),H=BigInt(H0),p=BigInt(p0),t=H*p+1n,R=t%c;
 if((R**BigInt(m)-1n)%c!==0n)continue;
 const coefficientBound=(2n**BigInt(m))*H**BigInt(m);
 assert(4n*coefficientBound<p-1n,"uniform tail hypothesis");
 const n=(t**BigInt(m)-1n)/c;
 const ainv=inverse(p%c,c);
 let prediction=0;
 const residues:number[]=[];
 for(let j=2;j<=m;j++){
  let Tj=0n;for(let k=j;k<=m;k++)Tj+=choose(m,k)*(R-1n)**BigInt(k);
  const r=mod(ainv**BigInt(j)*Tj,c);
  residues.push(Number(r));
  if(2n*r>=c)prediction++;
  if(2n*r===c)equalityCuts++;
 }
 const actual=carryVal(n,p);
 const factorial=Number(legendre(2n*n,p)-2n*legendre(n,p));
 assert(valuation(n,p)===1,"demand");
 assert(prediction===actual&&actual===factorial,"phase/carry/Legendre disagreement");
 if(prediction===0)adverse++;
 tested++;
 if(m===4&&c0===3&&R===2n&&!example.some(e=>e.primeClass===Number(p%c)))
  example.push({primeClass:Number(p%c),H:H0,p:p0,residues,valuation:actual});
}
console.log(JSON.stringify({primeCount:primes.length,tested,equalityCuts,adverse,example},null,2));
