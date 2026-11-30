# A globally optimal finite-phase basepoint for the fixed split cubic

Status: independently agent-reviewed exact algebra and finite residue theorem, 2026-11-30; not formalized in Lean. This note is separate from the frozen three-row proof. It does not assert a new analytic density theorem or solve Erdős 396.

## 1. Result and exact scope

Keep the fixed endpoint

\[
n=1+\frac{X^3-49X}{120}
\]

and the three root sets

\[
\{-8,3,5\},\qquad\{-7,0,7\},\qquad\{-5,-3,8\}.
\]

For an integer basepoint \(X_0>8\) with \(120\mid X_0^3-49X_0\), let \(f_r\) be the full \(\{2,3,5,7\}\)-part of \(X_0-r\). Normalize the corresponding linear factor as \(Q_r=(X-r)/f_r\). Choose a positive step divisible by every \(840f_r\), so all \(Q_r\) are constant units modulo 120 and at the prime 7.

For each factor, count the unit cofactor classes \(H\pmod {120}\) having no carry in the finite dominant-prime phase tests at cut 2, and at cuts 2 and 3 together. Sum these proportions across the nine factors, calling the sums \(B_2\) and \(B_{23}\).

**Finite-phase theorem.** Within precisely this normalization class,

\[
B_2\ge1,\qquad B_{23}\ge\frac12.
\]

Both lower bounds are attained when \(X_0\equiv83\pmod {120}\). This is the unique admissible basepoint residue which is undominated in both quantities. The former basepoint progression had \((B_2,B_{23})=(4,2)\).

The statement concerns the fixed cubic, these full smooth parts, unit cofactor classes modulo 120, and the selected two finite cuts. It is not an optimality claim over other rational normalizations, other polynomials, restricted cofactor subgroups, or additional carry cuts.

## 2. Phase formula and boundary conventions

At a root \(r\) belonging to row \(i\), write \(X=r+fQ\). Exact expansion gives

\[
n=i+\frac{A_1Q+A_2Q^2+A_3Q^3}{120},
\]

where

\[
A_1=f(3r^2-49),\qquad A_2=3rf^2,\qquad A_3=f^3.
\]

For \(Q=Hp\), with \(p\) prime outside the denominator and \(H\) a unit modulo 120, the quotient phases at cuts \(p^2\) and \(p^3\) are

\[
r_2(H)=[(X_0+2r)(fH)^2]_{120},
\qquad r_3(H)=[(fH)^3]_{120}.                       \tag{2.1}
\]

Indeed, if \(Q\equiv q_0\pmod {120}\), the standard compensating phase is

\[
\left[-H^jq_0^{-j}\sum_{\ell<j}A_\ell q_0^\ell\right]_{120}.
\]

The endpoint is integral at the basepoint, so the complementary high coefficients give the same residue. For cut 2 this is \(A_2+A_3q_0=f^2(X_0+2r)\); for cut 3 it is \(A_3\).

When the lower remainder is \(o(p^j)\), an interior phase carries exactly when it is greater than 60. At phase zero a negative highest nonzero lower coefficient gives a carry; at phase 60 a positive one gives a carry. Thus cut 2 uses the sign of \(3r^2-49\). Cut 3 uses the sign of \(r\), except at \(r=0\), where its quadratic coefficient vanishes and the negative linear coefficient is used.

For example, \(H=o(p)\) suffices for cut 2, and \(H^2=o(p)\) suffices for cut 3. The finite table alone does not assert how often these conditions hold for actual polynomial prime factors, and it does not by itself pay a higher prime-power valuation.

## 3. Reduction from every basepoint to 45 residue classes

Let \(g=\gcd(f,120)\). The map

\[
H\longmapsto fH\pmod {120},\qquad H\in(\mathbb Z/120\mathbb Z)^\times,
\]

is uniform onto

\[
g\, (\mathbb Z/(120/g)\mathbb Z)^\times.
\]

To see this, reduction of units modulo 120 onto units modulo \(120/g\) is surjective; all fibers of that group homomorphism have the same size. Multiplication by \(f/g\), a unit modulo \(120/g\), permutes the image.

All primes dividing 120 belong to the smooth-part set. Consequently

\[
\gcd(f_r,120)=\gcd(X_0-r,120).
\]

Formula (2.1), together with the root-dependent boundary signs, therefore shows that each bad proportion depends only on \(X_0\pmod {120}\). Higher valuations and the extracted power of 7 cannot change that proportion. There are exactly 45 residues satisfying \(X_0^3-49X_0\equiv0\pmod {120}\).

The following table is their complete census. Its two count columns are sums over all nine factors; each individual factor has 32 unit classes. Dividing by 32 gives \(B_2,B_{23}\).

