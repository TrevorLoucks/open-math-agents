# Positive parameter density of a systematic no-carry obstruction

Date: 2026-11-30. Status: new written deduction in this research phase, awaiting independent review. No Lean verification or priority claim. This does not disprove Erdős 396, and it does not apply automatically to the plus-constant Balog–Wooley family in JOINT_CONSTRUCTION.md.

## 1. Statement for a monomial minus one

Fix integers m>=1, L>=1, and any residue R mod L. Write

    B(n) = binom(2n,n).

Then the set

    {t>=2 : t=R (mod L), some prime p divides t^m-1 but p does not divide B(t^m-1)}

has lower natural density, relative to t=R (mod L), at least

    log(1+1/m).

In fact, an explicit subset of the bad parameters in T/2<t<=T has cardinality

    (T/(2L)) log(1+1/m) + o(T).

All implied constants and all error terms here may depend on the fixed m and L. The conclusion is in the parameter t; it is not positive natural density in the endpoint n=t^m-1.

For this subset p>sqrt(T), v_p(t^m-1)=1, and every base-p digit of t^m-1 is below p/2. Thus the obstruction is already a single unpaid prime, with no need to discuss higher prime-power demands.

## 2. The explicit subset and exact digit calculation

Put

    K(T) = floor(T^(1/(m+1))/4).

Take pairs (H,p) satisfying

    1<=H<=K(T),  p prime,
    (T/2-1)/H < p <= (T-1)/H,
    Hp+1 = R (mod L),

and set t=Hp+1. For all sufficiently large T, every such p is larger than sqrt(T), larger than m, and coprime to L.

The expansion is

    t^m-1 = sum_{k=1}^m binom(m,k) H^k p^k.

Each coefficient is at most 2^m H^m. Moreover

    2^(m+1) H^(m+1)
      <= T / 2^(m+1)
      <= T/4
      < Hp

for sufficiently large T. Hence

    2 binom(m,k) H^k < p

for every k. The displayed coefficients are already valid base-p digits and doubling produces no carry. Kummer's formula gives v_p(B(t^m-1))=0. The first nonzero coefficient is mH, which lies strictly between 0 and p, so v_p(t^m-1)=1.

The parametrization is injective. If two distinct primes p,p' give the same t, both exceed sqrt(T) and divide t-1<T, which is impossible. Once p is known, H=(t-1)/p is determined.

The assertion p>sqrt(T) is immediate for m>1 because the lower bound is of order T^(m/(m+1)). For m=1, the explicit factor 1/4 gives p>2sqrt(T)-o(1), so it is still valid.

## 3. Counting and progression normalization

Sum over each reduced residue a mod L for p, and put

    H = (R-1) a^(-1) (mod L).

For each fixed a, the prime number theorem in the fixed progression a mod L, uniformly over 1<=H<=K(T), gives

    pi((T-1)/H;L,a) - pi((T/2-1)/H;L,a)
      = (1+o(1)) T / (2 phi(L) H log(T/H)).

The needed uniformity is elementary from the fixed-modulus PNT: all endpoints tend to infinity uniformly, being at least a fixed multiple of T^(m/(m+1)); the two endpoints have ratio tending uniformly to 2. No modulus grows with T, and no short-interval PNT is being asserted.

For every fixed residue b mod L,

    sum_{1<=H<=K(T), H=b (mod L)} 1/(H log(T/H))
      = (1/L) log(1+1/m) + o(1).

One proof uses partial summation with

    sum_{H<=y, H=b (mod L)} 1/H = (1/L) log y + O_L(1).

The main integral is

    (1/L) integral_1^K dH/(H log(T/H))
      = (1/L) log(log T / log(T/K))
      -> (1/L) log((m+1)/m).

The bounded harmonic error contributes O_L(1/log T).

Thus the contribution of each reduced a is

    (T/(2L phi(L))) log(1+1/m) + o(T).

