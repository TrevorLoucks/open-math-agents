# Root audit of the two new analytic transfers

This review records an independent written-proof check by the coordinating agent. It is not an external human review and not a Lean formalization.

## Frozen inputs

| File | SHA256 |
| --- | --- |
| split_linear_density_transfer.md | 2cb64eb46cbd6e6e87f6df5e1299690980da9c1fc2d41f592876a2b8b0519114 |
| split-linear-phase-census.ts | 4e30580510dc459f40dfb6a71d2a66861f0baa4353df12ad7feeeed3ec2d5257 |
| split_linear_transfer_audit.ts | ce1d3905a0b78263fc32e1274b68032018222707b721f082183b4871af2c63ce |
| quadratic_transfer.md | efaaf2926bbd3b82f85102f672120816885bcbf3da05df16cb66de483a9e05de |
| quadratic_transfer_checks.ts | 3941a86602f28b698c012cfd14e5e58cfceca44cf0eb04600d8d05294a29b345 |
| coefficient_freedom_barriers.md | acafecf98f3396431afd6de7e0c90c832c2d9c0481bd0f2ffe776cad776a4146 |

## 1. Complete split-linear windows

**Conclusion: no substantive gap found.** The argument proves the stated unconditional infinite families of widths two and three, including full prime-power multiplicities. It does not prove arbitrary width or positive density among all integer endpoints.

The main point requiring review is the transfer from finite residue classes to prime events. If Q(s)=As+b, m divides A, and gcd(A,b)=1, then Q(s)=pH forces H=b/p modulo m. Thus a finite-phase flag is a fixed function of the reduced prime class modulo m. The count of parameters with p dividing Q is T/p+O(1); even the sum of its errors over p up to a fixed multiple of T is o(T). The ordinary fixed-modulus reciprocal-prime theorem therefore gives the exact finite class average. No equidistribution of unrelated cofactors and no growing-modulus theorem is being assumed.

For mixed bands, the finite flag is constant for each fixed prime. The other selected cuts are jointly equidistributed uniformly over that prime and its cofactor interval. Their leading denominators are exact powers of p, and the relevant interval power dominates the denominator on every closed band. The inverse Weyl theorem applies with fixed dimension. This justifies multiplying the finite bad fraction by the no-carry volume of the remaining phases.

The cubic factor corresponding to root zero has a vanishing quadratic Taylor coefficient. The root audit identified that the naive 18I(6) contribution was unjustified. The final proof discards cut 3 for this factor throughout u<1/2, replacing that term by 20I(6). Above u=1/2 the factor has an always-good finite cut 2. The corrected bound remains below one:
C3=0.9754639925748057..., with the independent rational bound C3<0.9775.
The quartic bound is C4=0.3682178646221845..., with C4<0.37.

Other checks:

- The fixed normalizations produce the exact displayed row products, with coefficient demands 18 for the quartic and 686,3 for the cubic.
- The stated initial parameter steps preserve all required fixed carry residues.
- Further finite-prime refinements preserve the finite phases. The exceptional quartic prime 7 has explicitly available unit classes; the cubic family has enough classes for every new prime at least 11.
- Resultant primes and primes dividing slopes or first derivatives are put in the fixed set before using any uniform estimate.
- Large square divisors of the linear factors have a summable density tail, with only o(T) accumulated rounding error.
- The small-prime digit-bijection count includes its interval error O(p^K). The chosen K makes the sum of these errors o(T), and its main tail tends to zero as the exponent cutoff tends to zero.
- The band integrals, including the two different cubic corrections and all logarithmic endpoints, match the constants in the theorem.
- The choices of fixed prime cutoff, refinement, small exponent cutoff and finitely many closed bands precede the large-parameter limit.
- A union bound is sufficient. There is no independence assumption between distinct factors.
- Eventual monotonicity and degree of the endpoint polynomial convert positive relative parameter density to at least c X^(1/4) and c' X^(1/3) distinct endpoints below X.

The two independent exact arithmetic programs check the finite inputs by different calculations. Neither program is being used as a proof of the analytic limit.

