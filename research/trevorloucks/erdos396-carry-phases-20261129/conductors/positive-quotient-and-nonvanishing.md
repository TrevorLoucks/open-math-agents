# Positive quotient phases and the remaining nonvanishing question

Date: 2026-11-30. A targeted follow-up to `negative-quotient-saturation.md`. No arbitrary-rough-support theorem or complete common-C construction is claimed.

## 1. The positive counterpart

Keep the notation of the negative-quotient theorem: e>1 odd, d=phi(e), F=Phi_(2e), and

    X^(es)+1=A_(e,j,s)(X)F(X)^j+R_(e,j,s)(X)

for positive odd s. Hermite interpolation gives

    [s^(j-1)] A_(e,j,s)(-1)
      = -e^(j-1)/(j-1)! * sum_zeta zeta^(1-j)/[F'(zeta)^j(1+zeta)].

Write F'(zeta)=i r_zeta zeta^(d/2-1), with real nonzero r_zeta. At j=2e, one has i^(-j)=-1 and zeta^(-jd/2)=1. The conjugate-pair identity from the preceding note therefore gives

    [s^(j-1)] A_(e,j,s)(-1)
      = +e^(j-1)/(j-1)! * sum_(conjugate pairs) |r_zeta|^(-j) > 0.

Thus A_(e,2e,s)(-1)>0 for all sufficiently large odd s, again without a squarefree hypothesis. The smaller j=2e/gcd(e,d) also works: e/gcd(e,d) is odd, j is 2 modulo 4, and jd/2 is divisible by 2e.

Accordingly a squarefree odd support h with top A_h(-1)>0 can be saturated by G=h^K exactly as in the negative theorem, with all proper radical factors using these positive eventual quotients. Full-radical factors use A_(h,2,s)(-1)=sA_h(-1)>0.

Choose a common power of two M larger than twice every resulting positive quotient value. If fixed row coefficients satisfy c_i congruent -1 modulo M, then

    c_i A_e(-1) mod M = M-A_e(-1) > M/2.

The quotient phases are therefore favorable. The linear factor still has a negative quadratic term after multiplication by any positive c_i. Paying the fixed primes of c_i and making the complete common-C family are separate parts; this note does not certify them. Root's separate small-dimension sieve is the proposed fixed-coefficient input.

If arbitrarily rough supports with nonzero top quotient were proved, one of the two signs would occur with unbounded least prime factor. Thus a single common sign orientation would suffice for arbitrarily many pairwise-coprime radical supports. This is an existence reduction, not a proof that such supports exist.

## 2. The cofactor C_h is not generally nonnegative

Define

    C_h(x)=(x^h-1)/[(x-1)Phi_h(x)].

For h=pqr, the supplied product of three geometric sums is valid and gives nonnegative coefficients. This does not continue to four prime factors. At h=1155=3*5*7*11, the Mobius product gives

    C_h(x)=(1-x)^(-2)(1-x^3)(1-x^5)(1-x^7) mod x^8,

and therefore

    [x^7]C_h = 8-5-3-1 = -1.

This is not merely a small-prime exception. Fix a large P and choose four primes in [P,1.1P]. Put t=floor(1.5P). Since t<2P, no sum of two chosen primes and no nontrivial product of two chosen primes enters degree t. For an even total number of prime factors, the low Mobius product is

    C_h(x)=(1-x)^(-2) product_(p|h,p<=t)(1-x^p) mod x^(t+1).

The degree-t coefficient is

    (t+1)-sum_(four chosen p)(t-p+1),

which is negative for sufficiently large P. Append an even number of new primes greater than t until phi(h)/h<1/2. Divergence of the prime reciprocal sum ensures this can be done; the added primes preserve both the parity and the displayed low coefficient. The four-prime cluster is available for all sufficiently large P, for example by iterating the Baker-Harman-Pintz short-interval theorem. Thus C_h can have negative coefficients even for arbitrarily rough low-totient h.

A fixed six-conductor check in `cofactor-positivity-check.ts/json` confirms the explicit examples. It is not needed for the degree-7 hand calculation. The largest checked conductor is 15015; its first negative C coefficient occurs at degree78 and equals -2. No large scan was run.

Even positivity would not establish the desired adjacent-coefficient inequality: h=105 has nonnegative C_h but vanishing top quotient.

## 3. Exact top coefficient and parity formulations

Put d=phi(h), r=h-2d>=0, and A_h=A_(h,2,1). Since r<h,

    A_h(-1) = [x^(r-1)]C_h(x)^2 - [x^r]C_h(x)^2.

Here r is odd. Modulo 2, Frobenius gives C_h(x)^2=C_h(x^2), so

    A_h(-1) congruent [x^((r-1)/2)]C_h(x) modulo 2.

The polynomial C_h is reciprocal of degree h-d-1. Consequently this is also

    A_h(-1) congruent [x^((h-1)/2)]C_h(x) modulo 2.                         (1)

An odd coefficient at this prescribed index would prove nonvanishing. The identity does not establish that such a coefficient occurs for arbitrarily rough low-totient h. Generic results realizing a coefficient at an unspecified index do not resolve (1).

## 4. An exact one-prime escape identity

Let m be odd and squarefree with d=phi(m), r=m-2d>=0. Define

    b_k=[x^k]Phi_m(x)^(-2),
    S_t=sum_(k=0)^t [x^k]Phi_m(x)^2.

For a prime q with d<q<2d, necessarily q does not divide m, and

    A_(mq)(-1) = A_m(-1) - b_(r+1) S_(2d-q).                              (2)

To prove this, use

    Phi_(mq)(x)^(-2)=Phi_m(x)^2/Phi_m(x^q)^2,
    mq-2phi(mq)=rq+2d.

In the coefficient sum through rq+2d, all blocks with index i<=r contain the complete polynomial Phi_m(x)^2, whose value at 1 is 1. Because q>d, exactly one further block, i=r+1, can contribute; its retained prefix is S_(2d-q). This gives (2).

In particular, when A_m(-1)=0 and b_(r+1) is nonzero, finding a prime q in (d,2d) with S_(2d-q) nonzero repairs the zero quotient while preserving the least prime factor.

For m=105, d=48, r=9, one has A_105(-1)=0 and b_10=3. At q=89, the needed prefix is S_7=-5, as follows from

    Phi_105(x)^2/(1-x)
      =(1-x)^(-3)(1-x^3)^2(1-x^5)^2(1-x^7)^2 mod x^8.

Indeed S_7=36-30-12-2+3=-5. Formula (2) gives A_9345(-1)=15, a nonzero positive top quotient.

The unresolved step is uniform: Bertrand's theorem supplies a prime in (d,2d), but it does not ensure its complementary index avoids the zero coefficients S_(2d-q). Nor was nonvanishing of b_(r+1) proved in the required generality. Thus (2) is a concrete reduction, not an arbitrary-roughness theorem.

## 5. Literature and scope

The bounded primary-source review found no result proving the required prescribed-index nonvanishing. This is a report of the bounded review, not a claim that no relevant theorem exists.

The Mobius and prime-extension identities are standard; primary reference: Moree, *Reciprocal cyclotomic polynomials*, arXiv:0709.1570, Lemma 2, https://arxiv.org/pdf/0709.1570 . The prime-cluster input can use Baker, Harman and Pintz, *The Difference Between Consecutive Primes, II*, Theorem 1, https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf . The coefficient identities and sign arguments are derived above; no priority claim is made.
