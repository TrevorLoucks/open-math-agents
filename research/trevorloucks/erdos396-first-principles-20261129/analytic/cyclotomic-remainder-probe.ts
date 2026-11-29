function assert(ok:boolean,msg:string){if(!ok)throw Error(msg);}
function divide(a:bigint[],b:bigint[]){const r=a.slice(),q=Array<bigint>(Math.max(1,a.length-b.length+1)).fill(0n);assert(b.at(-1)===1n,'monic');for(let k=a.length-b.length;k>=0;k--){const c=r[k+b.length-1];q[k]=c;for(let i=0;i<b.length;i++)r[k+i]-=c*b[i];}assert(r.every(x=>x===0n),'exact division');return q;}
const cache=new Map<number,bigint[]>();
function plusCyclotomic(d:number):bigint[]{if(cache.has(d))return cache.get(d)!;let p=Array<bigint>(d+1).fill(0n);p[0]=p[d]=1n;for(let e=1;e<d;e++)if(d%e===0)p=divide(p,plusCyclotomic(e));cache.set(d,p);return p;}
function inversePower(q:bigint[],j:number,K:number){const c=Array<bigint>(K+1).fill(0n);c[0]=1n;for(let m=1;m<=K;m++){let sum=0n;for(let i=1;i<q.length&&i<=m;i++)sum+=BigInt(m+(j-1)*i)*q[i]*c[m-i];assert(sum%BigInt(m)===0n,'series integrality');c[m]=-sum/BigInt(m);}return c;}
const output=[];
for(const gamma of [3,5,7,15,21,35,105,315,385,1155,15015]){
  const ds=gamma===105?[1,3,5,7,15,21,35,105]:[gamma];
  for(const d of ds){const q=plusCyclotomic(d),D=q.length-1,J=Math.floor(gamma/D),rows=[];
    for(let j=2;j<=Math.min(J,105);j++){const L=gamma-j*D,K=L+Math.min(gamma,60),cs=inversePower(q,j,K);let first=-1,value=0n;for(let r=L+1;r<=K;r++){const c=cs[r]+(r>=gamma?cs[r-gamma]:0n);if(c!==0n){first=r-L;value=c;break;}}rows.push({j,polynomialPartDegree:L,firstInversePower:first,firstCoefficient:String(value)});}
    output.push({gamma,d,cyclotomicIndex:2*d,degree:D,maximumCarryLevel:J,rows});
  }
}
console.log(JSON.stringify(output,null,2));
