# Erdős 396: normalized families and unconditional carry transfers

Research phase dated November 29, 2026 (America/Chicago). Owner: Trevor Loucks. Research, exact arithmetic, and written-proof reviews were carried out by the collaborating agents identified in the notes.

**The all-width Erdős 396 statement remains unproved.** This package contains a complete written implication from Schinzel's Hypothesis H to the full statement, and two new kinds of unconditional transfer within this investigation. The main written proofs have been independently checked by collaborating agents; they have not been formalized in Lean. No literature-priority claim is made.

Write

```text
B(n) = binom(2n,n)
W_w(n) = n(n−1)...(n−w+1).
```

The target is: for every positive width w, some n>=w satisfies W_w(n)|B(n). A solution for a fixed width, a conditional implication for all widths, or a finite calculation is not a solution of this quantified statement.

## Main results

| Result | Exact scope | Verification |
| --- | --- | --- |
| Schinzel H implies Erdős 396 | Every width; infinitely many endpoints per width under H | Complete written construction and two agent reviews |
| Unconditional full width 3 | Infinitely many n with n(n−1)(n−2) dividing B(n); at least c X^(1/3) below X | Written analytic proof, independent review, two exact finite-input programs |
| Unconditional full width 2 | A separate quartic family, with at least c X^(1/4) endpoints below X | Same analytic transfer; separately checked finite inputs |
| Quadratic transfer | Failure of (t²−t+1)|B(t^g+1) has upper parameter density O(1/g), g=3 mod6 | Written proof; two independent agent reviews; exact diagnostics |
| Cubic-power transfer | Failure of (t³+1)|B(t^g+1) has upper parameter density O(1/g), g=3 mod6 | Quadratic result plus a strengthened linear result; shared prime3 explicitly paid |
| Sharp linear-factor bounds | Nearly matching upper and lower failure constants for (t+1)|B(t^g+1) | Written proof; root review; finite algebra diagnostics |
| Centered residue arithmetic | Two exact carry/count equivalences | Lean4.33.1, warnings as errors, audited standard axioms |

The positive proportions in the transfer arguments concern **parameters** in their stated families. The polynomial endpoints have zero ordinary density when their degree exceeds one. The width-three endpoint count is stronger than the separate width-two count, and the quartic construction provides an independent example of the method. The optimized cubic has a lower relative success density exceeding69% on a suitable fixed refinement.

## 1. Unconditional infinite three-row family

The most concrete unconditional result is

\[
\#\{n\le X:n(n-1)(n-2)\mid B(n)\}\ge cX^{1/3}
\]

for some fixed c>0 and all sufficiently large X.

The optimized family is

\[
x=83+105840000t,\qquad N(t)=1+\frac{x^3-49x}{120}.
\]

Define

```text
Q1=15120000t+13    Q2=1323000t+1      Q3=17640000t+13
Q4=1176000t+1     Q5=105840000t+83    Q6=26460000t+19
Q7=13230000t+11   Q8=52920000t+43     Q9=1411200t+1.
```

The exact identities are

\[
N=28Q_1Q_2Q_3,\quad N-1=3Q_4Q_5Q_6,\quad N-2=10Q_7Q_8Q_9.
\]

Every factor remains a unit at 2,3,5,7. The fixed coefficients multiply to 840; all of their required carries are already present at N(0)=4732 and persist along the progression.

For every epsilon>0, some further fixed refinement t=a+bs has upper relative failure density at most

\[
C_{\mathrm{opt}}+\varepsilon,\qquad
C_{\mathrm{opt}}=20I(6)+\frac18\log\frac65
+\frac14\log\frac{10}{9}+\frac14\log2
=0.3082126366137439\ldots,
\]

where \(I(z)=\int_z^\infty2^{-\lfloor v\rfloor}\,dv/v\).

Exact rational inequalities give \(C_{\mathrm{opt}}<2471/8000\). Taking epsilon=1/1000 therefore leaves a lower success density greater than 5521/8000, and hence **greater than 69%**, on one fixed refinement. This statement does not assert that a limiting density exists, that the unrefined progression has this bound, or that the endpoints have positive ordinary density.

The finite improvement is globally optimal within the stated class of normalizations of this fixed cubic: a complete reduction to 45 admissible residues modulo120 proves that the summed bad proportions for the selected finite cuts satisfy B2>=1 and B23>=1/2. Both minima occur uniquely at residue83. This is not an optimization over all polynomial families or all possible carry tests.

