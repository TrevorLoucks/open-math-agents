# Normalizing at a large integer: a conditional route for every width

Status: written proof candidate for independent audit. The final conclusion assumes Schinzel's Hypothesis H. The construction, irreducibility, local admissibility, and prime-value carry certificates are intended as unconditional results. This is not an unconditional solution of Erdős 396, and no literature-priority claim is made.

## 1. Statement and the change in construction

For every positive integer w there is a finite family of nonconstant polynomials Q_a(t) in Z[t], irreducible over Q, with positive leading coefficients and no fixed prime divisor of their product, and an integer polynomial n(t), such that for every sufficiently large integer t:

* n(t) is at least w;
* if all Q_a(t) are prime, then product_(i=0)^(w-1) (n(t)-i) divides binom(2n(t),n(t)).

Consequently, Schinzel's Hypothesis H implies the full assertion of Erdős 396, indeed infinitely many endpoints for each width.

For any prescribed eta>0, the family can additionally be chosen with deg Q_a < eta deg n for every a. Indeed choose phi(h_i)/h_i<eta in Section 3; then phi(gamma_i)/gamma_i has the same ratio, and

    deg Q_i,e / deg n = phi(e)/gamma_i
                         <= phi(gamma_i)/gamma_i < eta.

This also makes all sufficiently large values in every row n^epsilon-smooth for any epsilon>eta, including the fixed coefficients.

The new normalization avoids the unresolved top-quotient nonvanishing question. Instead of evaluating every quotient at -1 modulo a power of two, choose a large positive u and the denominator M=u^D+1. The fixed values of the cyclotomic factors at u^(D/gamma_i) multiply to M. Dividing each variable factor by its corresponding fixed value cancels this denominator exactly. Its quotient phase is controlled by the remainder at that positive basepoint, which is nonzero automatically. A majority-sign selection and saturation align the signs across the whole family.

Only prime values are paid by these certificates. The argument does not extend them to arbitrary composite values of Q_a(t).

## 2. Both signs of eventual leading remainders

Let e>1 be odd and squarefree, d=phi(e), and F=Phi_(2e). For odd positive s and even j write

    X^(es)+1 = A_(e,j,s)(X) F(X)^j + R_(e,j,s)(X),
    deg R < jd.

For either theta in {+1,-1}, there is an even j such that, for every sufficiently large odd s, R has degree jd-1 and leading coefficient of sign theta.

Here is the extension of the previous spectral proof to both signs. For a primitive 2e-th root zeta, reciprocity gives

    F'(zeta)=i r_zeta zeta^(d/2-1),   r_zeta real and nonzero.

Hermite interpolation shows that the coefficient of X^(jd-1) in the remainder is a polynomial in s, whose coefficient of s^(j-1) equals

    -e^(j-1)/(j-1)! * sum_zeta zeta^(1-j)/F'(zeta)^j.

For j=2e*l this is

    -(-1)^l e^(j-1)/(j-1)! * S_l,
    S_l = sum_zeta zeta |r_zeta|^(-2e*l).

Group equal positive bases b=|r_zeta|^(-2e), obtaining S_l=sum_b W_b b^l. Each W_b is real because roots occur in conjugate pairs. Moreover

    sum_b W_b = sum_zeta zeta = mu(2e),

which is nonzero since e is squarefree. Thus some W_b is nonzero. The largest base with nonzero weight dominates for large l, and S_l then has a constant nonzero sign. Choosing large even or odd l gives either desired sign for the leading coefficient in s. For that fixed j, all sufficiently large positive odd s have the same sign in the top X coefficient. This proves the assertion.

For e=1, use direct Taylor expansion at -1. The remainder modulo (X+1)^2 is g(X+1), with positive leading coefficient. The remainder modulo (X+1)^3 is

    g(X+1) - binom(g,2)(X+1)^2,

with negative leading coefficient when g>=3.

The interpolation calculation and the real derivative identity are proved in the previous package's algebra/eventual_negative_remainders.md. The argument above supplies the positive-sign extension without imposing a new hypothesis.