## 2. Quadratic and cubic-power transfer

**Conclusion: no substantive gap found.** The proof establishes the stated O(1/g) upper failure bound for F(t)=t²−t+1 dividing B(t^g+1), for g tending to infinity through odd multiples of 3, and hence for t³+1 after the linear factor and their shared prime 3 are included.

The review checked the following delicate points.

1. The exact remainder modulo F³ is
   mF(t)(t+1)−3 binom(m,2) F(t)²t, with g=3m. Its degree-five leading coefficient is negative. A sufficiently large fixed multiple of T^(5/3) therefore gives the required centered negative residue at p³.
2. The fixed-prime argument uses the uniformly bounded fibers of the unit-group power map. Bounded numbers of digit carries occupy Haar measure zero. The denominator valuation tails are also negligible, including the combined demand at 3.
3. A large repeated prime divisor of the quadratic must be at most a fixed multiple of T. Summing the elementary counts modulo p² gives O(T/P0)+o(T); no squarefree-value hypothesis is needed.
4. The central-band application matches Grimmelt–Merikoski's Theorem 1.4 with a=1, h=3, X=8T, 1<=D<=K<=X², and D<=X^(1/2). Inclusion-exclusion for primes 2 and 3 only changes the level by a factor of six.
5. The central sieve's correct local density is 2/(q+1). The displayed Dirichlet series and mean-value argument give this factor. The coefficient multiplying each Type I remainder is at most D^(1+o(1)); with D=T^.02 the spectral error is comfortably smaller than T^.8.
6. This central bound is O(delta T) with a constant independent of fixed delta in (0,.1]. It can bound the whole prime incidence count, so no carry mark is required in that band.
7. After switching to H=F(t)/p above the parameter scale, the sieve local density is instead 2/q for split primes not dividing H. These two local densities are not interchanged.
8. The uniform lower bound for the Selberg normalizer uses a finite Euler product and Markov's inequality. The loss from omitting primes of H is precisely controlled by U(H).
9. The nonnegative convolution majorant gives sum_{H<=Z} rho(H)U(H)=O(Z), and hence the harmonic cofactor sum O(log Z), with absolute constants.
10. For a nonzero Fourier frequency, the smallest selected inverse-power index dominates it and all its fixed-order derivatives. The leading exponent is a negative integer, so differentiation cannot annihilate that term.
11. The amplitude is at least T and at most T^(g+1), while every opened sieve progression has length at least T^(delta/2). Heath-Brown's Theorem 1 gives a saving at least T^(-1/(100k³)) with the specified derivative order. Constants depending on g only multiply errors taken after g is fixed.
12. Opening the Selberg square before applying the phase estimate preserves the mean c0^r. The errors remain summable after all sieve residue classes and cofactors are counted.
13. Setting delta=2/g gives k=O(g²), so the polynomial sieve loss is dominated by the exponential factor (3/4)^r. The central O(1/g) term controls the final bound.
14. The theorem is for the original parameter t. Its use of a fixed quadratic cannot silently be reused after another sparse power substitution.

The exact hypotheses of both primary analytic inputs were read directly. This review and the independent rough-seed review are separate from the finite diagnostic counts.

## 3. Coefficient-freedom barriers

The generic-CRT degree obstruction, graph-factor collapse, and denominator lemma have elementary valid proofs in the stated scope. The CRT statement now correctly assumes infinitely many successful prime-value parameters, avoiding a vacuous implication.

The negative-tail construction N_J(t)=L(t)^J−t pays exactly the total prime-power demand supported on L(t). Its lower-sieve corollary is compatible with choosing the sieve exponent before J: after removing the fixed parts at primes at most w, the linear forms have zero forbidden residues at those primes and exactly w at every larger prime. This still leaves the explicitly displayed new cofactors unpaid. It is not a proof of the full window.

## Overall status

This phase contains a complete written conditional proof for all widths under Schinzel H, complete written unconditional proofs for the specified fixed widths, and the quadratic transfer. The root conjecture remains unproved. Only the two explicitly named local arithmetic lemmas in CenteredResidueCarry.lean are Lean checked in this package.