The proof pays moving prime divisors of the linear forms without requiring the forms to be prime. Seven of the nine factors have a guaranteed good finite cut2 in its applicable prime-size band; only two contribute to the remaining finite-phase loss.

- [Optimized algebra and complete residue theorem](cubic-basepoint-optimum.md).
- [Independent review and explicit analytic corollary](cubic_optimum_review_and_corollary.md).
- [Complete residue checker](cubic-residue-optimum.ts) and [receipt](cubic-residue-optimum.json).
- [Independent direct-residue checks](cubic_optimum_independent_checks.ts) and [receipt](cubic_optimum_independent_checks.json).

The independent checker reconstructs all phases from actual integer-modulus residues in26,496 cases, and verifies the three row identities, primitive/unit conditions, and18 fixed-carry persistence congruences.

### Preserved baseline and the missing-coefficient correction

The original reviewed three-row proof used x=1295+2520k and a larger failure constant

```text
C3=20I(6)+(1/2)log(6/5)+log(10/9)+log2
  =0.9754639925748057....
```

Its source and review remain frozen: [split_linear_density_transfer.md](split_linear_density_transfer.md) and [split_linear_independent_review.md](split_linear_independent_review.md). The optimized corollary verifies all hypotheses of that factorwise analytic argument and substitutes the better finite phase table.

One factor has a zero quadratic Taylor coefficient. Both versions explicitly omit the affected oscillating cut in the relevant low-prime band; the correct small-prime contribution is20I(6), not18I(6).

### Why the finite phase counts apply to primes

For a normalized factor Q(s)=As+b and a prime divisor p, write Q=pH. The prepared progression has120|A and gcd(A,b)=1, so H=b/p modulo120. The finite carry flag is therefore a function of the prime's class modulo a fixed modulus.

Prime counting in fixed arithmetic progressions transfers the exact residue census to parameter counts. In the intervening ranges, the other phases are jointly equidistributed by a Weyl estimate, uniformly for each prime. A union bound over the factors suffices; no independence between different factors is assumed.

## 2. A separate unconditional two-row family

Set

```text
x = 719 + 720k
n = ((x²−16)(x²−49))/720.
```

Both n and n−1 split into eight normalized linear factors altogether, with fixed coefficient18 in the second row. Begin with k=720^7 s and refine at finitely many primes.

The analogous failure constant is

```text
C4 = 16 I(8) + (1/8)log(8/7) + (1/4)log(7/6)
   + (3/8)log(9/8) + (1/2)log(16/15) + log(5/4)
   = 0.3682178646221845...
```

The exact bound C4<0.37 gives a substantial parameter margin. This produces at least c X^(1/4) successful endpoints up to X.

The same proof file contains the complete factor tables and band integrals for both families. The census program and independent audit use exact integer or rational arithmetic for every finite assertion:

- [split-linear-phase-census.ts](split-linear-phase-census.ts) and [its receipt](split-linear-phase-census.json).
- [split_linear_transfer_audit.ts](split_linear_transfer_audit.ts) and [its receipt](split_linear_transfer_audit.json).

The independent audit checks all five row-product identities,17 Taylor identities,27 fixed-carry persistence congruences,5,184 finite phase flags, and strict rational bounds on both constants. The large test moduli used to check the algebra are not asserted prime.

## 3. Complete conditional proof for every width

For each width w, the construction produces an integer polynomial n(t) and finitely many nonconstant irreducible integer polynomials Q_a(t), with positive leading coefficients and no fixed prime divisor of their product, such that

```text
all Q_a(t) prime, with t sufficiently large
    => W_w(n(t)) | B(n(t)).
```

Every construction hypothesis required for Schinzel H is proved in the note. Therefore H supplies infinitely many such t and implies the full Erdős 396 statement.

The main normalization uses a large basepoint u and denominator M=u^D+1. Each cyclotomic factor is divided by its value at that basepoint. A common sign of suitable nonzero remainders then forces a chosen whole-factor-power residue into the upper half of its modulus. When the normalized factor is prime, that residue is a Kummer carry.

The proof separately handles:

- All proper cyclotomic factors and the full-support factor, using both eventual remainder signs and a finite pigeonhole choice.
- Integer coefficients after the progression substitution.
- Irreducibility, using valuations at private primes in unramified cyclotomic fields.
- Admissibility of the whole tuple at every prime.
- Full multiplicities at the finitely many coefficient primes.
- Distinctness of large prime values, using coprimality and resultants.

The earlier need for a special seed with a nonzero quotient at minus one is removed. So is the extra coefficient-sieve assumption in that earlier route. The sole unproved existence input in this implication is Schinzel H itself.

Full proof: [normalized-prime-certificate.md](normalized-prime-certificate.md).

Independent construction review: [normalized-prime-certificate-review.md](normalized-prime-certificate-review.md).

The optional smoothness addendum makes every moving factor's degree arbitrarily small relative to the endpoint degree. Smoothness by itself is not asserted to pay every prime-power demand.

## 4. An unconditional quadratic and sparse-power transfer

For g tending to infinity through g=3 mod6, the reviewed proof gives

```text
limsup parameter failure of (t²−t+1) | B(t^g+1) = O(1/g),
limsup parameter failure of (t³+1)   | B(t^g+1) = O(1/g).
```

The implied constants are absolute, and g is fixed before the parameter tends to infinity.

The genuinely quadratic factor is handled in three different ranges. A negative exact remainder supplies carries at very large prime divisors. Above the parameter scale, switching to the complementary factor and opening an upper-bound sieve preserves a useful oscillating carry condition. In the narrow band around the parameter scale, the exact Type I theorem of Grimmelt–Merikoski gives an O(delta) incidence bound. Taking delta=2/g completes the estimate.

The proof uses Heath-Brown's derivative estimate with an exponent depending polynomially on the derivative order; this keeps the sieve loss smaller than the exponential suppression from many carry cuts. A qualitative equidistribution statement is not used as if it provided a quantitative shrinking-window estimate.

The factorization t³+1=(t+1)(t²−t+1) includes a shared prime3. Its combined demand is explicitly included. Large repeated prime divisors of the quadratic are removed by an elementary summable bound, without a squarefree-values conjecture.

Full proof: [quadratic_transfer.md](quadratic_transfer.md).

Independent review: [quadratic-transfer-audit.md](quadratic-transfer-audit.md).

Exact diagnostic and receipt: [quadratic_transfer_checks.ts](quadratic_transfer_checks.ts), [quadratic_transfer_checks.json](quadratic_transfer_checks.json).

This covers a real sparse substitution, X=t³. It does not cover arbitrary X=A t^Gamma or the high-degree factors in the all-width normalized construction.

## 5. Sharp linear-factor constants

For odd g, define

```text
Dg = 4[I(3g/2)−I(2g)]
Lg = 4I(3g/2)−2I(2g).
```

The selected large-prime failure event has exact parameter density Dg on every fixed progression. The upper failure bound for the complete linear-factor problem is Lg after finite-prime preparation; the new finite-prime lemma also gives Lg for the unrestricted family t^g+1.

Both constants satisfy

```text
Dg ~ Lg ~ (4 sqrt2 / g) 2^(-3g/2).
```

No existence theorem for the natural density of the entire failure set is claimed.

| g | Dg, approximate | Lg, approximate |
| ---: | ---: | ---: |
| 3 | .0491303235 | .0577098753 |
| 5 | .00468031775 | .00502448831 |
| 7 | .000466015147 | .000481884845 |
| 9 | .0000479244086 | .0000487107222 |
| 15 | .0000000597717 | .0000000598902 |

See [stratified_linear_factor_density.md](stratified_linear_factor_density.md); the earlier [linear_plus_weyl_density.md](linear_plus_weyl_density.md) supplies supporting detail. Numerical table values are approximations to proved expressions, not proofs of the limits.

## 6. What remains before the full problem is solved

There are now two concrete routes beyond the unconditional fixed widths:

1. Extend the carry estimates to all higher-degree factors in the all-width normalized construction. Its prime-value shortcut is complete, but replacing prime values by arbitrary composite values still requires a new argument.
2. Construct longer consecutive windows whose rows split into sufficiently controllable factors, and verify a total failure bound below one.

The split-fiber scout found no four-term arithmetic progression of fiber constants among centered cubic integer-root multisets through height4000, or nonsymmetric centered quartics through height300. Repeated roots were allowed. These are bounded negative searches, not nonexistence results.

