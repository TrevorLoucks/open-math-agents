# Independent audit of the composite-coefficient conditional reduction

Reviewed on 2026-11-29:
../conditional/conditional-reframe.md

## Verdict and scope

The stated algebraic chain is sound as written mathematics, provided its two remaining hypotheses are kept explicit:

1. For every requested width, a coefficient tuple must satisfy both top-factor quotient bands simultaneously.
2. The resulting admissible irreducible polynomial tuple must take simultaneous prime values.

Neither assertion is proved by the finite examples. The periodic coefficient carry lemma is separately Lean-checked by its author; this review did not rerun Lean. The extension of the Hensel/content/admissibility argument is justified below, rather than being inferred merely from the earlier prime-coefficient construction.

I did not edit the author's report. This note records the details checked independently, including the points the root researcher identified as potentially delicate.

## 1. Coefficients and exponent choices

The elementary sieve is correct. With M fixed and every prime <=R dividing M, the forms a+M(T+j) have no such prime factors. A common prime factor of two rows would divide their index difference, which is smaller than R, so distinct rows are coprime.

For each prime p>R, square divisibility excludes one residue class modulo p^2. Its accumulated rounding error is O_M,L(sqrt(T)). For the totient condition, counting one class modulo p and weighting by 1/p gives average sum_{p|d_j}1/p <=sum_{p>R}1/p^2+o(1). The stated union and Markov bounds therefore leave a positive proportion of squarefree tuples with phi(d_j)/d_j>2/3.

The CRT for E_q is compatible: all residues are even, and distinct moduli 2d_j have greatest common divisor 2. The exponents can be increased within a common period. They can therefore be made large enough both to construct A_j and to invoke the periodic coefficient carry theorem.

For q|d_i and i!=j,

    v_q(A_j)=E_q/(2d_j),    E_q=1 (mod q),    q does not divide 2d_j.

Thus q does not divide v_q(A_j), exactly as required by Capelli.

The power-map identity is also valid. From

    sqrt(C) r^G y = 1 (mod M),

one obtains

    (A_j r^k_j)^d_j = y^d_j (mod M).

Indeed d_j y^2=-1 modulo M and (d_j+1)/2 is even. Since gcd(d_j,phi(M))=1, raising to d_j is injective on the unit group. Hence A_j r^k_j=y modulo M.

## 2. Hensel preparation really extends to composite coefficients

Let d_0=a+MT and write

    N_0(X)=(C X^(2G)+d_0)/M.

Choose a positive unit r modulo M for which N_0(r) is integral. Put X=r+Mz. Then N_0(r+Mz) is an integer polynomial in z.

At any odd p|M its derivative is

    2G C (r+Mz)^(2G-1),

a p-adic unit. The higher-degree coefficients are divisible by p. Thus the polynomial maps the relevant p-adic branch bijectively onto the desired residue classes.

At p=2 the derivative has valuation exactly 1. Since v_2(M)>=3, dividing N_0(r+Mz)-N_0(r) by 2 produces an integer polynomial with odd linear coefficient and all higher coefficients even. Consequently its image is exactly the parity class of N_0(r). Choose beta in {0,1} so that L+1+beta has this parity.

Set E=2L+4 and c_j=L+1+beta+j. Hensel lifting and CRT therefore produce r_0 and a modulus Q, supported only on primes dividing M, such that for all parameters w and all j,

    N_j(Qw+r_0) = -p^E+c_j (mod p^(2E)),    p|M.

One may take Q with each valuation at least v_p(M)+2E. These choices preserve the original residue modulo M and hence every quotient-band condition.

Since c_j<=2L+1 and E=2L+4, each denominator valuation equals v_p(c_j), and their sum is at most

    v_p((2L+1)!) <= 2L < E.

The high block supplies E carries in the endpoint's central binomial coefficient. Thus these finitely many primes pay the full product, not merely the valuation in one row.

## 3. All small-prime content stays in the quadratic factor

At p|M we have X=d_j Y_j^2=-1 modulo p. For a proper divisor e>1 of d_j,

    Phi_(2e)(X) = Phi_e(1) (mod p).

Because e is squarefree, Phi_e(1) is q if e is a prime q, and is 1 when e has at least two prime factors. Both are units modulo p, since gcd(d_j,M)=1.

The top-factor product equals Phi_(2d_j)(X), whose value at X=-1 is likewise a unit modulo p. Each top factor is consequently a unit. Thus the entire p-part of M N_j lies in d_j Y_j^2+1.

Put

    D_j=product_{p|M} p^v_p(c_j).

Then M D_j divides the quadratic factor for every parameter. It also divides Q. Dividing out M D_j therefore yields an integer polynomial: the constant term has the prescribed divisibility, and every nonconstant coefficient contains Q. The normalized polynomial is a unit modulo every p|M at parameter zero.

