# Dense linear factors: unconditional transfer for widths two and three

Status: independently agent-reviewed written proof for the displayed fixed widths. The finite polynomial identities, residue census, and fixed-prime certificates have been verified by two reproducible exact-arithmetic implementations. The analytic argument was independently reviewed by the root and phase_geometry agents. It has not been formalized in Lean and does not establish arbitrary-width Erdős 396. Its external analytic inputs are a quantitative Weyl inverse theorem and ordinary prime counting in a fixed arithmetic progression. It does not assume Schinzel H, independence between distinct factors, or a conjecture on squarefree values of higher-degree polynomials.

## 1. Statement

Write B(n)=binom(2n,n), and define
\[
I(z)=\int_z^\infty 2^{-\lfloor v\rfloor}\frac{dv}{v}.
\]
For integral z>=1,
\[
I(z)=\sum_{k=z}^\infty 2^{-k}\log(1+1/k).
\]

The explicit quartic family below has, on a suitable fixed progression, relative upper failure density at most
\[
\begin{split}
C_4={}&16I(8)+\tfrac18\log(8/7)+\tfrac14\log(7/6)\\
 &+\tfrac38\log(9/8)+\tfrac12\log(16/15)+\log(5/4)\\
={}&0.3682178646221845\ldots .
\end{split}
\]
The explicit cubic family below has relative upper failure density at most
\[
C_3=20I(6)+\tfrac12\log(6/5)+\log(10/9)+\log2
   =0.9754639925748057\ldots .
\]
More precisely, for every epsilon>0 there is a fixed refinement of the stated initial progression on which the limsup failure density is at most C_d+epsilon. Both constants are strictly below 1.

Consequently there are infinitely many n such that
\[
n(n-1)\mid B(n),
\]
and infinitely many n such that
\[
n(n-1)(n-2)\mid B(n).
\]
The polynomial parametrizations yield respectively at least c X^(1/4) and c' X^(1/3) successful endpoints n<=X, for some fixed positive constants c,c' and all sufficiently large X. No novelty or literature-priority claim is made.

## 2. Exact families and finite inputs

### Quartic, width two

Set X=719+720k and
\[
N(k)=\frac{(X^2-16)(X^2-49)}{720}.
\]
Then
\[
N=Q_1Q_2Q_3Q_4,\qquad N-1=18Q_5Q_6Q_7Q_8,
\]
with the factors, root-content descriptions Q=(X-r)/f, and finite bad fractions given by:

| j | Q_j(k) | r | f | bad at cut 2 | bad at cuts 2,3 | bad at cuts 2,3,4 |
|---|---|---:|---:|---:|---:|---:|
| 1 | 120k+121 | -7 | 6 | 0 | 0 | 0 |
| 2 | 240k+241 | -4 | 3 | 1/2 | 1/4 | 1/4 |
| 3 | 144k+143 | 4 | 5 | 1 | 1/2 | 1/6 |
| 4 | 90k+89 | 7 | 8 | 1/2 | 1/4 | 1/6 |
| 5 | 720k+727 | -8 | 1 | 1/2 | 1/4 | 1/6 |
| 6 | k+1 | -1 | 720 | 1 | 0 | 0 |
| 7 | 360k+359 | 1 | 2 | 0 | 0 | 0 |
| 8 | 80k+79 | 8 | 9 | 1/2 | 1/4 | 1/4 |
| total | | | | 4 | 3/2 | 1 |

Use the initial progression k=720^7 s. Every Q_j is a unit at 2,3,5 on this progression. Hence the full window demand at these primes is v_2=1, v_3=2, v_5=0. The fixed-prime carries are verified in the companion exact receipt. In particular N(0)=371132047 has the required two base-3 carries at cuts 13 and 14, and its residue at those cuts persists on the progression. The base-2 demand is one.

The Taylor identity at a factor belonging to row i is
\[
N=i+\frac{A_1Q+A_2Q^2+A_3Q^3+A_4Q^4}{720},
\]
where
\[
A_1=f(4r^3-130r),\quad A_2=f^2(6r^2-65),\quad
A_3=4rf^3,\quad A_4=f^4.
\]
All A_1,A_2,A_3 are nonzero.

