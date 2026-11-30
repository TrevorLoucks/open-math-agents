// Exact finite diagnostics, not a proof of the quantified theorem.
function divisors(n:number){const a:number[]=[];for(let d=1;d<=n;d++)if(n%d===0)a.push(d);return a}
function mu(n:number){let s=1;for(let p=2;p*p<=n;p++)if(n%p===0){n/=p;s=-s;if(n%p===0)return 0;while(n%p===0)n/=p;}return n>1?-s:s}
function phi(n:number){let v=n,r=n;for(let p=2;p*p<=r;p++)if(r%p===0){v=v/p*(p-1);while(r%p===0)r/=p;}return r>1?v/r*(r-1):v}
function invCoeffs(e:number,j:number,n:number){let b=Array<bigint>(n+1).fill(0n);b[0]=1n;for(const d of divisors(e)){const m=mu(e/d);if(!m)continue;for(let rep=0;rep<j;rep++){if(m===1){for(let k=d;k<=n;k++)b[k]+=b[k-d]}else{for(let k=n;k>=d;k--)b[k]-=b[k-d]}}}return b}
function conv(a:bigint[],b:bigint[]){const c=Array<bigint>(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function cyclo(e:number){const n=phi(e),b=Array<bigint>(n+1).fill(0n);b[0]=1n;for(const d of divisors(e)){const m=mu(e/d);if(!m)continue;if(m===1){for(let k=n;k>=d;k--)b[k]-=b[k-d]}else{for(let k=d;k<=n;k++)b[k]+=b[k-d]}}return b.map((x,k)=>k%2?-x:x)}
function pow(a:bigint[],j:number){let r=[1n];for(let k=0;k<j;k++)r=conv(r,a);return r}
function directTop(e:number,j:number,s:number){const f=pow(cyclo(e),j),jd=f.length-1,n=e*s;if(n<jd-1)return 0n;let a=Array<bigint>(n+1).fill(0n);a[0]=1n;a[n]=1n;for(let k=n;k>=jd;k--){const c=a[k];if(c)for(let t=0;t<=jd;t++)a[k-jd+t]-=c*f[t]}return a[jd-1]||0n}
const out:any[]=[];
for(const e of [3,5,15,21]){
 const d=phi(e);
 for(let l=1;l<=3;l++){
  const j=2*e*l, n=e*(2*j-1)-j*d+1, b=invCoeffs(e,j,Math.max(n,0));
  let a=Array.from({length:j},(_,r)=>{const k=e*(1+2*r)-j*d+1;return k<0?0n:b[k]});
  const differences=[a[0]];
  for(let order=1;order<j;order++){a=a.slice(1).map((x,k)=>x-a[k]);differences.push(a[0]);}
  const delta=a[0], sampleS=2*j+1, k=e*sampleS-j*d+1, bs=invCoeffs(e,j,k)[k];
  let threshold:any=null;
  if(delta<0n){
   const factorial=[1n];for(let h=1;h<j;h++)factorial[h]=factorial[h-1]*BigInt(h);
   let falling=[1n],poly=Array<bigint>(j).fill(0n);
   for(let h=0;h<j;h++){const mult=differences[h]*(factorial[j-1]/factorial[h]);for(let k=0;k<falling.length;k++)poly[k]+=mult*falling[k];falling=conv(falling,[-BigInt(h),1n]);}
   if(poly[j-1]!==delta)throw Error('Leading coefficient interpolation mismatch');
   const lead=-delta;let largest=0n;for(let h=0;h<j-1;h++){const v=poly[h]<0n?-poly[h]:poly[h];if(v>largest)largest=v;}
   const u=2n+(largest+lead-1n)/lead;let value=0n;for(let h=j-1;h>=0;h--)value=value*u+poly[h];if(value>=0n)throw Error('Cauchy sign certificate failed');
   threshold={oddSAtLeast:(2n*u+1n).toString(),method:'Exact Newton interpolation in u=(s-1)/2, multiplied by (j-1)!, then coefficient-dominance root bound',integerPolynomial:poly.map(x=>x.toString()),checkedAtThreshold:true};
  }
  const dir=directTop(e,j,sampleS);
  if(bs!==dir)throw new Error("Direct division disagrees");
  out.push({e,d,j,leadingFiniteDifferenceSign:delta<0n?-1:delta>0n?1:0,leadingFiniteDifferenceDigits:(delta<0n?-delta:delta).toString().length,sampleS,sampleTopSign:bs<0n?-1:bs>0n?1:0,directDivisionAgrees:true,eventualSignCertificate:threshold});
  if(delta<0n)break;
 }
}
await Bun.write(new URL("./eventual-remainder-diagnostics.json", import.meta.url),JSON.stringify({scope:"Exact finite diagnostics only; quantified theorem is the separate written argument",cases:out},null,2)+"\n");
console.log(JSON.stringify(out,null,2));
