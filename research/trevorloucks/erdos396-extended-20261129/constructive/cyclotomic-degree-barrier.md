# Degree barrier for the direct negative-remainder carry method

Status: a general algebraic barrier, not a disproof of Erdős #396 and not an exclusion of other carry mechanisms. The degree statements below are checked in Lean. The asymptotic interpretation is written mathematics. No priority claim is made.

## Exact theorem

Let F,Q,R be polynomials over the rationals, let a,b be rational numbers with b>=0, and let g,j be nonnegative integers. Suppose

    a X^g + b = Q F^j + R,
    deg R < g,
    leadingCoefficient(R) < 0.

Then

    (j-1) deg F <= deg R.

In particular, for j>=2,

    j deg F <= 2 deg R.

Neither cyclotomicity nor monicity of F is needed for these two degree statements.

The proof is elementary. Put T=a X^g+b-R=QF^j and apply the Euler differential operator g-X*d/dX. Both T and X*T' are divisible by F^(j-1), so

    S = g(b-R)+X R'

is divisible by F^(j-1). The polynomial S is nonzero: if r=deg R>0, its leading coefficient is (r-g)*leadingCoefficient(R)>0; if r=0, its constant coefficient is g*(b-R)>0. In either case deg S<=deg R. Divisibility gives the claimed inequality.

The theorem includes a=1,b=1 as a corollary. It also directly covers nonmonic binomials such as p^p*Y^(2p)+1, positive scalar multiples, and monomial substitutions. The resulting degree ratio is unchanged under monomial substitution.

## Why this blocks the proposed exponent improvement

For an actual prime p dividing the integer F(y), suppose that F(y), Q(y), and R(y) are all integers (as in division of an integer polynomial by a monic integer polynomial). An identity

    N = Q(y) F(y)^j + R(y),
    -p^j/2 < R(y) < 0

forces a carry modulo p^j. Integrality of Q(y) is essential here; the algebraic theorem over the rationals does not by itself supply that hypothesis. This argument is independent of the complementary factor F(y)/p. However, its sufficient size condition is

    p^j > 2*abs(R(y)).

If d=deg F and r=deg R, the exponent threshold is p greater than a constant times y^(r/j). The theorem forces

    r/j >= (1-1/j)*d >= d/2.

Thus increasing j cannot push this direct negative-remainder test below the square-root-of-factor scale. For j>2 the exponent bound is strictly above d/2 when d>0.

There is a necessary constant check at equality. Suppose F is monic with integer coefficients, R is the integer remainder, and j=2,r=d. Since its leading coefficient is a negative nonzero integer,

    2*abs(R(y))/F(y) -> 2*abs(leadingCoefficient(R)) >= 2.

Therefore, for sufficiently large y, 2*abs(R(y))>F(y). Every composite positive integer F(y)>=2 has a prime divisor p<=sqrt(F(y)); that prime satisfies p^2<=F(y)<2*abs(R(y)), so the direct remainder test fails for it. For j>2 the same failure follows from the strict degree gap. This only says that the sufficient test with prime-power exponent j, equal to the polynomial-division power, cannot pay every prime divisor of a composite factor; it does not say that the small prime has no carry at another level. If p^e divides F(y), the identity is also divisible modulo p^(e*j), and a multiplicity-aware argument may use that higher level. Such a variant for prime-power polynomial values is not excluded by this corollary. There is nevertheless a related written bound: if F(y) has at least two distinct prime divisors, one full prime-power component P=p^e dividing F(y) satisfies P<=sqrt(F(y)). The same exponent and leading-coefficient comparison then gives P^j<2*abs(R(y)) eventually. Thus this multiplicity-aware version also cannot pay every component by these direct tests unless the factor value is a prime power; an independent carry argument may still pay a component that this test misses.

## Relation to the cyclotomic proposal

For odd g and a divisor e|g, Carman's plus-cyclotomic construction uses F=Phi_(2e). His j=3 proof for proper divisors with phi(e)/e>2/3 has a negative remainder of degree 2e. Consequently its explicit prime threshold is at least y^(2e/3), rather than a threshold smaller than y^(phi(e)/2).

The general degree theorem shows that a specially chosen higher power or additional cyclotomic cancellation cannot reverse that exponent inequality within the same negative-remainder method. It is stronger than checking a list of g,e,j, because no coefficient search is needed.

Combining these large-prime tests with an independent argument for smaller primes remains possible in principle. Such an argument must treat primes of size up to a positive power of the polynomial factor. In a thin high-degree Balog–Wooley parameter family, that range can be far larger than the parameter interval itself; ordinary counting on root progressions does not automatically cover it. This is an analytic gap, not a consequence of the formal degree theorem.

## Lean artifacts and receipt

`Constructive396CyclotomicDegreeBarrier.lean` exports:

- `Constructive396.negative_binomial_remainder_degree_barrier`;
- `Constructive396.negative_binomial_remainder_half_degree_barrier`;
- `Constructive396.negative_remainder_degree_barrier`;
- `Constructive396.negative_remainder_half_degree_barrier`.

It passes Lean 4.33.1 with `-DwarningAsError=true`, pinned Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. Latest successful receipt: `job-39cbabf43970c0cc1604b131aec150b8`, 3.066 seconds. All four exports use only `propext`, `Classical.choice`, and `Quot.sound`.

Primary source for the motivating cyclotomic construction: Ben Carman, `PAPER_389_396.md`, section 2.1, inspected at commit `e16ea877bb29654c3a0b05621089cc9612159905`:
https://github.com/benthecarman/erdos-389-396-hypothesis-h/blob/e16ea877bb29654c3a0b05621089cc9612159905/PAPER_389_396.md