## 3. Arbitrarily many disjoint supports with a common remainder sign

Choose 2w-1 pairwise coprime odd squarefree integers h, all with phi(h)/h<1/2. They can also be chosen with arbitrarily small phi(h)/h and with every prime factor outside any prescribed finite set: successive finite disjoint blocks of odd primes suffice, using the divergence of the reciprocal-prime sum.

For each h divide

    X^h+1 = A_h(X) Phi_(2h)(X)^2 + R_h(X).

The remainder is nonzero. Otherwise the square of Phi_(2h) would divide X^h+1, contradicting the latter polynomial's simple roots in characteristic zero. Also deg R_h<2phi(h)<h. Its leading coefficient therefore has one of two signs. Among the 2w-1 supports at least w share one sign theta. Keep those w supports h_i.

For each i choose a sufficiently large K_i and put gamma_i=h_i^K_i. These gamma_i are positive odd and pairwise coprime. For every e|gamma_i write

    d=rad(e), b=e/d, s=gamma_i/e.

The identities Phi_(2e)(X)=Phi_(2d)(X^b) and X^gamma_i+1=(X^b)^(ds)+1 apply.

If d=h_i, use j=2. For odd s,

    rem(X^(h_i*s)+1, Phi_(2h_i)^2)=s R_h_i.

This follows from (1-N)^s = 1-sN modulo N^2 with N=X^h_i+1, or the direct binomial expansion. The remainder retains sign theta and has degree below h_i, hence its substituted remainder has degree below gamma_i.

If 1<d<h_i, choose j_d from Section 2 for sign theta. Since d misses a prime of h_i, every e having radical d has s>=P^-(h_i)^K_i. Increasing K_i makes all these multipliers exceed the finitely many sign thresholds, and also ensures j_d phi(d)<ds. Hence each resulting remainder has sign theta and degree below gamma_i.

For e=1 use the Taylor remainder from Section 2 matching theta. Taking gamma_i sufficiently large ensures its degree is below gamma_i.

We now have, for every i and every e|gamma_i, a fixed integer j_i,e>=2 and an identity

    X^gamma_i+1 = A_i,e(X) F_i,e(X)^j_i,e + R_i,e(X),
    F_i,e=Phi_(2e),
    deg R_i,e < j_i,e deg F_i,e,
    deg R_i,e < gamma_i,

where every R_i,e is nonzero and has leading sign theta. All these statements are unconditional.

## 4. A common denominator and its fixed factorization

Set D=product_i gamma_i and Gamma_i=D/gamma_i. Choose a positive integer u, as large as necessary, divisible by D and by every prime at most w. Define

    M=u^D+1,   u_i=u^Gamma_i,
    f_i,e=F_i,e(u_i).

For all sufficiently large u, every f_i,e is a positive integer. Cyclotomic factorization gives

    product_(e|gamma_i) f_i,e = u_i^gamma_i+1=M.

Thus every f_i,e divides M. Also gcd(M,D)=1 and every prime divisor of M exceeds w.

By deg R_i,e<gamma_i,

    R_i,e(u_i)/M -> 0

as u tends to infinity through the prescribed multiples. Increase u until, simultaneously for every i,e,

    0 < theta R_i,e(u_i) < M/2.                         (4.1)

This inequality is the normalization's main input. It uses a nonzero remainder, not a nonzero quotient value at -1.

## 5. Fixed coefficients, private primes, and one common power

Choose distinct private primes r_i>w with r_i not dividing 2MD. Define the positive coefficients

    b_i=M(T+i)+theta,   0<=i<w,

where T is a sufficiently large integer chosen so that v_(r_i)(b_i)=1. Such T exists by CRT modulo the r_i^2: each linear form has one root modulo r_i, and one avoids its single lift giving divisibility by r_i^2. Since r_i>w and r_i does not divide M, r_i divides no b_j for j!=i.

For each j choose a sufficiently large nonnegative integer E_j satisfying

    E_j congruent 1 modulo gamma_j,
    E_j congruent 0 modulo gamma_i for i!=j.

