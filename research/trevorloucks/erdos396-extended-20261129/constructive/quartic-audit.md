# Analytic audit of relaxed quartic carry budgets

Status: written analysis and an explicit remaining estimate. No proof of four-row infinitude, no all-width proof, and no promotion of the heuristic budget to a density bound. This note audits the family's arithmetic independently of the search performed in `../analytic/`.

## The budget being tested

The family has

    n(z)=((z^2-A)^2-C0)/M,

on a fixed integral residue class z modulo M. Three rows split into pure factors z^2-D, some of which split further into two linear factors. The exceptional row has mixed factors z^2-Uz+B and z^2+Uz+B.

For a pure quadratic F=z^2-D=pq,

    M n=p^2 q^2+2(D-A)pq+(D-A)^2-C0.

Consequently n/p^2 has fractional residue q^2/M with an error of order z^2/p^2; its sign is the sign of D-A. This explains the fixed second-carry test once p is above z by a power. For a mixed factor the corresponding error has order z^3/p^2 and a sign fixed by the linear coefficient, so its second carry becomes fixed only above z^(3/2).

With z approximately T and p approximately T^alpha, the ideal pure failure mass from alpha>1 is

    (1/2)*log(4/3)+log(3/2)=(1/2)*log 3

per unit of bad prime-class weight. There is one additional moving third-level carry for 1<alpha<4/3 and none above 4/3. For the pair of mixed factors the analogous ideal moving-band mass is

    (1/2)*log(4/3)+log(9/8),

plus log(4/3) times the sum of their fixed bad-class proportions. These integrals are consistent with the exact polynomial degrees. They require joint distribution assumptions for the moving carries and a unit-constant prime count, however, and therefore remain a model rather than a proven upper bound.

The quadratic root count at a prime is 1+chi(p). On a fixed reduced class modulo M, its average is 1+chi(a) when the primitive character's conductor divides M; otherwise the character averages to zero after refining to the least common multiple of the conductors. This validates the finite class weighting in the search. It does not validate the distribution of the roots themselves inside the parameter interval.

## What the exact residue search establishes

The full-unit-class computations in `../analytic/candidate-audit.json` establish finite residue counts, while the analytic interpretation remains explicitly heuristic. In particular:

- A=5225, C0=10816, M=9085440, U=104, B=183, z=1591 has model cost 1.0331320853475305 after counting all 1,916,928 unit classes. The sampled value 1.02724 was optimistic and is superseded.
- A=-515, C0=-1087344, M=1088640, U=36, B=1163, z=2579 has cost 1.1477428740511177 after counting all 248,832 unit classes. All six remaining quadratic factors have negative discriminant. Its model cost would be 0.9905907091955242 if all four discarded digit-3 penalties E were restored.

Here E=0.03928804121389838. The second figure is a conditional budget calculation, not a density lower bound. The candidate also has pureBad=1/2 and mixedBad=1/6, so substantial large-prime terms remain. Restoring digit3 would not alone prove the required prime counts in those terms.

## The discarded pure-quadratic digit is a Hensel-lift problem

Let r be a root of r^2=D modulo p, 0<=r<p, and put q0=(r^2-D)/p. Write z=r+pt and then restrict t to a fixed residue modulo M. The Taylor expansion of n/p^3 is

    n(r)/p^3
      + [4r*q0/(M p)+4r(D-A)/(M p^2)] t
      + [6q0/M+(6D-2A)/(M p)] t^2
      + (4r/M)t^3+(p/M)t^4.

On a fixed residue class t modulo M, the terms with denominator only M are constant modulo one. For p=T^alpha with alpha>2/3, the remaining quadratic contribution is O(T^2/p^3)=o(1). The digit is therefore controlled by a linear frequency involving q0. It is not a fixed finite residue test.

Let R=r+pk be the Hensel lift satisfying R^2=D modulo p^2. Since

    q0+2rk=0 mod p,
    r*q0=-2D*k mod p,

the digit-3 frequency in the progression variable (t-t0)/M is

    -8D*R/p^2+O(1/p) mod 1.

The digit-2 frequency in that same variable is

    4(D-A)*r/p mod 1.

Thus joint equidistribution of digits 2 and 3 requires bounds for frequencies

    (A0+B0*p)*R/p^2,
    A0=-8*h3*D, B0=4*h2*(D-A),

with fixed Fourier integers h2,h3, h3 nonzero. A theorem about R/p^2 alone would not automatically supply this joint statement.

