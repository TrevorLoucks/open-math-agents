# A quadratic carry sieve and the first cubic-power transfer

Status: independently agent-reviewed written proof, 2026-11-30; not formalized in Lean. Root and rough_seed_theorem independently checked the argument and both primary analytic inputs. The previously reviewed linear-factor files remain frozen. This note does not claim a solution of Erdős 396.

Write
\[
B(n)=\binom{2n}{n},\qquad F(t)=t^2-t+1,\qquad N_g(t)=t^g+1.
\]
All limiting densities below are over ordinary positive integer parameters. No existence of a density is asserted when only a limsup is used. The parameter g is fixed before the parameter range tends to infinity.

## 1. Theorem and scope

For odd multiples g of 3 tending to infinity,
\[
\limsup_{T\to\infty}\frac1T
\#\{T\le t<2T:F(t)\nmid B(N_g(t))\}=O(1/g),                 \tag{1.1}
\]
with an absolute implied constant. The same bound holds for upper natural density.

More explicitly, for g sufficiently large, put
\[
r_g=\left\lfloor\frac{3g}{5}\right\rfloor-\frac{g+1}{2}.
\]
The proof below gives a bound of the form
\[
\frac Cg+Cg^8(3/4)^{r_g}
+C(\log g)2^{-(g-1)/2}
+C E_1\bigl(\tfrac12g\log(3/2)\bigr),                     \tag{1.2}
\]
where C is absolute and E_1(x)=\int_x^\infty e^{-v}\,dv/v. The deliberately generous exponent 8 avoids optimizing constants; the displayed argument costs at most a constant times g^6 in its sieve main term.

The frozen linear-factor proof, with its finite-prime preparation replaced by Lemma 2.1 below, also gives
\[
\limsup_{T\to\infty}\frac1T
\#\{T\le t<2T:t+1\nmid B(t^g+1)\}\le L_g,                \tag{1.3}
\]
where L_g is the exponentially small constant in `stratified_linear_factor_density.md`. Consequently,
\[
\limsup_{T\to\infty}\frac1T
\#\{T\le t<2T:t^3+1\nmid B(t^g+1)\}=O(1/g)               \tag{1.4}
\]
for g≡3 mod 6. The shared prime 3 is handled in Lemma 2.1, rather than by assuming that separately paid factors automatically give a paid product.

Thus (1.4) is an actual transfer of the linear-plus problem to the sparse input X=t^3. It does not cover general X=A t^Γ, rational normalizations, all cyclotomic factors of t^g+1, or simultaneous shifted rows of Erdős 396.

## 2. Fixed primes and repeated factors

### Lemma 2.1: finitely many primes need no CRT preparation here

For each fixed prime p, fixed g≥1, and fixed E, the proportion of t with p∤t and
\[
v_p B(t^g+1)\le E
\]
tends to zero.

Proof. On the unit group modulo p^K, each fiber of u↦u^g has size at most 2g, uniformly in K. For odd p the unit group is cyclic and the bound g suffices; for p=2 use C_2×C_{2^{K-2}} when K≥3. A residue a modulo p^K whose doubling has at most E carries has at most E carry positions. For odd p, after choosing those positions, each no-carry digit has at most (p+1)/2 choices and each remaining digit at most p choices. The count is
\[
O_{p,E}\bigl(K^E((p+1)/2)^K\bigr)=o(p^K).
\]
For p=2 the carry positions are exactly the 1-digits, giving O_E(K^E). At most 2g times these counts can be attained by t^g+1 with t a unit. First let T→∞ with K fixed, then K→∞. Kummer's identity identifies these digit carries with v_p B. □

Every prime divisor of F(t), t+1, or their product has p∤t. For each fixed p the tail probability that its valuation in one of these denominators exceeds E tends to zero as E→∞. For F, this follows from simple roots outside p=3 and v_3 F(t)≤1; for t+1 it is immediate. Therefore each fixed p fails to pay its full required valuation with density zero. This includes the combined demand v_3((t+1)F(t)).

For p>P_0, discard parameters with p²|F(t). There are at most two roots modulo p² when p>3, and p²≤F(t)≪T² implies p≪T. Hence
\[
\#\{T\le t<2T:\exists p>P_0,\ p^2\mid F(t)\}
\le 2T\sum_{p>P_0}p^{-2}+O(\pi(C T))
=O(T/P_0)+o(T).                                          \tag{2.1}
\]
No squarefree-values conjecture or deep squarefree theorem is used. Let P_0→∞ after the other fixed parameters are chosen. Outside this discarded set, every relevant p>P_0 has demand one. Failure is therefore exactly absence of every carry at that p.

