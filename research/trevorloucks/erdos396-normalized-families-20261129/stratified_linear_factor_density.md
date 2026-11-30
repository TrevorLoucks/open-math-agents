# A stratified first moment for a linear factor with negative quadratic coefficient

Date: 2026-11-29 (America/Chicago).
Status: written theorem and proof for independent review. No Lean formalization or Erdős 396 solution is claimed. This strengthens the fixed-cut results in the companion notes.

## 1. Statement

Let

    N(y)=i+A1*y+A2*y^2+...+Ad*y^d in Z[y],

where d>=3, i>=0, A1!=0, A2<0, and Ad>0. Define

    a=#{k in {2,...,d-1}: Ak!=0},
    b=d-2-a,

so b counts the missing intermediate coefficients; a>=1 and 0<=b<=d-3.

Put

    I(z)=integral_z^infinity 2^(-floor v) dv/v,
    L_d=4 I(3d/2)-2 I(2d).

For every epsilon>0 there is a fixed positive integer Q such that

    limsup_(T->infinity)
      #{1<=y<=T : y=1 mod Q, y does not divide B(N(y))}
      / #{1<=y<=T : y=1 mod Q}
    <= 2^b L_d+epsilon,                                    (1)

where B(n)=binom(2n,n). Finitely many y with N(y)<0 are omitted.

The simpler bound

    2^b L_d
      <= 8*2^b E1((3d/2)log2)
      <= [16/(3d log2)] 2^(b-3d/2)                         (2)

also holds, where E1(z)=integral_z^infinity exp(-v)dv/v. Since b<=d-3,

    2^b L_d <= [2/(3d log2)] 2^(-d/2).

The theorem concerns one displayed linear factor y of N(y)-i. It does not assert that N(y)-i, or all shifted rows, divides B(N(y)).

Q, the polynomial, and epsilon are fixed before T tends to infinity. In particular the statement does not use a modulus varying with T.

## 2. The deterministic large-prime range

For p|y, put y=pH. Modulo p^3,

    N(y)=i+A1*y+A2*y^2 mod p^3.

Let R(y)=i+A1*y+A2*y^2. Because A2<0, R(y)<0 for all sufficiently large y, and |R(y)|<=C_N T^2 for y in (T/2,T], with C_N fixed.

Hence if p>K_N T^(2/3), for a suitable fixed K_N,

    -p^3/2<R(y)<0.

The canonical residue is p^3+R(y), so p|B(N(y)) by the carry identity

    v_p B(n)=#{j>=1 : 2(n mod p^j)>=p^j}.                   (3)

This statement only supplies one carry. The density argument will discard the arbitrarily small tail of parameters having a repeated prime factor outside a fixed finite set.

## 3. The phase vector on a fixed prime-exponent band

Fix a closed band

    0<u0<u1<2/3

that does not contain 1/2 or any number d/j with j an integer. For p in (T^u0,T^u1], consider y in (T/2,T] with y=1 mod Q and p|y.

Write y=pH. The fixed progression puts H in one class H0 mod Q. Substitute H=H0+Qv and translate the integer v interval to start at zero. Its length is

    V=T/(2Qp)+O(1).

Define the fixed integer

    J=floor(d/u1).

Because the band avoids the jump points, J=floor(d/u) throughout the band. Also J>d.

Use the following selected cuts:

    S_low={k+1:2<=k<=d-1, Ak!=0},
    S_high={d+1,...,J}.

If u1<1/2, include cut 2 as well. The number of cuts is therefore

    r(u)=a+floor(d/u)-d+1_{u<1/2}.                           (4)

At a cut j<=d, remove the integer terms in N(pH)/p^j and write

    P_j(H)=i/p^j+sum_(k=1)^(j-1) Ak H^k/p^(j-k).

At a cut j>d, use the entire polynomial

    P_j(H)=i/p^j+sum_(k=1)^d Ak H^k/p^(j-k).

### Leading-coefficient check

Take any fixed nonzero integer frequency vector on the selected cuts.

If no nonzero frequency uses a cut above d, let j be the highest selected index. Its phase has degree k=j-1 and leading coefficient

    h_j Ak Q^k/p.

For j>=3 this degree is at least 2 and

    V^k/p >>_Q T^(k-(k+1)u1) -> infinity,

because u1<2/3<=k/(k+1).

If j=2, degree is one and

    V/p >>_Q T^(1-2u1) -> infinity,

since cut 2 is included only below 1/2.

