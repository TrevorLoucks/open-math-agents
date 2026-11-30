# Exponentially small failure density for the linear factor of an odd plus power

Date: 2026-11-29 (America/Chicago).
Status: written proof for independent review. Not a proof of Erdős 396, not Lean formalized, and no claim of literature priority.

## 1. Statement

Put B(n)=binom(2n,n). For odd g>=3 define

    F(g) = 2^(2-g) [log(4(g-1)/3) + 1/((g-1) log 2)].

For every epsilon>0 there is a fixed positive integer Q such that

    limsup_(T->infinity)
      #{1<=X<=T : X=0 mod Q, X+1 does not divide B(X^g+1)}
      / #{1<=X<=T : X=0 mod Q}
    <= F(g)+epsilon.                                           (1)

The Q here can be taken as the product of all primes up to a sufficiently large P0 together with every prime dividing g. The only claim concerns the linear factor X+1. All remaining factors of X^g+1 are outside the theorem.

For example the displayed bound is approximately 0.8511 at g=3, 0.2544 at g=5, and 0.0725 at g=7. The exact formula, rather than these rounded values, is the theorem.

The exponent g is fixed before T tends to infinity. Q and the convergence threshold may depend on g and epsilon. The final explicit failure bound does not hide a growing constant in g.

## 2. Two exact carry facts

For any prime p,

    v_p B(n) = #{j>=1 : 2(n mod p^j)>=p^j}.                    (2)

Write X=Hp-1. Since g is odd,

    X^g+1 = sum_(k=1)^g b_k H^k p^k,
    b_k = (-1)^(k+1) binom(g,k).

At a cut j<=g the fractional part of (X^g+1)/p^j is therefore the fractional part of the polynomial

    P_j(H)=sum_(k=1)^(j-1) b_k H^k / p^(j-k).                (3)

The degree is j-1, and its leading coefficient is b_(j-1)/p.

There is also a deterministic large-prime certificate. Put C=binom(g,2), Y=X+1=Hp. Modulo p^3,

    X^g+1 = gY-CY^2 mod p^3.

For all sufficiently large X, gY-CY^2<0. If

    p^3 > 2C(X+1)^2,                                        (4)

then -p^3/2<gY-CY^2<0, so the residue is in the upper half. Thus p divides B(X^g+1).

Consequently every prime p|X+1 with p>K_g T^(2/3), for a sufficiently large fixed K_g and X<=T, is paid once T is large.

## 3. Full multiplicity version of the deterministic certificate

The following form also applies to the normalized multirow construction.

Let g>=3 be odd, let c,M be positive integers, let i>=0, let p be an odd prime with p not dividing Mcg, and let a,H>=1 with p not dividing H and M dividing H. Set

    X=Hp^a-1,
    n=i+c(X^g+1)/M,
    C=binom(g,2),
    L=i+(cgH/M)p^a-(cCH^2/M)p^(2a).

All expressions are integers. If

    -p^(2a+1)/2 <= L < 0,                                   (5)

then each cut e=2a+1,...,3a is a carry. Indeed every term of degree k>=3 in the binomial expansion is divisible by p^(3a), whereas n=L mod p^e; condition (5) places the canonical residue in [p^e/2,p^e).

Hence v_p B(n)>=a. Also v_p(n-i)=a, because the first binomial coefficient is g and p does not divide cgH/M.

For fixed parameters and sufficiently large p^a, the simpler condition

    2cC H^2 < Mp                                             (6)

implies (5). Equivalently,

    p^(2a+1) > (2cC/M)(X+1)^2.

If p exceeds the window width, this pays the entire window demand at p whenever that demand comes from this row.

Condition (5), rather than (6) without the eventual negativity qualification, is the exact stated sufficient condition. This is a certificate for a particular block of carries; it is not necessary for other carries to pay p.

## 4. Uniform Weyl counting in the middle prime range

Fix

    0<alpha<1/2,   alpha<beta<2/3,

and fix Q. Consider X in (T/2,T] with X=0 mod Q and p|X+1, where

    T^alpha < p <= T^beta.

For T sufficiently large, p does not divide Q or any nonzero b_k. Write X=Hp-1. The condition modulo Q puts H in one residue class H0 mod Q. Write H=H0+Qv. The v interval has length

    N = T/(2Qp)+O(1).