## 3. An exact deterministic carry above T^(5/3)

Write g=3m with m≥3 odd. Since t³=-1+F(t)(t+1),
\[
t^g+1=\sum_{k=1}^m(-1)^{m-k}\binom mk F(t)^k(t+1)^k.
\]
Using (t+1)²=3t+F(t) gives the exact remainder modulo F(t)³:
\[
R_3(t)=mF(t)(t+1)-3\binom m2 F(t)^2t.                    \tag{3.1}
\]
It has degree 5 and negative leading coefficient. Thus R_3(t)<0 for t sufficiently large, and |R_3(t)|≤C_g T^5 on [T,2T]. If p|F(t) and
\[
p\ge C'_g T^{5/3},
\]
with a sufficiently large fixed C'_g, then
\[
-p^3/2\le R_3(t)<0.
\]
Since p³|(N_g(t)-R_3(t)), the residue N_g(t) mod p³ lies in [p³/2,p³). There is a carry at cut 3. This pays demand one. Repeated p factors have already been treated by (2.1).

## 4. Two elementary sieve facts

Let P be a set of primes q≥7, and let ω(q) be either 2/q or 2/(q+1). Extend ω multiplicatively to squarefree integers supported on P. Write
\[
h(d)=\prod_{q\mid d}(\omega(q)^{-1}-1),\qquad
G(z)=\sum_{d\le z}\frac{\mu^2(d)}{h(d)}.
\]
The sum is supported on P. There are real weights λ_d, supported on d≤z, with λ_1=1 and |λ_d|≤d, such that
\[
\sum_{d,e\le z}\lambda_d\lambda_e\omega([d,e])=G(z)^{-1}. \tag{4.1}
\]
For every positive integer a having no prime divisor in P up to z,
\[
1\le \left(\sum_{d\mid a}\lambda_d\right)^2.             \tag{4.2}
\]
Indeed, writing y_r=\sum_{r\mid d}\lambda_d\omega(d) diagonalizes the quadratic form as \sum_r h(r)y_r². The condition λ_1=1 is \sum_r μ(r)y_r=1. Equality in Cauchy–Schwarz gives y_r=μ(r)/(h(r)G(z)). Möbius inversion gives
\[
\lambda_d=\frac{\mu(d)}{\prod_{q\mid d}(1-\omega(q))}
\frac{G_d(z/d)}{G(z)},
\]
where G_d omits primes dividing d. This proves (4.1), the support, and |λ_d|≤\prod_{q\mid d}(1-ω(q))^{-1}≤d. For a prime a>z, the sum in (4.2) is exactly 1.

Now take P={q≡1 mod 3:q∤H}. For ω(q)=2/q, define
\[
U(H)=\prod_{\substack{q\mid H\\q\equiv1\ (3)}}(1-2/q)^{-1}.
\]
Uniformly in positive H and z→∞,
\[
G(z)\gg \frac{\log z}{U(H)}.                            \tag{4.3}
\]
To see this, expand the finite Euler product over q≤z^{1/10}, q∈P. Give each resulting squarefree integer d its product weight, normalized to probability. Its expected log d is
\[
\sum_{q\le z^{1/10},q\in P}\omega(q)\log q
\le 2\sum_{q\le z^{1/10}}\frac{\log q}{q}
\le (1/5+o(1))\log z.
\]
At least half the Euler-product mass has d≤z by Markov's inequality. Mertens' theorem in the fixed classes modulo 3 gives
\[
\prod_{\substack{q\le z^{1/10}\\q\equiv1\ (3)}}(1-2/q)^{-1}
\asymp\log z.
\]
Removing q|H costs at most U(H), proving (4.3). For ω(q)=2/(q+1) and H=1, the identical argument gives G(z)≫log z.

