// Independent check of the power-modulus design; no primality hypothesis is used.
import { writeFileSync } from 'node:fs';
function mod(a:bigint,m:bigint){return (a%m+m)%m;}
function powmod(a:bigint,e:bigint,m:bigint){let r=1n;for(;e>0n;e>>=1n,a=a*a%m)if(e&1n)r=r*a%m;return r;}
const inputs=[24n,120n,840n,9240n,120120n,2042040n];
const rows=inputs.map(B=>{
 const y=B-1n, y2=y*y, y4=y2*y2,s=3n*(y2-1n)/8n;
 const u=mod(s*((y+1n)/2n),y), t=y*s+y2*u;
 const target=mod(1n+s*y2,y4), actual=powmod(B,t,y4);
 if(actual!==target)throw new Error('Power residue mismatch');
 const cp=y4-3n*((y+1n)/4n)*y2-2n*(y+1n);
 const cm=(2n*y4+3n*(y-1n)*y2+8n*(y-1n))/4n;
 for(const [sign,c] of [[1n,cp],[-1n,cm]]){
   const f=2n*(1n+sign*y);
   if(mod(c*actual+f,y4)!==0n||2n*c<=y4||c>=y4)throw new Error('Band mismatch');
 }
 const exact:Record<string,unknown>={B:String(B),y:String(y),s:String(s),exponent:String(t),modulus:String(y4),powerResidue:String(actual),upperBandNumerators:[String(cp),String(cm)],bandDenominator:String(y4)};
 if(B===24n){
   const M=B**t,a=(M-1n)/y2;
   const plus=mod(2n*a*a*(1n+y),M),minus=mod(2n*a*a*(1n-y),M);
   if(M<=4n*y4||M%8n!==0n||2n*a>=M||2n*plus<=M||plus>=M||2n*minus<=M||minus>=M)throw new Error('Full modulus check failed');
   if(plus!==(cp*M+2n*(1n+y))/y4||minus!==(cm*M+2n*(1n-y))/y4)throw new Error('Exact residue formula failed');
   Object.assign(exact,{fullIntegerCheck:true,M_decimalDigits:M.toString().length,plusRatio:Number(cp)/Number(y4),minusRatio:Number(cm)/Number(y4)});
 }
 return exact;
});
const out={claim:'Finite arithmetic checks, not a proof of arbitrary width or simultaneous prime values',rows};
writeFileSync(new URL('./modulus-independent-check.json', import.meta.url),JSON.stringify(out,null,2)+'\n');
console.log(JSON.stringify(out,null,2));
