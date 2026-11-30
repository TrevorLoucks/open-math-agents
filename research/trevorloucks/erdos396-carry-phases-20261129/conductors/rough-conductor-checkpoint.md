# Rough conductor checkpoint: crossing arithmetic, proper factors, and normalization

Date: 2026-11-29. Scope: written reductions and bounded exact algebra; no solution of Erdős 396 and no construction of arbitrarily rough usable seeds.

## 1. The low-index crossing window is arithmetically narrow

Let m be odd and squarefree, d=phi(m), A=2d-m>0, and let q not divide m be an odd prime. Set g=mq. Then

    phi(g)=d(q-1),  r=g-2phi(g)=2d-Aq.

The crossing has r>=0. To have r+1<q one needs

    (2d+1)/(A+1) < q <= 2d/A.

The length of this interval is exactly

    m/[A(A+1)].

Consequently ordinary density of products phi(m)/m near 1/2 does not by itself furnish this low-index regime: one needs quantitative approximation strong enough to make this interval contain a prime. For fixed m, q is below m+1, so a prime-in-a-prescribed-class argument with modulus m also does not automatically apply.

The prime-extension identity gives

    Phi_g(-x)^(-2) = Phi_m(-x)^2 / Phi_m(-x^q)^2.

Thus coefficients below q reduce to those of Phi_m(-x)^2. A concrete favorable case is mu(m)=+1. Write p=P^-(m), and assume q>p+1 and 3<=r<=p. Below the next relevant divisor degree,

    Phi_m(-x)^2 = (1+x)^2 (1+x^p)^(-2) ... .

There are no nonzero coefficients in degrees 3,...,p-1; the coefficients in degrees p and p+1 are -2 and -4. Therefore the first nonzero coefficient after cutoff r is negative, and rem(X^g+1,Phi_(2g)^2) has negative leading coefficient. The case r=p uses degree p+1; the case r<p uses degree p. This is a conditional local sign lemma, not a construction of m,q with arbitrary least prime factor.

For the suggested above-half greedy iteration, put T=2d/A and choose p>T. The exact update is

    m'=mp,  A'=A(p-T).

If one only inserts an upper gap estimate p-T=O(T^theta), the corresponding logarithmic-exponent upper-bound map is

    a -> [a+theta(1-a)]/(2-a),  a=log A/log m.

Its nontrivial fixed point is theta. The Baker-Harman-Pintz bound with theta=0.525 therefore does not, by this estimate alone, force A=o(sqrt(m)). This is a limitation of the bound, not a lower bound on the actual greedy trajectory. Typical-gap reasoning is heuristic here. Primary source: Baker, Harman and Pintz, *The Difference Between Consecutive Primes, II*, Proc. LMS 83 (2001), 532-562, Theorem 1; https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf .

## 2. A weaker lifting invariant already admits 195

As before write F_e=Phi_(2e), N_e=X^e+1, Q_e=N_e/F_e. For every odd s,

    rem(N_(es),F_e^2) = s rem(N_e,F_e^2).

Indeed N_(es)=sN_e modulo N_e^2. Hence an e with a negative own square remainder needs no positivity hypothesis on rem(Q_e^2,F_e). In particular e=195 remains good at power 2 for every odd multiplier, although its square-complement remainder has negative leading coefficient.

This correction broadens available fixed-core invariants; it does not remove their common-prime obstruction.

## 3. A quartic sufficient criterion and its lift

Let d=phi(e), K_e=rem(Q_e^3,F_e), h=deg K_e. Suppose

    e<2d,  lc K_e<0,  3d+h>2e.

For odd s>=3,

    rem(N_(es),F_e^4)
      = sN_e - binom(s,2)N_e^2 + binom(s,3)F_e^3 K_e.

All three displayed terms have degree below 4d. The last has strictly largest degree and negative leading coefficient. Thus the criterion supplies a negative remainder for every odd multiplier s>=3.

If ell is a new prime, Q_(e ell)=Q_e(X^ell) F_e(X). Therefore

    K_(e ell) = K_e(X^ell) F_e(X)^3

whenever ell(d-h)>4d. The inequality 3d+h>2e is preserved because

    3d_(e ell)+h_(e ell)=(3d+h)ell.

The density inequality e ell<2d(ell-1) holds when ell(2d-e)>2d. In particular ell>4d suffices for both integer-gap conditions.