Finally, let ρ(H)=#{r mod H:F(r)≡0 mod H}. Then
\[
\sum_{H\le Z}\rho(H)U(H)\ll Z,
\qquad
\sum_{H\le Z}\frac{\rho(H)U(H)}H\ll\log(2Z),            \tag{4.4}
\]
with absolute constants. Here is a direct majorant. Put a=1*χ_{-3}; it is nonnegative and \sum_{n≤Z}a(n)≪Z by the Dirichlet hyperbola argument and bounded partial sums of the fixed character. Let b be nonnegative multiplicative, with b(q^k)=4/(q-2) for split q≡1 mod 3 and k≥1, and b(q^k)=0 for other primes. At split q,
\[
\rho(q^k)U(q^k)=2+4/(q-2)\le(a*b)(q^k).
\]
The inequality also holds at inert primes and at 3, since ρ(3)=1 and ρ(3^k)=0 for k≥2. Moreover,
\[
\sum_n\frac{b(n)}n
=\prod_{q\equiv1\ (3)}\left(1+\frac4{(q-2)(q-1)}\right)<\infty.
\]
Convolution and partial summation prove (4.4).

## 5. Stand-alone central-band lemma

There is an absolute C such that, uniformly for fixed 0<δ≤1/10,
\[
\limsup_{T\to\infty}\frac1T
\sum_{T^{1-\delta}<p\le T^{1+\delta}}
\#\{T\le t<2T:p\mid F(t)\}\le C\delta.                 \tag{5.1}
\]
This counts every prime incidence; it therefore bounds any carry-selected subset without requiring a carry-compatible spectral estimate in this band.

### External input, with the needed hypotheses

Grimmelt–Merikoski, *On the greatest prime factor and uniform equidistribution of quadratic polynomials*, arXiv:2505.00493v2, Theorem 1.4, gives the Type I estimate for aℓ²+h with h positive squarefree. For fixed a=1,h=3, smooth fixed-scale weights, X≈T, 1≤D≤K≤X², and D≤X^{1/2}, it specializes to
\[
\sum_{d\le D}|R_d|
\ll T^{1/2+\theta+o(1)}D^{1-2\theta},\qquad \theta\le7/64, \tag{5.2}
\]
where
\[
R_d=\sum_{k\equiv0\ (d)}\psi_1(k/K)
\left(\sum_{\ell^2+3\equiv0\ (k)}\psi_2(\ell/X)
-\frac{\rho_{1,3}(k)}kX\int\psi_2\right).
\]
The support conditions are ψ_1⊂[1,2], ψ_2⊂[-1,1], with bounded derivatives of every fixed order. The full theorem contains D^{1/2}T^{1/2}(D^{1/2}+3^{1/4})(1+T/[D(D+√3)])^θ; (5.2) is its consequence for the growing D used below. No power-saving estimate for sums over prime moduli is assumed.

### Applying the input

For odd p, p|F(t) iff p|(2t-1)²+3. Take X=8T and a fixed nonnegative ψ_2≥1 on [1/4-ε,1/2], supported in [-1,1]. We may drop the parity restriction on ℓ=2t-1 for an upper bound. A bounded number of fixed smooth ψ_1 at comparable scales majorize each dyadic prime interval [K,2K]. Restrict k to (k,6)=1 by inclusion–exclusion, which replaces R_d by R_d-R_{2d}-R_{3d}+R_{6d}; (5.2) remains valid with a constant factor and D replaced by 6D.

On (k,6)=1, ρ_{1,3}(k)=ρ(k). For squarefree d supported on split primes, the elementary mean-value calculation is
\[
\sum_{\substack{k\equiv0\ (d)\\(k,6)=1}}
\psi_1(k/K)\frac{\rho(k)}k
=\mathfrak c\,\omega_*(d)\int_0^\infty\frac{\psi_1(v)}v\,dv
+O_\varepsilon(K^{-1/2+\varepsilon}d^\varepsilon),         \tag{5.3}
\]
where ω_*(q)=2/(q+1) and \mathfrak c>0 is fixed. For completeness, the Dirichlet series for ρ(dn)1_{(n,6)=1} is
\[
\rho(d)\frac{\zeta(s)L(s,\chi_{-3})}{\zeta(2s)(1+3^{-s})}
\prod_{q\mid d}(1+q^{-s})^{-1}.
\]
Convolving the estimate \sum_{n≤x}(1*χ_{-3})(n)=L(1,χ_{-3})x+O(√x) with the remaining factors proves (5.3): their absolute coefficient series at 1/2+ε is O_ε(d^ε), after a harmless adjustment of ε. Partial summation handles ψ_1/k. The local mean factor at q|d is 2/(q+1), not 2/q.