CRT supplies these because the gamma_i are pairwise coprime. Make every E_j>1 and ensure sum_j E_j is odd. If necessary, add the odd integer D to one E_j; this changes the parity and preserves every displayed congruence. Set

    C=product_j b_j^E_j,
    a_i=product_j b_j^((E_j-delta_(i,j))/gamma_i).

All exponents defining a_i are nonnegative integers. For every i, C/b_i=a_i^gamma_i. Every prime dividing any b_j divides every a_i: its exponent in C is strictly larger than its exponent in b_i.

The parity choice makes the residue compatibility immediate. Since all b_j are congruent theta modulo M,

    C congruent theta^(sum_j E_j)=theta modulo M.

Moreover the sum of the exponents defining a_i is

    (sum_j E_j-1)/gamma_i,

which is even because its numerator is even and gamma_i is odd. Therefore a_i is congruent 1 modulo M, for both signs theta. No exponent congruence modulo phi(M), extra multiplier, or root-of-unity selection is needed.

## 6. All root residues and the exact row factorization

Take x_0=u. Since every a_i is congruent 1 modulo M,

    a_i x_0^Gamma_i=u_i modulo M,   x_0^D=-1 modulo M.

For integers x congruent u modulo M define

    n(x)=(C x^D+b_(w-1))/M,
    X_i(x)=a_i x^Gamma_i,
    q_i,e(x)=F_i,e(X_i(x))/f_i,e.

These are integer values. In fact after writing x=x_0+Mt, all are polynomials in Z[t]. Their fixed row factorization is

    n(x)-(w-1-i)=b_i (X_i(x)^gamma_i+1)/M
                 =b_i product_(e|gamma_i) q_i,e(x).       (6.1)

The last equality uses product_e f_i,e=M. This exact cancellation is why the normalization is useful.

## 7. Paying the finitely many fixed primes and retaining admissibility

Let P be the set of prime divisors of product_i b_i. These primes do not divide M.

For p in P every a_i is divisible by p. Hence F_i,e(X_i(x)) is congruent 1 modulo p for every integer x, and every q_i,e(x) is a p-adic unit. Therefore the full window demand at p is the fixed number

    H_p=sum_i v_p(b_i).

We can force at least H_p carries in n(x) by a finite congruence on x. Here is a direct finite lifting proof. Put v=v_p(D), choose a>v, and define

    G(z)=((1+p^a z)^D-1)/p^(a+v).

This is in Z[z]. Its linear coefficient is D/p^v, a unit modulo p; all higher coefficients are divisible by p, since a(k-1)-v>=1 for k>=2. Consequently G(z) is congruent (D/p^v)z modulo p, and G'(z) is a unit modulo p. Each target residue has exactly one preimage modulo p, and each preimage lifts uniquely by one base-p digit. Thus G is a bijection modulo p^k for every k. Equivalently, in Z_p the map x->x^D takes 1+p^a Z_p onto 1+p^(a+v) Z_p. Since p does not divide M, n(x) takes that ball onto

    (C+b_(w-1))/M + p^(v_p(C)+a+v_p(D)) Z_p.

Keep the fixed lower digits of this target ball and set the next H_p base-p digits equal to p-1. Each of those digit positions produces a carry when adding n+n. A finite congruence x congruent x_p modulo a power of p forces those digits. Since p divides every a_i, the q_i,e stay units throughout this preparation, and the demand H_p stays fixed.

For a prime p|M, impose n(x) congruent -1 modulo p. Every row then is nonzero modulo p because p>w. This congruence can be imposed while preserving x congruent x_0 modulo M: the derivative of Cx^D+b_(w-1) is CDx^(D-1), a unit at p, since gcd(CDx_0,M)=1. Hensel lifting one more p-adic digit gives the required residue of n. Equation (6.1), together with the fact that every b_i is a p-adic unit, implies every q_i,e is then also a p-adic unit.

