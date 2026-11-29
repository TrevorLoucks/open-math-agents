import { readFileSync, writeFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { fileURLToPath } from 'node:url';
import { resolve } from 'node:path';
const root = fileURLToPath(new URL('../../../../', import.meta.url));
const cases = [
  {name:'width17', n:20021368432952099n, width:17, file:'proofs/Erdos396.erdos_396.R1.H2.R1.H1.lean', marker:'private def primes', stop:'private def carries'},
  {name:'width18', n:70020105129170771310930252n, width:18, file:'proofs/Erdos396.erdos_396.R1.H2.R1.H2.lean', marker:'private def windowFactors', stop:'private def witness'},
];
function sqrt(n:bigint):bigint { if(n<2n)return n; let x=1n<<BigInt(Math.ceil(n.toString(2).length/2)); for(;;){let y=(x+n/x)/2n; if(y>=x)return x;x=y;} }
function val(n:bigint,p:bigint):number {let e=0;while(n%p===0n){e++;n/=p;}return e;}
function carry(n:bigint,p:bigint){let q=p,j=1,out:number[]=[];while(q<=2n*n){if(2n*(n%q)>=q)out.push(j);q*=p;j++;}return out;}
const results=cases.map(c=>{
 const source=readFileSync(resolve(root,c.file),'utf8'); const block=source.slice(source.indexOf(c.marker),source.indexOf(c.stop,source.indexOf(c.marker)));
 const primes:bigint[]= c.width===18 ? [...block.matchAll(/\((\d+),\s*(\d+)\)/g)].map(m=>BigInt(m[1])) : [...block.slice(block.indexOf('{'),block.indexOf('}')).matchAll(/\d+/g)].map(m=>BigInt(m[0]));
 const rows=[];const demands=new Map<bigint,number>();
 for(let i=0;i<c.width;i++){
   let remainder=c.n-BigInt(i);const factors=[];
   for(const p of primes){const e=val(remainder,p);if(e){remainder/=p**BigInt(e);factors.push({p:p.toString(),e});demands.set(p,(demands.get(p)||0)+e);}}
   if(remainder!==1n)throw new Error(`Unfactored ${c.name} offset ${i}: ${remainder}`);
   rows.push({offset:i,value:(c.n-BigInt(i)).toString(),factors,largest:factors.at(-1)?.p});
 }
 const profiles=primes.filter(p=>demands.has(p)).map(p=>{
   const levels=carry(c.n,p),need=demands.get(p)!;if(levels.length<need)throw new Error(`Bad witness ${c.name} ${p}`);
   let p2=p*p;return {p:p.toString(),demand:need,levels,slack:levels.length-need,logRelative:Math.log(Number(p))/Math.log(Number(c.n)),floorNoverP2:(c.n/p2).toString(),residueP2:(c.n%p2).toString(),relativeP2:Number(c.n%p2)/Number(p2),offsets:rows.filter(r=>r.factors.some(f=>f.p===p.toString())).map(r=>r.offset)};
 });
 const tight=profiles.filter(x=>x.slack===0);const p2only=profiles.filter(x=>x.levels.length===1&&x.levels[0]===2);
 const out={name:c.name,n:c.n.toString(),width:c.width,source:c.file,sourceSha256:createHash('sha256').update(source).digest('hex'),sqrt2n:sqrt(2n*c.n).toString(),primeCount:profiles.length,tightPrimeCount:tight.length,p2OnlyCount:p2only.length,rows,profiles};
 return out;
});
const dest=new URL('./profiles.json',import.meta.url);writeFileSync(dest,JSON.stringify(results,null,2)+'\n');
for(const r of results){console.log(JSON.stringify({name:r.name,n:r.n,sqrt2n:r.sqrt2n,primeCount:r.primeCount,tightPrimeCount:r.tightPrimeCount,p2OnlyCount:r.p2OnlyCount,rows:r.rows,large:r.profiles.filter(x=>x.logRelative>1/3),tight:r.profiles.filter(x=>x.slack===0&&x.logRelative<=1/3)},null,2));}