A separate [prime-product variety reduction](prime_product_varieties_scout.md) builds all carry conditions into fixed open boxes for prime coordinates. Its required simultaneous prime-point theorem remains unproved; increasing the number of factors does not improve the low Jacobian ranks needed by the checked circle-method results.

The extended [composite-extension-frontier.md](composite-extension-frontier.md) records the exact dominant-prime-power phase extension, the limitation of balanced almost-primes, the hypotheses of averaged-H theorems, and the connection with multiway ideal Prouhet–Tarry–Escott root sets.

### A concrete longer-window algebraic target

The additional [five-row seed and bounded scout](cubic-partial-fiber-note.md) gives

\[
n(t)=900t^3+90t^2-28t+1
\]

with all five rows n,n-1,...,n-4 factored into nine linear factors and three irreducible quadratics. The exact [seed checker](cubic-width-five-seed-checks.ts) verifies all identities and primitive contents. No carry-density theorem for this five-row seed is claimed.

The [quadratic-fiber composition note](quadratic_fiber_composition_obstructions.md) identifies what a degree-amplifying construction must do. It proves an exact field criterion, a height obstruction for compositions from a fixed finite collection, and absolute degree bounds for affine Chebyshev and power families. It also gives a necessary genus-five curve for a quadratic precomposition of the seed. These statements do not exclude general families whose polynomials vary without those restrictions.

The more favorable three-fully-split-plus-one-quadratic cubic pattern was absent in the separate centered integer-root scout through height2000. This is a bounded negative result. Its exact algebraic reduction to a genus-two curve is recorded without a rational-point classification. The [targeted curve follow-up](symmetric-cubic-genus-two.md) identifies both rank-one elliptic quotients, proves a denominator restriction, and specifies the remaining certified rational-point calculation. The quotient identities and finite point counts are included in the exact replay.

Several tempting shortcuts have precise limitations:

- A fixed universal polynomial multiplier that would cancel the target product must already contain that entire product.
- Generic polynomial CRT perturbation with one prime cofactor per row fails a necessary degree inequality for width at least3.
- Complete factorizations into current additive polynomial prime-pattern forms collapse to one effective variable.
- A variable denominator cannot simply be ignored when the numerator factors are all larger primes.

See [polynomial-cancellation-barrier.md](polynomial-cancellation-barrier.md) and [coefficient_freedom_barriers.md](coefficient_freedom_barriers.md). These are limitations of specified methods, not a disproof of Erdős 396.

The [signed-taylor-branches.md](signed-taylor-branches.md) note gives an exact signed-digit rule and positive-density obstructions to some all-parameter constructions. Rational normalization denominators can change those phases; the successful fixed-width examples demonstrate why that distinction matters.

## 7. Formal verification and reproduction

Only these two exports are Lean checked in this package:

- Erdos396CenteredResidue.carry_iff_negative_centered.
- Erdos396CenteredResidue.centralBinom_valuation_eq_negative_centered_count.

Their source is [CenteredResidueCarry.lean](CenteredResidueCarry.lean). They were compiled with warnings as errors and audited to use only propext, Classical.choice and Quot.sound. They formalize local arithmetic, not the analytic distribution theorems or the full all-width implication.

The prepared checkout pins are:

```text
Lean              leanprover/lean4:v4.33.1
Formal Conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53
Mathlib           0df444a360eaa60ab8c11dca51a86af692955474
```

Reproduce the exact diagnostics and Lean checks, using an already prepared checkout and toolchain:

```bash
bun verify.ts /absolute/path/to/prepared/formal-conjectures
```

The runner compares eleven exact finite programs with their archived structured receipts and checks the source manifest. It installs nothing. Without the checkout argument it runs only the exact diagnostics and records that Lean was not replayed. Source hashes and verification receipts distinguish the written results, finite arithmetic, and formal exports.

Written audit records are [root-proof-review.md](root-proof-review.md) and [root-transfer-review.md](root-transfer-review.md), and [root-optimized-review.md](root-optimized-review.md), in addition to the independent reviews linked above.

The generated root proof skeleton was not used or submitted. This package does not modify the root theorem, add an axiom, or declare Erdős 396 solved.

## Sources and earlier work

[Sources and provenance](SOURCES.md) lists the primary analytic inputs and earlier research packages. This package supersedes the extra auxiliary assumptions in the earlier conditional route; it does not retract the earlier proved local lemmas or the finite counterexample to the separate overlap reduction.