There are phi(L) such a, and the associated prime classes are disjoint. Adding them proves the stated count T/(2L) log(1+1/m)+o(T). Relative to the T/(2L)+O(1) admissible parameters in the dyad, the proportion is log(1+1/m), independent of L and R.

The lower natural-density claim follows by summing any fixed number of dyads below a large endpoint and then letting that number increase. One does not need the selected subsets at different scales to coincide.

A primary author source for the only analytic input is K. Kedlaya, *Analytic Number Theory*, Theorem 4.12 (PNT in arithmetic progressions):
https://kskedlaya.org/ant/chap-primes-in-ap.html

Kummer's carry interpretation is also recalled in the existing project sources, for example C. Pomerance, *Divisors of the middle binomial coefficient*:
https://math.dartmouth.edu/~carlp/catalan5.pdf

## 4. General positive-Taylor obstruction

The same proof gives the following useful version.

Let F in Z[X] have degree d>=1 and positive leading coefficient. Suppose that for some integer r and some fixed i>=0,

    F(r+Y) = i + sum_{k=1}^d c_k Y^k,

with every c_k>=0. Suppose the target window includes the row F(t)-i. Then for every fixed parameter progression t=R (mod L), the relative lower density of parameters at which that row has an unpaid prime is at least

    log(1+1/d).

Choose H<=c_F T^(1/(d+1)), with a sufficiently small positive constant c_F depending only on F, and take t=r+Hp. All coefficients c_k H^k, together with the constant digit i, are below p/2. The counting calculation is unchanged: replacing 1 by fixed r only changes prime-interval endpoints by O(1/H). The constant c_F disappears in the logarithmic limit.

This establishes an obstruction to any universal marked-factor estimate that would assign exponentially small failure mass in d to a rational linear factor. For F(t)=t^m-1, the factor t-1 contributes at least log(1+1/m), asymptotic to 1/m, rather than a quantity of order 2^(-m).

The conclusion does NOT say that all parameters are bad; a first-moment strategy might still tolerate this mass. It says that independence of a large divisor's carry digits is false even at the level of a single factor on these families.

## 5. Normalizing by a fixed denominator

For n=(t^m-1)/c with fixed c>=1, take an arithmetic progression on which t=1 (mod c). In the construction above H is then divisible by c, because p is eventually coprime to c. Hence

    n = sum_{k=1}^m binom(m,k) (H^k/c) p^k

has nonnegative integer coefficients and the same no-carry proof applies. The relative lower-density bound log(1+1/m) holds in each fixed parameter progression that itself imposes t=1 (mod c).

More generally, if t=R (mod L) is compatible with t=1 (mod c), it has a subprogression modulo lcm(L,c) on which this conclusion holds. This gives positive relative mass, with the evident subprogression-density factor. If the congruences are incompatible, this argument makes no claim.

For odd m the plus family t^m+1 has its rational root at -1 and its Taylor coefficients there alternate in sign. The theorem above therefore does not apply. Likewise denominator-induced rational quotient phases can repair some proper cyclotomic factors; they must be analyzed rather than erased by a generic Haar model.

## 6. Relation to the existing obstruction note

The live @mv2sa note #519467 already proves the coefficient obstruction at t=Hp+1 and obtains a T/log T count with fixed H while retaining small-prime payment. The deduction here is the H-summed positive-density count. It does not independently preserve the growing small-prime carry filter from that note.

However, for the unnormalized fixed polynomial F(t)=t^m-1, after choosing any finite-prime-preparing progression, the theorem above still gives a positive relative bad mass on that same progression. The fixed-polynomial small-prime theorem can then choose its growing cutoff exponent sufficiently small that its exceptional relative density is below half that mass. Subtracting the two sets shows a positive relative density of parameters which pay every prime below that cutoff but still have the displayed unpaid prime above it. This last deduction uses only subtraction of an upper-density bound from an explicitly positive-density subset of the SAME progression; it does not intersect arbitrary thin sets.

## 7. Strong smoothness plus a growing paid range still leaves positive-density failures

Here is a consequence using exactly the fixed-polynomial small-prime theorem already proved in fresh/moving_prime_reduction.md, not a new large-prime estimate.

