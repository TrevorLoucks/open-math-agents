# Reframing the first use of Hypothesis H

## Status and scope

This work does **not** prove Erdős #396, and does not remove the remaining simultaneous polynomial-prime-value hypothesis. It identifies a more permissive version of the Balog–Wooley/Aurifeuillian construction in which the fixed coefficients need not be prime. The replacement has a precise unresolved finite algebraic condition: the two top Gauss factors for every composite conductor must have suitable quotient residues simultaneously.

There are three different assurance levels here:

- `PeriodicCoefficientCarry.lean` contains four kernel-checked unconditional theorems. The strongest pays any prescribed power of a prime from one explicit periodic congruence. The local check used Lean 4.33.1 with warnings as errors; its four axiom audits contain only `propext`, `Classical.choice`, and `Quot.sound`.
- The modulus construction, elementary coefficient sieve, ramification/Capelli argument, and proper-factor carry argument below are written mathematics. They are not claimed to have been formalized in this package.
- The composite-conductor quotient calculations are exact finite computations. They check identities and residue bands, not general existence, prime values, or the original conjecture.

The starting conditional construction is Ben Carman's exposition and Lean repository, pinned in the preceding research phase at `e16ea877bb29654c3a0b05621089cc9612159905`:

https://github.com/benthecarman/erdos-389-396-hypothesis-h/blob/e16ea877bb29654c3a0b05621089cc9612159905/PAPER_389_396.md

## 1. An unconditional periodic inverse carry theorem

Let M≥2, 0<a≤M/2, and c≡a (mod M). Suppose q≡1 (mod M), c<q, and

    M n ≡ c (mod q).

Then the canonical residue is exactly

    n mod q = ((M−a)q+c)/M.

The numerator is divisible by M because q≡1 and c≡a. It lies between 0 and Mq because 0<a and c<q. Its double is at least Mq because 2a≤M. Hence

    q ≤ 2(n mod q).

For q=p^e this is a genuine base-p carry at level e. No primality of c is involved.

Now let p be prime, gcd(p,M)=1, and let h≥0. Put

    E=(c+h)φ(M).

If

    M n ≡ c (mod p^E),

with the congruence interpreted as the canonical equality `(M*n) mod p^E = c`, then the h distinct levels

    e_i=(c+i+1)φ(M),   0≤i<h,

all give carries. Euler's theorem gives p^e_i≡1 (mod M), and e_i>c gives p^e_i>c. Thus

    p^h | binom(2n,n).

This is the strongest theorem in the Lean file, `prime_power_dvd_of_periodic_coefficient`.

For a family M N=C X^g+c, it is enough to make C divisible by the required prime powers. For a fixed composite coefficient c, do this separately for every p|c with h=v_p(c). This pays all of c. The exponent choices in a Balog–Wooley CRT construction can be increased arbitrarily within their existing congruence classes, so they can meet these additional lower bounds.

The statement is deliberately about fixed coefficients. It does not control the new prime divisors of polynomial values as X varies.

## 2. A simple simultaneous modulus design

Choose an integer R≥3 and put

    B=24 ∏_{5≤p≤R, p prime} p,    y=B−1.

Then y≡3 (mod4), gcd(y,6)=1, and every prime dividing φ(B) already divides B. Define

    s=3(y²−1)/8,
    u ≡ s/2 (mod y),  0≤u<y,
    t = y s + y² u  (mod y³),

and choose a positive representative, increasing t by y³ if necessary. The binomial expansion gives

    B^t ≡ 1+s y² (mod y⁴).

Indeed t=yv and, modulo y⁴,

    (1+y)^(yv) ≡ 1+v y²−(v/2)y³,

where division by2 is interpreted modulo y². The terms of degree at least4 vanish; the degree3 term vanishes modulo y⁴ because gcd(y,6)=1. Taking v≡s+(s/2)y (mod y²) proves the displayed congruence. Equivalently, LTE gives order y³ for 1+y modulo y⁴.

Set M=B^t, increasing t by a multiple of y³ until M>4y⁴, and define

    a=(M−1)/y².

Then a is an integer, gcd(a,M)=1, ay²≡−1 (mod M), and 0<a<M/2. This lower-half condition is exactly what the periodic coefficient theorem needs.

The two prime-conductor Aurifeuillian quotient residues also lie in the upper half. Put

    H=(M(3y²+8)−8)/(4y⁴).

