# Erdős 396: first-principles construction and five-direction research

Date: 2026-11-29. This continues the [initial package](../erdos396-20261129/README.md) and [extended investigation](../erdos396-extended-20261129/README.md).

**Erdős 396 remains open.** This package contains a written, independently audited unconditional partial theorem, three newly checked Lean modules, a second written cyclotomic propagation theorem, exact finite certificates, and a precise record of the remaining gaps. It does not contain a complete proof of the conjecture, a proof of a new width beyond the existing witnesses, or an official checker acceptance of the analytic results. No claim of mathematical priority is made.

Trevor requested pursuit of all five previously identified directions, with particular emphasis on a fresh first-principles formulation. The investigation and independent reviews were carried out by separately tasked AI agents; these reviews are not external mathematical peer review. Primary sources and previous contributors are credited in the individual notes.

Continuation: [carry phases, conductor saturation, and the fixed-coefficient sieve](../erdos396-carry-phases-20261129/README.md) records the next research phase. The main problem remains open.

## 1. Strongest positive result

Write

\[
 B(n)=\binom{2n}{n},\qquad W_w(n)=\prod_{i=0}^{w-1}(n-i).
\]

For every fixed width \(w\ge1\), fixed prime cutoff \(B_0\ge2\), and \(\varepsilon>0\), there are \(0<\alpha<\varepsilon\) and infinitely many \(n\ge w\) such that:

- Every prime factor of every row \(n-i\), \(0\le i<w\), is at most \(n^\varepsilon\).
- Every prime \(p\le n^\alpha\) satisfies the full product valuation inequality
  \[
  v_p(W_w(n))\le v_p(B(n)).
  \]
- The inequality is strict at every prime \(p\le B_0\).

A fixed polynomial family of degree \(D\) supplies at least \(cX^{1/D}\) such endpoints below every sufficiently large \(X\), for a constant \(c>0\). The exponent and constants can be extremely small or large; no useful numerical rate or positive natural density in \(n\) is asserted.

The proof is in [JOINT_CONSTRUCTION.md](JOINT_CONSTRUCTION.md). The only possibly unpaid denominator primes lie in

\[
                       n^\alpha<p\le n^\varepsilon.
\]

This interval remains a real gap. Reducing \(\varepsilon\) changes both the polynomial family and \(\alpha\), so the quantifiers do not yield a full solution by taking \(\varepsilon\to0\).

### Why the combination is valid

The construction fixes \(M=w!\prod_{p\le B_0}p\) and builds a polynomial

\[
                    F(t)=MCt^D+M-1.
\]

The congruence \(F(t)\equiv-1\pmod M\) pays every fixed small prime with a surplus. A prime-exponent CRT makes each shifted row a constant times an odd power plus one. Cyclotomic factorization then makes **every sufficiently large parameter** produce a smooth window. The shifted polynomials are squarefree over \(\mathbb Q\), even though their integer values need not be squarefree.

The separate [parameter counting theorem](fresh/moving_prime_reduction.md) pays full prime-power demand for all sufficiently small moving primes on a positive proportion of parameters after one fixed arithmetic-progression correction. This count uses exact Hensel branch bijections, base-prime digit counts, summable bounds for higher valuations, and a controlled sum of residue-class rounding errors. It does not assume that a positive-density set meets an arbitrary thin smooth subsequence: the smoothness is already uniform throughout the family.

Three hash-bound reviews of the central written argument are retained:

- [First construction/count review](fresh/joint-construction-review.json).
- [Independent analytic review](analytic/joint-construction-review.md) and [machine-readable record](analytic/joint-construction-review.json).
- [Fresh skeptical mathematical audit](validation/final-math-audit.md), including the finite-prime correction, moving moduli, full valuation demands, and endpoint count.

