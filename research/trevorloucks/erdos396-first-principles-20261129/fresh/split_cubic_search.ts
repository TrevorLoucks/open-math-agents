// Search integer-root cubic fibers in arithmetic progression, with roots
// {-x-y,x,y}, 0<=x<=y<=height. A=x^2+xy+y^2 and F=X^3-A X.
import { writeFileSync } from 'node:fs';
const height = Number(process.argv[2] ?? 800);
const groups = new Map<number, Map<number,[number,number]>>();
for(let y=1;y<=height;y++) for(let x=0;x<=y;x++) {
  const A=x*x+x*y+y*y, B=x*y*(x+y);
  let group=groups.get(A);
  if(!group) { group=new Map(); groups.set(A,group); }
  group.set(B,[x,y]);
}
let best=0;
const examples: unknown[]=[];
for(const [A,positive] of groups) {
  const values=[...new Set([...positive.keys()].flatMap(B=>B===0?[0]:[-B,B]))].sort((a,b)=>a-b);
  if(values.length<Math.max(4,best)) continue;
  const set=new Set(values);
  for(let i=0;i<values.length;i++) for(let j=i+1;j<values.length;j++) {
    const start=values[i], step=values[j]-start;
    if(set.has(start-step)) continue;
    let length=2;
    while(set.has(start+length*step)) length++;
    if(length>best) {
      best=length;
      const terms=Array.from({length},(_,r)=>start+r*step);
      const roots=terms.map(B=> { const [x,y]=positive.get(Math.abs(B))!; return B>=0?[x+y,-x,-y]:[-x-y,x,y]; });
      const row={A,start,step,length,terms,roots};
      examples.push(row);
      console.log(JSON.stringify(row));
    }
  }
}
const result={height,groupCount:groups.size,best,examples};
writeFileSync(new URL(`./split_cubic_search_${height}.json`, import.meta.url),JSON.stringify(result,null,2)+'\n');
console.log(JSON.stringify({height,groupCount:groups.size,best}));
