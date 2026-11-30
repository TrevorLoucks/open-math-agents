/** Exact diagnostics for quadratic_transfer.md; no density theorem is inferred. */
import { strict as assert } from "node:assert";

function primesTo(limit: number): number[] {
  const sieve = new Uint8Array(limit + 1).fill(1);
  sieve[0] = sieve[1] = 0;
  for (let p = 2; p * p <= limit; p++) {
    if (sieve[p]) for (let k = p * p; k <= limit; k += p) sieve[k] = 0;
  }
  return Array.from(sieve.keys()).filter((p) => sieve[p]);
}

const PRIMES = primesTo(10000);

function factor(n: number): Array<[number, number]> {
  const out: Array<[number, number]> = [];
  for (const p of PRIMES) {
    if (p * p > n) break;
    if (n % p === 0) {
      let a = 0;
      while (n % p === 0) { n /= p; a++; }
      out.push([p, a]);
    }
  }
  if (n > 1) out.push([n, 1]);
  return out;
}

function carries(n: bigint, p: number): number {
  const bp = BigInt(p);
  let count = 0;
  for (let q = bp; q <= 2n * n; q *= bp) count += Number(2n * (n % q) >= q);
  return count;
}

function gcd(a: number, b: number): number {
  while (b) [a, b] = [b, a % b];
  return a;
}

function gcdBig(a: bigint, b: bigint): bigint {
  a = a < 0n ? -a : a;
  b = b < 0n ? -b : b;
  while (b) [a, b] = [b, a % b];
  return a;
}

class Fraction {
  readonly n: bigint;
  readonly d: bigint;
  constructor(n: bigint | number, d: bigint | number = 1n) {
    n = BigInt(n); d = BigInt(d);
    assert.notEqual(d, 0n);
    if (d < 0n) { n = -n; d = -d; }
    const g = gcdBig(n, d);
    this.n = n / g; this.d = d / g;
  }
  add(b: Fraction): Fraction { return new Fraction(this.n * b.d + b.n * this.d, this.d * b.d); }
  mul(b: Fraction): Fraction { return new Fraction(this.n * b.n, this.d * b.d); }
  div(b: Fraction): Fraction { return new Fraction(this.n * b.d, this.d * b.n); }
  inverse(): Fraction { return new Fraction(this.d, this.n); }
  equal(b: Fraction): boolean { return this.n === b.n && this.d === b.d; }
  absAtMost(a: number): boolean { return (this.n < 0n ? -this.n : this.n) <= BigInt(a) * this.d; }
  toString(): string { return this.d === 1n ? `${this.n}` : `${this.n}/${this.d}`; }
}

function powMod(a: number, b: number, modulus: number): number {
  let out = 1;
  while (b) {
    if (b % 2) out = out * a % modulus;
    a = a * a % modulus;
    b = Math.floor(b / 2);
  }
  return out;
}

const result: Record<string, unknown> = {
  status: "exact finite diagnostics; not a proof of density estimates",
};
let formulaChecks = 0, carryCertificates = 0, markedPhaseChecks = 0;
const tables: Array<Record<string, unknown>> = [];
for (const g of [9, 15, 21, 33, 45, 63, 81]) {
  const m = g / 3;
  let badF = 0, badCubic = 0;
  const examples: Array<Record<string, unknown>> = [];
  for (let t = 2; t <= 3000; t++) {
    const f = t * t - t + 1;
    const bf = BigInt(f);
    const n = BigInt(t) ** BigInt(g) + 1n;
    const r3 = BigInt(m) * bf * BigInt(t + 1)
      - 3n * BigInt(m * (m - 1) / 2) * bf * bf * BigInt(t);
    assert.equal((n - r3) % (bf ** 3n), 0n);
    formulaChecks++;
    const ff = factor(f);
    const counts = new Map<number, number>();
    for (const [p, a] of ff) {
      const vp = carries(n, p);
      counts.set(p, vp);
      if (r3 < 0n && 2n * (-r3) <= BigInt(p) ** 3n) {
        assert(2n * (n % (BigInt(p) ** 3n)) >= BigInt(p) ** 3n);
        assert(vp >= 1);
        carryCertificates++;
      }
      if (t <= 100 && g >= 15) {
        const h = BigInt(f / p);
        for (let j = (g + 1) / 2; j < Math.floor(3 * g / 5); j++) {
          const bj = BigInt(j);
          assert.equal((h ** bj * n) % (bf ** bj), h ** bj * (n % (BigInt(p) ** bj)));
          markedPhaseChecks++;
        }
      }
    }
    if (ff.some(([p, a]) => counts.get(p)! < a)) {
      badF++;
      if (examples.length < 3) examples.push({
        t, F: f, unpaid: ff.filter(([p, a]) => counts.get(p)! < a).map(([p, a]) => [p, a, counts.get(p)!]),
      });
    }
    if (factor((t + 1) * f).some(([p, a]) => (counts.get(p) ?? carries(n, p)) < a)) badCubic++;
  }
  tables.push({g, parameters: 2999, quadratic_failures: badF, cubic_failures: badCubic,
    first_quadratic_examples: examples});
}
result.remainder_identity_checks = formulaChecks;
result.deterministic_carry_certificates = carryCertificates;
result.exact_marked_phase_identities = markedPhaseChecks;
result.finite_counts = tables;

