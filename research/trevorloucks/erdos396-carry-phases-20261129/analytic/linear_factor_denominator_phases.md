# Exact denominator phases for the summed linear-factor obstruction

Date: 2026-11-30. Status: new written deduction; no Lean verification or global Erdős 396 conclusion. This note refines positive_density_cofactor_obstruction.md and concerns only the branch p | t-1. It does not claim control of the remaining cyclotomic factors.

## 1. The exact finite phase test

Fix integers m,c>=1. Fix a modulus L divisible by c and a residue R mod L satisfying

    R^m = 1 (mod c).

Thus n=(t^m-1)/c is an integer on t=R mod L. For a unit a mod c, define least nonnegative residues

    T_j(R) = sum_{k=j}^m binom(m,k) (R-1)^k (mod c),
    r_j(a) = [a^(-j) T_j(R)]_c,             2<=j<=m,

and set

    C(a) = #{j in {2,...,m} : 2 r_j(a) >= c}.
    A_bad = {a in (Z/cZ)^* : C(a)=0}.

For c=1 use the single trivial unit class and phi(1)=1.

Take pairs (H,p) with

    1<=H<=floor(T^(1/(m+1))/8), p prime,
    (T/2-1)/H < p <= (T-1)/H,
    Hp+1 = R (mod L),

and put t=Hp+1, n=(t^m-1)/c. For all sufficiently large T, uniformly over these pairs,

    v_p(n)=1,
    v_p binom(2n,n)=C(p mod c).

In particular the selected prime is unpaid exactly in the classes A_bad. This is a finite residue calculation; there is no probabilistic phase assumption.

## 2. Proof of the carry identity

Write b_k=binom(m,k). Then

    n = (1/c) sum_{k=1}^m b_k H^k p^k.

For all sufficiently large T,

    p > T/(3H),
    max_k b_k H^k <= 2^m H^m,
    2^m H^m / p <= 3*2^m / 8^(m+1) <= 3/32.

Consequently

    2^m H^m / (p-1) < 1/4.

The prime p exceeds m,c,H, is coprime to c, and exceeds sqrt(T); the last assertion also holds for m=1 because of the explicit factor 1/8. Reducing (t^m-1)/p modulo p gives mH, which is nonzero mod p. Division by c preserves the valuation, so v_p(n)=1.

At a cut p^j with 2<=j<=m, separate the high and low terms:

    n/p^j = A_j/c + E_j,

    A_j = sum_{k=j}^m b_k H^k p^(k-j),
    E_j = (1/c) sum_{k=1}^{j-1} b_k H^k p^(k-j).

The low tail is strictly positive and satisfies

    0 < E_j < (2^m H^m)/(c(p-1)) < 1/(4c).

Since Hp=R-1 mod c and p=a mod c,

    A_j = a^(-j) sum_{k=j}^m b_k (R-1)^k = r_j(a) (mod c).

Thus the fractional part of n/p^j is exactly

    {n/p^j} = r_j(a)/c + E_j.

There is no wrap at 1 because r_j(a)<=c-1 and E_j<1/(4c). If r_j(a)/c<1/2, its distance from 1/2 is at least 1/(2c), so the positive tail cannot cross 1/2. If r_j(a)/c>=1/2, the tail preserves the carry, including equality. Hence this cut contributes a carry if and only if 2r_j(a)>=c.

The j=1 cut has fractional part zero because p divides n. For j=m+1 the whole n/p^(m+1) is a positive low tail below 1/(4c), and higher cuts are smaller. Therefore there are no other carries. Legendre's factorial identity,

    v_p binom(2n,n)
      = sum_{j>=1} (floor(2n/p^j)-2floor(n/p^j)),

proves the displayed exact formula.

## 3. The phase-selected positive density