CRT combines these conditions into one progression x=r+Lt, with M|L and no prime divisor of L outside the prime divisors of M product_i b_i. The resulting n(t) and Q_i,e(t)=q_i,e(r+Lt) are in Z[t]. Every fixed coefficient prime is paid for every sufficiently large positive t (so that n(t)>=w), and every prime dividing M or product_i b_i divides none of the Q_i,e(t).

For any other prime p, L is invertible modulo p. Choose t with r+Lt congruent 0 modulo p. Then every F_i,e(X_i) is congruent 1 modulo p and f_i,e is a unit modulo p, so every Q_i,e(t) is nonzero modulo p. Therefore no prime divides product_i,e Q_i,e(t) for every integer t. The family is locally admissible, without a sieve or any conjecture.

## 8. Irreducibility

Fix i,e and a primitive 2e-th root zeta. Capelli's composition theorem reduces irreducibility of

    Phi_(2e)(a_i X^Gamma_i)

over Q to irreducibility of

    X^Gamma_i-zeta/a_i

over K=Q(zeta).

For each prime ell|Gamma_i, choose j!=i with ell|gamma_j. At the private prime r_j,

    v_(r_j)(a_i)=E_j/gamma_i.

This is an integer because gamma_i divides E_j. Modulo ell it is nonzero: E_j is 1 modulo ell and gamma_i is invertible modulo ell. Since r_j does not divide 2e, it is unramified in Q(zeta). At a prime ideal above r_j, the valuation of zeta/a_i is therefore not divisible by ell.

In fact a direct valuation argument proves the binomial irreducible here, without importing the full binomial criterion. If a monic factor of X^Gamma_i-zeta/a_i had degree d between 1 and Gamma_i-1, its constant term would be the product, up to sign, of d roots. Under any extension of one of the displayed valuations, each root has valuation v(zeta/a_i)/Gamma_i, since roots of unity have valuation zero. The constant term belongs to K, so its valuation is an integer. Hence

    Gamma_i divides d*v(zeta/a_i).

For every prime ell|Gamma_i we have supplied a valuation whose value on zeta/a_i is not divisible by ell. The displayed divisibility therefore forces the full ell-power in Gamma_i to divide d. Taking all ell gives Gamma_i|d, a contradiction. This proves irreducibility. When Gamma_i=1 it is immediate. An invertible linear change of parameter and division by a nonzero constant preserve irreducibility over Q, so every Q_i,e(t) is irreducible. Its leading coefficient is positive.

The composition theorem can alternatively be proved directly from the field-degree tower: if alpha^Gamma_i=zeta/a_i, then Q(zeta) is contained in Q(alpha), and the binomial degree gives [Q(alpha):Q]=Gamma_i phi(2e).

## 9. The carry certificate for each prime value

Fix i,e, abbreviate j=j_i,e, and put o_i=w-1-i. The identity of Section 3 gives

    M n(x)=b_i A_i,e(X_i) f_i,e^j q_i,e(x)^j
             + b_i R_i,e(X_i) + M o_i.

Modulo M, the coefficient of q_i,e^j is fixed:

    b_i A_i,e(X_i) f_i,e^j
       congruent theta A_i,e(u_i) f_i,e^j
       congruent -theta R_i,e(u_i) modulo M.

Let k_i,e=theta R_i,e(u_i). By (4.1), 0<k_i,e<M/2. Its canonical residue is therefore a_i,e=M-k_i,e, strictly between M/2 and M.

Subtracting an integer multiple of q_i,e^j from n gives the integer

    [a_i,e q_i,e^j + b_i R_i,e(X_i)+M o_i]/M.             (9.1)

Because deg R_i,e<j deg F_i,e, the second and third terms are o(q_i,e^j) as t tends to infinity. Thus for every sufficiently large t, (9.1) lies strictly between q_i,e^j/2 and q_i,e^j. It is the canonical residue of n modulo q_i,e^j.

If Q_i,e(t)=q is prime, this proves a base-q carry at level j, and hence q divides binom(2n,n).