Use the weights (4.1) with ω_*, z=T^{1/100}, and D=z². Their quadratic majorant bounds primes p>z. Formula (5.3) and G(z)≫log z give a main term O(T/log T). Its total mean-value error is o(T/log T), since K≥T^{9/10} and \sum_{d,e≤z}|λ_dλ_e|≪z^4. The coefficient of each R_m after opening the square is at most D^{1+o(1)}. Thus (5.2) bounds the spectral error by
\[
T^{1/2+\theta+o(1)}D^{2-2\theta}=O(T^{4/5}).              \tag{5.4}
\]
All constants here can be chosen uniformly in δ∈(0,1/10]. Hence each dyadic K-block contributes at most C T/log T+O(T^{4/5}). There are O(δ log T+1) such blocks between T^{1-δ} and T^{1+δ}. This proves (5.1), including that its constant does not grow as δ→0.

A restriction to a prescribed fixed progression in t was not used. Dropping such a restriction proves only an absolute upper bound, not a bound of the same relative size within that progression. The main theorem (1.1) is deliberately stated without a progression.

## 6. A carry-marked upper sieve above the parameter scale

Fix 0<δ≤1/10 and g as above. Consider
\[
T^{1+\delta}<p<C'_gT^{5/3},\qquad p\mid F(t),\qquad
v_pB(N_g(t))=0.
\]
Switch to H=F(t)/p. All such incidences have
\[
c_gT^{1/3}\le H\le4T^{1-\delta}.                         \tag{6.1}
\]
For each H and each root r mod H of F, put t=r+Hv. The quotient
\[
P_{H,r}(v)=F(r+Hv)/H
=Hv²+(2r-1)v+F(r)/H                                    \tag{6.2}
\]
is integral. For every split prime q≡1 mod 3 not dividing H, it has exactly two roots modulo q; by CRT there are 2^{ω(d)} roots modulo squarefree d formed from those primes. This remains true uniformly in r.

Select cuts
\[
J_g=\{(g+1)/2,\ldots,\lfloor3g/5\rfloor-1\},
\qquad |J_g|=r_g.
\]
For real t≈T define
\[
\phi_j(t)=H^j\frac{N_g(t)}{F(t)^j}.
\]
At a prime quotient p=P_{H,r}(v), this is exactly N_g(t)/p^j. No carries implies {φ_j(t)}∈[0,1/2) for every j∈J_g.

Choose once and for all a nonnegative trigonometric polynomial Ψ that majorizes the indicator of [0,1/2] on the circle and has mean c_0≤3/4. Such a polynomial follows by continuous majorization and uniform trigonometric approximation. Put
\[
W_H(t)=\prod_{j\in J_g}\Psi(\phi_j(t))\ge0.              \tag{6.3}
\]
It majorizes the no-carry event and has constant Fourier coefficient c_0^{r_g}.

### Uniform oscillation on the sieve residue classes

For any fixed nonzero frequency vector (h_j), let j_* be its smallest nonzero index. On t∈[T,2T],
\[
\sum_jh_j\phi_j(t)
=h_{j_*}H^{j_*}t^{g-2j_*}(1+O_g(T^{-1}+H/T²)),           \tag{6.4}
\]
and the analogous expansion holds after any fixed number of derivatives. The exponent g-2j_* is a negative nonzero integer. Thus its k-th derivative never loses its leading term. The ratio of successive selected phases is O_g(H/T²)=O_g(T^{-1-δ}), so a bounded Fourier combination cannot cancel the leading term.

Let
\[
k=\left\lceil\frac{4(g+1)}\delta\right\rceil+3,
\qquad \sigma=\frac1{100k^3},\qquad z=T^{\sigma/100}.
\]
On any additional progression v=s mod d with d≤z², the summation length is V_d≈T/(Hd)≥T^{δ/2}. Write
\[
A=H^{j_*}T^{g-2j_*}.
\]
From (6.1) and j_*≤floor(3g/5)-1, eventually
\[
T\le A\le T^{g+1}.                                     \tag{6.5}
\]
The k-th derivative with respect to the new progression parameter has constant sign and absolute size comparable to λ=A V_d^{-k}, with comparison constants depending only on fixed g, δ and the bounded frequency vector. Since kδ/2≥2(g+1), λ≤T^{-(g+1)}.

