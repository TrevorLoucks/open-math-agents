// Finite exact search for improved cofactor phases in a fixed cubic family.
// No analytic density theorem is asserted. Run: bun cubic-basepoint-optimize.ts 100000

const limit=Number(process.argv[2]??100000);
if(!Number.isInteger(limit)||limit<9||limit>1000000)throw new Error('Bound must be9..1000000');
const begin=performance.now(),M=120;
const rowRoots=[[-8,3,5],[-7,0,7],[-5,-3,8]];
const roots=rowRoots.flat(),S=[2,3,5,7];
const units=Array.from({length:119},(_,i)=>i+1).filter(h=>gcdN(h,120)===1);
function gcdN(a:number,b:number):number{while(b)[a,b]=[b,a%b];return Math.abs(a);}
function modN(a:number,m:number):number{return((a%m)+m)%m;}
function smoothPart(a:number):number{
  let f=1;
  for(const p of S)while(a%p===0){a/=p;f*=p;}
  return f;
}
type Profile={root:number,f:number,b:number,Amod:number[],c:number[],bad:number[],
  badClasses:number[][],lowerSigns:number[]};
const profileCache=new Map<string,{bad:number[],badClasses:number[][]}>();
function makeProfile(x:number,r:number):Profile{
  const f=smoothPart(x-r),b=(x-r)/f,fm=f%M;
  if(gcdN(b,210)!==1)throw new Error('Incomplete smooth part');
  const Amod=[modN(fm*(3*r*r-49),M),modN(3*r*fm*fm,M),modN(fm*fm*fm,M)];
  const c=[modN(fm*fm*((x+2*r)%M),M),Amod[2]];
  const signs=[Math.sign(3*r*r-49),r===0?-1:Math.sign(r)];
  const key=[r,...c].join(',');
  let cached=profileCache.get(key);
  if(!cached){
    const badClasses:[number[],number[]]=[[],[]];
    for(const h of units){
      const good=c.map((v,j)=>{
        const residue=modN(v*modN(h**(j+2),M),M);
        return residue>60||(residue===60&&signs[j]>0)||(residue===0&&signs[j]<0);
      });
      if(!good[0])badClasses[0].push(h);
      if(!good[0]&&!good[1])badClasses[1].push(h);
    }
    cached={bad:badClasses.map(a=>a.length),badClasses};profileCache.set(key,cached);
  }
  return{root:r,f,b,Amod,c,bad:cached.bad,badClasses:cached.badClasses,lowerSigns:signs};
}
type Candidate={x:number,bad:number[],profiles:Profile[]};
function candidate(x:number):Candidate{
  const profiles=roots.map(r=>makeProfile(x,r));
  return{x,profiles,bad:[0,1].map(j=>profiles.reduce((v,p)=>v+p.bad[j],0))};
}
const allowed=Array.from({length:M},(_,x)=>modN(x*x*x-49*x,M)===0);
const signatures=new Set<string>();
const scoreGroups=new Map<string,{bad:number[],basepoints:number,distinctStates:number,examples:number[]}>();
let admissibleBasepoints=0;
for(let x=9;x<=limit;x++){
  if(!allowed[x%M])continue;
  admissibleBasepoints++;
  const p=candidate(x),key=p.bad.join(',');
  let group=scoreGroups.get(key);
  if(!group){group={bad:p.bad,basepoints:0,distinctStates:0,examples:[]};scoreGroups.set(key,group);}
  group.basepoints++;
  const signature=p.profiles.map(v=>[...v.Amod,...v.c].join(',')).join(';');
  if(signatures.has(signature))continue;
  signatures.add(signature);group.distinctStates++;
  if(group.examples.length<5)group.examples.push(x);
}
const groups=Array.from(scoreGroups.values());
const frontier=groups.filter(a=>!groups.some(b=>b!==a&&
  b.bad[0]<=a.bad[0]&&b.bad[1]<=a.bad[1]&&
  (b.bad[0]<a.bad[0]||b.bad[1]<a.bad[1])));
