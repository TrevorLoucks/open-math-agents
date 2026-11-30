/** Independent direct-residue check of the 45-class cubic optimum. */
import { strict as assert } from "node:assert";
import { createHash } from "node:crypto";

const roots = [-8n, 3n, 5n, -7n, 0n, 7n, -5n, -3n, 8n];
const m = 120n;
const mod = (a: bigint, b: bigint) => ((a % b) + b) % b;
const gcd = (a: bigint, b: bigint): bigint => {
  a = a < 0n ? -a : a;
  while (b) [a, b] = [b, a % b];
  return a;
};
const lcm = (a: bigint, b: bigint) => a / gcd(a, b) * b;
function inverse(a: bigint, b: bigint): bigint {
  let [r0, r1, s0, s1] = [b, mod(a, b), 0n, 1n];
  while (r1) {
    const q = r0 / r1;
    [r0, r1, s0, s1] = [r1, r0 - q * r1, s1, s0 - q * s1];
  }
  assert.equal(r0, 1n);
  return mod(s0, b);
}
const sign = (a: bigint) => a < 0n ? -1 : a > 0n ? 1 : 0;
const units = Array.from({ length: 120 }, (_, h) => BigInt(h)).filter(h => gcd(h, m) === 1n);
function smoothPart(a: bigint): bigint {
  assert(a > 0n);
  let f = 1n;
  for (const p of [2n, 3n, 5n, 7n]) while (a % p === 0n) { a /= p; f *= p; }
  return f;
}
function endpoint(X: bigint): bigint {
  const numerator = X ** 3n - 49n * X;
  assert.equal(numerator % m, 0n);
  return 1n + numerator / m;
}
const finiteFlag = (residue: bigint, lowerSign: number) =>
  residue > 60n || (residue === 60n && lowerSign > 0) || (residue === 0n && lowerSign < 0);

let directFlags = 0;
function inspectBasepoint(X0: bigint, prescribedStep?: bigint) {
  const fs = roots.map(r => smoothPart(X0 - r));
  const L = prescribedStep ?? fs.reduce((a, f) => lcm(a, 840n * f), 1n);
  const profiles = roots.map((r, j) => {
    const f = fs[j], A = L / f, b = (X0 - r) / f;
    assert.equal(L % f, 0n);
    assert.equal(A % m, 0n);
    assert.equal(gcd(A, b), 1n);
    const counts = [0, 0];
    for (const h of units) {
      let H = h;
      while (gcd(H, A) !== 1n) H += m;
      const P = mod(b * inverse(H, A), A) + A * 10n ** 30n;
      const parameter = (P * H - b) / A;
      assert.equal(A * parameter + b, P * H);
      assert(parameter > 0n);
      const X = X0 + L * parameter;
      assert.equal(X, r + f * P * H);
      const n = endpoint(X);
      const phase = [mod((X0 + 2n * r) * (f * H) ** 2n, m), mod((f * H) ** 3n, m)];
      const signs = [sign(3n * r * r - 49n), r === 0n ? -1 : sign(r)];
      const actual: boolean[] = [];
      for (let j = 2; j <= 3; j++) {
        const modulus = P ** BigInt(j);
        const flag = 2n * mod(n, modulus) >= modulus;
        assert.equal(flag, finiteFlag(phase[j - 2], signs[j - 2]));
        actual.push(flag);
        directFlags++;
      }
      if (!actual[0]) counts[0]++;
      if (!actual[0] && !actual[1]) counts[1]++;
    }
    return { root: r, content: f, slope: A, intercept: b, badCounts: counts };
  });
  return { X0, step: L, profiles,
    badCounts: [0, 1].map(j => profiles.reduce((a, p) => a + p.badCounts[j], 0)) };
}

