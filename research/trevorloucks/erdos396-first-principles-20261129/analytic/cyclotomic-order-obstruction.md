# An exact cyclotomic-order and smoothness counterexample

## What this disproves

The facts that a prime has the expected cyclotomic order and lies below the necessary square-root barrier do not guarantee a carry. This example does not disprove Erdős #396 or a sufficiently selective polynomial construction.

Put

    N = 6^105+1,
    p = 271613602977153099649378586566681.

Then

    Phi_210(6) = 71191 p
              = 19336444009546506317138910956268587071,

and the following assertions have independent exact-arithmetic verification:

    p is prime,
    ord_p(6)=210,
    v_p(N)=1,
    v_p(binomial(2N,N))=0,
    every prime divisor of N is smaller than sqrt(2N).

The numerical calculation is not claimed as a Lean theorem. Its primality evidence is a complete recursive Lucas certificate, not a probable-prime test.

## 1. The carry failure is visible in three digits

The exact base-p expansion is

    N = 46354474432876857191429500455534 p
        + 68861782011251443 p^2.

The coefficient at p^0 is zero. Both displayed digits are positive and strictly smaller than p/2. Doubling N therefore creates no carries in base p, so Kummer's theorem gives central-binomial valuation zero. The nonzero coefficient at p proves v_p(N)=1.

The independent verifier also computes the same central-binomial valuation directly from

    sum_{a>=1} (floor(2N/p^a)-2 floor(N/p^a)),

so the digit interpretation is checked against the exact Legendre sum.

## 2. Multiplicative order

Exact modular exponentiation gives:

| Exponent | Residue of 6 to that exponent modulo p |
|---:|---:|
| 210 | 1 |
| 105 | 271613602977153099649378586566680 |
| 70 | 1719070799748422591028658175 |
| 42 | 209616200421221326792819868590055 |
| 30 | 221073919720733357899776 |

The prime divisors of 210 are 2,3,5,7. The table therefore proves the order is exactly 210.

## 3. Every prime factor is below the square-root barrier

The plus-cyclotomic factorization is

    N = product_{d|105} Phi_(2d)(6).

The exact factor values are:

| Cyclotomic index | Degree | Value |
|---:|---:|---:|
| 2 | 1 | 7 |
| 6 | 2 | 31 |
| 10 | 4 | 1111 |
| 14 | 6 | 39991 |
| 30 | 8 | 1950271 |
| 42 | 12 | 2527867231 |
| 70 | 24 | 5527380987932078311 |
| 210 | 48 | 19336444009546506317138910956268587071 |

Every factor is positive. The unit-circle root formula bounds a cyclotomic value at 6 by 7 to its degree. Thus every displayed factor is at most

    7^48 = 36703368217294125441230211032033660188801.

The verifier checks the exact integer inequality

    (7^48)^2 < 2(6^105+1).

Any prime divisor of N divides one of the displayed factors and is no larger than it. Hence all prime factors of N satisfy the claimed square-root bound. Complete factorization of the other seven values is unnecessary for this argument.

## 4. Complete primality certificate and independent verifier

Files:

- order-obstruction-certificate.json: full certificate and source integers.
- certify-order-obstruction.ts: certificate generator.
- verify-order-obstruction.ts: independent verifier.
- order-obstruction-verification.json: concise verification result.

The generator uses bounded factor search and probable-prime tests only to discover candidate factors. No such test is trusted by the verifier.

The verifier recursively certifies every factor in q-1, starting at 2. For each q>2 it checks the complete product q-1 and finds a stored integer g satisfying

    g^(q-1)=1 (mod q),
    gcd(g^((q-1)/r)-1,q)=1

for every distinct prime factor r of q-1. These conditions imply q is prime: modulo any prime ell|q, the order of g contains every prime-power factor of q-1, so q-1 divides ell-1 and hence ell>=q.

There are 26 certified prime nodes and 94 modular checks. The top node uses g=34 and the full factorization

    p-1 = 2^3 · 3 · 5 · 7 · 11 · 127 · 58679
          · 3944510534978438251129.

The verifier has its own recursive modular exponentiation and gcd implementation, ignores the generator's stored residues, and contains no primality-probability routine or factor-search routine. It separately reconstructs all cyclotomic values by exact division, checks their product, the order tests, both valuations, and the global factor bound.

## 5. A structural sign distinction

The exact formal-series calculation in cyclotomic-remainder-probe.ts gives

    (X^105+1)/Phi_210(X)^2
       = P(X)+3/X+O(1/X^2),    P in Z[X], deg P=9.

Integrality of P follows because the divisor is monic. Hence, if p=Phi_210(X)/m is prime and m^2=o(X), then

    N/p^2 = m^2 P(X) + m^2(3/X+O(1/X^2))

has a positive fractional part tending to zero. Also

    N/p^3 = O(m^3 X^(-39)) -> 0.

There is no carry at level 1 because p|N, no carry at level 2 for sufficiently large X, and no carry at any higher level. Thus this conductor has a systematically bad top-prime regime whenever such prime divisors occur. No assertion of their occurrence infinitely often is being made.

The same exact series method gives a different sign for conductor 15015:

    (X^15015+1)/Phi_30030(X)^2
       = an integer polynomial -5850/X + O(1/X^2).

This does provide a carry at level 2 in a suitable small-cofactor regime. The sign can therefore help choose constructions, but neither sign controls all cofactors of arbitrary composite factor values.

The probe computes formal reciprocal-series coefficients by the exact recurrence

    m c_m = -sum_{i=1}^m (m+(j-1)i) q_i c_(m-i)

for Q(X)^(-j), where Q has constant term 1. Every division by m is checked exact. It is a bounded algebraic calculation, separate from the certified numerical counterexample.

## Consequence for the research program

The positive joint construction remains useful: an entire smooth polynomial window can be filtered to pay a growing range of primes. What fails here is the proposed automatic completion by cyclotomic order or by smoothness alone. A successful completion must use additional information about quotient residues, prime cofactors, or their distribution.
