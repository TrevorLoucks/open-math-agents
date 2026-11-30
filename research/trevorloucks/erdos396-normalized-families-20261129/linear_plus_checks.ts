// Exact finite diagnostics for linear_plus_weyl_density.md.
// These checks do not establish the limiting Weyl or prime-counting arguments.
import {writeFile} from "node:fs/promises";
const assert = (b: boolean, m: string) => { if (!b) throw new Error(m); };
const mod = (n: bigint, d: bigint) => ((n%d)+d)%d;
const vp = (n: bigint,p:bigint) => { let a=0; while(n!==0n&&n%p===0n){a++;n/=p;} return a; };
const cuts = (n: bigint,p:bigint) => { let q=p,k=1;const out:number[]=[]; while(q<=2n*n){if(2n*(n%q)>=q)out.push(k);q*=p;k++;}return out;};
const choose=(n:number,k:number)=>{let r=1n;for(let j=1;j<=k;j++)r=r*BigInt(n-j+1)/BigInt(j);return r;};
let tested=0,certified=0,certifiedCuts=0,boundary=0;
const witnesses:unknown[]=[];
for(const g of [3,5,7,9,15])for(const pn of [5,7,11,17,31,61,127]){
 const p=BigInt(pn); if(g%pn===0)continue;
 for(const a of [1,2,3])for(const M of [1n,2n,4n,8n])for(const c of [1n,3n])for(const i of [0n,1n,4n])for(let h=1n;h<=12n;h++){
  const H=M*h;if(H%p===0n||c%p===0n)continue;tested++;
  const Y=H*p**BigInt(a),X=Y-1n,C=choose(g,2);
  const n=i+c*(X**BigInt(g)+1n)/M;
  const L=i+c*BigInt(g)*H*p**BigInt(a)/M-c*C*H*H*p**BigInt(2*a)/M;
  if(2n*L>=-(p**BigInt(2*a+1))&&L<0n){
   certified++;if(2n*L===-(p**BigInt(2*a+1)))boundary++;
   for(let e=2*a+1;e<=3*a;e++){
    const pe=p**BigInt(e);
    assert(mod(n,pe)===pe+L,"wrong residue");
    assert(2n*mod(n,pe)>=pe,"missing certified carry");certifiedCuts++;
   }
   assert(vp(n-i,p)===a,"wrong row valuation");
   assert(cuts(n,p).length>=a,"insufficient total carries");
   if(witnesses.length<5)witnesses.push({g,p:pn,a,M:String(M),c:String(c),i:String(i),H:String(H),n:String(n),L:String(L),cuts:cuts(n,p)});
  }
 }
}
let permutations=0,permutationResidues=0;
for(const g of [3,5,7,9])for(const pn of [3,5,7,11])for(const K of [1,2,3]){
 if(g%pn===0)continue;const p=BigInt(pn),pk=p**BigInt(K),seen=new Set<string>();
 for(let H=0n;H<pk;H++)seen.add(String(mod(((p*H-1n)**BigInt(g)+1n)/p,pk)));
 assert(BigInt(seen.size)===pk,"p-adic map not bijective");permutations++;permutationResidues+=seen.size;
}
let phaseIdentities=0;
for(const g of [3,5,7,9])for(const pn of [5,7,11,31,101])for(let H=1n;H<=25n;H++){
 const p=BigInt(pn),n=(H*p-1n)**BigInt(g)+1n;
 for(let j=2;j<=Math.floor(3*g/2)+3;j++){let low=0n;for(let k=1;k<Math.min(j,g+1);k++)low+=(k%2?1n:-1n)*choose(g,k)*H**BigInt(k)*p**BigInt(k);assert(mod(n,p**BigInt(j))===mod(low,p**BigInt(j)), "phase polynomial identity");phaseIdentities++;}
}
const histograms=[];
for(const pn of [101,211,401,809]){
 const p=BigInt(pn),g=5,J=Math.floor(3*g/2),hist=Array(1<<(J-2)).fill(0);
 for(let H=p;H<3n*p;H++){
  const n=(H*p-1n)**5n+1n;let mask=0;
  for(let j=3;j<=J;j++)if(2n*(n%(p**BigInt(j)))>=p**BigInt(j))mask|=1<<(j-3);
  hist[mask]++;
 }
 histograms.push({g,J,p:pn,H_from:pn,H_to_exclusive:3*pn,sample_count:2*pn,pattern_counts:hist});
}
const X=20n,p=7n,n=X**3n+1n;
assert(n===8001n&&vp(n,p)===1&&cuts(n,p).length===0,"counterexample mismatch");
const I=(z:number)=>{const K=Math.floor(z);let s=2**(-K)*Math.log((K+1)/z);for(let k=K+1;k<=160;k++)s+=2**(-k)*Math.log1p(1/k);return s;};
const sharp_bounds=[3,5,7,9,11,15,21].map(g=>({g,D_approx:4*(I(1.5*g)-I(2*g)),L_approx:4*I(1.5*g)-2*I(2*g),gap_approx:2*I(2*g),coarse_upper_approx:16/(3*g*Math.log(2))*2**(-1.5*g),series_tail_upper:6*2**(-160)/161}));
const result={status:"passed",scope:"finite exact algebra only; not verification of asymptotic density; bound values are floating-point approximations",sharp_bounds,full_multiplicity:{tested,certified,certifiedCuts,boundary,witnesses},p_adic_permutations:{permutations,permutationResidues},phaseIdentities,weyl_histograms:histograms,counterexample:{X:String(X),g:3,p:7,n:String(n),v_p_n:vp(n,p),v_p_B:cuts(n,p).length},bound_values:[3,5,7,9,11,15,21].map(g=>({g,F:2**(2-g)*(Math.log(4*(g-1)/3)+1/((g-1)*Math.log(2)))}))};
await writeFile(new URL("./linear_plus_checks.json",import.meta.url),JSON.stringify(result,null,2)+"\n");
console.log(JSON.stringify({status:result.status,tested,certified,certifiedCuts,permutations,permutationResidues,phaseIdentities,sharp_bounds,bound_values:result.bound_values}));
