# Independent review of the split-linear width-two and width-three theorem

Reviewer: phase_geometry. Date: 2026-11-30.

Outcome: no substantive gap found in the final written proof. This review concerns the displayed fixed widths, not arbitrary-width Erdős 396 and not a Lean formalization.

## Revision reviewed

- `split_linear_density_transfer.md`: SHA-256 `2cb64eb46cbd6e6e87f6df5e1299690980da9c1fc2d41f592876a2b8b0519114`.
- Independent exact audit source `split_linear_transfer_audit.ts`: SHA-256 `ce1d3905a0b78263fc32e1274b68032018222707b721f082183b4871af2c63ce`.
- Its receipt `split_linear_transfer_audit.json`: SHA-256 `1d5484473892b01f82b4df71fd70327e4ed3c83012f5b5ff5a881b05c88de2aa`.
- Original finite census source `split-linear-phase-census.ts`: SHA-256 `4e30580510dc459f40dfb6a71d2a66861f0baa4353df12ad7feeeed3ec2d5257`.
- Original census receipt `split-linear-phase-census.json`: SHA-256 `93be7eda2db17a70056d3979cfeddfd8c56ebc81b2bc25bf428390dce506b310`.

The argument was first read at proof hash `d95cb3d0683d38f3431c4e125f665fd3fd79cc440d89daeafd4cd063d9eabd89`. The final status, flat source references, exact-audit description, and provenance text were then inspected. These edits do not change the mathematical argument.

## Analytic checks

1. **The prepared intercept is essential and is used correctly.** In the cubic census the residue b modulo 120 is evaluated after k=126, rather than using the unprepared k=0 intercept. Each prepared b is a unit modulo m, and each final slope A is divisible by m. Further CRT refinements preserve this residue and the fixed carry digits. At each added prime a residue avoiding all linear factors exists; the quartic prime 7 is checked separately.

2. **The finite phase rule is exact.** On Q=pH, the upper Taylor sum modulo one is H^j times the coefficient sum over ell>=j, with pH replaced by b modulo m. The lower remainder is a polynomial in Q divided by m p^j. Its highest nonzero coefficient controls its sign, uniformly because Q is comparable to T. On u>(j-1)/j its magnitude tends to zero. At phase 0 a negative tail carries; at phase 1/2 a positive tail carries. The listed convention handles both boundaries correctly.

3. **Finite classes are transferred through the prime, not assumed for the cofactor.** For fixed p, H mod m equals b p^{-1}. This permutes the reduced classes as p varies. The count of parameter values for a fixed p is T/p+O(1), uniformly in its fixed arithmetic class. The prime number theorem in the fixed modulus m therefore gives the stated bad-class fraction. Summed rounding is O(pi(C T))=o(T), including primes comparable to or slightly above T. No moving-modulus theorem is used.

4. **The Weyl argument is uniform on each closed band.** For a highest selected low cut j, the degree is j-1 and the leading coefficient has exact reduced denominator p, because m divides A and all fixed coefficient primes have been excluded. For a highest high cut j>d, the numerator is a fixed nonzero frequency plus a multiple of p, so the reduced denominator is exactly p^{j-d}. The divergences V^{j-1}/p and V^d/p^{j-d} contradict the bounded-denominator conclusion of the quantitative inverse Weyl theorem. Translating the summation interval does not alter these leading coefficients. A finite-phase flag is constant for a fixed prime, so the mixed count is conditional and does not invoke independence.

5. **The exceptional cubic cut is removed.** At Q5, A2=0. Omitting cut 3 throughout u<1/2 changes the total weight from the invalid 18*2^{-floor(3/u)} to 20*2^{-floor(3/u)}. For u>1/2, that factor has an always-good finite cut 2, so it does not contribute there.

6. **The reductions pay full multiplicity.** Resultants exclude a moving prime shared by two factors. Prime squares in a linear factor have summable density outside a finite set, with only O(sqrt(T)/log T) endpoint errors. The fixed coefficient primes are paid by explicit persistent digits. Thus a remaining moving prime has demand exactly one. There is no inference from separate payments when an unprepared common prime remains.

7. **The small-prime argument counts finite intervals.** The local polynomial is a p-adic permutation because its linear coefficient is a unit. The initial digit is i<p/2. The exact no-carry residue count and the included O(p^K) rounding give a summable error with the stated K. Its reciprocal-prime tail tends to zero as alpha tends to zero. The choices B, alpha, finite bands, and then T occur in a valid order with all moduli fixed.

## Constants and finite evidence

I independently checked every band and its number of random cuts. Integration gives exactly

- C4=16 I(8)+(1/8)log(8/7)+(1/4)log(7/6)+(3/8)log(9/8)+(1/2)log(16/15)+log(5/4).
- C3=20 I(6)+(1/2)log(6/5)+log(10/9)+log 2.

The cubic top two integrals combine because log(9/8)+2 log(4/3)=log 2. The strict rational bounds C4<0.37 and C3<0.9775 are sufficient and do not depend on rounded decimal evaluations.

I read both exact-arithmetic implementations. The second reconstructs the polynomial families directly and tests the finite flags against actual integer-modulus residues at compatible lifts. Its moduli are correctly not claimed prime. The 5 row identities, 17 Taylor identities, 27 carry-persistence coefficient congruences, and 5,184 flag comparisons reported in its receipt match its assertions. The analytic density theorem is supplied by the written proof, not by those finite tests.

Finally, the endpoint polynomials are eventually strictly increasing with positive leading coefficient. A positive relative parameter density on a fixed progression consequently supplies the claimed lower counts of order X^{1/4} and X^{1/3}, respectively, for all sufficiently large X.

## External analytic input

The inverse-Weyl statement is Terence Tao, *Equidistribution for multidimensional polynomial phases*, Corollary 5 (2015): https://terrytao.wordpress.com/2015/08/06/equidistribution-for-multidimensional-polynomial-phases/ . Its exact leading-coefficient use was also reviewed in the earlier frozen linear-factor theorem. Ordinary fixed-modulus prime counting and Kummer's carry formula are the remaining standard inputs.