Consider the vector of fractional parts

    (P_3(H),...,P_g(H)) in (R/Z)^(g-2).

For any fixed nonzero integral frequency vector, let j be the largest coordinate with nonzero frequency. Translate the v interval to begin at zero before applying the inverse theorem; translation preserves its leading coefficient. Its combined phase, after H=H0+Qv, has degree d=j-1>=2 and leading coefficient

    h_j b_(j-1) Q^(j-1)/p.

For sufficiently large p, this has reduced denominator exactly p.

The inverse Weyl estimate implies cancellation uniformly in the indicated p range. In detail, a fixed lower bound on the normalized exponential sum would imply a bounded positive integer q with

    ||q h_j b_(j-1) Q^(j-1)/p|| << N^(-d).

The left side is at least 1/p for sufficiently large p. But

    N^d/p >= N^2/p >>_(Q) T^(2-3beta) -> infinity.

This contradiction is uniform in p. Thus every fixed nonzero frequency has uniformly o(1) normalized exponential sum.

By the torus Weyl criterion, with continuous approximations to the box boundary, the proportion of this progression for which all cuts 3,...,g fail to carry is

    2^(-(g-2))+o(1),                                        (7)

uniformly in p. No independence of the prime factors is assumed. The finite collection of phases for a single selected p is jointly equidistributed by the displayed polynomial argument.

The number of X in the dyad with p|X+1 but no carry anywhere is therefore at most

    (2^(-(g-2))+o(1)) T/(2Qp)+O(1),

with harmless interval-rounding errors. Summing and using the prime reciprocal asymptotic gives relative upper mass

    2^(-(g-2)) log(beta/alpha)+o(1).                         (8)

The error is summable: the equidistribution error is uniform and sum_(T^alpha<p<=T^beta)1/p is bounded, while the O(1) count errors total O(T^beta)=o(T).

## 5. The transition band

For primes in (T^beta, K_g T^(2/3)], simply count the solutions of p|X+1 on X=0 mod Q. Their relative upper mass is at most

    log((2/3)/beta)+o(1).                                   (9)

Primes beyond that band are paid by (4).

Take the limit superior in T first and then let beta increase to 2/3. Combining (8) and (9), the relative upper mass of an unpaid p>T^alpha is at most

    2^(-(g-2)) log(2/(3alpha)).                             (10)

Q does not depend on beta, so this limiting step keeps the same family.

## 6. Small primes: exact p-adic permutation and an integrable bound

Assume p does not divide Qg. The polynomial

    f_p(H)=((pH-1)^g+1)/p

satisfies f_p(H)=gH mod p and f_p'(H)=g mod p. Hensel lifting, starting from the bijective linear map modulo p, shows f_p is a bijection modulo p^K for every K>=1.

Restricting H=H0+Qv preserves that bijection in v.

If there are no carries, each of the first K digits of n/p is in

    {0,1,...,(p-1)/2}.

Thus exactly ((p+1)/2)^K residue classes modulo p^K can pass this necessary test. Set

    K=floor(log T/(2 log p)).

For p<=T^alpha, the corresponding count in the dyad is at most

    [T/(2Qp)] ((p+1)/(2p))^K + p^K.                        (11)

Summed over those primes, the errors are O(T^(1/2+alpha))=o(T).

Fix a cutoff P0 and let Q contain every prime at most P0, as well as the prime divisors of g. No prime dividing Q divides X+1 when X=0 mod Q. For p>P0 put

    b0=(1+1/P0)/2,   c0=log(1/b0).

Then

    ((p+1)/(2p))^K
      <= b0^(-1) exp(-c0 log T/(2 log p)).

Prime reciprocal asymptotics and partial summation give

    limsup sum_(P0<p<=T^alpha)
      (1/p) ((p+1)/(2p))^K
    <= b0^(-1) integral_0^alpha exp(-c0/(2u)) du/u.          (12)

The singular endpoint u=0 is harmless: the integrand decays exponentially in 1/u. One can first work on eta<=u<=alpha, use the fixed compact-interval Mertens asymptotic, and bound the omitted part by partial summation and the elementary upper prime reciprocal estimate.