## 4. Irreducibility and the root fields

For squarefree d=3 modulo 4, the quadratic Gauss sum tau satisfies tau^2=-d and lies in Q(zeta_d). The displayed top-factor roots

    -chi(t) zeta_d^(t/2)/tau,    gcd(t,d)=1,

are distinct: equality would make a d-th root of unity equal to -1 unless the indices agree, impossible for odd d. Galois acts transitively through multiplication of t by units. Hence the top factors are irreducible over Q of degree phi(d).

For a proper divisor e|d, the root field of Phi_(2e)(dY^2) is

    Q(zeta_e, sqrt(-d)).

A prime q|d/e is unramified in Q(zeta_e), and -zeta_e/d has q-adic valuation -1. It cannot be a square there. Thus the quadratic extension has degree 2, proving the claimed degree 2phi(e) and irreducibility. This includes e=1, the quadratic factor.

After substituting A_j X^k_j, use Capelli for the binomial X^k_j-alpha/A_j over the root field. Every prime q|k_j belongs to a different coefficient. It is outside 2d_j, so it is unramified in the indicated root field. The root alpha is a q-adic unit, whereas v_q(A_j) is not divisible by q. Therefore alpha/A_j is not a q-th power. The exceptional fourth-power case in Capelli is absent because k_j is odd.

The coefficient scaling in the quotient polynomial is consistent with integrality. Gauss-factor coefficients at distance s from the leading term have the factor d^(phi(d)/2-floor(s/2)). For odd s, the relevant quadratic-field algebraic integer is anti-invariant under conjugation, hence is an integer multiple of tau; this supplies the extra factor d. The scaled series form a ring, so reciprocal-square coefficients have the denominators asserted in the author's recurrence. Multiplication by d^(h+1), h=d-phi(d), clears every denominator needed for the polynomial quotient of degree 2h.

## 5. Admissibility

For p|M, take parameter zero after the Hensel preparation. Section 3 makes every normalized variable factor a p-unit.

For p not dividing M, Q is invertible modulo p. Choose the parameter so that Qw+r_0=0 modulo p. Then every Y_j is zero. Proper cyclotomic factors have constant term 1; the two top factors have constant terms +/-1, because their product at zero equals 1. The normalized quadratic factor is congruent to (M D_j)^(-1), also a unit.

Thus one parameter simultaneously avoids divisibility by p for the whole polynomial tuple. This proves admissibility and, in particular, primitivity of each polynomial. Together with rational irreducibility it gives irreducibility in Z[w], as required for the stated Hypothesis H.

## 6. The proper-factor negative remainder is integral

For a proper e>1, let s=d/e>=3, U=X^e+1, and F=Phi_(2e)(X). Write U=F V. The factor V contains X+1, so M divides V on the parameter progression. The exact identity is

    N_j = A F^3 + R,
    A = (d/M) V^3 H(U),              an integer,
    R = (d/M)(sU-binomial(s,2)U^2),   an integer.

The remainder is eventually negative. Its degree in X is 2e, while the cube has degree 3phi(e)>2e. Hence eventually -F^3/2<R<0. If F is prime, this supplies the required level-3 carry.

For e=1, write U=M D_j q after normalization. Direct substitution gives

    N_j = d^2 D_j q
          - d binomial(d,2) M D_j^2 q^2
          + d M^2 D_j^3 q^3 H(U).

The first two terms form an eventually negative quadratic remainder, also o(q^3). Thus the normalized quadratic prime receives its carry as claimed.

These arguments concern prime values of the factors. They do not imply that arbitrary composite factor values supply carries at every one of their prime divisors.

## 7. Prime distinctness and full-product bookkeeping

Within a row, the original polynomial C X^(2G)+d_j is squarefree over Q: its only possible common root with its derivative is X=0, where its constant term is nonzero. Its rational factors are consequently nonassociate. Their normalized integer polynomials are not identical, so equality of two values can happen at only finitely many integer parameters. Beyond those finitely many parameters, simultaneous prime values are distinct within the row.

Across different rows, any common prime divides their nonzero index difference. Taking all variable prime values larger than L excludes this. Taking them larger than all fixed coefficients and contents also separates them from all fixed primes. The squarefree, pairwise-coprime coefficient tuple gives demand one for each of its prime factors; their exponents in C are enlarged so the periodic coefficient carry theorem pays them.

Finally, a carry for N_j at a prime p>L transfers to the endpoint n=N_(L-1). Since p|N_j, its residue modulo p^a is at most p^a-p, and adding L-1-j<p causes no wrap. Each large prime divides only one row and has valuation one under the simultaneous distinct-prime assumption, so the row carry pays its full demand in the product.

The top-factor strict bands are still necessary inputs to this sufficient construction. The finite good tuples and finite bad examples neither prove nor refute their existence for every width.
