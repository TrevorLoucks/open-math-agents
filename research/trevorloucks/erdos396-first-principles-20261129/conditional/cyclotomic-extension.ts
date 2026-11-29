// Bounded exact algebra for a separate pure cyclotomic extension question.
function factors(n:number){const a:number[]=[];for(let p=2;p*p<=n;p++)if(n%p===0){a.push(p);while(n%p===0)n/=p}if(n>1)a.push(n);return a}
function phi(n:number){let r=n;for(const p of factors(n))r=r/p*(p-1);return r}
function divisors(n:number){let a=[1];for(const p of factors(n))a=[...a,...a.map(x=>x*p)];return a.sort((x,y)=>x-y)}
function inverse(e:number,k:number,N:number){const a=Array<bigint>(N+1).fill(0n);a[0]=1n;const r=factors(e).length;for(const d of divisors(e)){if(d>N)continue;const mu=(r-factors(d).length)%2?-1:1;for(let t=0;t<k;t++){if(mu===1){for(let i=d;i<=N;i++)a[i]-=a[i-d]}else{for(let i=N;i>=d;i--)a[i]+=a[i-d]}}}return a}
function top(e:number){const d=phi(e),r=e-2*d;if(r<0)return{qDegree:r,sign:1,remainderDegree:e,reason:'2φ(e)>e, quotient zero'};const b=inverse(e,2,e);for(let s=r+1;s<=e;s++){let c=b[s]+(s===e?1n:0n);if(c)return{qDegree:r,sign:c>0n?1:-1,remainderDegree:e-s,leadingCoefficient:String(c),firstIndex:s}}throw Error('zero remainder')}
function H(e:number){const d=phi(e),L=e-d,b=inverse(e,3,2*L);for(let j=d-1;j>=0;j--){let c=(b[2*L-j]??0n)+(e-2*d-j>=0?2n*b[e-2*d-j]:0n);if(c)return{degree:j,leadingCoefficient:String(c),sign:c>0n?1:-1,negativeCubeRemainderForEveryOddMultiple:c>0n&&2*d+j>e&&e<3*d}}throw Error('zero H')}
const rows=[];for(const e of [3,5,7,15,21,33,35,55,65,77,105,165,195,255,385,15015])rows.push({e,phi:phi(e),top:top(e),squareComplementRemainder:H(e)});
console.log(JSON.stringify({scope:'Exact bounded coefficient identities; no construction of arbitrarily many coprime exponents',rows},null,2));