let fiberChecks = 0;
for (const g of [3, 9, 15, 21, 33]) {
  for (const p of [2, 3, 5, 7, 11]) {
    for (let k = 1; k <= 6; k++) {
      const modulus = p ** k;
      if (modulus > 10000) break;
      const counts = new Map<number, number>();
      for (let t = 0; t < modulus; t++) {
        if (t % p) {
          const value = powMod(t, g, modulus);
          counts.set(value, (counts.get(value) ?? 0) + 1);
        }
      }
      assert(Math.max(...counts.values()) <= 2 * g);
      fiberChecks++;
    }
  }
}
result.unit_fiber_checks = fiberChecks;

const selbergChecks: Array<Record<string, unknown>> = [];
for (const H of [1, 7, 13, 91, 7 * 13 * 19]) {
  for (const shift of [0, 1]) {
    const z = 120;
    const good = PRIMES.filter((q) => q <= z && q % 3 === 1 && H % q);
    const ds = [1];
    const fs = new Map<number, number[]>([[1, []]]);
    for (const q of good) {
      for (const d of ds.slice()) {
        if (d * q <= z) { ds.push(d * q); fs.set(d * q, [...fs.get(d)!, q]); }
      }
    }
    ds.sort((a, b) => a - b);
    const omega = (q: number) => new Fraction(2, q + shift);
    const hd = (d: number) => fs.get(d)!.reduce(
      (a, q) => a.mul(new Fraction(q + shift - 2, 2)), new Fraction(1));
    const G = ds.reduce((a, d) => a.add(hd(d).inverse()), new Fraction(0));
    const lam = new Map<number, Fraction>();
    for (const d of ds) {
      const inner = ds.filter((s) => d * s <= z && gcd(s, d) === 1)
        .reduce((a, s) => a.add(hd(s).inverse()), new Fraction(0));
      const denom = fs.get(d)!.reduce(
        (a, q) => a.mul(new Fraction(q + shift - 2, q + shift)), new Fraction(1));
      const weight = inner.mul(new Fraction((-1) ** fs.get(d)!.length)).div(G.mul(denom));
      lam.set(d, weight);
      assert(weight.absAtMost(d));
    }
    let form = new Fraction(0);
    for (const d of ds) {
      for (const e of ds) {
        const om = [...new Set([...fs.get(d)!, ...fs.get(e)!])]
          .reduce((a, q) => a.mul(omega(q)), new Fraction(1));
        form = form.add(lam.get(d)!.mul(lam.get(e)!).mul(om));
      }
    }
    assert(form.equal(G.inverse()));
    assert(lam.get(1)!.equal(new Fraction(1)));
    selbergChecks.push({H, shift, z, supported_divisors: ds.length,
      G: G.toString(), quadratic_form: form.toString()});
  }
}
result.selberg_exact_checks = selbergChecks;

const output = import.meta.path.replace(/\.ts$/, ".json");
await Bun.write(output, JSON.stringify(result, null, 2) + "\n");
console.log(JSON.stringify({output, remainder_checks: formulaChecks,
  carry_certificates: carryCertificates, marked_phases: markedPhaseChecks,
  fiber_checks: fiberChecks, selberg_checks: selbergChecks.length,
  finite_counts: tables}, null, 2));
