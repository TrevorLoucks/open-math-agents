# Fixed coefficients avoiding the two unfavorable power-of-two prime classes

Date: 2026-11-30. Status: written deduction from a published endpoint beta-sieve theorem. No Lean verification. This establishes a fixed-coefficient selection lemma; it does not control the remaining variable prime factors in the Erdős 396 construction.

## 1. Statement

Fix w>=1. Let M=2^L with L>=3 and M>8w. Define the forbidden prime set

    P_bad = {p prime : p=1 or M/2-1 (mod M)}

and the w linear coefficients

    c_i(T)=M(T+i)-1,   0<=i<w.

Put

    kappa = 2w/phi(M) = 4w/M < 1/2.

Then there is a constant c(M,w)>0 such that, for all sufficiently large X,

    #{1<=T<=X : no c_i(T) has a prime divisor in P_bad}
       >= c(M,w) X/(log X)^kappa.

In particular there are infinitely many simultaneous coefficient tuples with the required prime-factor restriction. All constants may depend on the fixed M and w. No uniformity as M grows with X is asserted or needed.

The result persists after imposing any fixed parameter progression that is locally admissible for the forbidden primes dividing its modulus. In particular, one may also exclude any prescribed finite collection of primes larger than w from every coefficient by CRT.

## 2. The precise published endpoint input

The sifting limit for 0<kappa<=1/2 is 1, not less than 1. The relevant extra fact is that the endpoint lower constant at s=1 is strictly positive when kappa<1/2.

A precise published statement is Alec Shute, Polynomials represented by norm forms via the beta sieve, Journal of the Institute of Mathematics of Jussieu 24 (2025), 1463–1519, Theorem 4.1 and Section 4.9:

https://doi.org/10.1017/S1474748025000076

https://www.cambridge.org/core/journals/journal-of-the-institute-of-mathematics-of-jussieu/article/polynomials-represented-by-norm-forms-via-the-beta-sieve/967CC74D681A1832C0AA219B4DF1A6CB

Theorem 4.1 states the beta sieve at equal sifting range and level z. Under its dimension condition (4.4), there are lower weights of absolute value at most one, supported on squarefree d<z, with

    sum_{d|P(z)} lambda_d^- g(d) >= (B(kappa)+o(1)) V(z).

Its Section 4.9 records, from Friedlander–Iwaniec, Opera de Cribro, Theorem 11.12 and equations (11.62)–(11.63),

    B(kappa) = 2 exp(gamma_E kappa)/(p(kappa)+q(kappa)),

    p(kappa) = integral_0^infinity
                 z^(-kappa) exp(-z+kappa Ei(-z)) dz,

    q(kappa) = integral_0^infinity
                 z^(-kappa) exp(-z-kappa Ei(-z)) dz.

For 0<kappa<1/2 these integrals are finite and strictly positive: near zero the first integrand remains bounded and the second is comparable to z^(-2kappa); at infinity both decay exponentially. Hence B(kappa)>0. At kappa=1/2 the second integral diverges, so this endpoint argument does not give a positive constant.

The theorem is applied below only at s=1. It is not applied with a level smaller than its sifting range.

## 3. Root counts and the ordinary remainder estimate

Let

    F(T)=product_{0<=i<w} c_i(T).

Every forbidden prime exceeds w. Indeed, the least positive candidate in the second class is M/2-1>4w-1>=w, and a prime in the first class exceeds M.

For p in P_bad, p is odd and does not divide M. The roots

    T=M^(-1)-i (mod p),   0<=i<w,

are distinct. Thus the number of roots of F modulo p is w. For a squarefree d supported on P_bad, CRT gives

    rho(d)=w^omega(d),
    #{T<=X : d|F(T)} = X rho(d)/d + O(rho(d)).

Take

    g(p)=w/p    for p in P_bad,

and extend g multiplicatively over squarefree products. The local factors 1-g(p) are positive. For any level D,

    sum_{d<=D, d squarefree, p|d=>p in P_bad} |r_d|
      <= sum_{d<=D} tau_w(d)
      <<_w D (log(2D))^(w-1).

The last elementary bound follows by writing tau_w(d) as a w-fold divisor count and bounding the first w-1 reciprocal sums. It requires no cancellation among remainders.

Mertens' theorem in the two fixed reduced residue classes modulo M gives

    sum_{p<=z, p in P_bad} 1/p
      = (2/phi(M)) log log z + C_M + O_M(1/log z).

Consequently

    V(z)=product_{p<=z, p in P_bad}(1-w/p)
      = C_(M,w) (log z)^(-kappa) (1+O_(M,w)(1/log z)),

with C_(M,w)>0. The exact reciprocal-prime estimate used here is recorded in Languasco–Zaccagnini, Computing the Mertens and Meissel–Mertens constants for sums over arithmetic progressions, equation (1): https://arxiv.org/pdf/0906.2132 . It also follows from the standard quantitative fixed-modulus prime number theorem. This gives Shute's dimension hypothesis (4.4), after increasing its fixed constant to cover bounded z.

The only prime-distribution input here is for the fixed modulus M.

