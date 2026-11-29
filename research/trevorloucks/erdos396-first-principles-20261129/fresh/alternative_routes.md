# First-principles alternatives for Erdős 396

Research handoff, 2026-11-29. Credit: Trevor Loucks.

**Status:** no proof of Erdős 396. The uniform moving-prime theorem is developed separately in `moving_prime_reduction.md`. This companion records exact reductions, a Lean-checked induction counterexample, and the limits of other global constructions. No priority claim is made for these observations.

Write \(B_n=\binom{2n}{n}\), \(P_k(n)=\prod_{i=0}^k(n-i)\). The target is the existence of \(n>k\) with \(P_k(n)\mid B_n\), for every fixed \(k\).

## 1. The generating function has an explicit algebraic-plus-logarithm form

Set
\[
s=\sqrt{1-4x},\qquad C(x)=\frac{2}{1+s},\qquad
G_k(x)=\sum_{n>k}\frac{B_n}{n(n-1)\cdots(n-k)}x^n .
\]
Direct differentiation gives
\[
G_0=2\log C,\qquad
G_k^{(k+1)}=x^{-k-1}\left((1-4x)^{-1/2}-\sum_{r=0}^kB_rx^r\right).
\]

There is an explicit finite formula. Define
\[
L_k(x)=\frac2{k!}\sum_{r=0}^k(-1)^{k-r}\binom kr B_rx^r
\]
and, with the empty sum interpreted as zero,
\[
Q_k(x)=-\frac1{k!}\sum_{r=1}^k(-1)^{k-r}\binom kr B_r
                  \sum_{j=1}^r\frac{x^{r-j}}{jB_j}.
\]
If \(\pi_{\le k}\) truncates a power series through degree \(k\), then
\[
\boxed{G_k=(\operatorname{Id}-\pi_{\le k})
             \bigl(Q_ks+L_k\log C\bigr).}                 \tag{1}
\]

**Proof.** Let \(I_r\) denote an antiderivative of \(x^{-r-1}/s\).
Since
\[
\frac{d}{dx}(s x^{-r})
=-r x^{-r-1}/s+(4r-2)x^{-r}/s,
\]
and \(B_r/B_{r-1}=(4r-2)/r\), induction gives
\[
I_r=B_r(\log x+2\log C)
       -sB_r\sum_{j=1}^r\frac{x^{-j}}{jB_j}.
\]
Insert this into the repeated-integral formula
\[
G_k=\frac1{k!}\int_0^x(x-t)^k t^{-k-1}
       \left((1-4t)^{-1/2}-\sum_{r=0}^kB_rt^r\right)dt.
\]
The subtracted Taylor polynomial cancels the \(\log x\) terms. The remaining polynomial of degree at most \(k\) is fixed by the vanishing initial coefficients, giving (1).

For example,
\[
G_1=(4x-2)\log C+1-s,
\]
and
\[
Q_2=\tfrac34-\tfrac32x,\qquad L_2=1-4x+6x^2.
\]

**Why ordinary algebraic-series integrality does not close the problem.**
All coefficient denominators of \(Q_k,L_k\) have prime factors at most \(2k\) (the case \(k=0\) is immediate). Also \(s\in\mathbb Z[[x]]\). For \(p>\max(2,2k)\), the algebraic part of (1) is therefore \(p\)-integral. The logarithmic contribution at degree \(n>k\) is
\[
\frac1{k!}\sum_{r=0}^k(-1)^{k-r}\binom kr
                         B_r\frac{B_{n-r}}{n-r}.          \tag{2}
\]
At most one denominator \(n-r\) is divisible by \(p\); its multiplier
\((-1)^{k-r}\binom kr B_r/k!\) is a \(p\)-adic unit. Thus no cancellation between different shifted denominators occurs. If \(p\mid n-r\), (1) is \(p\)-integral exactly when
\[
v_p(B_{n-r})\ge v_p(n-r).
\]
Because \(r<p/2\), the low-digit decomposition gives
\(v_p(B_n)=v_p(B_{n-r})\). The generating function has returned the original carry demand, rather than removed it.