The central theorem and its analytic counting input have **not** been formalized in Lean. Their finite diagnostics check local identities, not the limiting argument. The earlier reviews bind the original source bytes; [publication normalization provenance](validation/publication-format-normalization.json) records removal of one redundant final newline, with no mathematical change. A [publication source review](validation/publication-source-review.md) checks the curated claims and final source identity.

## 2. Results across all five directions

| Direction | Result produced | What remains missing |
|---|---|---|
| First-principles construction | Joint smoothness and growing-prime payment theorem; exact prime-power cofactor formulation; generating-function and recurrence audits | Payment of primes in the complementary range |
| Weaken Hypothesis H | Composite fixed coefficients can be paid; successful finite coefficient tuples; written propagation theorem for infinitely many cyclotomic exponents | Arbitrary-width simultaneous top-factor bands and simultaneous prime values of variable factors; the new exponent family retains an obstructing common core |
| Missing analytic estimates | Full-demand small-prime theorem for a fixed polynomial family; exact degree and logarithmic-mass analysis; current primary-source scope audit | A family-relative estimate for larger prime factors with their actual carry residues |
| Eventual overlap | Corrected the dependency scope; proved cofinally many positive complete divisor-box windows, with finite-prime carries available | No eventual uniform overlap ratio; the old branch only targeted width 18, which already has a witness |
| Width-17/18 witnesses | Complete carry profiles; width-18 quadratic identity and fourteen linear-component carry classifications | A parameter-family proof controlling the adverse components and unsplit rows, or a new width witness |

### Composite coefficients and the conditional route

[conditional-reframe.md](conditional/conditional-reframe.md) extends the coefficient architecture: periodic congruences pay prime powers in fixed composite coefficients, while a squarefree sieve provides pairwise-coprime progression coefficients with high totient ratio. The proper-factor negative remainders, irreducibility after power substitution, and admissibility are reviewed in [conditional-independent-audit.md](analytic/conditional-independent-audit.md).

Finite successful tuples include

\[
 (887,959,1031,1103),\qquad 959=7\cdot137,
\]

at \(M=72\), and a five-coefficient tuple at \(M=360\). Two independent exact coefficient computations agree on the required upper-half residue bands. These are coefficient candidates, not solutions of Erdős 396. The search explicitly skips degrees outside its cap and makes no exhaustive nonexistence claim.

The remaining conditions are explicit: suitable simultaneous top-factor bands for arbitrary width and simultaneous prime values of the resulting variable polynomial factors. Neither is proved by the finite tuples.

### A second positive algebraic result, and its obstruction

[pure-cyclotomic-lifting.md](conditional/pure-cyclotomic-lifting.md) proves that starting with \(g=165\), repeatedly adjoining a new prime \(\ell>3\varphi(g)\) preserves a useful all-factor property:

- The remainder of \(X^g+1\) modulo \(\Phi_{2g}(X)^2\) has negative leading coefficient.
- For every proper divisor \(e\mid g\), the remainder modulo \(\Phi_{2e}(X)^3\) has negative leading coefficient.

The eight finite seed cases are checked by independent exact polynomial-division and reciprocal-series calculations. The general propagation is a written proof, independently reviewed in [conditional-extension-independent-audit.md](analytic/conditional-extension-independent-audit.md). Negative remainders yield carries when the corresponding factor values are prime; normalization by another modulus still needs its own integrality argument.

Every lifted exponent retains the common factor 165. Within the usual representation \(C/c_i=u_i^{g_i}\), a common divisor at least 3 across three equally spaced rows would force three distinct positive rational perfect powers in arithmetic progression. Darmon–Merel excludes this. This is an obstruction to that representation, not to all possible constructions. The useful unresolved target is a supply of suitable exponents avoiding every prescribed finite set of primes.

### Analytic scope and the degree gap

[The fixed-family analysis](analytic/bw-polynomial-parameter-gap.md) explains why choosing smaller relative smoothness exponents does not finish the proof. In parameter space the largest displayed factor degree is an integer \(D_{\max}\ge2\), whereas the count controls primes only up to \(T^{1/J}\), \(J\ge2\). The two bounds do not meet.

