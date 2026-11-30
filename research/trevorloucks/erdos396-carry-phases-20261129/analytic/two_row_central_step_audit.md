# Audit of a central marked-cancellation step in the proposed two-row proof

Date: 2026-11-30. Reviewer: analytic subagent in Trevor Loucks's research phase.

## Verdict and limits

The highest-risk step checked here is the affine progression lemma's conversion of a large rational phase increment into a negligible exceptional prime-tuple set, followed by the shared-prime Cauchy–Schwarz use for an upper-row carry mark. Expanding the parameter choices and substituting into the cited higher derivative theorem gives the claimed uniform power saving. I found no gap in that selected argument.

I also traced the zero carry-Fourier mode to the exact pinned unmarked input. The OpenAI source explicitly states independence for arbitrary fixed functions of the two bin-count vectors, not merely for their largest prime factors. The bounded tag and smoothness weights used in the proposed proof fit that statement after the documented cutoff approximations.

This is a written mathematical audit of these particular steps. It does not independently verify the full OpenAI preprint, its imported Lean tree, the proposed fixed-residue amplifier modification, the Dickman numerical quadrature, or every part of the two-row paper. Thus it is not an independent certification of the claimed unconditional two-row theorem.

## 1. Pinned material

Proposed proof inspected:

https://github.com/parton69/open-math-agents/blob/c8ad9e702963d8f2e1638d80d877b46e54961d85/research/erdos396/curiosai/near-windows/complete-adjacent/verification/MixedMoments.md

Primary analytic estimate:

J. Arias de Reyna, *Explicit van der Corput's d-th derivative estimate*, arXiv:2407.02094v1, equation (2):
https://arxiv.org/html/2407.02094v1

Pinned unmarked profile source:

https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/distribution.tex

The inspected distribution.tex bytes have SHA-256

    8777dc111655d9c6842426388a61ca68b9ba196fa4b81a197bd6bc93f7c9db94.

The corresponding introduction.tex has SHA-256

    325f5d0b8e99aa3c3c513765e8934d5d18b9c1c40c016b23ef11047e04824408.

The temporary source copies are prefixed source- in this audit directory. They are evidence for this review, not proposed publication additions.

## 2. Exact match to the higher derivative theorem

Fix the positive exponent cutoff delta>0, the finitely many reciprocal bands, and a nonzero Fourier vector. The selected prime slots satisfy

    z_i>=delta,   S=sum_i z_i<=1.

All affine slopes and Fourier coefficients are fixed while X tends to infinity. On the CRT progression the phase increment is

    theta = P sum_{i,l} A_i u_(i,l) / p_i^l,
    P=product_i p_i.

For an active slot let r_i>=2 be its least active l. After trimming the hyperplanes listed in the manuscript, there are two cases.

### 2.1 Every term has negative exponent

If S-r_i z_i is negative with a fixed margin for every active slot, all terms tend to zero. Trimming equalities r_i z_i=r_h z_h makes the largest term unique by a power of X. Hence

    ||theta|| is comparable to P/p_i^r_i

for the dominant slot. The progression length is comparable to X/P, so its length times ||theta|| is comparable to X/p_i^r_i.

Because r_i<=floor(1/z_i) and reciprocal endpoints have been trimmed, r_i z_i<1 by a fixed margin. The last quantity grows by a fixed power of X, as required for geometric-sum cancellation.

### 2.2 At least one term has positive exponent

Fix such a slot i, fix all other primes, and let Y<y<=2Y be a dyadic interval meeting its allowed region. Put P'=P/p_i and

    f(y)=C y + P' sum_{l>=r_i} A_i u_(i,l) y^(1-l),
    V=P'Y^(1-r_i).

The linear coefficient C depends on the other primes but vanishes after taking at least two derivatives. The fixed nonzero coefficient at l=r_i dominates every higher inverse power and its derivatives uniformly on the dyadic interval. For every fixed derivative order k>=3, after possibly replacing f by -f,

    f^(k)(y) is positive and comparable to V/Y^k.

All comparison constants depend only on the frozen bands, frequencies, slopes and k. The trimmed large-term condition gives V>=c X^epsilon for some fixed epsilon>0. The product condition and the existence of an allowed point in the dyadic interval give V<=C X. Also Y>=c X^delta.

Apply equation (2) of Arias de Reyna to h f. With its notation, lambda and Lambda are both comparable to h V/Y^k. Its three normalized bounds are therefore

    O(Y^(-2/2^k)),
    O((h V/Y^k)^(1/(2^k-2))),
    O((h V)^(-2/2^k)).

These are exactly the three forms required in the proposed proof. In particular, choose k delta>3. Uniformly for 1<=h<=X^(1/4), the bounds save a fixed positive power because

    Y>=c X^delta,
    h V/Y^k <= C X^(5/4-k delta),
    h V >= c X^epsilon.

No monotonicity of f' and no estimate for exponential sums restricted to primes is needed. The derivative theorem requires only the one-signed comparable kth derivative, which is supplied above.