Heath-Brown, *A New k-th Derivative Estimate for Exponential Sums via Vinogradov's Mean Value*, arXiv:1601.04493v3, Theorem 1, states for k≥3 and λ≤|f^{(k)}|≤A_0λ (constant sign) that
\[
\frac1V\left|\sum_{n\le V}e(f(n))\right|
\ll_{A_0,k,\varepsilon}V^\varepsilon
\left(\lambda^{1/[k(k-1)]}+V^{-1/[k(k-1)]}
+V^{-2/[k(k-1)]}\lambda^{-2/[k^2(k-1)]}\right).           \tag{6.6}
\]
The last term is comparable to A^{-2/[k²(k-1)]}; the first two also save at least a fixed multiple of 1/k³ in the exponent of T by (6.5), V_d≥T^{δ/2}, and δk≥4(g+1). Taking ε sufficiently small gives, uniformly in H,r,d and the residue s,
\[
\sum_{v\equiv s\ (d)}W_H(r+Hv)
=c_0^{r_g}\frac{T}{Hd}
+O_{g,\delta}\left(\frac{T}{Hd}T^{-\sigma}\right).        \tag{6.7}
\]
The sum runs over r+Hv∈[T,2T]. Endpoint rounding is absorbed because T/(Hd)≥T^{δ/2}. Constants from the fixed finite Fourier expansion may depend on g, but do not change σ or the sieve main term.

### Opening the sieve without losing the mark

For each H use (4.1) with ω(q)=2/q and split q∤H. Prime quotients in (6.2) exceed z throughout the enlarged range (6.1), for T sufficiently large. Positivity and (4.2) show that the marked prime count is at most
\[
\sum_v W_H(r+Hv)\left(\sum_{d\mid P_{H,r}(v)}\lambda_d\right)^2.
\]
Open the square. For m=[d,e], there are 2^{ω(m)} admissible v-classes. Apply (6.7) on each class. The main term is exactly
\[
c_0^{r_g}\frac{T}{H}
\sum_{d,e}\lambda_d\lambda_e\frac{2^{\omega([d,e])}}{[d,e]}
=c_0^{r_g}\frac{T}{H G_H(z)}.                           \tag{6.8}
\]
For an intentionally crude error bound, use |λ_d|≤d and 2^{ω([d,e])}≤[d,e]≤z². Summing at most z² pairs bounds the error by
\[
O_{g,\delta}\left(\frac{T}{H}T^{-\sigma}z^6\right).
\]
Now sum over the ρ(H) roots and all H in (6.1). By (4.4), the total error is o_{g,δ}(T). Equations (4.3), (4.4), and (6.8) bound the main term by
\[
C c_0^{r_g}\frac{T}{\log z}
\sum_{H\le4T^{1-δ}}\frac{\rho(H)U(H)}H
\le C k^3(3/4)^{r_g}T.                                 \tag{6.9}
\]
This proves a genuine carry-marked prime upper bound. It does not infer equidistribution inside a prime subset from unweighted equidistribution: the sieve is opened first and (6.7) controls every congruence term.

## 7. Primes below the parameter scale

Set δ=2/g and α=1/g. For T^α≤p≤T^{1-δ}, p>g, and a root r mod p of F, put t=r+pv. Since r≠0 mod p and g is an odd multiple of 3, N_g(r)≡0 mod p.

Select cuts
\[
J'_g=\{(g+3)/2,\ldots,g\},\qquad |J'_g|=(g-1)/2.
\]
Modulo integers, N_g(r+pv)/p^j has degree j-1 in v, with leading coefficient
\[
\binom g{j-1}r^{g-j+1}/p.                               \tag{7.1}
\]
For a nonzero bounded integer frequency vector, its largest selected index gives the largest degree. Its leading coefficient has reduced denominator p for sufficiently large p. The cofactor interval has length V≈T/p, and at the lowest selected index
\[
V^{j-1}/p\gg_g T^{3/g}\to\infty.                        \tag{7.2}
\]
The inverse Weyl leading-coefficient theorem therefore proves joint equidistribution, uniformly in p and the root r. In detail, a nontrivial average would give a bounded q with ||qa/p||≪V^{-(j-1)}; reduced denominator p gives ||qa/p||≥1/p, contradicting (7.2). The same applies after translating the summation interval.

The no-carry box has volume 2^{-(g-1)/2}. Summing over the at most two roots and the primes gives the upper bound
\[
2^{1-(g-1)/2}\log g\,T+o_g(T).                          \tag{7.3}
\]
Only an upper bound using ρ(p)≤2 is needed; the average splitting density is not used here.

For the inverse-Weyl input see Tao, “Equidistribution for multidimensional polynomial phases” (2015), Corollary 5; this is the same primary input already audited in the frozen linear-factor proof.

## 8. The small-prime tail

