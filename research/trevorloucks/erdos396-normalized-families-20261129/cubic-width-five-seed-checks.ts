// Exact algebraic certificate only; no carry or divisibility-density claim.
type Poly=bigint[];
function mul(a:Poly,b:Poly):Poly{
  const out=Array<bigint>(a.length+b.length-1).fill(0n);
  a.forEach((x,i)=>b.forEach((y,j)=>out[i+j]+=x*y));return out;
}
function product(fs:Poly[]):Poly{return fs.reduce(mul,[1n]);}
function same(a:Poly,b:Poly):boolean{return a.length===b.length&&a.every((x,i)=>x===b[i]);}
function gcd(a:bigint,b:bigint):bigint{while(b)[a,b]=[b,a%b];return a<0n?-a:a;}
const P:Poly=[0n,-31n,0n,1n];
const fibers:Poly[][]=[
  [[-4n,1n],[-15n,4n,1n]],
  [[-5n,1n],[-1n,1n],[6n,1n]],
  [[0n,1n],[-31n,0n,1n]],
  [[5n,1n],[1n,1n],[-6n,1n]],
  [[4n,1n],[-15n,-4n,1n]],
];
fibers.forEach((fs,i)=>{
  const expected=[...P];expected[0]=BigInt(60-30*i);
  if(!same(product(fs),expected))throw new Error('Original fiber identity failed');
});
const n:Poly=[1n,-28n,90n,900n];
const coefficients=[1n,2n,1n,2n,1n];
const normalized:Poly[][]=[
  [[-1n,10n],[-1n,18n,90n]],
  [[0n,1n],[-2n,15n],[7n,30n]],
  [[1n,30n],[-1n,2n,30n]],
  [[1n,5n],[1n,15n],[-1n,6n]],
  [[1n,6n],[-3n,-10n,150n]],
];
normalized.forEach((fs,i)=>{
  const expected=[...n];expected[0]-=BigInt(i);
  if(!same(product(fs).map(x=>x*coefficients[i]),expected))throw new Error('Normalized identity failed');
  fs.forEach(f=>{if(f.reduce(gcd,0n)!==1n)throw new Error('Nonprimitive factor');});
});
const quadraticDiscriminants=normalized.flat().filter(f=>f.length===3).map(f=>f[1]*f[1]-4n*f[0]*f[2]);
for(const d of quadraticDiscriminants){const s=BigInt(Math.floor(Math.sqrt(Number(d))));if(s*s===d)throw new Error('Unexpected split quadratic');}
console.log(JSON.stringify({status:'all exact BigInt algebra checks passed',originalPolynomial:P,
  originalFibers:fibers,parameterProgression:'X=30t+1',endpoint:n,coefficients,normalizedFactors:normalized,
  quadraticDiscriminants,identityChecks:10,primitiveFactorChecks:normalized.flat().length,
  scope:'Five consecutive cubic fibers factor into degrees at most two, with two fully split fibers. No analytic transfer or Erdos396 consequence is claimed.'},
  (_,v)=>typeof v==='bigint'?v.toString():v,2));
