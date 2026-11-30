const T = 1_000_000;
const composite = new Uint8Array(T + 1);
const primes: number[] = [];
for (let p = 2; p <= T; p++) {
  if (composite[p]) continue;
  primes.push(p);
  if (p * p <= T) for (let q = p * p; q <= T; q += p) composite[q] = 1;
}
// Independent divisor table used only by the t-based enumeration.
const largestPrime = new Uint32Array(T + 1);
for (const p of primes) for (let v = p; v <= T; v += p) largestPrime[v] = p;

function lowerBound(a: number[], x: number): number {
  let lo = 0, hi = a.length;
  while (lo < hi) {
    const mid = (lo + hi) >>> 1;
    if (a[mid] < x) lo = mid + 1; else hi = mid;
  }
  return lo;
}
function carryCount(n: bigint, p: bigint): number {
  let count = 0, carry = 0n;
  while (n > 0n || carry > 0n) {
    const digit = n % p;
    const doubled = 2n * digit + carry;
    carry = doubled >= p ? 1n : 0n;
    if (carry) count++;
    n /= p;
  }
  return count;
}
function factorialValuation(n: bigint, p: bigint): bigint {
  let out = 0n;
  while (n > 0n) { n /= p; out += n; }
  return out;
}
function valuation(n: bigint, p: bigint): number {
  let out = 0;
  while (n % p === 0n) { out++; n /= p; }
  return out;
}
const results = [];
for (const m of [1, 2, 3]) {
  let K = 0;
  while ((4 * (K + 1)) ** (m + 1) <= T) K++;
  const byPairs = new Uint8Array(T + 1);
  let pairCount = 0, digitChecks = 0;
  for (let H = 1; H <= K; H++) {
    const lo = Math.floor((T / 2 - 1) / H) + 1;
    const hi = Math.floor((T - 1) / H);
    for (let at = lowerBound(primes, lo); at < primes.length && primes[at] <= hi; at++) {
      const p = primes[at], t = H * p + 1;
      if (!(T / 2 < t && t <= T && p * p > T)) throw Error("range/uniqueness bound");
      if (byPairs[t]) throw Error("duplicate pair map");
      byPairs[t] = 1;
      pairCount++;
      const n = BigInt(t) ** BigInt(m) - 1n, pb = BigInt(p);
      const carries = carryCount(n, pb);
      const legendre = factorialValuation(2n * n, pb) - 2n * factorialValuation(n, pb);
      if (carries !== 0 || legendre !== 0n || valuation(n, pb) !== 1)
        throw Error("digit/valuation rejection");
      digitChecks++;
    }
  }
  let parameterCount = 0;
  const progressionChecks = [];
  for (const L of [1, 2, 3, 5, 7]) {
    const a = Array(L).fill(0), b = Array(L).fill(0);
    for (let t = T / 2 + 1; t <= T; t++) {
      if (byPairs[t]) a[t % L]++;
      const p = largestPrime[t - 1];
      const H = (t - 1) / p;
      const inSecond = p * p > T && 1 <= H && H <= K;
      if (inSecond) b[t % L]++;
      if (Boolean(byPairs[t]) !== inSecond) throw Error("independent enumeration mismatch");
      if (L === 1 && inSecond) parameterCount++;
    }
    if (JSON.stringify(a) !== JSON.stringify(b)) throw Error("progression mismatch");
    progressionChecks.push({L, counts: a});
  }
  results.push({
    m, T, K, pairCount, parameterCount, digitChecks,
    expectedLimitRelativeProportion: Math.log1p(1 / m),
    observedRelativeProportion: 2 * pairCount / T,
    progressionChecks
  });
}
console.log(JSON.stringify({
  status: "passed",
  purpose: "Exact pair-map, digit, full valuation, and progression-count checks; not a verification of the PNT asymptotic.",
  results
}, null, 2));