Take P_0>max(g,3). For P_0<p≤T^α and a root r mod p of F, the polynomial
\[
v\longmapsto \frac{N_g(r+pv)}p
\]
is a bijection modulo p^K for every K: its linear coefficient is g r^{g-1}, a unit modulo p, and all higher coefficients are divisible by p. Choose
\[
K=\left\lfloor\frac{\log T}{2\log p}\right\rfloor.
\]
The number of residues with no carry in the following K digits is exactly ((p+1)/2)^K. Hence the no-carry count for this root is at most
\[
\frac Tp\left(\frac{p+1}{2p}\right)^K+p^K.               \tag{8.1}
\]
The total rounding error is O(T^{1/2+α})=o(T). Since (p+1)/(2p)≤2/3, the main term is bounded by the standard reciprocal-prime integral
\[
C T\int_0^α\exp\left(-\frac{\log(3/2)}{2u}\right)\frac{du}{u}
+o_g(T)
=C T E_1\left(\frac{\log(3/2)}{2α}\right)+o_g(T).        \tag{8.2}
\]
This passage follows by partial summation from the prime Mertens estimate; the integrand decays exponentially as u→0, and a dyadic prime upper bound supplies domination there. It is also exactly the small-prime-tail argument in the frozen linear proof. Taking α=1/g gives the last term in (1.2).

## 9. Assembly, the cubic transfer, and the order of limits

Fix g≡3 mod6 sufficiently large. Set δ=2/g, α=1/g, and choose P_0>g. For each fixed p≤P_0, full-demand failure has density zero by Lemma 2.1. Discarding repeated primes p>P_0 costs O(1/P_0) in upper density by (2.1). Every remaining failure is at a demand-one prime in exactly one of the following ranges:

1. P_0<p≤T^α: (8.2).
2. T^α<p≤T^{1-δ}: (7.3).
3. T^{1-δ}<p≤T^{1+δ}: (5.1).
4. T^{1+δ}<p<C'_gT^{5/3}: (6.9).
5. p≥C'_gT^{5/3}: impossible by (3.1).

First let T→∞, then P_0→∞. Since k=O(g²) when δ=2/g, (1.2) follows, and its last three noncentral terms are o(1/g). This proves (1.1). An upper bound on all sufficiently large dyadic intervals gives the same upper natural-density bound by geometric decomposition.

For (1.3), the frozen linear theorem's medium-prime, large-prime, and repeated-prime estimates work directly in the progression of modulus 1. Its only reason for deleting finitely many primes was their convenient preparation; Lemma 2.1 instead makes their full-demand failure density zero. Thus its same constant L_g bounds the unconditioned upper failure density in this special family. This is a separate strengthening, not a modification of the frozen proof.

Finally (t+1)F(t)=t³+1, and gcd(t+1,F(t)) divides 3. Outside the negligible fixed-prime-3 failure event, separate payment for these two factors gives payment of their product. The union bound using (1.1), (1.3) proves (1.4).

## 10. What this does not establish

The quadratic theorem relies on a fixed quadratic polynomial in the original parameter, a signed remainder of degree 5, and a Type I theorem whose exact hypotheses are verified for ℓ²+3. A sparse substitution inside F would increase its degree and break the central-band argument. General high-degree cyclotomic factors need a new substitute for that input. Nor does this proof show that its high-density set intersects any prescribed thinner polynomial family.

The new normalized construction in the rough-seed lane still requires either simultaneous prime values or a substantially wider carry-marked theorem. This independently reviewed written proof settles a concrete quadratic transfer case and leaves that full construction gap explicit.

## Sources and proof dependencies

- L. Grimmelt and J. Merikoski, arXiv:2505.00493v2, Theorem 1.4: https://arxiv.org/pdf/2505.00493 . Only its Type I estimate is used; the qualitative prime equidistribution theorem is not used as a shrinking-window assertion.
- D. R. Heath-Brown, arXiv:1601.04493v3, Theorem 1: https://arxiv.org/pdf/1601.04493 . Its polynomial dependence of the saving exponent on derivative order is essential to preserving exponential carry suppression.
- T. Tao, Corollary 5: https://terrytao.wordpress.com/2015/08/06/equidistribution-for-multidimensional-polynomial-phases/ . Used only for the below-parameter range.
- The fixed-modulus prime Mertens theorem, Kummer's carry identity, the elementary structure of unit groups modulo prime powers, and the quadratic character χ_{-3} are standard inputs. Selberg weights, their uniform main-term bound, and the cofactor-weight mean bound are derived in §4.