| Basepoint residues modulo 120 | Sum of bad cut-2 counts | Sum of bad cut-2,3 counts |
|---|---:|---:|
| 83 | 32 | 16 |
| 72 | 64 | 32 |
| 67 | 64 | 48 |
| 57, 77, 80, 88 | 80 | 40 |
| 23, 73, 85 | 96 | 48 |
| 93 | 96 | 64 |
| 15, 75, 117 | 112 | 56 |
| 0, 13, 25, 95 | 128 | 64 |
| 7 | 128 | 80 |
| 3, 17, 103 | 144 | 72 |
| 5, 8, 65 | 144 | 88 |
| 87 | 160 | 64 |
| 35, 97, 107 | 160 | 80 |
| 33 | 160 | 96 |
| 55, 112, 115 | 176 | 72 |
| 45, 63, 105 | 176 | 88 |
| 113 | 192 | 80 |
| 47 | 192 | 96 |
| 32, 40, 43 | 208 | 104 |
| 27 | 224 | 96 |
| 37, 48 | 224 | 112 |
| 53 | 256 | 112 |

This proves the stated finite-phase bounds and uniqueness claim. The table is produced by direct integer arithmetic on only 45 by 9 by 32 cases, with an independent comparison against actual positive basepoints and their full smooth parts.

## 4. A small explicit progression attaining the optimum

Take

\[
X=83+105840000t.
\]

The smooth parts, in the displayed root order, are

\[
(7,80,6,90,1,4,8,2,75).
\]

Define the nine primitive linear forms

\[
\begin{aligned}
Q_1&=15120000t+13,&Q_2&=1323000t+1,&Q_3&=17640000t+13,\\
Q_4&=1176000t+1,&Q_5&=105840000t+83,&Q_6&=26460000t+19,\\
Q_7&=13230000t+11,&Q_8&=52920000t+43,&Q_9&=1411200t+1.
\end{aligned}
\]

Then the exact row identities are

\[
n=28Q_1Q_2Q_3,\qquad n-1=3Q_4Q_5Q_6,\qquad n-2=10Q_7Q_8Q_9.
\]

The endpoint polynomial is

\[
n(t)=4732+18185076000t+23244369120000000t^2
      +9880257139200000000000t^3.
\]

Every slope is divisible by 840 and every intercept is coprime to 210. Thus the forms are units at 2,3,5,7 throughout this progression. Their primitivity is checked exactly. Every prime greater than nine has at most nine forbidden residue classes, so the product is locally admissible.

The fixed row coefficients multiply to \(840=2^3\cdot3\cdot5\cdot7\). They are paid for every nonnegative parameter by the following preserved residues:

| Prime | Demand | Carry cuts | Residues of \(n\) at those cuts |
|---|---:|---|---|
| 2 | 3 | 8, 16, 32 | 4, 12, 28 |
| 3 | 1 | 9 | 7 |
| 5 | 1 | 125 | 107 |
| 7 | 1 | 49 | 28 |

Every listed residue is at least half its modulus. Every positive-degree coefficient of \(n(t)\) is divisible by each relevant modulus, so these carry cuts persist exactly. No asymptotic lifting assertion is needed for this explicit progression.

## 5. The nine finite phase profiles

Write \(r_j(H)=[c_jH^j]_{120}\). The optimum has these coefficients and counts:

| Root | Content \(f\) | \((c_2,c_3)\) | Bad cut-2 classes | Bad cut-2,3 classes |
|---:|---:|---|---:|---:|
| -8 | 7 | (43, 103) | 16 | 8 |
| 3 | 80 | (80, 80) | 0 | 0 |
| 5 | 6 | (108, 96) | 16 | 8 |
| -7 | 90 | (60, 0) | 0 | 0 |
| 0 | 1 | (83, 1) | 0 | 0 |
| 7 | 4 | (112, 64) | 0 | 0 |
| -5 | 8 | (112, 32) | 0 | 0 |
| -3 | 2 | (68, 8) | 0 | 0 |
| 8 | 75 | (75, 75) | 0 | 0 |

At root -7, cut 2 has phase exactly one half, with positive lower coefficient, so it is good. At root 0, the quadratic coefficient remains zero. The finite calculation handles this correctly, but the separate analytic argument must retain its correction for a missing oscillating cut in the low-prime band.

## 6. Reproduction and proof limits

The bounded exploratory search tested 37,496 admissible basepoints through 100000 and deduplicated 17,348 coefficient/phase states. It found 833 optimal basepoints. The global conclusion comes from Section 3 and the complete 45-residue table, not from extrapolating that bounded search.

Files:

* `cubic-basepoint-optimize.ts` and `cubic-basepoint-optimize-100000.json`: bounded scout, including a general exact fixed-prime lifting construction.
* `cubic-residue-optimum.ts` and `cubic-residue-optimum.json`: complete residue proof and the smaller explicit progression in Section 4.

Run the latter with `bun cubic-residue-optimum.ts`. Its source SHA256 is

    869e1a72a35f6344c0bd8de72d138c4f8a0ff55ff0017008489cacea9fa095cf

and its successful receipt SHA256 is

    1175792ebb7806d8e31bd6534fa1f21a80f562be2ce6035cfbbc2d1f6aab2bbb

The improvement is in exact finite phase proportions. Converting them to actual failure densities for prime divisors requires the separate split-linear analytic theorem, including its cofactor-size bands, small-prime treatment, and repeated-prime control. No new claim about that transfer is made in this note. The frozen baseline source and proof remain unchanged.
