# Constructive attack: the prime-divisor gap in polynomial carry arguments

Status: no proof of the all-width conjecture and no new full-window witness. This work supplies a general Lean-checked polynomial-degree barrier, two Lean-checked finite obstructions, and precise sufficient conditions for carrying a polynomial-factor argument down to an actual prime divisor. No mathematical priority claim is made.

The four Lean source files referenced below are in [`../lemmas/`](../lemmas/).

## What was investigated

Balog and Wooley construct arbitrarily long blocks of n^epsilon-smooth numbers by exponent congruences and cyclotomic factorizations. Their construction supplies prime-size control, but does not itself control the base-prime carries needed by #396. Pure X^g-1 constructions have a structural obstruction at a large prime X-1: the binomial expansion has small digits and therefore no carries. This obstruction, and the analogous symmetric two-factor obstruction, are already formalized in Ben Carman's conditional treatment of #396/#389.

Carman replaces these shapes with

    p^p Y^(2p)+1 = (pY^2+1) L_p(Y) M_p(Y),   p=3 mod 4,

and obtains carries through polynomial division and a fixed fractional quotient. His proof uses Schinzel's Hypothesis H to make all three factor values prime. The point investigated here is whether generic composite or almost-prime values could replace that requirement.

They cannot be substituted merely because each whole factor has a carry. A composite radix is not a prime radix, and division by a cofactor both changes the fractional quotient and magnifies the relative error.

## General cyclotomic remainder barrier

`Constructive396CyclotomicDegreeBarrier.lean` proves that if

    a*X^g+b=Q*F^j+R,   b>=0,   deg R<g,   leadingCoefficient(R)<0,

then `(j-1)*deg F<=deg R`; hence `j*deg F<=2*deg R` for j>=2. Applying the Euler operator `g-X*d/dX` produces a nonzero polynomial of degree at most deg R divisible by F^(j-1).

This prevents a higher-power negative remainder from lowering the prime-carry threshold below the square-root-of-factor scale. For monic integer F, the equality case j=2 also fails to pay its smallest prime divisor whenever F(y) is composite and y is sufficiently large: the leading-coefficient constant gives `2*abs(R(y))>F(y)`. The failed sufficient test here uses p^j with the same j as F^j; multiplicity-aware tests at p^(j*v_p(F(y))) are outside this corollary. Other carry mechanisms and an independent treatment of smaller primes remain possible. See `cyclotomic-degree-barrier.md` for the exact argument and scope.

## Finite Lean certificates

### Elementary p=3 example

Use the elementary p=3 factorization

    27Y^6+1=(3Y^2+1)(3Y^2-3Y+1)(3Y^2+3Y+1).

At Y=591, set

    N=3(27Y^6+1)/28=123268432318777083.

Then

    q0=(3Y^2+1)/28=37423,
    L=1046071=13*67*1201,
    M=1049617=19*55243,
    N=3*q0*L*M.

All three polynomial-factor bases have a carry:

    q0^3 <= 2*(N mod q0^3),
    L^2 <= 2*(N mod L^2),
    M^2 <= 2*(N mod M^2).

Nevertheless, the prime 55243 divides N and

    v_55243(binomial(2N,N))=0.

The relevant remainders are 0, 1,418,805,969, and 29,155,159,591,066 at prime-power levels 1, 2, and 3; each is below half its modulus, while level 4 exceeds 2N. Thus N does not divide its own central binomial coefficient.

`Constructive396AurifeuillianBarrier.lean` proves the exact identity, all three carry inequalities, primality, divisibility, zero valuation, and the final nondivisibility. It passes Lean 4.33.1 with warnings as errors; audited exports use only `propext`, `Classical.choice`, and `Quot.sound`.

Scope: these toy parameters p=3 and modulus 28 do not satisfy every hypothesis in Carman's full construction (in particular p exceeds neither the modulus nor his full threshold). This is an exact counterexample to the generic composite-base-to-prime-divisor transfer, not a refutation of his conditional theorem or every possible weakening of its hypotheses.

### A larger example with p greater than the modulus

For p=11, modulus 10, and Y=1183, put

    N=12658335545524363027917077428339202252443263153999009930508408906833738137163798.

The Aurifeuillian factors are

    q0=1539438,
    L=863860756168013726245113002399739353,
    M=865322449114742730556065188796113887,
    10*N=11*(11^11*1183^22+1)=10*11*q0*L*M.

Again q0^3, L^2, and M^2 each give a whole-factor carry. However, the prime

    q=73419999610159159

is a divisor of L (with cofactor 11766014175359392367), and its central-binomial valuation at N is zero. `Constructive396AurifeuillianPrimeDivisor.lean` checks the entire finite statement, including a Lucas primality certificate and the Kummer carry count. The modular exponentiation and Lucas helpers are adapted with attribution from @Salofe's accepted width-18 proof.

