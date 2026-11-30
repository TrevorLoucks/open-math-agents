# Root review of the November 29 normalized-family research phase

This is an independent written-proof review by the coordinating agent, not an external human review and not a Lean verification of the full theorems. It records exactly which versions were reviewed. No unconditional proof of Erdős 396 is asserted.

## Versions reviewed

| File | SHA256 |
| --- | --- |
| normalized-prime-certificate.md | 4e59d420f50180a2eb4f6b9254365cd8eae5a4039aee11fa1ffd3066cd43c72c |
| stratified_linear_factor_density.md | 6b3cf12bacb522cd970cdba806039a354868e2f47a425f6b2464d9350ddb397d |
| signed-taylor-branches.md | 9e8284ddc5b8f4bdc924c1ceb9b7a096ab80d014a384f8b12e8561e56a64da28 |
| polynomial-cancellation-barrier.md | c4e091888bac38f8cfb6d5c4974cb9316838eb6ed9a7d7bd3d3b4c27e0f1b9fc |
| CenteredResidueCarry.lean | ec1ecd4c549987dd046e10a10056e1095d06e1db9d50d4ee9deeadb098d569ad |

## 1. Normalized prime certificate

**Conclusion:** no substantive gap found in the written implication from Schinzel's Hypothesis H to Erdős 396, including the construction of the polynomial tuple required by H. The conditional theorem is stronger than an implication that additionally assumes a supply of special seeds.

The review checked the following points.

1. The eventual remainder argument uses both parities of the order parameter after grouping equal positive bases. The sum of all root weights is the nonzero Möbius value for the squarefree support, so at least one grouped weight survives. This supplies both eventual signs for proper radicals.
2. A full-support remainder modulo the square of the cyclotomic factor cannot be zero: the original power polynomial has simple roots in characteristic zero. Its degree is less than the exponent because the totient ratio is less than one half. Pigeonholing 2w−1 disjoint supports gives w with one common leading sign; saturation treats all remaining factors.
3. Choosing M=u^D+1 with u divisible by D and every prime at most w ensures gcd(M,D)=1 and every prime divisor of M is greater than w. The normalized factor values at u are positive divisors of M.
4. The parity adjustment of the Chinese-remainder exponents really gives a_i=1 modulo M for either common sign. The sum of the exponents is odd, and division of its even predecessor by an odd gamma_i preserves evenness. No further group-power intersection hypothesis is needed.
5. The private primes of the coefficients can be chosen and forced to valuation exactly one while avoiding the other coefficients. Their normalized valuations in the relevant cyclotomic fields are integral because these primes are unramified.
6. The irreducibility argument forces the full power of each prime dividing Gamma_i to divide the degree of any hypothetical factor. It does not merely force the radical. Taking the union of these divisibility conditions excludes every proper factor. The tower argument then proves the composed cyclotomic polynomial irreducible over Q.
7. The normalization produces integer polynomials after the affine substitution: the constant term is divisible by its normalizing factor and all nonconstant coefficients acquire the required factor from the progression modulus.
8. Every prime dividing a fixed coefficient has a fixed total window demand and is a unit on all moving normalized factors. The one-digit lifting polynomial is integral, has unit linear coefficient, and all higher coefficients divisible by p. This also covers p=2 by choosing the unit-neighborhood exponent larger than v_p(D). Arbitrarily many high digits can consequently be prescribed for these finitely many primes.
9. At a denominator prime the derivative of the numerator is a unit. Prescribing n=-1 modulo p is compatible with the original progression after lifting by one more p-adic digit; every row is then a unit because p>w.
10. For every other prime, choosing the original parameter x=0 modulo p makes all cyclotomic factors equal to 1 modulo p. This proves admissibility of the entire tuple, rather than just individual primitivity.
11. The coefficient of the chosen factor power modulo M lies strictly between one half and one. The remainder is smaller in degree than that factor power, so the corresponding canonical residue forces a Kummer carry at every sufficiently large prime value.
12. Distinct factors are coprime over Q, including factors from different rows since the row polynomials differ by a nonzero constant. Resultants therefore exclude repeated large prime values. The final product argument accounts for both fixed coefficient primes and the pairwise distinct moving primes.
13. The smoothness addendum is a degree comparison for all sufficiently large positive parameters. It does not assume primality and does not itself pay all prime-power demands.

The remaining non-elementary existence assumption is H: infinitely many simultaneous prime values of an admissible irreducible tuple. The proof does not establish this assumption for its tuple. The whole implication has not been formalized in Lean.

## 2. Stratified linear-factor density

**Conclusion:** no substantive gap found in the stated dense-parameter theorem, its special-case lower event, or the asymptotic comparison. The scope restriction is essential.

