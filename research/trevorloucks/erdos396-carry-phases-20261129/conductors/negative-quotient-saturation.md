# Negative quotient phases and saturation of a radical support

Date: 2026-11-30. Written algebraic theorem and finite exact evidence. This does not establish arbitrary roughness, simultaneous prime values, control of arbitrary composite polynomial values, or Erdős 396.

## Main reduction

For a fixed odd radical support h, a single suitable top square quotient is enough to obtain all cyclotomic carry certificates after increasing the exponents of the primes in h and choosing one sufficiently large power-of-two denominator. The proper-factor positivity conditions on square complements are unnecessary for this reduction.

A precise sufficient top condition is the following. Write

    X^h+1=A_h(X) F_h(X)^2+R_h(X),  F_h=Phi_(2h), deg R_h<2phi(h).

Assume either A_h(-1)<0, or A_h(-1)=0 and R_h has negative leading coefficient. Then there are K>=1 and a power of two M such that, for all sufficiently large integers X congruent -1 modulo M, every prime value among

    (X+1)/M, and F_e(X) for e|h^K, e>1

supplies a carry on doubling (X^(h^K)+1)/M. For the non-linear factors, the certified carry levels are fixed integers depending on e. The statement asserts a carry when the factor value is prime. It does not assert those prime values exist simultaneously or handle an arbitrary prime divisor of a composite value.

The new proper-factor input is proved next.

## 1. Eventual negativity at -1 of a polynomial quotient

Let e>1 be odd, d=phi(e), F=Phi_(2e). For positive odd s and fixed j, divide

    X^(es)+1=A_(e,j,s)(X) F(X)^j+R_(e,j,s)(X), deg R<jd.

**Theorem.** For j=4e, the value a(s)=A_(e,j,s)(-1), restricted to odd positive integers s, agrees with a rational polynomial in s of degree exactly j-1 and strictly negative leading coefficient. In particular a(s)<0 for all sufficiently large odd s. The squarefree hypothesis is not needed.

### Proof by Hermite interpolation

Let zeta run over the primitive 2e-th roots. They are simple roots of F, none equals -1, and they occur in non-real conjugate pairs. Since s is odd,

    zeta^(es)=-1,
    [d^k/dX^k](X^(es)+1)|_(X=zeta)=-(es)_k zeta^(-k),  k>=1,

while the k=0 value is zero. Here (es)_k is the falling factorial. The unique remainder R has the same derivatives up to order j-1 at each zeta. These data are polynomials in s of degree at most j-1, so each coefficient of R, and hence a(s)=-R(-1)/F(-1)^j, is a polynomial in s of that degree bound.