This example meets p>modulus, but it still does **not** satisfy Carman's additional modulus>4*y^4 and Hensel setup. Thus neither finite example is a counterexample within his full admissible family. Their scope is the invalid generic inference from whole-factor carries to the carries of every prime divisor.

## Correct cofactor criteria

Suppose a whole polynomial factor F equals p*t. Write

    a*t^2 = m*q+u,   0 <= u < m.

For a nonnegative error, assume

    m*N = a*(p*t)^2+R,
    m <= 2*u,
    R < (m-u)*p^2.

Then

    p^2 <= 2*(N mod p^2).

For a negative error, assume

    m*N+R = a*(p*t)^2,
    m <= 2*u,
    2*R <= (2*u-m)*p^2.

The same carry conclusion follows. These are `Constructive396.cofactor_square_carry` and `Constructive396.cofactor_square_carry_negative` in `Constructive396CofactorTransfer.lean`, checked with warnings as errors and only the standard three axioms. The arithmetic lemmas work for any positive radix p; primality is needed when converting a carry into a central-binomial valuation through Kummer's theorem.

The relevant residue is **a*t^2 modulo m**, rather than a modulo m. The error is measured against **p^2**, rather than F^2.

In the finite counterexample, the M factor has t=19, a=3132912 and a*t^2 mod 28=24, so its residue is favorable. The negative error R=33516370044 is too large: 2R=67032740088 exceeds (2*24-28)*55243^2=61035780980. The failure is concrete, not just a missing generic estimate.

If F(X) has degree d and the polynomial-division error is O(X^(2d-1)), then its size relative to p^2 is O(t^2/X). Consequently, a uniform asymptotic carry argument with a fixed margin works for t=o(sqrt(X)), provided the modified residue stays in the favorable half. This is a derived sufficient threshold, not a new theorem about the distribution of prime factors of polynomial values. Merely knowing a value has a bounded number of prime factors does not give that cofactor bound.

The file also proves two general bounds on cofactors. `Constructive396.composite_large_cofactor` says that a composite integer F>=2 has a prime divisor q with F<=(F/q)^2. Its contrapositive, `Constructive396.small_cofactors_force_prime`, says that if every prime-divisor cofactor is at most b and b^2<F, then F is prime. These show why imposing the small-error cofactor threshold on **every** prime divisor simply recovers primality in the high-degree construction; an independent higher-carry argument for the remaining prime factors would still be needed.

See `conditional-gap.md` for the written leading-error calculation and its precise limits.

## Reproduce

In the existing pinned formal-conjectures environment, copy in the four Lean files and run:

    lake env lean -DwarningAsError=true Constructive396AurifeuillianBarrier.lean
    lake env lean -DwarningAsError=true Constructive396CofactorTransfer.lean
    lake env lean -DwarningAsError=true Constructive396AurifeuillianPrimeDivisor.lean
    lake env lean -DwarningAsError=true Constructive396CyclotomicDegreeBarrier.lean

The TypeScript script uses exact BigInt arithmetic and trial division to inspect twenty values of Y=588t+3. It is a finite diagnostic, not an asymptotic claim:

    bun aurifeuillian-cofactor-check.ts

Latest successful terminal receipts, all with warnings as errors:

- `job-d00343c7c158bc994c3f701ae6b78304`: `Constructive396AurifeuillianBarrier.lean`, 2.7 seconds.
- `job-20be9bd86b50e7484e755814773bc634`: all four exports of `Constructive396CofactorTransfer.lean`, 5.3 seconds.
- `job-46ece5be3e40c86b7f03da58f53d1736`: `Constructive396AurifeuillianPrimeDivisor.lean`, 3.18 seconds.
- `job-39cbabf43970c0cc1604b131aec150b8`: all four exports of `Constructive396CyclotomicDegreeBarrier.lean`, 3.066 seconds.

The pinned checker is Lean 4.33.1 with Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. Each audited theorem has only `propext`, `Classical.choice`, and `Quot.sound` among its axioms.

## Remaining constructive obstacle

A full proof still needs a family of arbitrary consecutive length whose actual prime divisors simultaneously satisfy the needed carry conditions. Known small-prime CRT classes and smoothness bounds do not fill this gap. The cofactor criteria explain what would need to be controlled if one tries to replace the prime-value assumption by a weaker condition. No repeated neighborhood scan was launched: the team's recent exhaustive searches already covered those families extensively.

Primary references:

- Balog and Wooley, On strings of consecutive integers with no large prime factors: https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf
- Carman's conditional proof and formalization, inspected at commit `e16ea877bb29654c3a0b05621089cc9612159905`: https://github.com/benthecarman/erdos-389-396-hypothesis-h/tree/e16ea877bb29654c3a0b05621089cc9612159905
- Dehorty's search, small-prime barrier, and explicit trust boundary: https://github.com/jdehorty/erdos396
