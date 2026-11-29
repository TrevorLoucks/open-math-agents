import { writeFileSync } from 'node:fs';
// Exact finite diagnostic, not a Lean certificate. Number arithmetic is exact
// for these inputs: all values and products remain below 2^53.
const Ys = process.argv.slice(2).map(Number);
if (!Ys.length) Ys.push(360);
for (const Y of Ys) {
  if (!Number.isSafeInteger(Y) || Y < 2 || Y > 400) throw Error('Use 2 <= Y <= 400');
  const from = Y ** 3 + 9, to = 2 * Y ** 3 - 9, upper = 2 * Y ** 3;
  const lowerProduct = 2 * Y ** 2;
  const products = new Map<number, [number, number, number]>();
  for (let a = 1; a <= Y; a++) for (let b = a; b <= Y; b++) for (let c = b; c <= Y; c++) {
    const d = a * b * c;
    if (d >= lowerProduct && !products.has(d)) products.set(d, [a,b,c]);
  }
  // Permuting any witness triple sorts it without changing its product.
  // Mark all positive integers that possess a permissible product divisor.
  const good = new Uint8Array(upper + 1);
  for (const d of products.keys()) for (let n = d; n <= upper; n += d) good[n] = 1;
  const even: number[] = [], all: number[] = [];
  const stage = [0,0,0,0,0];
  for (let m = from; m <= to; m++) {
    for (let j = 0; j < 5; j++) {
      if (!good[m-2*j]) break;
      stage[j]++;
      if (j === 4) {
        even.push(m);
        if (good[m-1] && good[m-3] && good[m-5] && good[m-7]) all.push(m);
      }
    }
  }
  function factor(n: number) {
    const a: [number,number][] = [];
    for (let p=2; p*p<=n; p++) if(n%p===0) {
      let e=0; while(n%p===0) {n/=p; e++;} a.push([p,e]);
    }
    if(n>1) a.push([n,1]); return a;
  }
  const witnesses = even.slice(0,5).map(m => ({m, offsets: Array.from({length:9},(_,i) => {
    const n=m-i; const d=[...products.keys()].find(d=>n%d===0);
    return {i,n,good:!!good[n],primeFactorization:factor(n), ...(d===undefined?{}:{divisor:d,triple:products.get(d),quotient:n/d})};
  })}));
  const result = {Y,from,to,lowerProduct,distinctProducts:products.size,evenStageCounts:stage,evenCount:even.length,allCount:all.length,evenRows:even,allRows:all,witnesses};
  writeFileSync(new URL(`relative-window-${Y}.json`,import.meta.url), JSON.stringify(result,null,2)+'\n');
  console.log(JSON.stringify(result));
}
