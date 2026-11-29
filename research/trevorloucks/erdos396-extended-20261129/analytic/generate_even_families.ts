const gcd=(a:number,b:number):number=>b?gcd(b,a%b):Math.abs(a);
const sqroot=(n:number)=>{if(n<=0)return -1;const r=Math.round(Math.sqrt(n));return r*r===n?r:-1;};
const bases=new Map<string,any>();
for(let miss=0;miss<4;miss++){
 const rows=[0,1,2,3].filter(i=>i!==miss),gap=rows[1]-rows[0];
 for(let a=1;a<320;a++)for(let b=a+1;b<=320;b++){
  if((b*b-a*a)%gap!==0)continue;
  let M=(b*b-a*a)/gap,c=sqroot(a*a+(rows[2]-rows[0])*M);if(c<0)continue;
  let aa=a,bb=b,cc=c;const g=gcd(gcd(a,b),c);
  if(M%(g*g)===0){aa/=g;bb/=g;cc/=g;M/=g*g;}
  const C0=aa*aa-rows[0]*M,Cmiss=C0+miss*M;
  bases.set(`${miss}:${aa},${bb},${cc}`,[miss,rows,aa,bb,cc,M,C0,Cmiss]);
 }
}
const variants:any[]=[],seen=new Set<string>();
for(let scale=1;scale<=64;scale++)for(let u=1;u<=192;u++){
 const g=gcd(u*u,scale),key=`${u*u/g}/${scale/g}`;if(seen.has(key))continue;seen.add(key);variants.push([scale,u]);}
let checked=0;const counts=[0,0,0,0,0,0,0];const out:any[]=[];
for(const base of bases.values())for(const [scale,u]of variants){
 checked++;const [miss,rows,aa,bb,cc,M0,C00,Cm0]=base;
 const a=aa*scale,b=bb*scale,c=cc*scale,Cmiss=Cm0*scale*scale;
 const An=u**4+4*Cmiss,roots:any[]=[];
 for(const [i,d]of[a,b,c].entries())for(const sgn of[-1,1]){const num=An+sgn*4*d*u*u,r=sqroot(num);if(r>=0)roots.push({row:rows[i],sign:sgn,r});}
 counts[roots.length]++;
 if(roots.length<2)continue;
 const den=4*u*u,h0=[An,a*den,b*den,c*den].reduce(gcd);
 let g=2*u;while(g>1&&((2*u)%g!==0||h0%(g*g)!==0))g--;
 const d=den/(g*g),M=M0*scale*scale*d*d;
 if(M>10000000)continue;
 out.push({miss,rows,A:An/(g*g),C0:C00*scale*scale*d*d,values:[a*d,b*d,c*d],U:2*u*u/g,B:(u**4-4*Cmiss)/(g*g),M,split:roots.length,roots:roots.map(r=>({...r,root:r.r/g}))});
}
out.sort((a,b)=>b.split-a.split||a.M-b.M);
console.log(JSON.stringify({bases:bases.size,variants:variants.length,checked,counts,retained:out.length,sumM:out.reduce((s,f)=>s+f.M,0),examples:out.map(({roots,...f})=>f)},null,2));