If some nonzero frequency uses a cut above d, let j0 be the highest such index. The phase has degree d and leading coefficient

    Ad Q^d *
      (h_(j0)+h_(j0-1)p+...+h_(d+1)p^(j0-d-1))
      / p^(j0-d).

For sufficiently large p this fraction has reduced denominator exactly p^(j0-d), since h_(j0) is a fixed nonzero integer and p does not divide AdQ. Moreover

    V^d / p^(j0-d)
       >>_Q T^d/p^j0
       >= constant*T^(d-u1*j0) -> infinity,                (5)

because j0<=J and the band avoids equality u1=d/J.

### Inverse Weyl estimate

If the normalized exponential sum of one of these phases did not tend uniformly to zero, the inverse Weyl estimate would supply a bounded positive integer q such that q times its leading coefficient is O(V^(-degree)) from an integer.

For large p the denominator remains a positive power of p after multiplication by q. The distance is at least its reciprocal. The preceding divergence rules this out.

The torus Weyl criterion, using continuous upper and lower approximations to the boundary of [0,1/2)^(r(u)), therefore gives the uniform no-carry proportion

    2^(-r(u))+o(1)                                          (6)

on the progression for this selected p.

No joint distribution of different primes is used.

## 4. Sum the middle range without a factor-count loss

On a band where r(u) is constant, the number of parameters with p|y and with no carry anywhere is at most

    (2^(-r(u))+o(1)) T/(2Qp)+O(1).

The o(1) is uniform in p. Summing by the reciprocal-prime asymptotic, the relative upper mass is

    2^(-r(u)) log(u1/u0)+o(1).                              (7)

Fix alpha>0. Only finitely many jump points d/j lie in [alpha,2/3]. Cover the interval excluding arbitrarily small neighborhoods of those points and of 1/2 and 2/3 by finitely many closed bands of the form above.

On the omitted neighborhoods use the trivial count for p|y. Their relative mass tends to the sum of their logarithmic lengths and can be made arbitrarily small. The strip between T^(2/3-delta) and K_N T^(2/3) is handled in the same way, while section 2 handles all larger primes.

Consequently the relative upper mass from unpaid primes p>T^alpha is at most

    integral_alpha^(2/3)
      2^(d-a-floor(d/u)-1_{u<1/2}) du/u.                    (8)

The integration is the limit of finitely many valid estimates. Its use does not invoke a phase vector whose dimension grows with T.

As alpha decreases to zero, changing variable v=d/u gives

    2^(d-a-1) integral_(2d)^infinity 2^(-floor v)dv/v
      +2^(d-a) integral_(3d/2)^(2d)2^(-floor v)dv/v

    =2^(d-a-2) [4 I(3d/2)-2 I(2d)]
    =2^b L_d.                                              (9)

## 5. Small-prime tail and choice order

Choose a fixed P0>2i and ensure Q contains every prime at most P0 and every prime divisor of A1. Primes dividing Q cannot divide y on y=1 mod Q.

For any remaining p, the polynomial

    f_p(H)=(N(pH)-i)/p

is a bijection modulo p^K for every K, because modulo p it is A1H and its derivative is A1, a unit. The restriction H=H0+Qv preserves this bijection.

Since p>2i, the least digit i is below half. Absence of all carries forces each of the next K digits to lie in {0,...,(p-1)/2}. With

    K=floor(log T/(2log p)),

the count for this p in the dyad is at most

    [T/(2Qp)] ((p+1)/(2p))^K + p^K.                        (10)

For p<=T^alpha, the summed rounding error is O(T^(1/2+alpha))=o(T), provided alpha<1/2.

For fixed P0 put b0=(1+1/P0)/2 and c0=log(1/b0)>0. Prime reciprocal asymptotics and partial summation give relative upper mass at most

    b0^(-1) integral_0^alpha exp(-c0/(2u)) du/u.             (11)

This tends to zero as alpha decreases to zero, even with any fixed sufficiently large P0. The integrability at zero follows from exponential decay in 1/u; it can also be obtained by decomposing into bands whose exponent lengths decrease geometrically.

The order of choices can be made explicit:

1. Fix N(y) and epsilon.
2. Choose alpha>0 sufficiently small that (11) is below a prescribed part of epsilon, using, for example, the uniform bound b0<=2/3 for P0>=3.
3. Choose P0 sufficiently large to handle repeated-prime loss below, and include the finite coefficient and offset exceptions. Increasing P0 only decreases (11).
4. Fix Q as above.
5. Use finitely many exponent bands, then let T tend to infinity.
6. Shrink the finitely many boundary neighborhoods.

All choices precede the T limit. Thus neither Q nor the phase dimension grows with the parameter.