const w2=Math.log(6/5)/8+Math.log(10/9)/4,w23=Math.log(2)/2;
const score=(g:{bad:number[]})=>(g.bad[0]*w2+g.bad[1]*w23)/units.length;
frontier.sort((a,b)=>score(a)-score(b));

type Poly=bigint[];
const abs=(a:bigint)=>a<0n?-a:a;
function gcd(a:bigint,b:bigint):bigint{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;}
const lcm=(a:bigint,b:bigint)=>a/gcd(a,b)*b;
const mod=(a:bigint,m:bigint)=>((a%m)+m)%m;
function inverse(a:bigint,m:bigint):bigint{
  let[r,s,u,v]=[m,mod(a,m),0n,1n];
  while(s){const q=r/s;[r,s,u,v]=[s,r-q*s,v,u-q*v];}
  if(r!==1n)throw new Error('Nonunit');return mod(u,m);
}
function choose(n:number,k:number):bigint{let v=1n;for(let j=1;j<=k;j++)v=v*BigInt(n-j+1)/BigInt(j);return v;}
function affine(p:Poly,a:bigint,b:bigint):Poly{
  return p.map((_,k)=>p.reduce((v,c,j)=>j<k?v:v+c*choose(j,k)*a**BigInt(k)*b**BigInt(j-k),0n));
}
function multiply(p:Poly,q:Poly):Poly{
  const r=Array<bigint>(p.length+q.length-1).fill(0n);
  p.forEach((a,i)=>q.forEach((b,j)=>r[i+j]+=a*b));return r;
}
const evaluate=(p:Poly,x:bigint)=>p.reduceRight((v,c)=>v*x+c,0n);
function divide(a:bigint,b:bigint):bigint{if(a%b)throw new Error('Nonintegral quotient');return a/b;}
function valuation(a:bigint,p:bigint):number{let v=0;while(a%p===0n){a/=p;v++;}return v;}
function assert(ok:boolean,m:string):void{if(!ok)throw new Error(m);}
function ratio(a:number,b=units.length):string{const g=gcdN(a,b);return`${a/g}/${b/g}`;}