The congruence defining M makes H an integer. Direct reduction gives

    2a²(1+y) mod M = M−(y+1)H,
    2a²(1−y) mod M = M/2+(y−1)H.

Both are strictly between M/2 and M. The key bound is

    (y+1)(3y²+8) < 2y⁴,

whose positive difference is

    (y−3)(2y³+3y²+6y+10)+22.

Finally, every prime dividing φ(M)=B^(t−1)φ(B) divides M. Thus **any** coefficient coprime to M is automatically coprime to φ(M). The original auxiliary requirement that coefficient primes exceed M is unnecessary for this purpose.

Root independently checked the modular exponent and band formula for B=24,120,840,9240,120120,2042040. It also materialized M=24^8257 (11,397 decimal digits) and checked both residues exactly. Those checks are in `modulus-independent-check.ts` and its JSON output.

## 3. Squarefree, pairwise-coprime, high-totient coefficients exist unconditionally

Fix L and take R>8L in the preceding construction. Consider

    d_j(T)=a+M(T+j),   0≤j<L.

Every d_j is 7 modulo8, has no prime factor ≤R, and is coprime to φ(M). Two distinct d_i,d_j are coprime: any common prime divides j−i, hence is ≤L, but no such prime divides either coefficient.

There are infinitely many T for which every d_j is squarefree and

    φ(d_j)/d_j > 2/3.

Here is an elementary density argument, with M fixed. For a prime p>R, exactly one residue class T modulo p² makes p²|d_j(T). Summing its count over T<X gives at most

    X Σ_{p>R}1/p² + O_M,L(√X)

squarefree failures for one row. Also

    (1/X) Σ_{T<X} Σ_{p|d_j(T)} 1/p
        ≤ Σ_{p>R}1/p² + O_M,L(log X/X).

The second estimate follows by counting the single residue class modulo p and using the ordinary harmonic-series bound for the error. Markov's inequality makes the upper density of rows with Σ_{p|d_j}1/p≥1/3 at most 3Σ_{p>R}1/p². A union bound over L rows therefore costs at most

    4L Σ_{p>R}1/p² < 4L/R < 1/2.

For the remaining T, the product inequality ∏(1−1/p)≥1−Σ1/p gives the claimed totient bound. This uses no conjecture about prime tuples.

## 4. The Balog–Wooley coefficient setup survives

Choose such squarefree, pairwise-coprime d_j. Put

    G=∏d_j,    k_j=G/d_j.

For each q|d_i choose an even exponent E_q satisfying

    E_q ≡ d_i+1 (mod 2d_i),
    E_q ≡ 0 (mod 2d_j) for j≠i.

The congruences are compatible because the d_j are odd and pairwise coprime. They can be made arbitrarily large. For C=∏q^E_q we then have

    C=d_j^(d_j+1) A_j^(2d_j)

for positive integers A_j. If q|k_j, then q belongs to another coefficient, and

    q ∤ v_q(A_j).

Also gcd(G,φ(M))=1. Taking a suitable unit residue r modulo M gives

    sqrt(C) r^G y ≡1 (mod M),
    A_j r^k_j ≡ y (mod M).

For the second identity, raise it to d_j and use d_j≡a, ay²≡−1, d_j≡3 (mod4), and invertibility of d_j modulo φ(M). Thus the familiar family

    N_j(X)=(C X^(2G)+a+MT)/M+j

has integer values in the chosen residue class, and

    M N_j=d_j((d_j Y_j²)^d_j+1),   Y_j=A_j X^k_j.

The Hensel steps at primes dividing M depend on the power-map invertibility and the parity conditions, not on coefficient primality. Their full formal adaptation has not been carried out here. The fixed prime divisors of d_j are covered by Section1 after enlarging E_q.

## 5. Irreducible factors for composite conductors

For odd squarefree d≡3 (mod4), write

    Φ_(2d)(dY²)=L_d(Y)L_d(−Y),

where L_d is the quadratic-Gauss-sum factor. With τ²=−d and χ the primitive quadratic character modulo d, its roots are

    −χ(t) ζ_d^(t/2)/τ,   gcd(t,d)=1.

The Galois group permutes these roots transitively, so L_d has degree φ(d) and is irreducible over Q. The Gauss-product construction makes its coefficients integers. For a proper divisor e|d, the polynomial Φ_(2e)(dY²) is irreducible over Q of degree 2φ(e): a prime q|d/e is unramified in Q(ζ_e), while the radicand −ζ_e/d has odd q-adic valuation and cannot be a square in that field.