As P0 tends to infinity, the right side tends to

    2 integral_0^alpha exp(-(log 2)/(2u)) du/u
      =2 E1(log 2/(2alpha)),                               (13)

where E1(z)=integral_z^infinity exp(-v) dv/v.

For each desired error tolerance we choose P0 first; Q is then fixed before T tends to infinity. No growing modulus is used.

## 7. Repeated prime factors

To convert payment of each prime into divisibility by X+1, discard parameters for which p^2 divides X+1 for some p>P0.

For p not dividing Q, the congruence p^2|X+1 selects one residue class among X=0 mod Q. Hence the relative upper density of discarded parameters is at most

    sum_(p>P0) 1/p^2 <= 1/(P0-1).                           (14)

The rounding errors are O(Q sqrt(T)/T)=o(1), since p<=sqrt(T+1).

Primes at most P0 and primes dividing g are already absent from X+1 by the fixed progression. On the undiscarded set, X+1 is squarefree and coprime to g. Therefore the existence of one carry at each p|X+1 is enough to give X+1|B(X^g+1).

This is a permissible density loss for a linear polynomial. It is not a claim about squarefree values of arbitrary higher-degree polynomials.

## 8. Finish and constants

Combine (10), (12), and (14), and choose P0 sufficiently large. The relative upper density of failure is at most

    2^(-(g-2)) log(2/(3alpha))
      +2 E1(log 2/(2alpha))+epsilon.

This was proved on every sufficiently large dyad. Summing dyads yields the same relative upper bound on [1,T].

The exact upper bound is minimized in alpha at

    alpha=1/[2(g-1)].

Indeed differentiating gives the equation

    2 exp(-(log 2)/(2alpha))=2^(-(g-2)).

This alpha is in (0,1/2) for every odd g>=3. The first term becomes

    2^(2-g) log(4(g-1)/3).

Using E1(z)<=exp(-z)/z, the second is at most

    2^(2-g)/((g-1) log 2).

This proves (1). The sharper expression with E1 is also valid. The root review supplied this optimized alpha, improving the initial alpha=1/(4g) choice.

## 9. Scope and the gap to the actual multirow construction

For the displayed factor X+1 of n=X^g+1, the relative degree is 1/g, and the theorem supplies an exponentially decaying failure cost after fixed-prime preparation. It is a concrete example where the structural plus sign repairs the generic minus-family obstruction and permits the kind of one-factor estimate sought in the earlier research target.

However, the multirow construction substitutes X=A t^Gamma. When p exceeds the t parameter range, the values H=(A t^Gamma+1)/p do not form a long interval or a fixed arithmetic progression. The Weyl sum above runs over all H in an interval and does not bound its intersection with this sparse power constraint.

Likewise, squarefree density loss (14) used a linear polynomial. Its direct analogue for a high-degree polynomial has a large-prime square-divisor tail that is not covered here.

Therefore this theorem does not pay the actual variable prime powers in the general multirow family and does not solve Erdős 396.

## Primary external inputs

1. Terence Tao, Equidistribution for multidimensional polynomial phases, 6 August 2015, Corollary 5 (inverse Weyl estimate):
   https://terrytao.wordpress.com/2015/08/06/equidistribution-for-multidimensional-polynomial-phases/
   Only its leading-coefficient consequence is used in section 4.

2. Terence Tao, 254B Notes 1: Equidistribution of polynomial sequences in tori, 28 March 2010, Proposition 1 and the box-boundary approximation:
   https://terrytao.wordpress.com/2010/03/28/254b-notes-1-equidistribution-of-polynomial-sequences-in-torii/

3. Kiran Kedlaya, Analytic Number Theory, prime number theorem in arithmetic progressions, Theorem 4.12:
   https://kskedlaya.org/ant/chap-primes-in-ap.html
   Ordinary prime reciprocal asymptotics used here follow by partial summation (modulus 1).

4. The carry identity is the standard Kummer/Legendre identity, as in Carl Pomerance, Divisors of the middle binomial coefficient:
   https://math.dartmouth.edu/~carlp/catalan5.pdf

The application, constants, and scope qualifications are derived above. No claim that this special-factor theorem is new in the literature is made.