## 4. Sieve to the level, then discard the final prime range

Choose

    A=w+2,
    D=X/(log X)^A, rounded to a half-integer.

This harmless rounding avoids an endpoint equal to a prime and does not change any estimate. Use the endpoint lower sieve with both level and sifting range D. Its remainder contribution is

    O_w(D(log D)^(w-1)) = O_w(X/(log X)^3)
      = o(X/(log X)^kappa).

Therefore

    #{T<=X : p does not divide F(T) for every p in P_bad with p<=D}
      >= (B(kappa)+o(1)) X V(D).

Since V(D)/V(X) tends to one, this is a positive constant times X/(log X)^kappa.

It remains to remove forbidden prime divisors p>D. Every coefficient c_i(T) is at most C X for a fixed C depending only on M,w. For each odd p the congruence p|c_i(T) selects one residue class, so its count is at most X/p+1. Thus the number of parameters removed is at most

    w X sum_{D<p<=CX} 1/p + w pi(CX)
      <<_(M,w) X log log X / log X.

The sum here may be over all primes; no extra restriction or correlation estimate is needed. The displayed bound follows from the ordinary prime number theorem and Mertens estimate, since log D=log X-A log log X.

Because kappa<1,

    (X log log X/log X)/(X/(log X)^kappa) -> 0.

Hence this last removal is negligible compared with the positive endpoint-sieve lower bound, proving the theorem.

This final step is essential. Lower weights supported at D cannot directly sieve primes above D: an integer having only one sifted prime factor p>D would violate the lower-weight inequality. The argument above avoids that invalid use.

## 5. Fixed additional congruences

Suppose T=T_0+Q u with fixed Q>=1, and assume that for every p in P_bad dividing Q,

    p does not divide product_i c_i(T_0).

Those primes never divide a coefficient on the progression. For every forbidden p not dividing Q, the transformed linear forms in u still have w distinct roots, since p>w and p does not divide MQ. Removing the finitely many primes dividing Q does not change the sieve dimension. The same proof in u, with coefficient sizes O_(M,Q,w)(X), therefore applies.

For a prescribed finite set S of primes p>w, one can choose T_0 modulo product_{p in S}p to avoid the at most w prohibited residues at each p. This is compatible with the two-class restriction and gives a simultaneous coefficient tuple avoiding S as well.

One can also prescribe a distinct private prime for each coefficient. Given any finite forbidden auxiliary prime set (for example the primes dividing already chosen conductors), choose distinct primes p_i>w outside that set with p_i=-1 mod M. These primes are good: their first power is already in the upper half. Impose by CRT

    T = M^(-1)(1+p_i)-i (mod p_i^2),   0<=i<w.

Then c_i(T)=p_i mod p_i^2, so v_(p_i)(c_i)=1. For j!=i,

    c_j(T)=M(j-i) mod p_i,

which is nonzero because 0<|j-i|<p_i. Thus p_i divides only its assigned coefficient. The resulting progression modulus is supported on good primes, so it introduces no local obstruction for P_bad, and the proved lower bound applies on that same progression. This gives the private-prime condition without squarefreeness or pairwise coprimality of the full coefficients.

There are genuine local limits to stronger optional conditions:

- If an odd p<=w, the w consecutive offsets cover every residue mod p, so some c_i(T) is divisible by p for every T.
- If w>=9, some c_i(T) is divisible by 9 for every T because M is invertible mod 9. Thus simultaneous squarefreeness of every coefficient is impossible in general.
- These restrictions do not affect the main theorem: its forbidden primes are all larger than w, and finite prime-power valuations of the resulting fixed coefficients can be handled separately.

No squarefreeness claim is included in the theorem.

## 6. Why these are exactly the unfavorable odd unit classes

For completeness, let a be an odd unit modulo M=2^L. Its cyclic subgroup meets the strict upper half (M/2,M) unless

    a=1 or M/2-1 (mod M).

If the order is one, a=1. If the order is two, the three nonidentity involutions are

    -1, 1+M/2, M/2-1.

The first two are in the upper half; the third has subgroup {1,M/2-1}, which stays in the lower half.

If the order is at least four, it is a power 2^j with j>=2. The unique nonidentity involution in the cyclic subgroup is a^(2^(j-1)), an even power of an odd integer, so it is 1 mod 8. Among the nonidentity involutions modulo 2^L for L>=4, only 1+M/2 has this property. (For L=3 no unit has order at least four.) Thus the subgroup contains 1+M/2, an upper-half residue.

Accordingly the sieve theorem supplies fixed coefficients all of whose prime divisors have a power in the upper half modulo M. Any use of this fact as a periodic carry certificate must still invoke the exact coefficient-to-carry lemma for the chosen endpoint family; it does not itself address variable prime factors.

## Scope

The coefficient tuple can be chosen first and then held fixed in the later construction. This lemma does not need a moving-polynomial uniformity theorem, and it does not intersect two independently thin sets. It resolves precisely the simultaneous fixed-coefficient prime-class restriction through an endpoint sieve of dimension below one half.
