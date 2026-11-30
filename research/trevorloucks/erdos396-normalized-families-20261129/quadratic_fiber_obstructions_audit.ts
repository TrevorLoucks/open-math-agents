// Exact finite checks for quadratic_fiber_composition_obstructions.md.
function mul(a: bigint[], b: bigint[]): bigint[] {
  const c=Array<bigint>(a.length+b.length-1).fill(0n);
  for(let i=0;i<a.length;i++) for(let j=0;j<b.length;j++) c[i+j]+=a[i]*b[j];
  return c;
}
function assert(ok: boolean, why: string): asserts ok { if(!ok) throw new Error(why); }
const factors: bigint[][][]=[
  [[-4n,1n],[-15n,4n,1n]],
  [[-5n,1n],[-1n,1n],[6n,1n]],
  [[0n,1n],[-31n,0n,1n]],
  [[5n,1n],[1n,1n],[-6n,1n]],
  [[4n,1n],[-15n,-4n,1n]]
];
const identities=factors.map((fs,i)=>{
  const actual=fs.reduce(mul,[1n]);
  const expected=[BigInt(60-30*i),-31n,0n,1n];
  assert(actual.length===expected.length && actual.every((v,j)=>v===expected[j]),"fiber identity "+i);
  return {row:i,coefficients:actual.map(String)};
});
const discriminants=[76,124,76];
for(const disc of discriminants) {
  assert(!Number.isInteger(Math.sqrt(disc)),"quadratic discriminant is a square");
}
function phi(n:number):number {
  let remaining=n, answer=n;
  for(let p=2;p*p<=remaining;p++) if(remaining%p===0) {
    answer=answer/p*(p-1);
    while(remaining%p===0) remaining/=p;
  }
  if(remaining>1) answer=answer/remaining*(remaining-1);
  return answer;
}
const phi16:number[]=[], phi4:number[]=[];
for(let n=1;n<=512;n++) {
  const value=phi(n);
  assert(2*value*value>=n,"totient lower bound check");
  if(value<=16) phi16.push(n);
  if(value<=4) phi4.push(n);
}
assert(Math.max(...phi16)===60,"Chebyshev degree bound");
assert(Math.max(...phi4)===12,"power degree bound");
const receipt={
  status:"passed",
  scope:"Five exact fiber identities, three irreducible quadratics, and certified finite totient enumeration; no general family search.",
  identities,discriminants,
  totient_bound_16:{complete_search_limit:512,values:phi16,maximum:60},
  totient_bound_4:{complete_search_limit:32,values:phi4,maximum:12}
};
const output=process.argv[2];
assert(!!output,"receipt path required");
await Bun.write(output,JSON.stringify(receipt,null,2)+"\n");
console.log(JSON.stringify({status:receipt.status,fiber_identities:5,irreducible_quadratics:3,chebyshev_degree_bound:60,power_degree_bound:12}));