The review checked the finite-band Weyl argument separately for cuts at or below the polynomial degree and cuts above it. In each case the reduced leading denominator tends to infinity while the interval length raised to the polynomial degree dominates that denominator, away from the finitely many exponent boundaries. The fixed-dimensional inverse Weyl statement applies; no dimension is allowed to grow with the large parameter.

The remaining checks were:

- The negative quadratic term forces the high-prime carry with a strict residue margin.
- Zero Taylor coefficients reduce the number of independent selected phases by at most the stated count b.
- The small-prime map has a unit derivative and is bijective modulo every required prime power. Its counting remainder is summable because the cutoff exponent is below one half.
- Large square divisors may be discarded using the density of multiples of p squared in the *linear* parameter. This is not asserted for an arbitrary high-degree polynomial value.
- Parameters are selected in the order: exponent cutoff, fixed finite-prime modulus, then the parameter tending to infinity. The modulus never grows with the parameter.
- The lower event uses primes exceeding the square root, so the events are disjoint. Its exact natural density is asserted for the selected event; existence of the natural density of the complete failure set is not claimed.
- The lower and upper constants agree asymptotically, with the half-integer starting point for odd exponents supplying the coefficient 4 sqrt(2)/g.

This theorem applies to a linear factor sampled densely along a fixed progression. It cannot be restricted without a new argument to X=A t^Gamma. On that sparse power sequence the cofactor is no longer a freely sampled interval variable. This is a genuine missing transfer estimate, not a consequence of Weyl equidistribution already used in the note.

The numerical table uses floating-point integration of exact series and is descriptive; the inequalities are established by the written argument, not by the table or finite diagnostics.

## 3. Signed Taylor rule and density obstruction

**Conclusion:** the elementary digit calculation and the fixed-progression lower-density argument check out.

A negative raw coefficient starts a borrow; a zero propagates it; a positive coefficient clears it. Under the explicit half-base bounds, an upper digit carries regardless of the incoming carry and a lower digit does not carry even with one. The resulting count is exactly the number of negative-sign states before the leading coefficient. The first nonzero Taylor coefficient gives the exact row valuation.

For the density calculation, writing t=a+Hp and taking H at most a fixed constant times T^(1/(D+1)) enforces all coefficient bounds. The prime exceeds the square root of |t−a|, making the parameter count injective. If d=gcd(R−a,L), then H=dK with gcd(K,L/d)=1 is exactly the condition for an invertible prime residue class. The fixed-modulus prime number theorem is uniform over the intervals here because their endpoints are bounded below by a fixed power of T. The harmonic sum yields log(1+1/D), and summing finitely many dyadic intervals before taking the final limit gives the stated relative lower density.

The Chebyshev and positive-induction examples are obstructions to an all-parameter construction, not proofs that their successful subsets are empty. The size obstruction for a squared quadratic prime-power component is distinct from the Taylor-sign obstruction.

The two Lean exports prove the centered-residue carry equivalence and its finite Kummer count. They do not formalize the full Taylor or analytic density theorem.

## 4. Polynomial multiplier barrier

**Conclusion:** the elementary theorem and its growing auxiliary-range corollary are valid.

For each offset i and each sufficiently large prime outside the progression modulus, the bounded representative h makes n=hp+i lie in the progression with two small base-p digits. The binomial valuation is zero. Universal divisibility therefore forces p to divide the fixed integer P(i) for arbitrarily large primes, hence P(i)=0. Dividing by the distinct monic linear factors proves the polynomial assertion over Z. The auxiliary-parameter corollary follows by first fixing that parameter and then using infinitely many values of it.

The theorem only rules out the specified universal polynomial-multiplier method. It does not rule out nonlinear subfamilies or genuinely conditional cancellation identities.

## External inputs checked

- Kummer's carry description, as used in Pomerance's author manuscript: https://math.dartmouth.edu/~carlp/catalan5.pdf .
- Fixed-modulus prime number theorem: Kedlaya, *Analytic Number Theory*, Theorem 4.12, https://kskedlaya.org/ant/chap-primes-in-ap.html .
- Inverse Weyl approximation: Tao, *Equidistribution for multidimensional polynomial phases*, Corollary 5, https://terrytao.wordpress.com/2015/08/06/equidistribution-for-multidimensional-polynomial-phases/ .
- Cyclotomic irreducibility and ramification: Sharifi, *Algebraic Number Theory*, Proposition 3.1.14, https://www.math.ucla.edu/~sharifi/notes/algnum-ch03.html .
- Statement of Schinzel's Hypothesis H: Brüdern and Soundararajan, *Common divisors of totients of polynomial sequences*, https://d-nb.info/1230376356/34 .

This review makes no literature-priority claim. All five hash-bound files are research outputs or local proof checks; their combination is not an unconditional solution of the root problem.