A near resonance of width delta approximately p/T yields an integer s with

    |s| << P^3/T,
    p^2 | s^2-D*(A0+B0*p)^2,   p approximately P.

For B0=0, the elementary Pell-equation count gives at best a bound of order P^4/T^2, up to logarithms or arbitrarily small powers. This is o(P) only below alpha=2/3, exactly where the existing argument did not need to discard the digit. A stronger large-square-divisor estimate could extend the useful band. For example, a suitable tail bound of size S^(7/12+epsilon) with S=P^3/T would reach alpha<7/9. Recovering that interval saves (1/16)*log(7/6), approximately 0.0096344175, per pure quadratic, before accounting for joint twists. That hypothetical gain is insufficient by itself for either exact candidate above.

The B0!=0 condition is a twisted norm equation, with a p-dependent shift. Treating it as a fixed quadratic-polynomial square-divisor problem would be an unjustified substitution.

## Why available root-distribution results do not yet close the gap

Hieu Ngo's theorem concerns the Weyl sum over all moduli n in a dyadic interval that are divisible by a level N. It gives a positive-discriminant estimate of the shape

    W_h(Y,N) << (Y^(12/13)*N^(-11/13)*|h|^(1/13)+|h|)*Y^epsilon.

It is useful with a sieve near the lower boundary of the large-prime band, as described in the team's existing note. It is not a theorem for roots restricted to prime-square moduli, nor for the joint p-dependent Hensel frequency above.

Grimmelt and Merikoski provide much stronger narrow-window Type I and Type II estimates for negative discriminants. Their paper explicitly restricts to this sign. The newly found negative-discriminant quartic family therefore removes that particular mismatch. Nevertheless, applying those estimates with the discontinuous carry conditions, prime weights, and the precise constants in the model requires a separate argument. Their fixed-interval prime-root equidistribution theorem does not itself state the needed shrinking prime-square-window result.

Heath-Brown's determinant-method paper proves improved bounds for large square divisors of n^2+1. Its argument begins with factorization in the Gaussian integers. A direct citation does not establish the corresponding fixed positive-discriminant bound or the twisted norm equation above; either generalization needs its own proof. No such generalization is claimed here.

There is a second, independent issue above p=T. A root r/p must lie in an interval of length approximately T/p. Equidistribution among prime residue classes does not count roots in those shrinking intervals. At the upper end p approximately T^2, switching to the cofactor q=F(z)/p leads to prime values of quadratic polynomials on short progressions. A generic upper sieve has a loss relative to the ideal unit constant. The 0.0094 conditional margin of the negative-discriminant candidate does not absorb an arbitrary such loss.

## Correlations and alternative shape checks

For a mixed pair, F_+(z)-F_-(z)=2Uz, equivalently F_+(z)=F_-(z+U). This prevents a common sufficiently large prime divisor of the pair. It does not exclude two distinct bad primes, one in each factor, or force a carry at either prime.

An overlap improvement must use a valid upper bound for a union. Subtracting the sum of pair intersections from the sum of single-event masses is generally a lower bound for the union, so it cannot establish positive surviving density. A spanning-tree (Hunter) correction is a valid upper bound, but would require lower bounds for the relevant pair intersections; those correlations have not been proved here.

Finally, a quartic with two completely split pure rows and two mixed rows would make all four row constant terms rational squares in arithmetic progression: the split rows have constant term (rs)^2 and the mixed rows have constant term B^2. The classical impossibility of four distinct rational squares in arithmetic progression rules out that shape. The surviving two-pure/two-mixed searches therefore require at least one unsplit pure factor.

## Primary sources inspected

- Hieu T. Ngo, On roots of quadratic congruences, Theorem 1.1: https://arxiv.org/abs/2107.13301
- Lasse Grimmelt and Jori Merikoski, On the greatest prime factor and uniform equidistribution of quadratic polynomials, Theorems 1.2, 1.4, 1.5 and the final paragraph of section 1.2: https://arxiv.org/abs/2505.00493v2
- D. R. Heath-Brown, Square-free values of n^2+1, sections 2-5: https://arxiv.org/abs/1010.6217v3
- J. B. Friedlander and H. Iwaniec, Square-free values of quadratic polynomials, sections 2-3: https://doi.org/10.1017/S0013091508000989

These sources are used for their stated theorem scopes. The exact Hensel-frequency reduction and the missing estimates above are derived in this note.