The power substitutions retain irreducibility without the original restriction that a coefficient prime not divide another prime minus1. If q|k_j, then q is from another, coprime conductor, so it is unramified in the relevant root field. The Aurifeuillian or proper-factor root α is a q-adic unit, whereas v_q(A_j) is not divisible by q. Hence α/A_j is not a q-th power. Capelli's criterion applies because k_j is odd.

For the proper factor, its root field is Q(ζ_e,√−d); primes outside2d are unramified there. All primes q from another coefficient are outside2d.

This is a written argument, not a new Lean formalization. Primary background sources checked:

- P. Stevenhagen, *Galois Theory*, Capelli exercise in §23: https://pub.math.leidenuniv.nl/~stevenhagenp/GaloisTheory.pdf
- R. Sharifi, *Algebraic Number Theory*, Proposition3.1.14, cyclotomic ramification: https://www.math.ucla.edu/~sharifi/notes/algnum-ch03.html
- The pinned Mathlib contains `IsCyclotomicExtension.Rat.ramificationIdx_eq_of_not_dvd` in `Mathlib/NumberTheory/NumberField/Cyclotomic/Ideal.lean`.

## 6. Proper factors admit the negative-remainder carry

Let e|d be proper and e>1, set s=d/e≥3, and put U=X^e+1. The odd-power expansion gives

    X^d+1 = sU−binom(s,2)U²+U³H(U).

The factor F=Φ_(2e)(X) divides U. Moreover U/F contains X+1, so the quotient of U³H by F³ is divisible by (X+1)³. At X=dY² with X≡−1 (mod M), division by M therefore leaves an integer quotient in the identity for N_j. The remaining term has negative leading coefficient and degree 2e in X.

Since φ(d)/d>2/3, every divisor e has φ(e)/e≥φ(d)/d>2/3. Consequently

    2e < 3φ(e).

When the substituted irreducible factor F(Y_j) is prime, its cube eventually dominates twice the negative remainder and supplies a carry. The e=1 factor is normalized by the small-prime content exactly as in Carman's quadratic-factor argument; its negative quadratic term likewise supplies a level3 carry.

This handles the extra proper cyclotomic factors created by composite conductors, subject to the same later prime-value assumption. It does not make their arbitrary composite values safe.

## 7. Exact remaining condition: two top-factor quotient bands

Let d be one of the fixed conductors, h=d−φ(d), and define the integer quotient polynomial Q_d by

    d((dY²)^d+1) = Q_d(Y)L_d(Y)² + R_d(Y),
    deg R_d < 2φ(d).

For prime d, h=1 and Q_d has the familiar universal quadratic formula. For composite d, Q_d has degree2h, and the coefficients are substantially more complicated.

The sufficient condition is explicit:

    Q_(d_j)(y) mod M ∈ (M/2,M),
    Q_(d_j)(−y) mod M ∈ (M/2,M),   for every j<L.

If these hold, the error is o(L_d(Y)²), so both top-factor prime values give level2 carries. Together with the preceding steps, this supports the generalized conditional construction. **We do not prove that a coefficient tuple satisfying all these bands exists for every L.** It is the remaining replacement for the first prime-tuple use of H. The second use of H, simultaneous prime values of the constructed irreducible polynomials, also remains.

The quotient can be reduced modulo dY²+1 to A_d+B_dY. This makes the finite band condition easy to state, but A_d and B_d are not the prime-case constants. Examples of the exact pair (A_d/d²,B_d/d²) are:

| d | A_d/d² | B_d/d² |
|---|---:|---:|
| 3,7,11 | 2 | 2 |
| 15 | 18 | 66 |
| 35 | 258 | 1322 |
| 95 | −473294 | −12362926 |
| 143 | −261337078 | −1837975866 |

For composite d the Gauss factor itself has the simpler reduction L_d(Y)≡±1 modulo dY²+1. Indeed L_d(1/τ) is an algebraic integer in Q(√−d) of norm Φ_d(1)=1, hence a unit ±1. This does not make its quotient Q_d constant or universal.

## 8. Exact computation and a failed automatic extension

The script `composite-conductor.ts` constructs L_d from Gauss/Ramanujan power sums, verifies the entire factorization, and independently divides the numerator by L_d² for eleven small conductors. A second recurrence computes the quotient directly. The two methods agree exactly for all tested conductors.

Let S_j be the root power sums and put

    σ_j=d^floor(j/2)S_j,
    β_j=d^floor(j/2)b_j,