The exact case e=385 has d=240, K degree239, lc K=-352. It therefore has quartic remainder degree959 and leading coefficient

    -352 binom(s,3)

for all odd s>=3. Its failed cube invariant is not an obstruction to this quartic route.

## 4. A good top square is genuinely insufficient for all factors

There is also a counterexample to a universal quartic repair. Let e=455=5*7*13 and d=288. Exact direct division gives

    H_e=rem(Q_e^2,F_e): degree287, lc=-129;
    K_e=rem(Q_e^3,F_e): degree287, lc=13812.

For g=3e=1365, the complete available powers have:

| j | degree rem(N_g,F_e^j) | leading coefficient |
|---|---:|---:|
| 1 | zero remainder | 0 |
| 2 | 455 | 3 |
| 3 | 863 | 387 |
| 4 | 1151 | 13812 |
| j>=5 | 1365 | 1 |

The final line follows from 5*288>1365. Thus no positive power of F_455 supplies a negative-leading remainder for N_1365. Nevertheless the top factor F_1365 has a negative square remainder, degree1151 and leading coefficient -75. This is an explicit counterexample to the inference that a good top sign alone handles all proper factors.

The obstruction is only to the bare negative-remainder mechanism. It is not an obstruction to normalized residues, as the next section shows.

## 5. The denominator phase can reverse the conclusion

Let M>=2, let X be an integer with X congruent -1 modulo M, and suppose e>1. Put q=F_e(X), and assume gcd(q,M)=1. Write

    N_g=A(X)F_e(X)^j+R(X),  deg R<j phi(e).

For odd g, M divides N_g(X). If a=A(-1) mod M is the representative in {0,...,M-1}, then

    N_g(X)/M = t q^j + [a q^j+R(X)]/M

for an integer t. This identity shows the following eventual carry conditions when q is prime:

* M/2<a<M: a carry holds for either leading sign of R.
* a=M/2: a carry holds if lc R>0.
* a=0: a carry holds if lc R<0, after reduction of the negative small expression modulo q^j.

All assertions require X sufficiently large; the degree bound makes R/q^j tend to zero. The same formula for c N_g/M replaces a by c A(-1) mod M. A common row modulus and common coefficient residue therefore impose a simultaneous, rather than independent, phase problem.

In particular for M=2 the criterion is exactly:

    A(-1) even and lc R<0,  or A(-1) odd and lc R>0.

The e=455, g=1365, j=3 obstruction from Section 4 is repaired by this normalization: A(-1)=231 is odd and lc R=387 is positive, so N_g(X)/2 has residue q^3/2+R(X)/2 above q^3/2 for large odd X. The top g=1365 square remains favorable: A(-1)=56 is even and lc R=-75 is negative.

For a new odd prime ell, the existing degree-controlled substitution gives

    A_new(X)=A(X^ell)F_e(X)^j, R_new(X)=R(X^ell).

Since F_e(-1)=Phi_e(1) is odd for odd e>1, A_new(-1) has the same parity as A(-1). Thus the M=2 sign-and-parity criterion is preserved for the new factor whenever the old remainder lifts. This may be a more permissive seed search than the bare sign criterion. No arbitrary-roughness theorem is established here.

## 6. Exact evidence and limits

All files are in the present directory. `proper-factor-powers.ts/json` examine exactly sixteen pairs e in {105,165,195,385}, s in {3,5,7,11}, at powers 2 through min(11,floor(es/phi(e))). `quartic-criterion-probe.ts/json` examine exactly the 56 triple products from {3,5,7,11,13,17,19,23}, retaining density in (1/2,2/3] and negative H2. `direct-power-audit.ts/json` independently build cyclotomic polynomials by exact division and perform ordinary BigInt Euclidean division for e=195,385,455 with s=3 and the five top exponents 105,165,195,1155,1365.

The direct audit confirms all displayed finite values and evaluates the quotients and remainders at -1. It does not reuse the inverse-series algorithm. The exact jobs completed successfully in 138 ms, 57 ms and 160 ms respectively. There were no installations, full Lean builds, background searches, Git changes, or claims of prime values of the variable polynomials.

Primary cyclotomic identity source: Moree, *Reciprocal cyclotomic polynomials*, arXiv:0709.1570, Lemma 2; https://arxiv.org/pdf/0709.1570 . The finite identities above are derived and audited here rather than attributed to that paper.