### Cubic, width three

Set X=1295+2520k and
\[
N(k)=1+\frac{X^3-49X}{120}.
\]
Then
\[
N=Q_1Q_2Q_3,\quad N-1=686Q_4Q_5Q_6,\quad
N-2=3Q_7Q_8Q_9,
\]
with:

| j | Q_j(k) | r | f | bad at cut 2 | bad at cuts 2,3 |
|---|---|---:|---:|---:|---:|
| 1 | 2520k+1303 | -8 | 1 | 1/2 | 1/4 |
| 2 | 630k+323 | 3 | 4 | 1/2 | 1/4 |
| 3 | 84k+43 | 5 | 30 | 0 | 0 |
| 4 | 60k+31 | -7 | 42 | 1/2 | 1/4 |
| 5 | 72k+37 | 0 | 35 | 0 | 0 |
| 6 | 45k+23 | 7 | 56 | 1/2 | 1/4 |
| 7 | 126k+65 | -5 | 20 | 1 | 1/2 |
| 8 | 1260k+649 | -3 | 2 | 1/2 | 1/4 |
| 9 | 280k+143 | 8 | 9 | 1/2 | 1/4 |
| total | | | | 4 | 2 |

Use the initial progression k=126+210^10 s. Every Q_j is a unit at 2,3,5,7 on it. The full window demands there are v_2=1, v_3=1, v_5=0, v_7=3. The companion exact receipt checks the corresponding fixed carries at the initial endpoint N=270044286469763, and their persistence on the progression.

Here
\[
N=i+\frac{A_1Q+A_2Q^2+A_3Q^3}{120},
\quad
A_1=f(3r^2-49),\quad A_2=3rf^2,\quad A_3=f^3.
\]
Every A_1 is nonzero. Exactly Q_5 has A_2=0. We discard cut 3 for this factor in the entire range u<1/2; this conservative correction is essential in the stated constant C_3.

### Reproducible finite arithmetic

The finite identities, coefficients, endpoint conventions, bad residue lists, and fixed-prime checks are recorded in:

* split-linear-phase-census.ts
  SHA256 4e30580510dc459f40dfb6a71d2a66861f0baa4353df12ad7feeeed3ec2d5257
* split-linear-phase-census.json
  SHA256 93be7eda2db17a70056d3979cfeddfd8c56ebc81b2bc25bf428390dce506b310

The exact rule behind the census is also proved in Section 4, so its finite entries can be checked without relying on floating-point calculations.

An independent implementation reconstructs the two families directly from their X-polynomials. It checks all five row-product identities, all seventeen Taylor identities, twenty-seven coefficient congruences preserving the fixed-prime carries, and all 5,184 finite phase flags against actual exact residues at large compatible integer moduli. These test moduli are not asserted prime; the check verifies the algebraic residue phases. It also verifies the strict rational bounds in Section 8.

* split_linear_transfer_audit.ts
  SHA256 ce1d3905a0b78263fc32e1274b68032018222707b721f082183b4871af2c63ce
* split_linear_transfer_audit.json
  SHA256 1d5484473892b01f82b4df71fd70327e4ed3c83012f5b5ff5a881b05c88de2aa

The finite tests do not establish the asymptotic analytic argument, which is supplied below.

## 3. Finite primes, repeated factors, and the meaning of failure

Choose a fixed B large enough to include the primes in the displayed coefficients, all nonzero A_1, all factor resultants, and all initial slopes. Increase it later as needed.

For each new prime p<=B, refine the initial progression to make every Q_j a unit modulo p. This is possible:

* In the quartic family every p>8 has fewer than p roots among the eight linear forms. At p=7 the roots X=±1,±4,±7,±8 occupy only {0,1,3,4,6}; choose X=2 or 5 modulo 7.
* In the cubic family every p>=11 has at most nine roots. The primes 2,3,5,7 were already prepared.

CRT preserves the initial carry digits. Write the resulting parameter as s, so that each factor has the form
\[
Q(s)=A s+b,\qquad A>0,\quad \gcd(A,b)=1.
\]
The denominator m (720 or 120) divides A, and b mod m agrees with the original prepared intercept. All primes of A lie below B.

