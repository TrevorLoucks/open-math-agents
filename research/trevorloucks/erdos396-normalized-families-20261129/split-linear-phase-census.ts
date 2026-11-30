// Exact algebra and finite residue census only. No analytic density theorem is
// asserted by this program. Run with: bun split-linear-phase-census.ts

type Poly = bigint[];
type Input = {
  name: string; numerator: Poly; denominator: bigint;
  xOffset: bigint; xSlope: bigint; roots: bigint[][]; contents: bigint[][];
  parameterOffset: bigint; parameterStride: bigint;
  fixedCuts: {prime: bigint; exponents: number[]}[];
};

const abs = (a: bigint) => a < 0n ? -a : a;
function gcd(a: bigint, b: bigint): bigint {
  a = abs(a); b = abs(b);
  while (b) [a,b] = [b,a%b];
  return a;
}
const mod = (a: bigint, m: bigint) => ((a%m)+m)%m;
function inv(a: bigint,m: bigint): bigint {
  let [r,s,u,v] = [m,mod(a,m),0n,1n];
  while (s) {
    const q = r/s;
    [r,s,u,v] = [s,r-q*s,v,u-q*v];
  }
  if(r!==1n) throw new Error('inverse of nonunit');
  return mod(u,m);
}
function choose(n:number,k:number):bigint {
  let v=1n;
  for(let j=1;j<=k;j++) v=v*BigInt(n-j+1)/BigInt(j);
  return v;
}
function composeAffine(p:Poly,a:bigint,b:bigint):Poly {
  return p.map((_,k)=>p.reduce((v,c,j)=>j<k?v:
    v+c*choose(j,k)*a**BigInt(k)*b**BigInt(j-k),0n));
}
function multiply(p:Poly,q:Poly):Poly {
  const r=Array<bigint>(p.length+q.length-1).fill(0n);
  p.forEach((a,i)=>q.forEach((b,j)=>r[i+j]+=a*b));
  return r;
}
function evaluate(p:Poly,t:bigint):bigint {
  return p.reduceRight((v,c)=>v*t+c,0n);
}
function exactDivide(a:bigint,b:bigint):bigint {
  if(a%b) throw new Error('nonintegral exact division');
  return a/b;
}
function assert(ok:boolean,message:string):void {
  if(!ok) throw new Error(message);
}
function fraction(n:bigint,d:bigint):string {
  const g=gcd(n,d);return `${n/g}/${d/g}`;
}
function valuation(a:bigint,p:bigint):number {
  let v=0;while(a%p===0n){a/=p;v++;}return v;
}

const examples:Input[]=[
  {
    name:'quartic-width-two',numerator:[784n,0n,-65n,0n,1n],denominator:720n,
    xOffset:719n,xSlope:720n,
    roots:[[-7n,-4n,4n,7n],[-8n,-1n,1n,8n]],
    contents:[[6n,3n,5n,8n],[1n,720n,2n,9n]],
    parameterOffset:0n,parameterStride:720n**7n,
    fixedCuts:[{prime:2n,exponents:[1]},{prime:3n,exponents:[13,14]}]
  },
  {
    name:'cubic-width-three',numerator:[120n,-49n,0n,1n],denominator:120n,
    xOffset:1295n,xSlope:2520n,
    roots:[[-8n,3n,5n],[-7n,0n,7n],[-5n,-3n,8n]],
    contents:[[1n,4n,30n],[42n,35n,56n],[20n,2n,9n]],
    parameterOffset:126n,parameterStride:210n**10n,
    fixedCuts:[{prime:2n,exponents:[2]},{prime:3n,exponents:[1]},
      {prime:7n,exponents:[6,7,10]}]
  }
];