## 6. Repeated factors and complete divisibility by y

Discard y divisible by p^2 for some p>P0. On y=1 mod Q, each such congruence occupies one class modulo p^2. Summing up to sqrt(T) gives relative upper density at most

    sum_(p>P0)1/p^2 <= 1/(P0-1),

with O(Q/sqrt(T)) rounding error.

Outside this set y is squarefree, and its prime divisors avoid the fixed exceptional set. Every such p satisfies v_p(N(y)-i)=v_p(y)=1 because p does not divide A1. If y fails to divide B(N(y)), at least one of its primes has no carry, so sections 2–5 cover the failure.

The squarefree cleanup uses the linear parameter y. It makes no claim about squarefree values of an arbitrary nonlinear polynomial.

The arguments hold on every sufficiently large dyad; dyadic summation preserves the same prefix upper density. This proves (1).

## 7. Explicit evaluation and a simple upper bound

For z>0, write K=floor z. Then

    I(z)=2^(-K) log((K+1)/z)
       +sum_(k=K+1)^infinity 2^(-k) log((k+1)/k).           (12)

For an integer z=K the first term is the complete k=K interval, as required.

After truncating the sum at k=N, the omitted tail is at most

    2^(-N)/(N+1),

since log(1+1/k)<=1/k.

Also 2^(-floor v)<=2 exp(-v log2), giving

    I(z)<=2E1(z log2).

Dropping the negative term in L_d yields

    L_d<=8E1((3d/2)log2)
       <=[16/(3d log2)]2^(-3d/2),

which proves (2).

These numerical or elementary upper bounds are not needed for the limiting argument.

## 8. The normalized odd-power family

For positive integers c,M, i>=0, and odd g>=3, let

    N(y)=i+c((My-1)^g+1)/M.

Its integer coefficients are

    Ak=c*(-1)^(k+1) binom(g,k) M^(k-1).

Thus A1=cg!=0, A2<0, Ag>0, and none of the intermediate coefficients vanish. Here b=0, so the failure density for y|B(N(y)) on a suitable fixed progression is at most

    L_g+epsilon
      <=[16/(3g log2)]2^(-3g/2)+epsilon.                    (13)

For c=M=1 and i=0, put X=y-1. This says that the factor X+1 of X^g+1 is paid on all but L_g+epsilon of the parameters in X=0 mod Q.

This provides an explicit exponentially decaying one-factor estimate for a structurally favorable family. It does not assume a conjectural prime-value theorem.

## 9. Scope of the gain

The theorem is conditional on no unproved analytic conjecture: its external analytic inputs are inverse Weyl and ordinary prime counting. It remains a written theorem awaiting review, not a kernel-checked statement.

It does not prove Erdős 396. In the current multirow construction the displayed variable X is A*t^Gamma, so y=(A*t^Gamma+1)/M runs through a sparse polynomial subsequence. For primes larger than t, the cofactor (A*t^Gamma+1)/p is not an interval variable. The equidistribution proof above cannot simply be restricted to that subsequence.

The remaining nonlinear factors are likewise not covered. No positive-density intersection with an arbitrary thin subsequence is asserted.

## Sources and credit

- Terence Tao, Equidistribution for multidimensional polynomial phases, 6 August 2015, Corollary 5 (inverse Weyl):
  https://terrytao.wordpress.com/2015/08/06/equidistribution-for-multidimensional-polynomial-phases/
- Terence Tao, 254B Notes 1: Equidistribution of polynomial sequences in tori, 28 March 2010, Proposition 1 (Weyl criterion):
  https://terrytao.wordpress.com/2010/03/28/254b-notes-1-equidistribution-of-polynomial-sequences-in-torii/
- Kiran Kedlaya, Analytic Number Theory, Theorem 4.12, for PNT and reciprocal-prime consequences:
  https://kskedlaya.org/ant/chap-primes-in-ap.html
- Carl Pomerance, Divisors of the middle binomial coefficient, for the carry identity:
  https://math.dartmouth.edu/~carlp/catalan5.pdf

The cofactor-Weyl application was developed in the phase_geometry lane; root supplied the sharp exponent stratification and helped check the limiting choices. No claim of mathematical priority is made.

## 10. A matching unavoidable component for normalized odd plus powers

For the family in section 8, A1=cg>0 and every intermediate coefficient is nonzero. Define

    D_g=4[I(3g/2)-I(2g)]>0.

In every fixed arithmetic progression of y, the set of parameters possessing a prime

    p>sqrt(y),   p|y,   v_p B(N(y))=0