For p>B, different factors cannot both be divisible by p, by the resultant condition. Discard parameters for which p^2 divides any Q(s), for some p>B. On s in (T,2T], the relative upper mass discarded for one factor is at most
\[
\sum_{p>B}\frac1{p^2}+o(1).
\]
Indeed p^2|Q(s) selects one residue modulo p^2, and p is at most O(sqrt T); summing the O(1) counting errors gives o(T). With eight or nine factors, this total can be made arbitrarily small by increasing B.

Outside this discarded set, every moving prime has total target-window demand exactly one. Thus it is enough to show that each prime p>B dividing a factor has at least one carry. There is no assumption that different primes or different factors behave independently.

## 4. Exact finite phases and their transfer to parameter density

Fix one factor and its identity
\[
N(s)=i+\frac1m\sum_{\ell=1}^d A_\ell Q(s)^\ell,
\quad A_1 A_d\ne0.
\]
For p>B dividing Q, put Q=pH. Since Q(s)=As+b,
\[
H\equiv b p^{-1}\pmod A,
\]
and therefore H mod m is fixed for this p.

At cut j<=d,
\[
\frac{N}{p^j}
 =\frac1m\sum_{\ell=j}^d A_\ell p^{\ell-j}H^\ell
  +\frac1m\sum_{\ell<j}\frac{A_\ell H^\ell}{p^{j-\ell}}
  +\frac{i}{p^j}.
\]
The first sum has fractional part r_j(H)/m, where
\[
c_j=\sum_{\ell=j}^d A_\ell b^{\ell-j}\pmod m,\qquad
r_j(H)=c_jH^j\pmod m
\]
is taken in {0,...,m-1}. This follows because pH≡b modulo m.

On a closed prime-exponent band p in [T^u0,T^u1] with u0>(j-1)/j, the remaining tail is uniformly o(1). Its eventual sign is that of the highest nonzero A_\ell with ell<j, because pH is comparable to T. Thus the exact finite good/bad rule is:

* r_j>m/2 gives a carry; r_j<m/2 and r_j>0 gives no carry.
* r_j=0 gives a carry exactly when that lower-tail sign is negative.
* r_j=m/2 gives a carry exactly when that sign is positive.

All factors here have A_1 nonzero, so there is always a nonzero lower-tail coefficient. This proves the rule used in the finite census, including endpoint phases.

There is no unsupported transfer from a uniform cofactor class distribution. For fixed p the class H mod m is deterministic, namely b p^(-1) mod m. As p ranges through reduced classes modulo m, this map is a permutation of U(m). Moreover
\[
\#\{s\in(T,2T]:p\mid Q(s)\}=T/p+O(1).
\]
For a set E of bad H classes, the fixed-modulus reciprocal-prime theorem gives
\[
\sum_{\substack{T^{u_0}<p\le T^{u_1}\\bp^{-1}\bmod m\in E}}\frac1p
 =\frac{|E|}{\varphi(m)}\log(u_1/u_0)+o(1).
\]
The O(1) counting errors sum to o(T), even up to p<=C T, since pi(C T)=o(T). Thus finite class fractions transfer directly to parameter densities. No growing-modulus prime theorem is required.

## 5. Joint equidistribution of all selected non-finite cuts

Now restrict to a closed band bounded away from the transition exponents and from u=1. Write the H progression as H=H_0+A v. Its length for s in (T,2T] is V=T/p+O(1).

For j<=d, after removing the constant finite phase modulo one, the remaining polynomial in H is
\[
P_j(H)=i/p^j+\frac1m\sum_{\ell<j}A_\ell H^\ell/p^{j-\ell}.
\]
Use such a cut only when A_(j-1)≠0 and u1<(j-1)/j.

For j>d use the entire polynomial N/p^j, and use this cut when j u1<d.

Take any fixed nonzero integer frequency vector on the selected cuts.