function certify(x:number){
  const model=candidate(x),fs=model.profiles.map(v=>BigInt(v.f));
  const L=840n*fs.reduce(lcm,1n),X0=BigInt(x),numerator=[120n,-49n,0n,1n];
  const nPoly=affine(numerator,L,X0).map(c=>divide(c,120n));
  const factors=model.profiles.map((p,j)=>{
    const r=BigInt(p.root),f=BigInt(p.f),b=BigInt(p.b),slope=divide(L,f);
    assert(gcd(slope,b)===1n&&slope%840n===0n,'Bad primitive/unit slope');
    const A=affine(numerator,f,r);
    assert(A[0]===120n*BigInt(Math.floor(j/3)),'Incorrect row constant');
    const q0=mod(b,120n);
    const c=[mod(-A[1]*inverse(q0,120n),120n),
      mod(-(inverse(q0,120n)**3n)*(A[1]*q0+A[2]*q0*q0),120n)];
    assert(c.every((v,j)=>v===BigInt(p.c[j])),'BigInt phase disagreement');
    return{...p,A:A.slice(1),q0,slope,intercept:b};
  });
  const rowCoefficients=rowRoots.map((_,i)=>divide(fs.slice(3*i,3*i+3).reduce((a,b)=>a*b,1n),120n));
  rowCoefficients.forEach((c,i)=>{
    const product=factors.slice(3*i,3*i+3).reduce((p,q)=>multiply(p,[q.intercept,q.slope]),[c]);
    const expected=[...nPoly];expected[0]-=BigInt(i);
    assert(product.every((v,j)=>v===expected[j]),'Row factorization failed');
  });

  // Explicit local image-ball refinement: high base-p digits of n become p-1.
  const fixedCoefficient=rowCoefficients.reduce((a,b)=>a*b,1n),n0=nPoly[0];
  const local=[];
  let offset=0n,stride=1n;
  for(const pp of S){
    const p=BigInt(pp),demand=valuation(fixedCoefficient,p);
    if(!demand)continue;
    const v=valuation(nPoly[1],p),a=v+1,K=demand;
    const imagePower=p**BigInt(a+v),parameterPower=p**BigInt(a),digitModulus=p**BigInt(K);
    const G=nPoly.map((c,j)=>j===0?0n:divide(c*parameterPower**BigInt(j),imagePower));
    assert(G[1]%p!==0n&&G.slice(2).every(c=>c%p===0n),'Digit lifting hypotheses failed');
    const target=mod(-1n-n0/imagePower,digitModulus);
    let z=0n,place=1n;
    for(let e=1;e<=K;e++){
      const next=place*p;
      let found=-1n;
      for(let digit=0n;digit<p;digit++){
        const test=z+digit*place;
        if(mod(evaluate(G,test)-target,next)===0n){assert(found<0n,'Nonunique lift');found=test;}
      }
      assert(found>=0n,'Missing lift');z=found;place=next;
    }
    const modulus=p**BigInt(a+K),residue=parameterPower*z;
    const adjustment=mod((residue-offset)*inverse(stride,modulus),modulus);
    offset+=stride*adjustment;stride*=modulus;offset=mod(offset,stride);
    local.push({prime:p,demand,derivativeValuation:v,parameterInitialPower:a,
      parameterModulus:modulus,parameterResidue:residue,
      carryExponents:Array.from({length:K},(_,j)=>a+v+j+1)});
  }
  const finalN=affine(nPoly,stride,offset),baseN=finalN[0];
  const fixedPayments=local.map(p=>{
    const cuts=p.carryExponents.map(exponent=>{
      const modulus=p.prime**BigInt(exponent),residue=mod(baseN,modulus);
      assert(2n*residue>=modulus,'Fixed carry failed');
      assert(finalN.slice(1).every(c=>c%modulus===0n),'Fixed carry not preserved');
      return{exponent,modulus,residue};
    });return{...p,cuts};
  });
  const finalFactors=factors.map(q=>{
    const a=q.slope*stride,b=q.slope*offset+q.intercept;
    assert(gcd(a,b)===1n,'Refined factor not primitive');
    assert(S.every(p=>a%BigInt(p)===0n&&b%BigInt(p)!==0n),'S-unit property lost');
    return{root:q.root,slope:a,intercept:b};
  });
  return{basepoint:x,step:L,baseEndpoint:n0,nPolynomial:nPoly,rowCoefficients,
    badCounts:model.bad,badProportions:model.bad.map(v=>ratio(v)),factors,
    preparedParameterOffset:offset,preparedParameterStride:stride,
    preparedNPolynomial:finalN,preparedFactors:finalFactors,fixedPayments,
    admissibility:'All forms are primitive and units at2,3,5,7; each larger prime has at most9 forbidden classes.',
    limitation:'Algebra, exact phase counts and fixed-prime preparation only; no analytic density estimate is proved here.'};
}

const certificates=frontier.flatMap(g=>g.examples.slice(0,2).map(certify));
const baseline=candidate(318815);
const output={status:'bounded exact finite-phase optimization',limit,roots,smoothPrimes:S,
  admissibleBasepoints,distinctCoefficientPhaseStates:signatures.size,profileCacheSize:profileCache.size,
  unitClasses:units.length,baseline:{basepoint:318815,badCounts:baseline.bad,badProportions:baseline.bad.map(v=>ratio(v))},
  scoreDefinition:'Numerical ranking only: B2*(log(6/5)/8+log(10/9)/4)+B23*log(2)/2; not a proof of an analytic density bound.',
  pareto:frontier.map(g=>({...g,badProportions:g.bad.map(v=>ratio(v)),rankingScore:score(g)})),
  scoreDistribution:groups.sort((a,b)=>score(a)-score(b)),certificates,
  elapsedMilliseconds:Math.round(performance.now()-begin),memory:process.memoryUsage()};
console.log(JSON.stringify(output,(_,v)=>typeof v==='bigint'?v.toString():v,2));
