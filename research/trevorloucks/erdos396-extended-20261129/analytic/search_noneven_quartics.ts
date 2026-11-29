import fs from 'node:fs';
const R=150,b2=4*R*R+1,b3=4*R**3+1;
const key=(a:number,b:number,c:number,d=0)=>((a+b+c+d)*b2+(a*a+b*b+c*c+d*d))*b3+a**3+b**3+c**3+d**3;
const gcd=(a:number,b:number):number=>b?gcd(b,a%b):a;
const sq=(n:number)=>{if(n<0)return null;const r=Math.round(Math.sqrt(n));return r*r===n?r:null;};
const divisors=(n:number)=>{let x=Math.abs(n),ds=[1];for(let p=2;p*p<=x;p+=p===2?1:2){if(x%p)continue;let mult=1,old=ds.slice();while(x%p===0){x/=p;mult*=p;ds.push(...old.map(d=>d*mult));}}if(x>1)ds.push(...ds.map(d=>d*x));return ds;};
const factor=(B:number,C:number,D:number,E:number)=>{if(E===0)return null;for(const d of divisors(E))for(const v of[d,-d]){const t=E/v;if(t===v){if(D!==B*v)continue;const h=sq(B*B-4*(C-2*v));if(h===null||(B+h)%2)continue;return[[1,(B+h)/2,v],[1,(B-h)/2,t]];}const u=(D-B*v)/(t-v),w=B-u;if(Number.isInteger(u)&&v+t+u*w===C)return[[1,u,v],[1,w,t]];}return null;};
const map=new Map<number,number[]>();let initial=0;
for(let a=1;a<R-1;a++)for(let b=a+1;b<R;b++)for(let c=b+1;c<=R;c++){map.set(key(a,b,c),[0,a,b,c]);initial++;}
let tuples=0,matches=0,nonsymmetric=0,shapes=0;const families:any[]=[];
for(let a=1;a<R-2;a++)for(let b=a+1;b<R-1;b++)for(let c=b+1;c<R;c++)for(let d=c+1;d<=R;d++){
 const aa=map.get(key(a,b,c,d));tuples++;if(!aa)continue;matches++;const bb=[a,b,c,d];
 if([...aa,...bb].reduce(gcd)>1)continue;const B=-(aa[1]+aa[2]+aa[3]),C=aa[1]*aa[2]+aa[1]*aa[3]+aa[2]*aa[3],D=-aa[1]*aa[2]*aa[3];
 if(8*D-4*B*C+B**3===0)continue;nonsymmetric++;const P=a*b*c*d;
 for(let i=0;i<3;i++)for(let j=i+1;j<4;j++){const M=P/(j-i);if(!Number.isInteger(M)||M>10000000)continue;shapes++;const E0=P+i*M,rows:any[]=[];let ok=true;
 for(let k=0;k<4;k++){if(k===i)rows.push({row:k,roots:bb});else if(k===j)rows.push({row:k,roots:aa});else{const qs=factor(B,C,D,E0-k*M);if(!qs){ok=false;break;}rows.push({row:k,quadratics:qs});}}
 if(ok)families.push({B,C,D,E0,M,rows});
 }
}
console.log(JSON.stringify({R,initial,tuples,matches,nonsymmetric,shapes,families},null,2));
