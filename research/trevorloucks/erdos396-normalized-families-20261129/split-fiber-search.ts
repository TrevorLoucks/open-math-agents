// Bounded, exact-integer scout for four rationally split consecutive fibers.
// Search arithmetic uses safe integers; every reported witness is independently
// reconstructed with BigInt polynomial multiplication before it is emitted.
// Usage: bun split-fiber-search.ts cubic 512
//        bun split-fiber-search.ts quartic 80

type Poly=bigint[];
const kind=process.argv[2]??'cubic';
const height=Number(process.argv[3]??64);
const degree=kind==='cubic'?3:kind==='quartic'?4:0;
if(!degree||!Number.isInteger(height)||height<1||
   (degree===3&&height>4000)||(degree===4&&height>300))
  throw new Error('Expected cubic height1..4000 or quartic height1..300');
const begin=performance.now();
const H=height;
const base=4*H**3+1;
if((degree===4&&!Number.isSafeInteger(4*H**2*base+4*H**3))||!Number.isSafeInteger(H**degree))
  throw new Error('Search exceeds safe-integer bounds');

function enumerate(visit:(key:number,product:number,roots:number[])=>void):void {
  if(degree===3){
    for(let a=-H;a<=0;a++){
      const lo=Math.max(a,-a-H),hi=Math.floor(-a/2);
      for(let b=lo;b<=hi;b++){
        const c=-a-b,N=(a*a+b*b+c*c)/2;
        visit(N,a*b*c,[a,b,c]);
      }
    }
  }else{
    for(let a=-H;a<=0;a++){
      for(let b=a;b<=Math.floor(-a/3);b++){
        const lo=Math.max(b,-a-b-H),hi=Math.floor((-a-b)/2);
        for(let c=lo;c<=hi;c++){
          const d=-a-b-c;
          const p3=-3*(a+b)*(a+c)*(b+c);
          // p3=0 gives even quartics, excluded by four squares in AP.
          // Negating every root exchanges p3 and -p3, so one sign suffices.
          if(p3<=0)continue;
          const p2=a*a+b*b+c*c+d*d;
          visit(p2*base+p3,a*b*c*d,[a,b,c,d]);
        }
      }
    }
  }
}

let count=0;
enumerate(()=>{count++;});
const estimatedRecordBytes=count*(8+4+2*degree);
if(estimatedRecordBytes>250_000_000)throw new Error('Record allocation cap exceeded');
const products=new Float64Array(count);
const roots=new Int16Array(count*degree);
const next=new Int32Array(count);
const cubicHeads=degree===3?new Int32Array(H*H+1).fill(-1):null;
const quarticHeads=degree===4?new Map<number,number>():null;
let used=0;
enumerate((key,product,tuple)=>{
  products[used]=product;
  tuple.forEach((r,j)=>roots[used*degree+j]=r);
  if(cubicHeads){next[used]=cubicHeads[key];cubicHeads[key]=used;}
  else{next[used]=quarticHeads!.get(key)??-1;quarticHeads!.set(key,used);}
  used++;
});
if(used!==count)throw new Error('Enumeration count mismatch');

function polynomial(tuple:bigint[]):Poly {
  let p:Poly=[1n];
  for(const a of tuple){
    const q=Array<bigint>(p.length+1).fill(0n);
    p.forEach((c,j)=>{q[j]-=a*c;q[j+1]+=c;});p=q;
  }
  return p;
}
function certify(indices:number[],delta:number){
  const tuples=indices.map(index=>Array.from(roots.slice(index*degree,(index+1)*degree),BigInt));
  if(degree%2===0)tuples.reverse();
  const ps=tuples.map(polynomial),C=BigInt(delta),P=ps[0];
  if(C<=0n)throw new Error('Degenerate AP');
  ps.forEach((p,i)=>{
    if(p.length!==P.length||p.some((c,j)=>c!==(j===0?P[0]-BigInt(i)*C:P[j])))
      throw new Error('BigInt fiber certificate failed');
    if(tuples[i].reduce((a,b)=>a+b,0n)!==0n)
      throw new Error('Root sum not zero');
  });
  return {rootsInFiberOrder:tuples,monicNumeratorCoefficients:P,denominator:C,
    endpoint:'F(x)=P(x)/C; row i is F(x)-i',allRootsDistinctWithinEachFiber:
      tuples.every(tuple=>new Set(tuple.map(String)).size===degree)};
}

const hits:ReturnType<typeof certify>[]=[];
let groups=0,eligibleGroups=0,maxGroup=0,pairsChecked=0;
function examine(head:number):boolean {
  if(head<0)return false;
  groups++;
  let size=0;for(let p=head;p>=0;p=next[p])size++;
  maxGroup=Math.max(maxGroup,size);
  if(size<4)return false;
  eligibleGroups++;
  const indices:number[]=[];
  for(let p=head;p>=0;p=next[p])indices.push(p);
  indices.sort((a,b)=>products[a]-products[b]);
  const lookup=new Map<number,number>();
  for(const index of indices){
    if(lookup.has(products[index]))throw new Error('Duplicate roots for same monic polynomial');
    lookup.set(products[index],index);
  }
  const max=products[indices[indices.length-1]];
  for(let i=0;i<indices.length-3;i++){
    const v=products[indices[i]];
    for(let j=i+1;j<indices.length;j++){
      const d=products[indices[j]]-v;
      if(v+3*d>max)break;
      pairsChecked++;
      const p2=lookup.get(v+2*d),p3=lookup.get(v+3*d);
      if(p2!==undefined&&p3!==undefined){
        hits.push(certify([indices[i],indices[j],p2,p3],d));
        if(hits.length>=4)return true;
      }
    }
  }
  return false;
}

let stoppedEarly=false;
if(cubicHeads){
  for(const head of cubicHeads){if(examine(head)){stoppedEarly=true;break;}}
}else{
  for(const head of quarticHeads!.values()){
    if(examine(head)){stoppedEarly=true;break;}
  }
}
const result={kind,degree,height,rootMultisetsAllowRepetitions:true,
  quarticSymmetryReduction:degree===4?'Only p3>0; p3<0 equivalent by root negation, p3=0 excluded by four-squares theorem':null,
  records:count,estimatedRecordBytes,groupsExamined:groups,eligibleGroups,maxGroup,
  pairsChecked,exhaustiveAtThisHeight:!stoppedEarly,
  status:hits.length?'BigInt-certified witnesses found':'No witness in the stated bounded scout',
  witnesses:hits,elapsedMilliseconds:Math.round(performance.now()-begin),
  memory:process.memoryUsage(),
  limitations:'A negative result is only a bounded integer-root search after centering. Rational centering can enlarge a required root height. No nonexistence theorem is asserted.'};
console.log(JSON.stringify(result,(_,v)=>typeof v==='bigint'?v.toString():v,2));
