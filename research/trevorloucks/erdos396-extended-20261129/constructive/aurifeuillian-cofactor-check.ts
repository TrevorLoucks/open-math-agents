// Exact integer diagnostic for replacing prime factor values by composite values.
// Not a proof of an infinite statement and not a Lean certificate.
function factor(n:bigint):[bigint,number][]{const a:[bigint,number][]=[];for(let p=2n;p*p<=n;p=p===2n?3n:p+2n){if(n%p===0n){let e=0;do{n/=p;e++}while(n%p===0n);a.push([p,e]);}}if(n>1n)a.push([n,1]);return a;}
function vpFact(n:bigint,p:bigint):bigint{let s=0n;while(n){n/=p;s+=n;}return s;}
function carry(n:bigint,p:bigint):bigint{return vpFact(2n*n,p)-2n*vpFact(n,p);}
function baseCarry(n:bigint,b:bigint):number{let c=0;for(let q=b;q<=2n*n;q*=b)if(2n*(n%q)>=q)c++;return c;}
const out=[];
for(let t=0n;t<20n;t++){
 const y=588n*t+3n,q0=(3n*y*y+1n)/28n,l=3n*y*y-3n*y+1n,m=3n*y*y+3n*y+1n,n=3n*q0*l*m;
 const factors=new Map<bigint,number>();factors.set(3n,1);for(const a of [q0,l,m])for(const[p,e]of factor(a))factors.set(p,(factors.get(p)??0)+e);
 const deficits=[...factors].filter(([p,e])=>carry(n,p)<BigInt(e)).map(([p,e])=>({p:String(p),demand:e,supply:String(carry(n,p))}));
 out.push({t:String(t),y:String(y),n:String(n),q0:String(q0),l:String(l),m:String(m),factorValues:[factor(q0),factor(l),factor(m)].map(a=>a.map(([p,e])=>[String(p),e])),baseCarries:[q0>1n?baseCarry(n,q0):null,baseCarry(n,l),baseCarry(n,m)],deficits});
}
console.log(JSON.stringify(out,null,2));
