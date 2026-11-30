// Exact 45-class global phase census, plus the small X0=83 progression.
// Run: bun cubic-residue-optimum.ts
const roots=[-8,3,5,-7,0,7,-5,-3,8],m=120;
function gcd(a:number,b:number):number{while(b)[a,b]=[b,a%b];return Math.abs(a);}
const mod=(a:number,n:number)=>((a%n)+n)%n;
const units=Array.from({length:119},(_,j)=>j+1).filter(h=>gcd(h,m)===1);
function counts(x:number,r:number,f:number){
  const c=[mod(f*f*(x+2*r),m),mod(f*f*f,m)];
  const signs=[Math.sign(3*r*r-49),r?Math.sign(r):-1];
  const bad:[number[],number[]]=[[],[]];
  for(const h of units){
    const good=c.map((a,j)=>{
      const v=mod(a*mod(h**(j+2),m),m);
      return v>60||(v===60&&signs[j]>0)||(v===0&&signs[j]<0);
    });
    if(!good[0])bad[0].push(h);
    if(!good[0]&&!good[1])bad[1].push(h);
  }
  return{phaseCoefficients:c,badCounts:bad.map(v=>v.length),badClasses:bad};
}
const classes=[];
for(let x=0;x<m;x++){
  if(mod(x*x*x-49*x,m)!==0)continue;
  const factors=roots.map(r=>{
    const g=gcd(x-r,m),answer=counts(x,r,g);
    // Cross-check against an actual positive basepoint with its full S-part.
    let v=x+120-r,f=1;
    for(const p of[2,3,5,7])while(v%p===0){v/=p;f*=p;}
    const actual=counts(x+120,r,f);
    if(actual.badCounts.some((v,j)=>v!==answer.badCounts[j]))throw new Error('Image reduction mismatch');
    return{root:r,gcdWith120:g,...answer};
  });
  const badCounts=[0,1].map(j=>factors.reduce((v,f)=>v+f.badCounts[j],0));
  classes.push({residue:x,badCounts,factors});
}
if(classes.length!==45)throw new Error('Expected45 admissible classes');
const pareto=classes.filter(a=>!classes.some(b=>b.badCounts[0]<=a.badCounts[0]&&
  b.badCounts[1]<=a.badCounts[1]&&(b.badCounts[0]<a.badCounts[0]||b.badCounts[1]<a.badCounts[1])));
if(pareto.length!==1||pareto[0].residue!==83||pareto[0].badCounts[0]!==32||pareto[0].badCounts[1]!==16)
  throw new Error('Unexpected global optimum');

type Poly=bigint[];
function multiply(p:Poly,q:Poly):Poly{
  const r=Array<bigint>(p.length+q.length-1).fill(0n);
  p.forEach((a,i)=>q.forEach((b,j)=>r[i+j]+=a*b));return r;
}
function gcdB(a:bigint,b:bigint):bigint{while(b)[a,b]=[b,a%b];return a<0n?-a:a;}
const X0=83n,L=105840000n,fs=[7n,80n,6n,90n,1n,4n,8n,2n,75n];
const n:Poly=[4732n,L*(3n*X0*X0-49n)/120n,3n*X0*L*L/120n,L*L*L/120n];
const rowCoefficients=[28n,3n,10n];
const factors=roots.map((r,j)=>{
  const root=BigInt(r),f=fs[j],slope=L/f,intercept=(X0-root)/f;
  if(L%f||(X0-root)%f||gcdB(slope,intercept)!==1n)throw new Error('Invalid linear form');
  if(![2n,3n,5n,7n].every(p=>slope%p===0n&&intercept%p!==0n))throw new Error('S-unit failure');
  const A=[f*(3n*root*root-49n),3n*root*f*f,f*f*f];
  return{root,f,slope,intercept,A,...counts(83,r,Number(f))};
});
rowCoefficients.forEach((c,row)=>{
  const product=factors.slice(row*3,row*3+3).reduce((p,q)=>multiply(p,[q.intercept,q.slope]),[c]);
  const expected=[...n];expected[0]-=BigInt(row);
  if(product.some((v,j)=>v!==expected[j]))throw new Error('Polynomial factorization failed');
});
const fixedCuts=[{prime:2n,demand:3,exponents:[3,4,5]},
  {prime:3n,demand:1,exponents:[2]},{prime:5n,demand:1,exponents:[3]},
  {prime:7n,demand:1,exponents:[2]}].map(p=>({...p,cuts:p.exponents.map(e=>{
    const modulus=p.prime**BigInt(e),residue=n[0]%modulus;
    if(2n*residue<modulus||!n.slice(1).every(c=>c%modulus===0n))throw new Error('Fixed carry failed');
    return{exponent:e,modulus,residue};
  })}));
const result={status:'exact global finite-phase optimum and explicit algebraic certificate',
  modulus:m,unitClasses:units.length,admissibleResidueClasses:classes.length,
  globalMinimumBadCounts:[32,16],globalMinimumBadProportions:['1','1/2'],
  uniqueOptimalBasepointResidue:83,
  reduction:'H->fH maps U(120) uniformly onto gcd(f,120)*U(120/gcd(f,120)); gcd(f,120)=gcd(X0-r,120). Boundary signs depend only on r. Hence the complete45-class table covers every admissible X0>8 in this full-S-part normalization class.',
  classTable:classes.map(c=>({residue:c.residue,badCounts:c.badCounts})),
  certificate:{X0,step:L,nPolynomial:n,rowCoefficients,factors,fixedCuts,
    admissibility:'All forms primitive and constant units at2,3,5,7; larger primes have at most9 forbidden classes.'},
  limitations:'This optimality is for the fixed cubic and specified normalization class and selected cuts only. No analytic density transfer or solution of Erdős396 is asserted.'};
console.log(JSON.stringify(result,(_,v)=>typeof v==='bigint'?v.toString():v,2));