Choose a much smaller positive eta, and apply Erdős–Turán with h<=X^eta. The discrepancy is a negative power of X. Consequently, for any sufficiently small eta'>0, the number of integers y in the dyadic interval with

    ||f(y)||<=X^(-eta')

is O(Y X^(-kappa)) for some kappa>0, uniformly in the other primes. Select eta'<epsilon_0/2, where epsilon_0 is the retained margin 1-S, so that all nonexceptional tuples give geometric-sum cancellation on their length >=c X^epsilon_0 progression.

Exceptional prime values are a subset of those exceptional integers. Their harmonic mass is at most O(X^(-kappa)), since each p in (Y,2Y] has weight at most 1/Y. Summing the O(log X) dyadic intervals and the bounded product harmonic measures for the other prime slots still gives o(1).

This last domination is why a prime-variable higher derivative theorem is not required; applying a derivative estimate directly over the primes would have been unjustified, but the manuscript does not do that.

### 2.3 Zero mode and boundary restoration

On the retained simplex S<=1-epsilon_0, the CRT rounding error O(1) divided by X is at most X^(-epsilon_0)/P. Product harmonic prime measures have bounded mass at the fixed positive cutoff. Hence the summed rounding error is o(1).

Near the removed hyperplanes, the normalized count is bounded by O(1/P), since P<=X. Mertens convergence of the product harmonic measure makes sufficiently thin strips have arbitrarily small limiting contribution. Thus the use of exact equality S=1 as a boundary causes no additional uncontrolled rounding term.

All Fourier approximations are frozen before X tends to infinity. There is no assertion of cancellation uniform over Fourier vectors growing with X.

## 3. The shared-prime upper-row Cauchy–Schwarz step

In the upper-row marked term write n=q u. The smoothness indicator g_X(n)=1{P^+(n)<=X^(1/11)} is completely multiplicative. At a fixed positive exponent cutoff, sum_q 1/q is bounded, q<=X^(1/11), and the u-range X/q tends to infinity uniformly.

The divisor-count replacement in u has summed error O(X sqrt(H))+o_R(X), where H=sum_{r in R}1/r and R is a fixed finite set of dilation primes. To justify summing its errors, the variance estimate is applied at each length X/q; the ratio of its fixed-R endpoint error to that length tends to zero uniformly because X/q>=X^(10/11). The q-harmonic sum is bounded.

After Cauchy–Schwarz in (q,v), the diagonal costs O(XH), while an off-diagonal pair r!=s shares the same q. With t=qv, its forms are

    t,  rt-1,  st-1.

The four lower tags have exponents at most 1/12, and q has exponent at most 1/11. Their combined exponent budget is

    4/12+1/11 = 14/33 < 1.

Tags at distinct lower forms cannot coincide for large X: a shared prime would divide the fixed integer r-s. A tag cannot equal q, since rt-1=-1 mod q. Thus the affine lemma's distinct-prime hypothesis holds after finitely many irrelevant primes are excluded.

The surviving carry phase at q is

    (r-s) sum_l k_l t/q^l.

It is nonzero because r!=s and the original frequency vector is nonzero. The t-support is the intersection of two fixed rescaled dyads, hence has fixed positive length times X or is empty. These facts match the affine lemma exactly.

Taking X to infinity for fixed R, then letting H tend to infinity, proves cancellation for this nonzero mode. The bound |W|<=66 supplies uniform boundedness in the Katai argument. Constants may depend on the fixed exponent cutoff; that cutoff is only removed later using the separately proved first-moment tail.

## 4. The zero mode really is within the cited unmarked theorem

Section 11.1 of the pinned distribution.tex first establishes the mixed-character limit with two independently chosen phase vectors. It then uses finite Fourier inversion modulo J+1 on the vector of prime-bin counts. It explicitly concludes factorization for every pair of fixed functions of the two count vectors.

At a fixed lower cutoff d>0, all relevant observables here are such bounded functions after refining to a common rational grid:

- the lower-row two-tag weight W;
- the lower fourth-tag correction;
- the upper smoothness indicator S_11;
- the lower smoothness indicator S_3;
- the truncated unmarked candidate-prime sum weighted by the piecewise constant w(z).

The imported count uses prime multiplicity. Replacing it by distinct-prime counts costs o(1) at a fixed positive exponent cutoff because the expected number of p>X^d with p^2 dividing a row is O(sum p^(-2))=o(1). All observables are bounded while the cutoff is frozen.

The proposed passage from initial segments to dyads is also compatible with the theorem: subtract the counts at 2X and X, and change their finitely many power thresholds back to powers of X. Only prime endpoint strips are altered, with harmonic mass o(1). The possible top strip (X,2X] has the same negligible divisor-count bound.

After factorization, peeling the upper candidate q gives the one-row cofactor count with Dickman argument 11(1-log_X q). At fixed cutoff this argument stays in a compact subset of (1,infinity), and X/q>=X^(10/11). Uniformity follows from pointwise Dickman convergence, monotonicity in the smoothness exponent, and a finite grid; no unproved uniform estimate in a moving polynomial is used.

This validates the scope of the cited zero-mode input, conditional on the pinned two-profile theorem itself. It does not verify that imported theorem's long proof.

## 5. What this audit does not extend

The argument depends essentially on affine parameter forms and the single global product budget. It supplies neither root-location statistics for high-degree polynomial values nor any third-giant correlation outside that budget. The zero mode for three giants has no carry oscillation to cancel. The two-row marked step being sound does not resolve the three-row issue identified in three_row_moment_frontier.md.