The Q_i,e are pairwise coprime as polynomials over Q. Within a row this follows from the distinct cyclotomic factors before composition. Between different rows it follows from (6.1), since the two row polynomials differ by a nonzero integer. Thus the gcd of two distinct integer values Q_a(t), Q_b(t) divides a fixed nonzero resultant. If all Q values are prime, for sufficiently large t they exceed all the finitely many exceptional primes from resultants and fixed coefficients. They are then pairwise distinct and disjoint from the fixed coefficient primes.

Equation (6.1), the fixed-prime payment from Section 7, and the one carry for each of these distinct prime values prove the full product divisibility.

## 10. Conditional conclusion and limits

Schinzel's Hypothesis H states, in the form needed here, that any finite locally admissible family of irreducible integer polynomials with positive leading coefficients takes simultaneous prime values for infinitely many positive integers. Sections 7 and 8 verify precisely those hypotheses; Section 9 then gives Erdős 396 for every fixed width.

No use of Hypothesis H occurs before this final prime-value existence step. In particular the same-sign selection is a finite pigeonhole argument, the denominator is an explicit polynomial value, and the fixed coefficient primes are handled by finite p-adic preparation.

The unresolved unconditional problem is still to control composite variable values. A carry at q^j for an integer q does not give the necessary total valuations at every prime power inside q. None of the normalizations above removes that issue.

This proof candidate has not been formalized in Lean. It should be independently audited before publication. The existing normalizations at -1, endpoint-sieve application, and top-quotient nonvanishing question are not required for this conditional implication.

## 11. Exact bounded diagnostics

The companion normalization-diagnostics.ts uses exact BigInt arithmetic and no external packages. It verifies every cyclotomic factor for g=105 with positive remainders and g=165 with negative remainders, at three parameter values for each normalization. In particular, the g=105 top quotient vanishes at -1, while the new normalized certificate succeeds. These checks use upper-half residues modulo the integer factor powers; they do not assert that those factors are prime.

A separate two-row exponent check uses gamma=(3,5) to test the common-power parity identities, distinct private primes with valuation one, finite coefficient-prime carry preparation (including p|D), and the Hensel preparation at four selected primes dividing the denominator. This small exponent pair does not meet the remainder hypotheses; it tests those separate arithmetic mechanisms, not a complete two-row prime-value construction.

The JSON receipt records the exact finite inputs, source hash, counts, and results. These computations do not certify the all-width existence proof or Hypothesis H.

## Sources and antecedents

* Previous spectral remainder argument: research/trevorloucks/erdos396-carry-phases-20261129/algebra/eventual_negative_remainders.md at commit cb18921187997ef834fd6e5c3c37dd8cb9307bd7. The sign extension is proved in Section 2 above.
* Previous general finite-prime preparation: research/trevorloucks/erdos396-first-principles-20261129/fresh/moving_prime_reduction.md and JOINT_CONSTRUCTION.md. Section 7 gives the specialized local proof used here.
* Elizabeth Rowlinson, New Proofs for two Theorems of Capelli, Canadian Mathematical Bulletin 7 (1964), 431–433, Theorem 1. DOI https://doi.org/10.4153/CMB-1964-042-9 . Author-paper PDF: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A3DB2A793119E65992D19BC4D21B0828/S0008439500052322a.pdf/new-proofs-for-two-theorems-of-capelli.pdf .
* Romyar Sharifi, Algebraic Number Theory, Proposition 3.1.14, https://www.math.ucla.edu/~sharifi/notes/algnum-ch03.html . This supplies irreducibility of cyclotomic polynomials and absence of ramification at primes outside the conductor. The special binomial irreducibility assertion used here is proved directly by valuations and factor degrees in Section 8.
* J. Bruedern and K. Soundararajan, Common divisors of totients of polynomial sequences, Mathematische Zeitschrift (2021), DOI https://doi.org/10.1007/s00209-020-02674-7 , https://d-nb.info/1230376356/34 . The introduction states precisely the version of Schinzel's Hypothesis H used in Section 10.
* The existing smoothing framework uses the common-power construction of Balog–Wooley and Bober–Fretwell–Martin–Wooley. This note changes the basepoint normalization and supplies the resulting carry phases; it does not claim the general common-power framework as new.