If its highest used cut j is at most d, the combined polynomial has degree j-1 and leading coefficient
\[
h_j A_{j-1}A^{j-1}/(mp).
\]
For large p its reduced denominator is exactly p. Also
\[
V^{j-1}/p\asymp T^{j-1}/p^j\longrightarrow\infty
\]
uniformly on the band.

If some used cut exceeds d, let j_0 be the largest such index. The combined polynomial has degree d, with leading coefficient
\[
\frac{A_dA^d}{m}\,
 \frac{h_{j_0}+h_{j_0-1}p+\cdots+h_{d+1}p^{j_0-d-1}}
      {p^{j_0-d}}.
\]
Its reduced denominator is exactly p^(j_0-d) for all sufficiently large p. Moreover
\[
V^d/p^{j_0-d}\asymp T^d/p^{j_0}\longrightarrow\infty.
\]

The inverse Weyl theorem would turn a non-vanishing normalized exponential sum into a bounded integer q for which the leading coefficient multiplied by q is O(V^(-degree)) from an integer. The exact p-power denominators make that impossible by the preceding divergence. Therefore every nonzero joint Fourier coefficient tends uniformly to zero.

The torus Weyl criterion gives a uniform no-carry proportion 2^(-r)+o(1) when r cuts are selected. Boundary points of the half-cube are harmless, by continuous upper and lower approximations.

For mixed bands, the finite bad-class flag is constant for fixed p and the remaining selected cuts have the foregoing uniform joint law. Hence their product contribution is the finite bad-class fraction times 2^(-r), after averaging p modulo the fixed m. This does not assume independence: it follows from a conditional count for each fixed p.

The exceptional cubic Q_5 is treated by omitting cut 3 for u<1/2. Its remaining cuts 2 and 4,... still satisfy the same highest-degree argument. Above u=1/2 its finite cut 2 is always good, so this factor contributes no failure there.

## 6. Small moving primes

The middle-band Fourier argument begins at a fixed exponent alpha>0. The remaining moving primes B<p<=T^alpha contribute arbitrarily little as alpha tends to zero.

For such p, consider the p-adic polynomial
\[
G_p(H)=\frac{N(pH)-i}{p}
 =m^{-1}\left(A_1H+pA_2H^2+\cdots+p^{d-1}A_dH^d\right).
\]
Here N(pH) means the displayed polynomial in Q=pH. Since p does not divide mA_1, G_p is a bijection modulo every p^K by digit lifting: its linear coefficient is a unit and every nonlinear coefficient is divisible by p.

Since p>B>w, the initial base-p digit of N is i<p/2. If none of the next K cuts carries, every one of the K digits of G_p is at most (p-1)/2. This occupies exactly
\[
((p+1)/2)^K
\]
classes modulo p^K. The H progression has step A coprime to p.

Choose beta=1/2 and
\[
K=\lfloor\beta\log T/\log p\rfloor-1.
\]
For alpha sufficiently small K>=1. The no-carry count for this p is at most
\[
(T/p+O(1))b_p^K+O(p^K),\qquad
b_p=(p+1)/(2p)\le b_0<1.
\]
Because p^K<=T^beta/p, summing the last error is O(T^beta log log T)=o(T).

The main relative sum is bounded, up to fixed constants, by
\[
\sum_{B<p\le T^\alpha}\frac1p
 \exp\!\left(-c\beta\frac{\log T}{\log p}\right).
\]
By partial summation and the reciprocal-prime bound, its limsup is bounded by a constant multiple of
\[
\int_0^\alpha \exp(-c\beta/u)\frac{du}{u},
\]
which tends to zero with alpha. This deals with all small moving primes. No probability assertion about a fixed p-adic class is being substituted for a count over a short interval: the error O(p^K) was included and summed explicitly.

## 7. Bands and the two union bounds

The following tables give the sum of the per-factor failure weights. Their integrals against du/u are the constants in Section 1. Endpoints are handled by omitting arbitrarily small neighborhoods and using the trivial divisibility count there.

### Quartic