For every fixed residue R mod L as above, the selected bad parameters in the dyad have cardinality

    (#A_bad / phi(c)) * (T/(2L)) * log(1+1/m) + o(T).

Consequently the set of all parameters in that progression with an unpaid prime has relative lower natural density at least

    (#A_bad / phi(c)) * log(1+1/m).

Indeed, for each reduced prime class b mod L, the proof in positive_density_cofactor_obstruction.md counts the corresponding H class

    H=(R-1)b^(-1) mod L

and gives

    (T/(2L phi(L))) log(1+1/m) + o(T)

pairs. Restrict b to the classes whose reduction mod c lies in A_bad. The reduction of unit groups from modulus L to c is onto, with each fiber of size phi(L)/phi(c), so there are exactly

    #A_bad * phi(L)/phi(c)

such classes. The pairs map injectively to parameters because the selected prime exceeds sqrt(T) and divides t-1<T. The fixed-modulus PNT and harmonic sum are precisely those already detailed in the companion note. The factor 1/8 in the H cutoff leaves the same logarithmic limit.

More generally, for each integer k>=0, the identical count with A_bad replaced by {a:C(a)=k} gives the exact asymptotic distribution, within this explicit small-cofactor subset, of the selected prime's binomial valuation.

## 4. Two useful consequences

### The residue R=1 cannot repair this branch

If R=1 mod c, every T_j(R) vanishes, hence every r_j(a) is zero. Therefore C(a)=0 for all reduced prime classes, and the full relative bad-density bound log(1+1/m) survives normalization by c. This recovers the compatible-progression result in the companion note.

For example, dividing t^m-1 by 2 on its only integral residue class t=1 mod 2 never repairs this selected branch.

### A denominator can eliminate this branch in a different residue

Take

    c=3, R=-1 mod 3, m=4 mod 6.

The integrality congruence holds because m is even. Since R-1=1 mod 3,

    T_2(R)
      = R^m-1-m(R-1)
      = -m
      = 2 (mod 3).

Every unit a mod 3 has a^2=1. Thus r_2(a)=2 for both prime classes, giving a carry with fractional part 2/3 plus a small positive tail. Therefore A_bad is empty: every selected p|t-1 in this band is paid.

At m=4 the entire classification is particularly small:

| Prime class a mod 3 | r_2(a) | r_3(a) | r_4(a) | C(a) |
| --- | --- | --- | --- | --- |
| 1 | 2 | 2 | 1 | 2 |
| 2 | 2 | 1 | 1 | 1 |

This example only eliminates the specific t-1 small-cofactor obstruction. It supplies no count for unpaid primes in other ranges or factors. For even m, the opposite linear factor t+1 has alternating Taylor coefficients at -1, and its carry analysis is a different branch.

## 5. Interpretation for construction design

A normalization cannot be judged from the signs of the unnormalized remainder polynomials alone. The finite residues r_j(a), and in particular whether a positive tail starts from 0, 1/2, or a larger rational phase, are part of the exact carry certificate.

For the branch treated here, there is a concrete dichotomy:

- A_bad is nonempty: its prime classes give a rigorously quantified positive-density obstruction.
- A_bad is empty: this particular obstruction is absent, with an exact certificate for every sufficiently large selected prime.

This does not settle whether all proper cyclotomic factors can be repaired by a compatible common denominator and progression. That compatibility problem is separate, and the general large-prime weighted first moment remains unproved.

## Sources and dependency

The algebra and phase classification above are proved here. The counting depends only on the fixed-modulus prime number theorem, not on growing-modulus or short-interval estimates. A primary author reference is K. Kedlaya, Analytic Number Theory, Theorem 4.12:

https://kskedlaya.org/ant/chap-primes-in-ap.html

The companion note records the full dyadic count and the lower-density passage.


## Bounded independent algebra check

The companion check_linear_phase.ts tested m=1,...,6, c=1,...,12, H=1,2,3 and the 85 primes from 300001 through 301000, retaining exactly the integral n cases. All 4,846 cases satisfied the coefficient-tail hypothesis and agreed between the finite phase formula, direct base-p carry counting, and Legendre factorial valuations. The test included 170 cuts with the exact half-phase 2r_j=c, confirming the positive-tail boundary convention. The m=4,c=3 example gave the two rows in the table above. Results are in linear_phase_checks.json. This checks the finite algebra, not the PNT density limit.