has relative natural density exactly D_g. In particular the failure density for the linear factor is at least D_g on every fixed progression, regardless of its finite-prime preparation.

Here are the additional arguments beyond the upper bound.

Work first on y in (T/2,T] and a closed exponent band 1/2<u0<u1<2/3 avoiding the thresholds g/j. Let J=floor(g/u) on that band.

- The first cut cannot carry because N(y) mod p=i<p/2 for large p.
- At the second cut, the fractional part is (i+A1*y)/p^2. It is positive and tends uniformly to zero because A1>0 and u0>1/2. Thus the second cut cannot carry.
- Cuts 3,...,J are jointly equidistributed by section 3.
- At j=J+1, one has N(y)/p^j=O(T^(g-u0*(J+1)))=o(1), since u0>g/(J+1). All higher cuts are smaller. Hence none can carry.

Consequently no carry anywhere is equivalent, apart from the negligible boundary count already controlled, to all selected cuts 3,...,J lying below one half. The exact proportion is 2^(-(J-2))+o(1).

A parameter y<=T has at most one prime divisor p>sqrt(T). Thus summing these band counts is disjoint, and gives an asymptotic rather than merely a union bound.

Exhaust the interval (1/2,2/3) by finitely many bands, shrinking the omitted neighborhoods; their total contribution is bounded by their logarithmic lengths. The deterministic certificate removes p>K_N T^(2/3). The constant-factor strips at sqrt(T) and at K_N T^(2/3) have o(T) parameter mass by the reciprocal-prime estimate. Replacing sqrt(T) by sqrt(y) within the dyad therefore changes o(T) parameters.

The resulting relative dyadic density is

    4 integral_(1/2)^(2/3) 2^(-floor(g/u))du/u
      =4[I(3g/2)-I(2g)].

Dyadic summation gives the same natural density on prefixes.

Since p>sqrt(y), p^2 cannot divide y. For large p, p does not divide cg, so v_p(N(y)-i)=1. Each selected prime is therefore an actual unpaid row demand.

### Comparison with the upper bound

The prepared upper bound from section 8 is

    L_g = D_g + 2 I(2g).

For odd g tending to infinity,

    D_g ~ L_g ~ (4 sqrt(2)/g) 2^(-3g/2).                    (14)

To verify the asymptotic, let K=floor(3g/2)=3g/2-1/2. Formula (12) and dominated convergence give

    K*2^K I(K+1/2) -> 1/2+sum_(j>=1)2^(-j)=3/2.

Thus I(3g/2)~(1/g)2^(-K)=(sqrt(2)/g)2^(-3g/2), whereas I(2g) is exponentially smaller.

The lower bound is an unavoidable component in every fixed progression. The upper bound requires the suitable finite-prime preparation of the theorem. No assertion that every unprepared progression has total failure density asymptotic to (14) is made.

This does not obstruct finding a successful parameter. It shows that the favorable plus family still has a small, explicitly measured failure set, and that the first-moment cost has the right exponential scale.

### An optimized-progressions quantity without assuming total density exists

For the unnormalized odd-plus family, define

    delta_g = inf_(Q>=1, R mod Q)
      limsup_(T->infinity)
        #{1<=X<=T : X=R mod Q, X+1 does not divide B(X^g+1)}
        / #{1<=X<=T : X=R mod Q}.

The exact selected-event density gives D_g<=delta_g for every progression. The upper theorem, with an arbitrarily small epsilon and its corresponding fixed Q, gives delta_g<=L_g. Hence

    D_g <= delta_g <= L_g,
    delta_g ~ (4 sqrt(2)/g) 2^(-3g/2)

as odd g tends to infinity.

The infimum need not be attained. Existence of a natural density for the complete failure set is not assumed.

## 11. Bounded exact diagnostics

The companion linear_plus_checks.ts and linear_plus_checks.json verify:

- 26,568 parameter choices for the full-multiplicity block lemma in the companion note; 429 satisfy the exact certificate and all 852 asserted carry cuts pass direct residue and valuation checks.
- 36 p-adic permutation instances covering 7,592 residue classes.
- 5,250 exact identities for cut phases, including cuts above the polynomial degree.
- A concrete failure outside the guaranteed band: X=20, g=3, p=7, n=8001 has v_p(n)=1 and v_p B(n)=0.
- Finite joint-cut histograms for g=5 and p=101,211,401,809.

The script also prints floating-point approximations to L_g and the simpler upper bound. Its stated geometric tail bound concerns truncation of the series only, not floating-point rounding. None of these finite checks establishes the limiting Weyl argument or prime-density asymptotics.
