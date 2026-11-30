// Separate ordinary-x recurrence, rather than two (1+x^d) updates.
// Fixed supports only. No cyclotomic polynomial of degree phi(h) is materialized.
const supports=[[5,7,11,13,17,19,37],[5,7,11,13,17,19,23]];
const rows=[];
for(const ps of supports){const start=Date.now();let peakRSS=0;function guard(){const rss=process.memoryUsage().rss;peakRSS=Math.max(peakRSS,rss);if(rss>200*1024*1024)throw Error('200 MiB RSS guard exceeded');if(Date.now()-start>45000)throw Error('45 second computation guard exceeded')}
const h=ps.reduce((a,b)=>a*b,1),d=ps.reduce((a,b)=>a*(b-1),1),r=h-2*d,N=r+1;
let ds=[{divisor:1,count:0}];for(const p of ps)ds=[...ds,...ds.map(x=>({divisor:x.divisor*p,count:x.count+1}))];ds=ds.filter(x=>x.divisor<=N).sort((a,b)=>b.divisor-a.divisor);
const c=Array<bigint>(N+1).fill(0n);c[0]=1n;guard();
for(const {divisor:t,count} of ds){const mu=(ps.length-count)%2?-1:1;if(mu===1){for(let k=t;k<=N;k++){c[k]+=2n*c[k-t]-(k>=2*t?c[k-2*t]:0n);if((k&65535)===0)guard()}}else{for(let k=N;k>=t;k--){c[k]+=-2n*c[k-t]+(k>=2*t?c[k-2*t]:0n);if((k&65535)===0)guard()}}if(typeof Bun.gc==='function')Bun.gc(true);guard()}
let A=0n;for(let k=0;k<=r;k++)A-=c[k];const row={primes:ps,h,phi:d,r,quotientAtMinusOne:String(A),firstRemainderCoefficient:String(c[r+1]),elapsedMs:Date.now()-start,peakRSSBytes:peakRSS,divisorFactors:ds.length};rows.push(row);await Bun.write(new URL("./rough-top-audit.json", import.meta.url),JSON.stringify({scope:'Two fixed rough supports; independent ordinary-x Euler recurrence in descending divisor order; exact BigInt arithmetic; 200 MiB RSS and 45 second guards per support.',rows},null,2));console.log(JSON.stringify(row));}
if(rows[0].quotientAtMinusOne!=='-7562123296517902'||rows[0].firstRemainderCoefficient!=='-74322712269080')throw Error('Independent q37 audit mismatch');