const output=examples.map(input=>{
  const m=input.denominator,degree=input.numerator.length-1;
  const nPoly=composeAffine(input.numerator,input.xSlope,input.xOffset)
    .map(c=>exactDivide(c,m));
  const n0=evaluate(nPoly,input.parameterOffset);
  const units:bigint[]=[];
  for(let h=1n;h<m;h++)if(gcd(h,m)===1n)units.push(h);
  const rows=input.roots.map((roots,row)=>{
    const fs=input.contents[row];
    const coefficient=exactDivide(fs.reduce((a,b)=>a*b,1n),m);
    const factors=roots.map((root,index)=>{
      const f=fs[index];
      const slope=exactDivide(input.xSlope,f);
      const intercept=exactDivide(input.xOffset-root,f);
      const expanded=composeAffine(input.numerator,f,root);
      assert(expanded[0]===m*BigInt(row),'incorrect row root');
      const q0=mod(slope*input.parameterOffset+intercept,m);
      assert(gcd(q0,m)===1n,'q0 must be a unit');
      const finalSlope=slope*input.parameterStride;
      const finalIntercept=slope*input.parameterOffset+intercept;
      assert(gcd(finalSlope,finalIntercept)===1n,'nonprimitive linear form');
      assert(finalSlope%m===0n,'final slope must preserve q0');
      const phases:bigint[]=[];
      const lowerSigns:bigint[]=[];
      for(let j=2;j<=degree;j++){
        let low=0n;
        for(let l=1;l<j;l++)low+=expanded[l]*q0**BigInt(l);
        const phase=mod(-(inv(q0,m)**BigInt(j))*low,m);
        const high=expanded.slice(j).reduce((v,c,z)=>v+c*q0**BigInt(z),0n);
        assert(phase===mod(high,m),'phase/quotient inconsistency');
        phases.push(phase);
        const leading=expanded.slice(1,j).reverse().find(v=>v!==0n);
        assert(leading!==undefined,'zero lower remainder');
        lowerSigns.push(leading!);
      }
      function good(h:bigint,j:number):boolean {
        const r=mod(phases[j-2]*h**BigInt(j),m),sgn=lowerSigns[j-2];
        return 2n*r>m || (2n*r===m&&sgn>0n) || (r===0n&&sgn<0n);
      }
      const hist:Record<string,number>={};
      for(const h of units){
        const key=phases.map((_,z)=>good(h,z+2)?'1':'0').join('');
        hist[key]=(hist[key]??0)+1;
      }
      const bad=phases.map((_,z)=>{
        const finalCut=z+2;
        const classes=units.filter(h=>{
          for(let j=2;j<=finalCut;j++)if(good(h,j))return false;
          return true;
        });
        return {cuts:Array.from({length:finalCut-1},(_,z)=>z+2),
          count:classes.length,fraction:fraction(BigInt(classes.length),BigInt(units.length)),
          classes};
      });
      return {root,content:f,slope,intercept,finalSlope,finalIntercept,q0,
        coefficients:expanded.slice(1),phaseCoefficients:phases,
        lowerLeadingCoefficients:lowerSigns,bad,histogram:hist};
    });
    const product=factors.reduce((p,q)=>multiply(p,[q.intercept,q.slope]),[coefficient]);
    const expected=[...nPoly];expected[0]-=BigInt(row);
    assert(product.length===expected.length&&product.every((c,j)=>c===expected[j]),
      'row polynomial factorization failed');
    return {row,coefficient,factors};
  });
  const factors=rows.flatMap(r=>r.factors);
  const admissibility=[2n,3n,5n,7n].map(p=>{
    const good=[];
    for(let t=0n;t<p;t++)
      if(factors.every(q=>mod(q.finalSlope*t+q.finalIntercept,p)!==0n))good.push(t);
    assert(good.length>0,'fixed prime divisor');
    return {prime:p,goodResidues:good};
  });
  const fixedCoefficient=rows.reduce((v,r)=>v*r.coefficient,1n);
  const fixedPayments=input.fixedCuts.map(({prime,exponents})=>{
    const demand=valuation(fixedCoefficient,prime);
    assert(exponents.length>=demand,'insufficient fixed cuts');
    const cuts=exponents.map(exponent=>{
      const modulus=prime**BigInt(exponent),residue=mod(n0,modulus);
      assert(2n*residue>=modulus,'fixed prime carry failed');
      assert(input.parameterStride%modulus===0n,'fixed prime carry not preserved');
      return {exponent,modulus,residue};
    });
    assert(factors.every(q=>q.finalSlope%prime===0n&&q.finalIntercept%prime!==0n),
      'moving factor has fixed-prime demand');
    return {prime,demand,cuts};
  });
  const badSums=Array.from({length:degree-1},(_,z)=>{
    const count=factors.reduce((v,q)=>v+q.bad[z].count,0);
    return {cuts:Array.from({length:z+1},(_,j)=>j+2),count,
      denominator:units.length,fraction:fraction(BigInt(count),BigInt(units.length))};
  });
  return {name:input.name,status:'exact-algebra-and-finite-census-only',degree,m,
    nPolynomial:nPoly,parameterOffset:input.parameterOffset,
    parameterStride:input.parameterStride,nAtProgressionBase:n0,
    unitCount:units.length,rows,badSums,admissibility,fixedPayments,
    largePrimeAdmissibility:`Every prime greater than ${factors.length} has at most ${factors.length} forbidden classes; all linear forms are primitive.`,
    limitation:'No simultaneous prime values, prime-power density transfer, or analytic union bound is proved by this finite computation.'};
});
console.log(JSON.stringify(output,(_,v)=>typeof v==='bigint'?v.toString():v,2));