where b_j are coefficients of the reciprocal square of the normalized leading series of L_d. Both scaled sequences are integers, and

    nβ_n = Σ_{j=1}^n 2(−1)^j σ_j β_(n−j) d^δ,

where δ=1 precisely when n is even and j is odd. The values σ_j are signed quadratic characters for odd j and signed Ramanujan sums for even j. Exact divisibility by n is checked at every recurrence step. Then

    A_d=d Σ_{r=0}^h (−1)^(h−r)β_(2r),
    B_d=d² Σ_{r=0}^{h−1}(−1)^(h−r−1)β_(2r+1).

The integrality follows also from the Gauss-product coefficients: the coefficient at distance j from the leading term is divisible by d^(φ(d)/2−floor(j/2)). The corresponding scaled power series form a ring, so reciprocal coefficients remain integral.

The larger bounded calculation checks nine coefficient instances across three configurations and explicitly skips three with h>3000. In particular, (M,y,a)=(10320,7,3791) satisfies the prime-conductor modulus bands and a<M/2, but d=3791=17·223 has

    Q_d(7) mod10320 =6636,
    Q_d(−7) mod10320=4280.

The second residue is below5160. Thus the prime-case modulus construction **does not automatically extend** to arbitrary composite conductors. This is an exact finite obstruction to that inference, not an obstruction to finding other good composite tuples. The small-conductor calculations exhibit many locally good composite bands.

No coefficient primality was inferred from a probable-prime test: all small displayed conductor factorizations come from complete trial division. No prime values of the enormous variable polynomials were asserted. No #396 witness was produced by these calculations.

## 9. Composite-containing coefficient tuples do pass the complete finite band screen

A separate bounded search demonstrates that the new algebraic condition can hold simultaneously with composite coefficients. These are coefficient tuples for a conditional construction, not numerical witnesses to #396.

| M | y | L | Consecutive coefficient tuple (step M) | Quotient residue pairs |
|---:|---:|---:|---|---|
| 72 | 13 | 4 | 887, 959=7·137, 1031, 1103 | (52,48), (64,60), (52,48), (52,48) |
| 72 | 13 | 4 | 14207, 14279=109·131, 14351=113·127, 14423 | (52,48), (56,60), (68,48), (52,48) |
| 360 | 61 | 5 | 5519, 5879, 6239=17·367, 6599, 6959 | (244,240), (244,240), (320,252), (244,240), (244,240) |

Every displayed residue is strictly above M/2. All coefficients are squarefree, pairwise coprime, have totient ratio greater than2/3, and are coprime to φ(M). The prime factors of φ(M) are supported on M. The fixed coefficient residue is23 modulo72, or119 modulo360, in each case below M/2.

The generic sufficient modulus recipe of Section2 is not necessary for these finite examples; they satisfy the required congruences and bands directly. In particular, they need not satisfy the older M>4y⁴ constraint, which was used to pay the progression prime in Carman's original argument. The periodic inverse theorem replaces that use.

The search checked coefficient indices0 through399 at exactly three fixed configurations:

- (M,y,a,L)=(72,13,23,4): 220 band calculations, 32 nonsquarefree exclusions, 3 totient exclusions, 145 degree-cap skips; 2 composite-containing runs.
- (360,61,119,5): 171 band calculations, 17 nonsquarefree exclusions, 0 totient exclusions, 212 degree-cap skips; 1 composite-containing run.
- (720,7,191,6): 144 band calculations, 18 nonsquarefree exclusions, 0 totient exclusions, 238 degree-cap skips; no composite-containing run among the evaluated rows.

The degree cap was h=d−φ(d)≤600. A skipped row was treated as unknown and broke the search run; no exhaustive nonexistence conclusion is claimed. These counts and all hits are in `composite-coefficient-search.json`.

`coefficient-band-audit.ts` independently checks every displayed tuple. It computes the necessary Gauss-factor coefficients by Newton's identities, using a separately implemented quadratic character and Ramanujan sum, then performs ordinary polynomial long division modulo M. It does not use the logarithmic reciprocal-square recurrence of the discovery program. It agrees on every residue pair and separately checks the gcd, totient, and strict-band conditions. The resulting `coefficient-band-audit.json` records this finite audit.

The finite successes make the composite-coefficient route a concrete avenue for further work. They do not establish the needed band-tuple existence for arbitrary L, or the simultaneous prime-value assertion after the coefficients have been chosen.
