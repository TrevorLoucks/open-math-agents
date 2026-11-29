// Exact finite verification for the first-principles moving-prime reduction.
// Run: bun small_prime_counts.ts
import { writeFileSync } from 'node:fs';

const assert = (condition: boolean, message: string) => { if (!condition) throw new Error(message); };
const pow = (a: number, b: number) => a ** b;
const vp = (n: bigint, p: bigint, cap = 1000): number => {
  if (n === 0n) return cap;
  let a = 0;
  while (n % p === 0n) { n /= p; a++; }
  return a;
};
const carryCount = (n: bigint, p: bigint, places: number): number => {
  let carry = 0n, count = 0;
  for (let j = 0; j < places; j++) {
    const digit = n % p; n /= p;
    carry = (2n * digit + carry) >= p ? 1n : 0n;
    count += Number(carry);
  }
  return count;
};
const choose = (n: number, r: number): number => {
  if (r < 0 || r > n) return 0;
  let v = 1;
  for (let j = 1; j <= r; j++) v = v * (n + 1 - j) / j;
  return v;
};
// Counts s base-p digits, first digit nonzero, with fewer than demand carries.
const E = (p: number, s: number, demand: number): number => {
  if (s === 0) return demand > 0 ? 1 : 0;
  let states: number[][] = Array.from({length: s + 1}, () => [0, 0]);
  const half = (p - 1) / 2;
  states[0][0] = half;
  states[1][1] = half;
  for (let pos = 1; pos < s; pos++) {
    const next: number[][] = Array.from({length: s + 1}, () => [0, 0]);
    for (let h = 0; h <= pos; h++) {
      next[h][0] += states[h][0] * (half + 1) + states[h][1] * half;
      next[h + 1][1] += states[h][0] * half + states[h][1] * (half + 1);
    }
    states = next;
  }
  return states.reduce((sum, row, h) => sum + (h < demand ? row[0] + row[1] : 0), 0);
};
const A = (p: number, L: number): number => {
  let count = 1;
  for (let a = 1; a < L; a++) count += E(p, L - a, a);
  return count;
};
const repeatedBound = (p: number, L: number, e: number): number => {
  let count = 1;
  for (let s = 1; s < L; s++) {
    count += Math.min((p - 1) * pow(p, L - s - 1), e * E(p, L - s, e * s));
  }
  return count;
};
const bruteE = (p: number, s: number, demand: number): number => {
  let count = 0;
  for (let u = 1; u < pow(p, s); u++) {
    if (u % p !== 0 && carryCount(BigInt(u), BigInt(p), s) < demand) count++;
  }
  return count;
};
const bruteA = (p: number, L: number, i: number): number => {
  let count = 0;
  for (let n = i; n < pow(p, L); n += p) {
    const demand = Math.min(L, vp(BigInt(n - i), BigInt(p), L));
    if (carryCount(BigInt(n), BigInt(p), L) < demand) count++;
  }
  return count;
};
let digitCases = 0, residueCases = 0, repeatedCases = 0;
const sample: unknown[] = [];
for (const p of [3, 5, 7, 11]) {
  for (let s = 1; s <= 4; s++) {
    for (let demand = 1; demand <= s + 2; demand++) {
      assert(E(p, s, demand) === bruteE(p, s, demand), `E mismatch p=${p}, s=${s}, a=${demand}`);
      digitCases++;
    }
  }
  for (let L = 2; L <= 5; L++) {
    for (let i = 0; i < p / 2; i++) {
      assert(A(p, L) === bruteA(p, L, i), `A mismatch p=${p}, L=${L}, i=${i}`);
      residueCases++;
    }
    const first = (p - 1) / 2 * pow((p + 1) / 2, L - 2);
    assert(A(p, L) - first <= pow(p, L) / (p * (p - 1)) + 1e-9, 'higher valuation geometric bound');
    sample.push({p, L, A: A(p, L), first, higher: A(p, L) - first});
  }
}
// For F(t)=t^e+i, the p-adic root is 0, and t mod p^L determines
// F(t) through p^(L+(e-1)s) when v_p(t)=s<L. Check the repeated-root bound.
for (const p of [3, 5, 7]) {
  for (const e of [2, 3, 4]) {
    if (e % p === 0) continue;
    for (let L = 2; L <= 4; L++) {
      let actual = 0;
      for (let t = 0; t < pow(p, L); t += p) {
        const s = Math.min(L, vp(BigInt(t), BigInt(p), L));
        if (s === L) { actual++; continue; }
        const n = BigInt(t) ** BigInt(e);
        if (carryCount(n, BigInt(p), L + (e - 1) * s) < e * s) actual++;
      }
      assert(actual <= repeatedBound(p, L, e), `Repeated bound mismatch p=${p}, e=${e}, L=${L}`);
      repeatedCases++;
    }
  }
}
// Exact p-adic block decomposition for 2<=n<=500, 0<=k<=min(8,n-1).
let decompositionCases = 0;
for (let n = 2; n <= 500; n++) {
  for (let k = 0; k <= Math.min(8, n - 1); k++) {
    for (let i = 0; i <= k; i++) {
      for (const p of [2, 3, 5, 7, 11, 13]) {
        const a = vp(BigInt(n - i), BigInt(p));
        if (!a || pow(p, a) <= 2 * k) continue;
        let demand = 0;
        for (let j = 0; j <= k; j++) demand += vp(BigInt(n - j), BigInt(p));
        let e = 0;
        for (let j = 1; j <= i; j++) e += vp(BigInt(j), BigInt(p));
        for (let j = 1; j <= k - i; j++) e += vp(BigInt(j), BigInt(p));
        const c = carryCount(BigInt(i), BigInt(p), 32);
        const high = carryCount(BigInt((n - i) / pow(p, a)), BigInt(p), 32);
        const all = carryCount(BigInt(n), BigInt(p), 32);
        assert(demand === a + e, 'block denominator decomposition mismatch');
        assert(all === c + high, 'block numerator decomposition mismatch');
        decompositionCases++;
      }
    }
  }
}
const tail = (J: number, d: number): number => {
  let result = 0;
  for (let j = J; j <= 500; j++) {
    let prob = 0;
    for (let h = 0; h < d; h++) prob += choose(j - 1, h) * 2 ** (1 - j);
    result += prob * Math.log(1 + 1 / j);
  }
  return result;
};
const thresholds = [1, 2, 4, 8].map(d => ({d, values: [2, 4, 6, 8, 12, 16, 24, 32].map(J => ({J, bound: tail(J, d)}))}));
const result = {status: 'passed', digitCases, residueCases, repeatedCases, decompositionCases, sample, thresholds};
writeFileSync(new URL('./small_prime_counts_results.json', import.meta.url), JSON.stringify(result, null, 2) + '\n');
console.log(JSON.stringify({status: result.status, digitCases, residueCases, repeatedCases, decompositionCases, thresholds}, null, 2));