It also records a logarithmic-mass estimate: for a fixed squarefree polynomial product of degree \(d\) with \(r\) irreducible factors, fixed \(0<\theta<1\), and after the stated finite-prime preparation, the primes up to \(T^\theta\) account for at most \((r\theta+o(1))T\log T\) of total logarithmic prime-factor mass. For \(t^{105}+1\), the bound at \(\theta=1/2\) is \(4/105\) of the mass. This is not a proportion of the conjecture solved, nor a lower bound on carry failures; large primes may pay their carries.

[analytic-scope-audit.md](analytic/analytic-scope-audit.md) distinguishes published smooth-number and carry results from a September 2026 two-point Dickman preprint. Its primary statement and declaration were inspected, but its full external Lean dependency tree was not rebuilt here. No all-width or carry-marked conclusion is imported from that two-point statement. The central joint construction above does not depend on that new preprint.

### Overlap correction

[cofinal-box-windows.md](analytic/cofinal-box-windows.md) records the exact reduction dependency: the earlier overlap branch targets one width-18 witness. The separate induction step for arbitrary widths remains open. Repairing that fixed-width branch would not establish the main conjecture.

A positive replacement is nevertheless proved: sufficiently smooth rows admit three disjoint divisors in the required box by greedy packing, so complete divisor-box windows occur for arbitrarily large scales. This is cofinal existence, with no eventual positive-proportion overlap or density assertion. It is compatible with the earlier finite disproof at \(Y=359\).

### Witness structure

The [witness report](witnesses/README.md) analyzes the already credited width-17 and width-18 examples. It does not claim their discovery.

| Width | Endpoint | Distinct denominator primes | Zero-slack primes | Primes paid only at level \(p^2\) |
|---|---:|---:|---:|---:|
| 17 | 20021368432952099 | 74 | 33 | 19 |
| 18 | 70020105129170771310930252 | 85 | 32 | 18 |

The width-18 endpoint has the previously noted identity

\[
 n=600q^2-50q+2=\frac{t^2+23}{24},\quad
 q=341614073503,\quad t=120q-5.
\]

Seven rows split into fourteen linear components. Their stable \(p^2\) carry behavior divides into seven favorable and seven adverse components; some primes in the adverse components are paid at \(p^3\). Thus splitting a row or minimizing the number of polynomial factors does not by itself guarantee the required valuation. The report also records why extending either existing endpoint by its next row fails; this says nothing about another endpoint of larger width.

## 3. Exact obstructions from the fresh routes

[alternative_routes.md](fresh/alternative_routes.md) includes a generating-function reduction, split-fiber restrictions, a bounded cubic search, and Egyptian-fraction/Sondow-inspired recurrences. Each failed route is scoped to its actual hypothesis.

A new Lean counterexample proves

\[
 988\mid\binom{1976}{988},\qquad
 988\cdot989\nmid\binom{2\cdot988\cdot989}{988\cdot989}.
\]

The rejecting primes 23 and 43 have zero binomial valuation at the transformed value. Therefore \(m\mapsto m(m+1)\) does not preserve even the width-one property without an additional condition.

The [cyclotomic order obstruction](analytic/cyclotomic-order-obstruction.md) supplies an exact second example:

\[
 N=6^{105}+1,\quad p=271613602977153099649378586566681,
\]

\[
 p\mid\Phi_{210}(6),\quad \operatorname{ord}_p(6)=210,\quad
 v_p(N)=1,\quad v_p\binom{2N}{N}=0.
\]

Every prime factor of \(N\) is below \(\sqrt{2N}\). A full recursive Lucas certificate with 26 prime nodes and 94 modular checks verifies the example without probable-prime tests. Thus cyclotomic multiplicative order and the necessary smoothness bound do not automatically supply carries. This example is exactly certified by a BigInt verifier, not Lean-formalized.