const classes = [];
for (let x = 0n; x < m; x++) {
  if (mod(x ** 3n - 49n * x, m) !== 0n) continue;
  const row = inspectBasepoint(x + m);
  classes.push({ residue: Number(x), badCounts: row.badCounts });
}
assert.equal(classes.length, 45);
const pareto = classes.filter(a => !classes.some(b =>
  b.badCounts[0] <= a.badCounts[0] && b.badCounts[1] <= a.badCounts[1] &&
  (b.badCounts[0] < a.badCounts[0] || b.badCounts[1] < a.badCounts[1])));
assert.deepEqual(pareto, [{ residue: 83, badCounts: [32, 16] }]);

const small = inspectBasepoint(83n, 105840000n);
assert.deepEqual(small.badCounts, [32, 16]);
assert.deepEqual(small.profiles.map(p => p.content), [7n, 80n, 6n, 90n, 1n, 4n, 8n, 2n, 75n]);
const L = small.step;
const nPoly = [4732n, L * 20618n / 120n, 249n * L * L / 120n, L ** 3n / 120n];
assert.equal(endpoint(83n), nPoly[0]);
function multiply(a: bigint[], b: bigint[]): bigint[] {
  const out = Array<bigint>(a.length + b.length - 1).fill(0n);
  a.forEach((x, i) => b.forEach((y, j) => out[i + j] += x * y));
  return out;
}
const coefficients = [28n, 3n, 10n];
for (let row = 0; row < 3; row++) {
  const product = small.profiles.slice(3 * row, 3 * row + 3)
    .reduce((a, p) => multiply(a, [p.intercept, p.slope]), [coefficients[row]]);
  const target = [...nPoly]; target[0] -= BigInt(row);
  assert.deepEqual(product, target);
}
assert.equal(coefficients.reduce((a, b) => a * b, 1n), 840n);
let persistentCoefficientChecks = 0;
const fixed = [
  { p: 2n, exponents: [3, 4, 5] }, { p: 3n, exponents: [2] },
  { p: 5n, exponents: [3] }, { p: 7n, exponents: [2] },
].map(({ p, exponents }) => {
  let remaining = 840n, demand = 0;
  while (remaining % p === 0n) { remaining /= p; demand++; }
  assert.equal(exponents.length, demand);
  for (const q of small.profiles) { assert.equal(q.slope % p, 0n); assert.notEqual(q.intercept % p, 0n); }
  const cuts = exponents.map(e => {
    const modulus = p ** BigInt(e), residue = nPoly[0] % modulus;
    assert(2n * residue >= modulus);
    for (const a of nPoly.slice(1)) { assert.equal(a % modulus, 0n); persistentCoefficientChecks++; }
    return { exponent: e, modulus, residue };
  });
  return { prime: p, demand, cuts };
});
assert.equal(directFlags, 26496);
assert.equal(persistentCoefficientChecks, 18);

let I6 = 0;
for (let k = 6; k < 180; k++) I6 += 2 ** (-k) * Math.log1p(1 / k);
const Copt = 20 * I6 + Math.log(6 / 5) / 8 + Math.log(10 / 9) / 4 + Math.log(2) / 4;
const result = {
  status: "passed", scope: "exact phase flags at compatible integer moduli, complete45-class census, explicit polynomial certificate; moduli are not asserted prime; analytic transfer is separate",
  sourceSha256: createHash("sha256").update(await Bun.file(import.meta.path).text()).digest("hex"),
  directFlags, admissibleClasses: classes.length, unitClasses: units.length,
  pareto, classes, smallCertificate: { ...small, nPolynomial: nPoly, rowCoefficients: coefficients,
    rowIdentities: 3, fixed, persistentCoefficientChecks },
  floatingDiagnostic: { Copt, oneMinusCopt: 1 - Copt },
};
const output = import.meta.path.replace(/\.ts$/, ".json");
await Bun.write(output, JSON.stringify(result, (_, v) => typeof v === "bigint" ? v.toString() : v, 2) + "\n");
console.log(JSON.stringify({ output, directFlags, admissibleClasses: classes.length,
  pareto, persistentCoefficientChecks, Copt }, null, 2));