For every epsilon>0 and every finite initial prime cutoff B0, there are fixed integers m,Q,J>=1 and a positive alpha such that a positive lower proportion of parameters u give

    n=(Q u)^m-1

with all of the following properties:

1. Every prime divisor of n is at most n^epsilon.
2. Every exact prime power p^a dividing n satisfies p^(12a)<n.
3. Every prime p<=n^alpha pays its full denominator valuation in B(n).
4. Every p<=B0 has strict surplus, v_p(n)<v_p(B(n)).
5. Some larger prime divisor p of n is unpaid.

The relative lower parameter density can be taken at least

    (1/2) log(1+1/m).

All parameters are fixed before u tends to infinity. This is a width-one obstruction to sufficiency of the combined smoothness/prime-power/small-prime hypotheses, not a counterexample to the target existence conjecture.

**Proof.** Choose a squarefree primorial m with

    phi(m)/m < min(epsilon,1/13).

Factor t^m-1 as product_{d|m} Phi_d(t). For squarefree m, every phi(d)<=phi(m). Choose Q divisible by 2, every prime <=B0, every prime dividing m, and all prime divisors of the nonzero pairwise resultants of these distinct cyclotomic polynomials. All these choices are finite.

At primes p|Q we have n=-1 mod p. Thus p does not divide n, while the units digit p-1 supplies a carry, so these primes have strict surplus. At a prime p not dividing Q, the full p-power p^a||n lies in a single evaluated cyclotomic factor: a common divisor of two factor values would divide their resultant. Consequently

    p^a <= |Phi_d(Q u)| << u^phi(d) <= u^phi(m).

Since n is asymptotic to Q^m u^m and 12phi(m)<m, this proves p^(12a)<n for all large u. The inequality phi(m)<epsilon m similarly proves n^epsilon-smoothness.

The polynomial G(u)=(Q u)^m-1 is squarefree over Q. Outside primes dividing mQ its roots modulo p are simple, and these are all the relevant exceptional primes. They are already paid by the explicit congruence n=-1 mod p. Therefore the simple-root counting argument of the existing fixed-polynomial theorem applies directly to G, without requiring another progression, and gives

    limsup_{U->infinity} U^(-1) #
      {u<=U : some p<=U^(1/J) has v_p(n)>v_p(B(n))}
      <= m S(J,1),

where S(J,1)<=4/(J 2^J).

Choose fixed J>=2 so large that

    m S(J,1) < (1/2) log(1+1/m),

and put alpha=1/(2mJ). The obstruction theorem above, applied to t=0 mod Q, gives lower relative density at least log(1+1/m) of u with an unpaid prime. Subtract the small-prime failure set on this same u progression. At least half that density remains.

For all u<=U, G(u)^alpha<=U^(1/J) for sufficiently large U, apart from finitely many irrelevant initial parameters. Thus surviving parameters pay every prime <=n^alpha. Their exhibited unpaid prime is necessarily larger. All smoothness and exact-power inequalities hold for every sufficiently large u, so they survive this subtraction unchanged. This proves the claim.

The same corollary can be phrased with a finite-prime-prepared affine progression from the general theorem. Using Q explicitly makes clear why no uniformity in moving polynomial coefficients and no intersection of arbitrary sparse sets is used.

## 8. Bounded independent finite check

The script check_cofactor_obstruction.ts was run with T=1,000,000 and m=1,2,3. It compares prime/H pair enumeration against a separate t-based enumeration using the largest prime factor of t-1; checks injectivity and the exact dyadic ranges; independently compares Kummer carry counting with Legendre factorial valuations; and checks all residue classes for moduli 1,2,3,5,7.

All 542,950 constructed parameters passed, and all 54 residue-class counts agreed. The respective subset counts were 283,079, 158,006, and 101,865. Results are in cofactor_obstruction_checks.json. These finite checks verify the algebraic certificates and counting implementation, not the prime-number-theorem asymptotic or the limiting density constant.