Only the derivative of order j-1 contributes to the coefficient of s^(j-1). Its cardinal Hermite basis polynomial is

    F(X)^j / [(j-1)! F'(zeta)^j (X-zeta)].

It has derivative j-1 equal to 1 at zeta and all other required jets equal to zero. Consequently

    [s^(j-1)] R(X)
      = -e^(j-1)/(j-1)! * sum_zeta zeta^(1-j) F(X)^j / [F'(zeta)^j (X-zeta)].

Evaluation at X=-1 and the relation a(s)=-R(-1)/F(-1)^j yield

    [s^(j-1)] a(s)
      = -e^(j-1)/(j-1)! * sum_zeta zeta^(1-j) / [F'(zeta)^j (1+zeta)].             (1)

Because F is real and reciprocal,

    F'(zeta)=-zeta^(d-2) conjugate(F'(zeta)).

Thus F'(zeta)=i r_zeta zeta^(d/2-1), with r_zeta real and nonzero, and |r_bar(zeta)|=|r_zeta|. At j=4e, i^(-j)=1 and zeta^(-jd/2)=1. The sum in (1) therefore becomes

    sum_zeta zeta / [(1+zeta)|r_zeta|^j].

Each conjugate pair contributes the strictly positive real number |r_zeta|^(-j), since

    zeta/(1+zeta)+conjugate(zeta)/(1+conjugate(zeta))=1.

It follows that

    [s^(j-1)] a(s)
      = -e^(j-1)/(j-1)! * sum_(conjugate pairs) |r_zeta|^(-j) < 0.

This proves the theorem. The same argument permits the smaller j=4e/gcd(e,phi(e)), but j=4e suffices for the reduction.

The threshold in s is effective in principle: a(s) can be obtained from j exact odd samples by interpolation, and a standard polynomial root bound then provides an explicit threshold. No useful numerical size bound is claimed here.

## 2. Saturating a fixed radical support

Let h>1 be odd and squarefree and satisfy the top condition stated above. Put G=h^K. For each divisor e>1 of G write

    d=rad(e),  b=e/d,  s=G/e.

The standard cyclotomic substitution identity gives

    F_e(X)=F_d(X^b),   X^G+1=((X^b)^(ds)+1).

Here b is odd. Therefore a division identity for X^(ds)+1 by F_d^j substitutes exactly into a division identity for X^G+1 by F_e^j, and the quotient value at -1 is preserved.

If d=h, use j=2. Since N_h=X^h+1,

    N_(hs)=s N_h+N_h^2 W_s

for a polynomial W_s whenever s is odd. Hence

    rem(N_(hs),F_h^2)=sR_h,
    A_(h,2,s)(-1)=sA_h(-1),

because N_h(-1)=0. Thus the top condition persists for every positive odd s, including s=1.

If d is a proper divisor of h and d>1, it omits at least one prime p|h. Every e with rad(e)=d therefore has

    s=G/e >= p^K >= P^-(h)^K.

There are finitely many such d. Apply Section 1 at j_d=4d and choose K so large that this lower bound exceeds every associated threshold. Every factor with proper radical support then has a quotient negative at -1. The bound is uniform over all allowed exponents in e, despite the growing number of divisors of G.

For each e>1 fix its resulting identity

    N_G=A_e F_e^(j_e)+R_e.

All A_e(-1) are negative, apart from full-radical factors in the allowed boundary case A_h(-1)=0, where R_e has negative leading coefficient.

## 3. A single denominator makes all phases favorable

Choose a power of two M with

    M > 2 max_(e|G,e>1) |A_e(-1)|.

For X congruent -1 modulo M, N_G(X) is divisible by M. Also F_e(X) is odd for every odd e>1: F_e(-1)=Phi_e(1) is either 1 or an odd prime.

Suppose q=F_e(X) is prime and A_e(-1)=-c_e<0. Reduction of the quotient modulo M gives

    N_G(X)/M mod q^(j_e)
      = [(M-c_e) q^(j_e)+R_e(X)]/M

for all sufficiently large X. The right side lies strictly between q^(j_e)/2 and q^(j_e), since 0<c_e<M/2 and R_e/q^(j_e) tends to zero. Thus doubling has a base-q carry at level j_e.

If A_e(-1)=0 and R_e has negative leading coefficient, the normalized remainder is a negative quantity of smaller degree than q^(j_e), so its canonical residue is near q^(j_e) and also supplies a carry.

For the factor e=1, put q=(X+1)/M. Then

    N_G(X)/M = [(Mq-1)^G+1]/M
      = Gq - binom(G,2) M q^2 + terms divisible by q^3.

Since G>=3, the displayed quadratic term is negative and dominates the linear term for large q, yielding a level-3 carry when q is prime.

The same reasoning applies to c_i N_G/M for any fixed positive coefficient c_i congruent 1 modulo M: the quotient phase modulo M is unchanged and the remainder is merely scaled by a positive constant. Fixed prime factors of c_i and common-row representability are separate requirements of the full construction.

## 4. Exact rough top seeds

For odd squarefree h, let r=h-2phi(h)>=0 and let c_k=[x^k]Phi_h(x)^(-2). The quotient value is

    A_h(-1) = -sum_(k=0)^r c_k.

Because r is odd, the first possible leading remainder coefficient is c_(r+1). This coefficient need not have the same useful sign as the quotient phase.

Two fixed supports with least prime factor 5 give:

| h | prime support | phi(h) | r | A_h(-1) | c_(r+1) |
|---|---|---:|---:|---:|---:|
| 37,182,145 | 5,7,11,13,17,19,23 | 18,247,680 | 686,785 | -176,477,141,303,352,762,683 | 82,409,319,267,826,633 |
| 59,814,755 | 5,7,11,13,17,19,37 | 29,859,840 | 95,075 | -7,562,123,296,517,902 | -74,322,712,269,080 |

Both satisfy the strict negative-top-quotient condition. The smaller support has a positive leading square remainder, so its usefulness here depends on the denominator phase.

The q=37 row was independently obtained by two different exact update recurrences and opposite divisor orders. The initial q=23 run used the separate ordinary-x recurrence with a 200 MiB observed-RSS guard and a 45-second guard; it completed in 3.506 seconds, with observed peak RSS 204,406,784 bytes, below the 209,715,200-byte guard. No polynomial of degree phi(h) or h was materialized; only r+2 coefficients were stored.

Current replay timing and RSS are recorded separately in rough-top-audit.json and validation/diagnostic-reproduction.json; the mathematical coefficients match the initial run exactly.

The finite seeds avoid 3. They do not establish seeds avoiding an arbitrary finite prime set. The remaining rough-support question is now the single top condition, rather than simultaneous proper-factor remainder conditions, for this normalized prime-value route.

## 5. Independent finite audits and other screen results

`normalized-all-factor-screen.ts/json` examines every subset of {3,5,7,11,13,17,19,23,29,31} with g<=15015 and phi(g)<g/2. It yields 38 candidates: 25 pass the M=2 all-factor carry criterion, 13 fail, and no case reaches its explicit unknown cap. All these small candidates contain 3.

`normalized-and-hermite-audit.ts/json` independently constructs cyclotomic polynomials by exact division and checks all 15 e>1 certificates for g=1365. It also verifies that g=1785 passes its top but its e=595 factor fails every available power at M=2. Thus M=2 is not universally sufficient, even after a good normalized top sign.

The same direct-division audit checks the leading-in-s quotient sign from Section 1 for e=3,5,9 (including nonsquarefree e=9). It evaluates at s=1,3,...,2j-1 for j=4e and takes the (j-1)-st finite difference. Each is strictly negative. For e=3 the difference is exactly -497664=-2^11*3^5, matching the closed leading coefficient -3^5/11!.

`top-quotient-values.ts/json` contains the earlier 38 exponents, eight specified five-prime exponents, and the q=37 rough seed. `rough-top-audit.ts/json` contains the separate ordinary-x recurrence and both rough rows. These are bounded finite calculations, not a heuristic search presented as an existence proof.

Primary identity source: Pieter Moree, *Reciprocal cyclotomic polynomials*, arXiv:0709.1570, Lemma 2, https://arxiv.org/pdf/0709.1570 . The Hermite and normalization arguments above are derived explicitly here. No literature novelty claim is made.
