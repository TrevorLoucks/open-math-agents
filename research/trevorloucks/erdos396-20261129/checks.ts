/** Independent checks for Erdos396 note #445355/#446398 and moving p-part counts.
 * Uses direct Legendre factorial valuations; no data or code from the lead implementation.
 * Exact JavaScript integers only; chosen bounds stay far below Number.MAX_SAFE_INTEGER.
 * Run: bun .oma/research/trevor-counts/checks.ts
 */
function vpFact(n: number, p: number): number {
  let sum = 0;
  for (let x = Math.floor(n / p); x > 0; x = Math.floor(x / p)) sum += x;
  return sum;
}
function vpBinom(n: number, p: number): number {
  if (!Number.isSafeInteger(2 * n)) throw new Error('Unsafe integer');
  return vpFact(2 * n, p) - 2 * vpFact(n, p);
}
function vp(n: number, p: number): number {
  if (n === 0) throw new Error('Zero has no finite valuation');
  let sum = 0;
  while (n % p === 0) { n /= p; sum++; }
  return sum;
}
function F(p: number, D: number, c: number, a: number, memo = new Map<string, number>()): number {
  const key = [D, c, a].join(',');
  const old = memo.get(key);
  if (old !== undefined) return old;
  if (D === 0) return a === 0 ? 1 : 0;
  const T = Math.floor((p + 1 - c) / 2);
  const value = T * F(p, D - 1, 0, a, memo) + (p - T) * F(p, D - 1, 1, Math.max(0, a - 1), memo);
  memo.set(key, value);
  return value;
}
const primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31];
let leastCases = 0, leastValuationChecks = 0, countCases = 0, countValuationChecks = 0;
const errors: object[] = [];
for (const p of primes) for (let e = 0; e <= 3; e++) {
  const q = p ** e;
  if (q > 10000) continue;
  const offsets = q <= 100 ? Array.from({length: q}, (_, i) => i) :
    Array.from(new Set([0, 1, 2, p-1, p, p+1, q-2, q-1, Math.floor(q/2)-1, Math.floor(q/2), Math.floor(q/2)+1,
      ...Array.from({length: 12}, (_, j) => Math.floor(j*(q-1)/11))].filter(i => i >= 0 && i < q)));
  for (const i of offsets) {
    const demand = Math.max(0, e - vpBinom(i, p)), c = 2*i >= q ? 1 : 0;
    const predicted = p === 2 ? 2 ** demand - 1 : demand === 0 ? 0 : (p ** demand + 1)/2 - c;
    if (predicted <= 2000) {
      let actual = -1;
      for (let b = 0; b <= predicted; b++) {
        leastValuationChecks++;
        if (vpBinom(q*b+i, p) >= e) { actual = b; break; }
      }
      leastCases++;
      if (actual !== predicted) errors.push({kind:'least',p,e,i,predicted,actual});
    }
    for (let D = 0; D <= 4; D++) {
      const bound = p ** D;
      if (bound > 1000) continue;
      let direct = 0;
      for (let b = 0; b < bound; b++) { countValuationChecks++; if (vpBinom(q*b+i,p) >= e) direct++; }
      const predictedCount = F(p,D,c,demand);
      countCases++;
      if (direct !== predictedCount) errors.push({kind:'count',p,e,i,D,direct,predictedCount});
    }
  }
}
let movingWindowCases = 0;
for (const p of [3,5,7,11,13]) for (let D = 0; D <= 8; D++) {
  const bound = p ** (D+1);
  if (bound > 20000) continue;
  let E = 0;
  for (let t = 0; t < D; t++) E += F(p,D-t,0,t+1)-F(p,D-t-1,0,t+1);
  for (let w = 1; 2*w < p; w++) {
    let direct = 0;
    for (let n = w; n < bound; n++) {
      let demand = 0;
      for (let j = 0; j < w; j++) demand += vp(n-j,p);
      if (demand <= vpBinom(n,p)) direct++;
    }
    const predicted = (p-w)*p**D+w*E;
    movingWindowCases++;
    if (direct !== predicted) errors.push({kind:'movingWindow',p,D,w,direct,predicted});
  }
}
console.log(JSON.stringify({leastCases,leastValuationChecks,countCases,countValuationChecks,movingWindowCases,errorCount:errors.length,errors},null,2));
if (errors.length) process.exitCode = 1;