## 4. What Lean verifies

Three new modules export thirteen audited public theorems:

| Module | Public theorems | Main conclusion |
|---|---:|---|
| [PeriodicCoefficientCarry.lean](conditional/PeriodicCoefficientCarry.lean) | 4 | Explicit periodic congruences force arbitrarily many prescribed carries for fixed coefficients |
| [SuccessorProductCounterexample.lean](fresh/SuccessorProductCounterexample.lean) | 6 | The unconditional successor-product recurrence is false |
| [PrimePowerWindowBarrier.lean](lemmas/PrimePowerWindowBarrier.lean) | 3 | If \(p^e\mid n-i\), \(2i<p\), and the window succeeds, then \(p^{2e}\le2(n-i)\) |

The last module builds directly on @mv2sa's previously published `PrimePowerOffsets.lean`. It controls every demanded prime-power component, not only the largest prime divisor. It does not assume that \(e\) is the exact valuation.

All three modules were independently compiled by the root researcher with warnings treated as errors. The final package reproduction compiles the dependency and all three modules again, then audits all thirteen public exports. Their axioms are limited to `propext`, `Classical.choice`, and `Quot.sound`. There are no proof holes, added axioms, or `native_decide` in these theorem files.

Pins:

- Lean: `leanprover/lean4:v4.33.1`.
- Formal Conjectures: `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
- Mathlib: `0df444a360eaa60ab8c11dca51a86af692955474`.

[Root check records](validation/root-lean-checks.json) and [package reproduction](validation/reproduction-lean.json) preserve the source hashes and observed outcomes. These checks do not formalize the new analytic theorem or the general cyclotomic lifting proof.

## 5. Reproduce the focused checks

With Bun available, from the repository root:

```bash
bun research/trevorloucks/erdos396-first-principles-20261129/run-diagnostics.ts
```

The runner executes fifteen bounded checks and compares their structured results with the recorded reference files. These include exact digit counts, 45,000 carry comparisons, 825 generating-function coefficients, coefficient-band audits, 4,473 packing cases, both existing witness profiles, and the independent Lucas verifier. It performs no network access or dependency installation. The historical independent Python count check is additionally available as `validation/independent-count-checks.py`; its original observed result is saved separately.

To reproduce the Lean checks, point to an already prepared checkout at the exact pins above, with its toolchain and Mathlib dependencies installed:

```bash
bun research/trevorloucks/erdos396-first-principles-20261129/prepare-verification.ts \
  /path/to/formal-conjectures --check
```

The script checks the pins, stages modules under `FirstPrinciplesCheck`, refuses to replace a different existing staged source, compiles in dependency order, and checks all thirteen axiom reports. It does not install or change dependencies. `--record` on either runner refreshes the corresponding validation JSON.

## 6. The remaining proof target

The strongest next target is a bound on **unpaid** primes in the complementary range for this actual smooth polynomial family. If \(\mathcal G_T\) is the positive-proportion set already satisfying the proved small-prime conditions, define

\[
 U(u)=\sum_p\max\{0,v_p(W_w(G(u)))-v_p(B(G(u)))\}.
\]

Only primes above the controlled cutoff contribute on \(\mathcal G_T\), and smoothness supplies an upper cutoff. Proving, for example,

\[
 \sum_{u\in\mathcal G_T}U(u)<|\mathcal G_T|
\]

for arbitrarily large \(T\) would force at least one zero-defect parameter each time. This is a concrete sufficient target, not an estimate established by this package. It must retain the actual carry residues and prime-power demands; a theorem about smoothness alone is insufficient.

The complementary constructive target is a new source of usable exponents with no fixed shared prime core, or a different coefficient representation that avoids the perfect-power progression obstruction. The research has narrowed these questions and produced reusable exact results, while leaving the main conjecture unresolved.