The integer Euler-product/Witt expansion of \(C\) likewise gives ghost-component congruences, not automatic vanishing of these components. Already \(B_p\equiv2\pmod p\) for odd prime \(p\), so \(p\nmid B_p\). A new argument would have to coordinate the shifted indices in (2), beyond integrality of \(C\).

**Verification:** `alternative_routes_checks.ts` checks (1) with exact normalized BigInt rationals for 825 pairs \(0\le k\le10\), \(k<n\le80\), and checks the predicted denominator-prime restriction. This derivation is not yet Lean formalized.

## 2. Exact prime-power obstruction

Suppose \(n>k\), \(0\le i\le k\), \(a=v_p(n-i)>0\), and \(p^a>2k\). Put
\[
m=(n-i)/p^a,\quad
e=v_p(i!(k-i)!),\quad c=v_p(B_i).
\]
Then
\[
\boxed{v_p(P_k(n))=a+e,\qquad v_p(B_n)=c+v_p(B_m).}       \tag{3}
\]
For the product, all other rows have valuations \(v_p(|i-j|)\), since
\(0<|i-j|<p^a\). For the binomial coefficient, the low \(a\) digits form \(i\), and \(2i<p^a\) prevents a carry into the high block \(m\).

Kummer's theorem and \(v_p(B_m)\le\lfloor\log_p(2m)\rfloor\) imply the necessary inequality
\[
p^{\,2a+e-c}\le2(n-i).                                    \tag{4}
\]
In particular, for \(p>2k\), one has \(e=c=0\), so every exact prime-power divisor of every row must satisfy
\[
p^a\le\sqrt{2(n-i)}.
\]
This strengthens the familiar prime-size obstruction by retaining the full exponent. It does not supply sufficiency: the remaining cofactor may still have no carries. The connection with the standard Kummer/large-prime barrier should be credited, not presented as a new priority claim; see [Pomerance's author manuscript](https://math.dartmouth.edu/~carlp/catalan5.pdf).

The separate digit-count script checked (3) in 8,109 finite cases. Section 7 of `moving_prime_reduction.md` gives the same derivation. The lead also independently formalized a stronger divisibility-exponent version of the low-offset special case in `lemmas/PrimePowerWindowBarrier.lean`: if \(w\le n\), \(i<w\), \(2i<p\), \(e>0\), \(p^e\mid n-i\), and \(n^{\underline w}\mid B_n\), then \(p^{2e}\le2(n-i)\). The exponent need not be exact. This uses @mv2sa's published `PrimePowerOffsets` and Mathlib; it does not formalize the whole corrected-exponent identity (3)–(4).

## 3. Egyptian fractions and the successor-product recurrence

A squarefree \(m\) satisfying
\[
m/p\equiv-1\pmod p\qquad(p\mid m)
\]
has a carry at the \(p^2\) cut for every prime divisor, and hence \(m\mid B_m\).
For a shifted row \(m=n-i\) and \(p>2k\), the same certificate supplies that row's one unit of demand.

This condition is already a known class: weak primary pseudoperfect numbers, equivalently \(1\)-Sondow numbers. [Grau–Oller-Marcén–Sadornil, *On \(\mu\)-Sondow numbers*](https://arxiv.org/html/2111.14211v3), Theorem 1 and Proposition 2, identify the Egyptian-fraction condition and prove that \(m(m+1)\) stays in this class when \(m+1\) is prime. Their Definition 2 and Theorem 2 define the weighted condition
\[
p^{v_p(m)}\mid m/p+\mu
\quad\Longleftrightarrow\quad
\mu/m+\sum_{p\mid m}1/p\in\mathbb Z.
\]
Their Proposition 3 says that for \(\mu>1\),
\[
\mu m\in\mathfrak S_\mu
\quad\Longleftrightarrow\quad
\operatorname{rad}(\mu)\mid m\ \text{ and }\ m\in\mathfrak S_1.
\]
Thus this elementary scaling trick reduces back to the unweighted class. These results do not construct consecutive rows satisfying the required congruences.

For fixed positive \(\mu\), a prime \(p>2\mu\) dividing a \(\mu\)-Sondow number has exponent one and cofactor \(-\mu\bmod p\), hence a carry. This is a valid broader certificate, but no all-width construction emerged.

### Where the apparent induction breaks

For \(N=m(m+1)\) and an old prime \(p\mid m\), a first-higher-digit certificate is preserved:
\[
N/p\equiv m/p\pmod p.
\]
For a new prime \(p\mid m+1\), however,
\[
N/p\equiv-(m+1)/p\pmod p.
\]
This need not lie in the upper half of the residue system. A prime successor has cofactor one; a composite successor has no corresponding automatic guarantee.

Even the weaker assertion that \(m\mid B_m\) implies \(m(m+1)\mid B_{m(m+1)}\) is false:
\[
988=2^2\cdot13\cdot19,\quad
(v_2(B_{988}),v_{13}(B_{988}),v_{19}(B_{988}))=(7,1,1),
\]
but
\[
N=988\cdot989=977132,\qquad v_{23}(B_N)=v_{43}(B_N)=0.
\]
The little-endian base-23 digits of \(N\) are \((0,3,7,11,3)\); the base-43 digits are \((0,20,12,12)\). Doubling has no carries in either base.

**Lean status:** `SuccessorProductCounterexample.lean` proves the starting divisibility, both rejecting valuations, the transformed nondivisibility, and failure of the universal preservation rule. A standalone check in the pinned Lean environment passed with warnings as errors, using Kummer counts over at most ten cuts. The six audited exports used only `propext`, `Classical.choice`, `Quot.sound`. Diagnostics have been moved to `SuccessorProductCounterexampleAudit.lean`. The lead independently recompiled and audited the clean source successfully; its SHA-256 is `87941501eedde2e4630c7999e398569cb864d432da796329f870d45a9b776b3d`. No huge binomial coefficient was evaluated.

## 4. Completely split fibers: a plausible global reduction with restrictive structure

If every \(F-i\), \(0\le i\le k\), split into rational linear factors, all variable prime divisors of \(F(t)-i\) would be \(O(t)\), after clearing fixed denominators. This is materially smaller than the degree-dependent bounds in the smooth-block construction. It still exceeds the range \(T^{1/J}\) handled by the uniform parameter-digit sieve, so an additional carry mechanism remains necessary even in this favorable case.

Two fully split fibers are equivalent, via Newton identities, to an ideal Prouhet–Tarry–Escott pair. [Costello–Meyer–Naehrig](https://www.microsoft.com/en-us/research/publication/sieving-for-twin-smooth-integers-with-solutions-to-the-prouhet-tarry-escott-problem-2/) use exactly this structure to sieve twin smooth integers. Their construction supplies two normalized consecutive values, not arbitrarily many shifted fibers. [Coppersmith–Mossinghoff–Scheinerman–VanderKam](https://arxiv.org/html/2304.11254v1) develops ideal solutions and searches; it does not give a general all-width arithmetic progression of split fibers.

Having arbitrarily many split fibers is also weaker than having their values in arithmetic progression. For example, the cubic chain recorded by [Chen Shuwen](https://eslpower.org/chains.htm),
\[
(0,16,17),\ (1,12,20),\ (2,10,21),\ (5,6,22),
\]
has common first two power sums, but its products are \(0,240,420,660\), not an arithmetic progression.

### Two exact restricted-family obstructions

1. **Quadratic outer component.** If \(F=Q\circ H\) over \(\mathbb Q\), with \(Q(Y)=aY^2+bY+c\), then a rational root of \(F(X)-i\) supplies a rational root of \(Q(Y)-i\). Four equally spaced such values would make
   \(b^2-4a(c-i)\) four rational squares in a nonconstant arithmetic progression. This is impossible.

2. **Reflection symmetry, at any even degree.** Suppose
   \(F(r+X)=F(r-X)\) for a rational \(r\), and \(\deg F=2m\), with leading coefficient \(a\). If \(F-i\) splits over \(\mathbb Q\), its roots occur in opposite pairs about \(r\). Consequently
   \[
   F(r)-i=a(-1)^m u_i^2\quad\text{for some }u_i\in\mathbb Q.
   \]
   Four equally spaced split-fiber values would again give four rational squares in nonconstant arithmetic progression. This rules out the symmetric quartic and degree-six ideal-chain route.

Both use the classical four-squares theorem, with a proof in [Keith Conrad's notes](https://kconrad.math.uconn.edu/ross2007/4squarearithprog.pdf). **Neither is a universal obstruction to arbitrary polynomials.** Nonsymmetric higher-degree polynomials remain outside these arguments.

An exploratory exact-integer search enumerated cubic root triples
\((-x-y,x,y)\), \(0\le x\le y\le800\), grouping by
\(A=x^2+xy+y^2\) for \(F=X^3-AX\). Including reflected roots, it found no four split-fiber values in arithmetic progression among 215,885 groups. It found a three-term progression for \(A=2401\), with values \(-41160,0,41160\).
Files: `split_cubic_search.ts`, `split_cubic_search_800.json`.
This is only a bounded search; it is not evidence of a proved universal cubic obstruction.

## 5. A useful check on a different automatic-carry idea

A negative coefficient in the expansion at a polynomial root does not guarantee a prime carry when the polynomial factor has an uncontrolled cofactor.

For every prime \(p=4h+3\), set
\[
x=p(p+1)/2,\qquad n=x(x-1).
\]
Despite the negative linear term in \(x(x-1)\), one has
\[
n/p=(h+1)p^2+h p+(2h+1).
\]
All displayed digits are at most \((p-1)/2\); the low digit of \(n\) is zero. Hence \(p\mid n\) but \(v_p(B_n)=0\).
This gives an explicit infinite counterfamily to the unrestricted negative-coefficient shortcut. It does not contradict a theorem that imposes quantitative cofactor bounds.

The alternative-route script verified 24 instances of this family and 45,000 comparisons between independent carry-count implementations.

## 6. Remaining global requirement

The positive output is the moving-prime theorem, sharpened in its section 10 to
\[
\sum_f e_f S(J,e_f)
\]
over irreducible factors \(f^{e_f}\) of \(\prod_i(F-i)\); for squarefree shifted fibers this is \(rS(J,1)\). The root-average input is the fixed-polynomial estimate in [Rudnick–Zehavi, section 5.1](https://www.math.tau.ac.il/~rudnick/papers/RMI-2020-1234.pdf). All constants and the correcting progression must be fixed before \(T\to\infty\).

The lead's separate Balog–Wooley construction now gives a fixed polynomial family whose consecutive rows are uniformly smooth. The two results therefore apply to the same parameter family. The unresolved interval is still between \(T^{1/J}\) and the degree-dependent size of its cyclotomic factors. No Egyptian-fraction recurrence, generating-function integrality identity, or completely split-fiber construction above covers that interval.

## 7. Final global-scope check and positive synthesis

The separate moving-prime report now includes a joint unconditional corollary with the fixed-family Balog–Wooley construction: for every fixed width \(w\) and \(\varepsilon>0\), there is an \(\alpha>0\) and infinitely many \(n\) such that all \(w\) consecutive rows are \(n^\varepsilon\)-smooth and every prime \(p\le n^\alpha\) pays the entire product demand. If the fixed polynomial has degree \(D\), one safe explicit choice is
\[
J\ge2,\quad J2^J>16wD,\qquad \alpha=1/(2DJ).
\]
The proof counts surviving parameters in \([T/2,T]\), then uses \(n\ll T^D\). It does not rely on the irreducible-root-average refinement; the elementary root bound \(wD\) suffices. The unresolved interval remains \((n^\alpha,n^\varepsilon]\).

I also tested whether the free exponent choices in the smooth-block construction create independent digit variables. Fix \(M\), offsets \(b_i=M-i\), and pairwise coprime odd exponents \(\gamma_i\), with \(\Gamma=\prod_i\gamma_i\). If two positive rational constants \(C,C_0\) both satisfy
\[
MC/b_i,\ MC_0/b_i\in(\mathbb Q^\times)^{\gamma_i}
\quad\text{for every }i,
\]
then \(v_q(C/C_0)\) is divisible by every \(\gamma_i\), for every prime \(q\). Hence \(C/C_0\) is a rational \(\Gamma\)-th power. Changing these exponent lifts therefore only rescales the existing parameter in
\(MCt^\Gamma+M-1\); it does not furnish independent digit variables. Varying \(M\) changes the family, and the present estimates contain no uniform diagonal argument for that change.