| u range | finite cuts | equidistributed cuts | sum of weights |
|---|---|---|---:|
| 0<u<1/2 | none | 2,...,floor(4/u) | 16·2^(-floor(4/u)) |
| 1/2<u<4/7 | 2 | 3,...,7 | 1/8 |
| 4/7<u<2/3 | 2 | 3,...,6 | 1/4 |
| 2/3<u<3/4 | 2,3 | 4,5 | 3/8 |
| 3/4<u<4/5 | 2,3,4 | 5 | 1/2 |
| 4/5<u<1 | 2,3,4 | none | 1 |

The finite-cut sums are 4,3/2,1. Integrating the table gives C_4.

### Cubic

| u range | finite cuts | equidistributed cuts | sum of weights |
|---|---|---|---:|
| 0<u<1/2 | none | 2,...,floor(3/u), omitting 3 for Q_5 | 20·2^(-floor(3/u)) |
| 1/2<u<3/5 | 2 | 3,4,5 | 1/2 |
| 3/5<u<2/3 | 2 | 3,4 | 1 |
| 2/3<u<3/4 | 2,3 | 4 | 1 |
| 3/4<u<1 | 2,3 | none | 2 |

The finite-cut sums are 4 and 2. The upper two integrals combine as
\[
\log(9/8)+2\log(4/3)=\log2.
\]
This gives C_3. Counting cut 3 as random for Q_5 below 1/2 would incorrectly replace 20I(6) by 18I(6); the proof deliberately does not make that step.

Fix an error tolerance. First choose B large enough for the repeated-prime tail and all finite exceptions; then alpha small for Section 6; then choose finitely many closed bands covering [alpha,1] except transition neighborhoods of arbitrarily small logarithmic measure. On these neighborhoods the sum of trivial divisibility bounds is their logarithmic length times the number of factors, plus o(1). On any final band ending at 1 only finite phases are used, so the O(1) root-count errors remain summable. Primes between T and the largest Q(s)=O(T) have total contribution o(1).

Let T tend to infinity with these choices fixed. The first moment/union bound over all factors and all moving primes gives C_d plus the chosen errors. The fixed primes are already paid and repeated primes were discarded. This proves the statement.

## 8. Strictness without floating-point reliance

The numerical values are convenient diagnostics, but positivity can be established with rational bounds. For k>=1,
\[
\log(1+1/k)\le 1/k-1/(2k^2)+1/(3k^3).
\]
Truncate the I(6) sum after k=20 and bound its tail by 2^(-20)/21. This gives I(6)<43/10000. Together with
\[
\log(6/5)<183/1000,\quad \log(10/9)<106/1000,\quad
\log2<694/1000,
\]
one gets
\[
C_3<0.086+0.0915+0.106+0.694=0.9775<1.
\]
The logarithm bounds follow directly from alternating or positive atanh series.

Likewise I(8)<84/100000, together with
\[
\log(8/7)<0.134,\ \log(7/6)<0.155,\ \log(9/8)<0.118,\
\log(16/15)<0.065,\ \log(5/4)<0.224,
\]
gives C_4<0.37. Thus neither conclusion depends on rounding near 1.

## Sources and proof provenance

* The exact families and finite residue census were supplied by the rough_seed_theorem lane, with the exact source and receipt hashes in Section 2.
* The root agent supplied the exponent-band integration and the conservative cubic zero-coefficient correction, and independently audited the full written proof.
* The phase_geometry agent independently reviewed the exact finite-phase transfer, moving-prime Fourier argument, fixed-prime and squarefactor reductions, all exponent bands, and both integrated constants; no substantive gap was found.
* The unconditional_bridge lane independently checked the fixed-modulus transfer, the joint moving-prime Weyl argument, the repeated-prime tail, and the small-prime digit count, and wrote this proof.
* The earlier cofactor equidistribution proof appears in stratified_linear_factor_density.md.
* Terence Tao, *Equidistribution for multidimensional polynomial phases*, 6 August 2015, Corollary 5:
  https://terrytao.wordpress.com/2015/08/06/equidistribution-for-multidimensional-polynomial-phases/ .
  This is the quantitative inverse Weyl input. Ordinary PNT in fixed arithmetic progressions supplies the reciprocal-prime class asymptotic.

This is a fixed-width written theorem, not a formal proof in Lean and not the all-width solution.

