// Bounded exact scout: three completely split cubic fibers in AP and one more
// fiber with an integer root (so its remaining factor has degree two).
// Usage: bun cubic-partial-fiber-scout.ts 512
const H=Number(process.argv[2]??512);
if(!Number.isInteger(H)||H<1||H>4000)throw new Error('Height must be1..4000');
const started=performance.now();
let count=0;
function enumerate(visit:(a:number,b:number,c:number,N:number,v:number)=>void){
  for(let a=-H;a<=0;a++)for(let b=Math.max(a,-a-H);b<=Math.floor(-a/2);b++){
    const c=-a-b;visit(a,b,c,(a*a+b*b+c*c)/2,a*b*c);
  }
}
enumerate(()=>count++);
const head=new Int32Array(H*H+1).fill(-1),next=new Int32Array(count);
const products=new Float64Array(count),storedRoots=new Int16Array(3*count);
let used=0;
enumerate((a,b,c,N,v)=>{
  next[used]=head[N];head[N]=used;products[used]=v;
  storedRoots.set([a,b,c],3*used);used++;
});
function rootOnBranch(N:number,target:number,lo:number,hi:number,increasing:boolean):number|undefined{
  while(lo<=hi){
    const y=Math.floor((lo+hi)/2),value=y*y*y-N*y;
    if(value===target)return y;
    if((value<target)===increasing)lo=y+1;else hi=y-1;
  }
  return undefined;
}
function integerRoots(N:number,target:number):number[]{
  const c=Math.sqrt(N/3),a=Math.floor(c),b=Math.ceil(c);
  const out=[rootOnBranch(N,target,-2*H,-b,true),rootOnBranch(N,target,-a,a,false),
    rootOnBranch(N,target,b,2*H,true)].filter((x):x is number=>x!==undefined);
  return Array.from(new Set(out));
}
function gcd(a:number,b:number):number{while(b)[a,b]=[b,a%b];return Math.abs(a);}
function multiply(p:bigint[],q:bigint[]):bigint[]{
  const r=Array<bigint>(p.length+q.length-1).fill(0n);
  p.forEach((a,i)=>q.forEach((b,j)=>r[i+j]+=a*b));return r;
}
function polynomial(rs:number[]):bigint[]{return rs.reduce((p,r)=>multiply(p,[-BigInt(r),1n]),[1n]);}
const witnesses:any[]=[],seen=new Set<string>();
const examplesOfThreeFibers:any[]=[];
let groups=0,threeAPs=0,symmetricThreeAPs=0,nonSymmetricThreeAPs=0,rootSearches=0;
let stopped=false;
for(let N=1;N<head.length&&!stopped;N++){
  const indices:number[]=[];
  for(let j=head[N];j>=0;j=next[j])indices.push(j);
  if(indices.length<3)continue;
  groups++;
  indices.sort((a,b)=>products[a]-products[b]);
  const lookup=new Map(indices.map(j=>[products[j],j])),max=products[indices.at(-1)!];
  for(let i=0;i<indices.length-2&&!stopped;i++)for(let j=i+1;j<indices.length&&!stopped;j++){
    const v=products[indices[i]],d=products[indices[j]]-v;
    if(v+2*d>max)break;
    const third=lookup.get(v+2*d);if(third===undefined)continue;
    threeAPs++;
    if(v+d===0)symmetricThreeAPs++;else nonSymmetricThreeAPs++;
    const triples=[indices[i],indices[j],third].map(k=>Array.from(storedRoots.slice(3*k,3*k+3)));
    if(examplesOfThreeFibers.length<8)examplesOfThreeFibers.push({N,products:[v,v+d,v+2*d],roots:triples});
    // Look on both ends. Reverse the fibers and negate all roots for the lower end.
    for(const orientation of[1,-1]){
      const target=orientation===1?v+3*d:-(v-d);
      const tuples=orientation===1?triples:triples.slice().reverse().map(a=>a.map(r=>-r).reverse());
      const firstProduct=orientation===1?v:-(v+2*d);
      rootSearches++;
      for(const y of integerRoots(N,target)){
        const scale=tuples.flat().concat(y).reduce(gcd,0);
        const ss=scale||1,NN=N/(ss*ss),vv=firstProduct/(ss**3),dd=d/(ss**3),yy=y/ss;
        const rr=tuples.map(a=>a.map(r=>r/ss));
        if(![NN,vv,dd,yy,...rr.flat()].every(Number.isSafeInteger))throw new Error('Bad scale');
        const key=[NN,vv,dd,yy].join(',');if(seen.has(key))continue;seen.add(key);
        const P=[-BigInt(vv),-BigInt(NN),0n,1n];
        rr.forEach((r,i)=>{
          const q=polynomial(r),expected=[...P];expected[0]-=BigInt(i*dd);
          if(q.some((c,j)=>c!==expected[j]))throw new Error('Split-fiber certificate failed');
        });
        const quadratic=[BigInt(yy*yy-NN),BigInt(yy),1n];
        const fourth=multiply([-BigInt(yy),1n],quadratic),expected=[...P];expected[0]-=BigInt(3*dd);
        if(fourth.some((c,j)=>c!==expected[j]))throw new Error('Fourth-fiber certificate failed');
        const discr=4*NN-3*yy*yy,s=Math.floor(Math.sqrt(Math.max(0,discr)));
        witnesses.push({N:NN,P,C:dd,firstThreeRoots:rr,fourthLinearRoot:yy,fourthQuadratic:quadratic,
          discriminant:discr,quadraticSplitsOverQ:discr>=0&&s*s===discr,
          endpoint:'n=P(X)/C, giving rows0,1,2 fully split and row3 linear times quadratic'});
        if(witnesses.length>=8){stopped=true;break;}
      }
    }
  }
}
console.log(JSON.stringify({height:H,records:count,groups,threeAPs,symmetricThreeAPs,nonSymmetricThreeAPs,
  rootSearches,integerFourthRootSearchBound:2*H,exhaustiveAtHeight:!stopped,
  examplesOfThreeFibers,witnesses,elapsedMilliseconds:Math.round(performance.now()-started),memory:process.memoryUsage(),
  limitations:'Bounded centered-integer-root scout; no endpoint brute force and no carry claim. Fourth roots are searched exactly on all three monotone branches within the proven sufficient bound2H.'},
  (_,v)=>typeof v==='bigint'?v.toString():v,2));
