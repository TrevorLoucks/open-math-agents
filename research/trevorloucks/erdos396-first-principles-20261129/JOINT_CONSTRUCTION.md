# A joint smoothness and growing-prime carry construction

## Status and exact conclusion

This is a complete written argument, independently reviewed within this research phase. It is **not a Lean formalization of the analytic theorem**, is **not a proof of Erdős 396**, and makes no claim of mathematical priority. Its ingredients are a Balog–Wooley style cyclotomic construction, a parameter-digit count, finite-prime preparation, and the prime harmonic asymptotic.

Write
\[
 B(n)=\binom{2n}{n},\qquad
 W_w(n)=\prod_{i=0}^{w-1}(n-i).
\]

**Theorem.** For every integer \(w\ge1\), every fixed cutoff \(B_0\ge2\), and every real \(\varepsilon>0\), there exist a real \(\alpha\) with \(0<\alpha<\varepsilon\) and infinitely many integers \(n\ge w\) for which:

1. Every prime divisor of every \(n-i\), \(0\le i<w\), is at most \(n^\varepsilon\).
2. For every prime \(p\le n^\alpha\),
   \[
   v_p(W_w(n))\le v_p(B(n)).
   \]
3. For every prime \(p\le B_0\), the inequality is strict.

The construction gives a fixed polynomial of some degree \(D\), and a positive proportion of parameters on one fixed arithmetic progression. Consequently it supplies at least \(cX^{1/D}\) such endpoints below \(X\), for some \(c>0\) and all sufficiently large \(X\). No positive natural density in the endpoint \(n\) is asserted.

The only possibly unpaid denominator primes lie in
\[
                    n^\alpha<p\le n^\varepsilon.
\]
The order of quantifiers matters: \(\alpha\) and the polynomial depend on \(w,\varepsilon,B_0\). Reducing \(\varepsilon\) changes the construction and does not hold \(\alpha\) fixed.

## 1. Fix the small primes first

Put
\[
 Q=\prod_{\substack{p\le B_0\\p\ {\rm prime}}}p,
 \qquad M=w!Q.
\]
Then \(M>w\). Every number \(n\equiv-1\pmod M\), \(n\ge w\), has
\[
 v_p(W_w(n))=v_p(w!)
       <v_p(B(n))\qquad(p\le B_0).
\]

Indeed, with \(a=v_p(w!)\), the modulus contains \(p^{a+1}\). For \(1\le j\le w\), the valuation of \(j\) is at most \(a\), hence
\[
 v_p(n+1-j)=v_p(j).
\]
The first \(a+1\) base-\(p\) digits of \(n\) are all \(p-1\), each supplying a carry on doubling. This pays the valuation of the whole product, including repeated appearances of a small prime.

The separate note [local-carries-smooth-blocks.md](analytic/local-carries-smooth-blocks.md) gives the same conclusion directly from Balog–Wooley's theorem for linear forms. Here we freeze a polynomial family so that the parameter-counting theorem can be applied without intersecting an arbitrary thin subsequence.

## 2. Freeze a polynomial family whose whole window is smooth

Let
\[
 \eta=\min(\varepsilon/2,1/8),\qquad b_i=M-1-i>0.
\]
Choose pairwise coprime, odd, squarefree integers \(\gamma_i>1\) such that
\[
 \frac{\varphi(\gamma_i)}{\gamma_i}<\eta
            \qquad(0\le i<w).
\]
Such a finite collection exists: use disjoint finite blocks of odd primes, with each product of \(1-1/p\) below \(\eta\). The divergence of the prime reciprocal sum permits each next block after any fixed previous cutoff.

Set
\[
                         D=\prod_i\gamma_i.
\]
There is a positive integer \(C\) for which \(MC/b_i\) is an integer \(\gamma_i\)-th power for every \(i\). To see this, for each prime \(\ell\) dividing \(M\prod_i b_i\), choose an exponent \(E_\ell\) satisfying
\[
 E_\ell\equiv v_\ell(b_i)-v_\ell(M)\pmod{\gamma_i}
                     \quad\hbox{for every }i.
\]
The moduli are pairwise coprime. Increase the CRT solution by a multiple of \(D\) until it is nonnegative and all exponents in \(MC/b_i\) are nonnegative. Taking \(C=\prod_\ell\ell^{E_\ell}\) gives integers \(A_i>0\) with
\[
                         MC=b_i A_i^{\gamma_i}.
\]

Now define
\[
                     F(t)=MCt^D+M-1.
\]
For every row,
\[
 F(t)-i
   =b_i\left((A_it^{D/\gamma_i})^{\gamma_i}+1\right)
   =b_i\prod_{d\mid\gamma_i}
              \Phi_{2d}(A_it^{D/\gamma_i}).
\]
Each displayed nonconstant factor has degree
\[
 \varphi(d)\frac D{\gamma_i}
 \le\varphi(\gamma_i)\frac D{\gamma_i}<\eta D.
\]
Here \(\varphi(d)\le\varphi(\gamma_i)\) follows because \(\gamma_i\) is odd and squarefree. The values of each fixed factor are \(O(t^{\eta D})\), while \(F(t)\asymp t^D\). The fixed factors \(b_i\) cause no problem for large \(t\). Thus every row is \(F(t)^\varepsilon\)-smooth for **every sufficiently large integer parameter** \(t\).

Each shifted polynomial \(F-i\) is squarefree over \(\mathbb Q\): its constant term is nonzero, and its derivative can vanish only at \(t=0\). Different shifts are coprime over \(\mathbb Q\), since they differ by a nonzero constant.

This is the familiar cyclotomic smoothing architecture of Balog and Wooley, specialized to retain the carry-paying congruence. We do not claim it as a new smooth-number construction.

## 3. Remove all sufficiently small moving primes in parameter space

The separately proved [moving_prime_reduction.md](fresh/moving_prime_reduction.md) supplies the following statement for a fixed degree-\(D\) polynomial with squarefree shifted fibers.

There is a fixed parameter progression \(t=b+Au\), giving \(G(u)=F(b+Au)\), for which the proportion of \(1\le u\le T\) having an unpaid prime \(p\le T^{1/J}\) has upper limit at most
\[
 Dw\,S(J,1),\qquad
 S(J,1)=\sum_{j\ge J}2^{1-j}\log(1+1/j)
        \le\frac4{J2^J}.
\]
The progression handles the finite exceptional primes by local Taylor expansion and Hensel lifting. It does not change the degree, squarefreeness, or eventual smoothness of the family. The original congruence \(F(t)\equiv-1\pmod M\) also survives.

This bound counts **full valuation demand**. It does not discard prime squares or assume the values \(F(t)-i\) are squarefree integers. Valuation-one branches give the displayed binomial tail; higher demands are bounded by a summable \(1/[p(p-1)]\) majorant and vanish after dominated convergence. Residue-class rounding contributes \(o(T)\).

For completeness, the key digit count on a simple root branch at a prime \(p>2w\), with \(L=\lfloor\log_p T\rfloor\), is
\[
 1+\sum_{a=1}^{L-1}E_p(L-a,a),
\]
where \(E_p(s,a)\) counts length-\(s\) base-\(p\) words with a nonzero first digit and fewer than \(a\) carries. The \(a=1\) term is
\[
 \frac{p-1}{2}\left(\frac{p+1}{2}\right)^{L-2}.
\]
Hensel lifting transfers this exact count to each polynomial root branch. Summing primes in
\[
 T^{1/(j+1)}<p\le T^{1/j}
\]
gives the coefficient \(2^{1-j}\log(1+1/j)\). The full proof, rounding estimates, repeated-factor extension, and independent finite checks are in the linked note.

The sharper irreducible-factor average can improve \(Dw\), but is not needed for the present theorem. In particular, we do not assume that the displayed cyclotomic compositions are irreducible.

## 4. Translate the cutoff back to the endpoint

Choose \(J\ge2\) with
\[
                         J2^J>16wD,
\]
so that \(DwS(J,1)<1/4\). Put
\[
                         \alpha=\frac1{2DJ}.
\]
The stated inequality \(\alpha<\varepsilon\) is automatic: for any \(i\),
\[
 \frac1D\le\frac1{\gamma_i}\le\frac{\varphi(\gamma_i)}{\gamma_i}
       <\eta\le\varepsilon/2.
\]

For all large \(T\), at least \((1/4-o(1))T\) parameters in \([T/2,T]\) pay every prime up to \(T^{1/J}\). On this interval \(n=G(u)\asymp T^D\), and
\[
                        n^\alpha\ll T^{1/(2J)}
                                  <T^{1/J}
\]
eventually. Those same endpoints therefore pay every prime up to \(n^\alpha\). All their rows remain \(n^\varepsilon\)-smooth, and the fixed primes below \(B_0\) retain strict surplus.

A positive-leading-coefficient nonconstant polynomial is eventually strictly increasing. The endpoints obtained from good parameters are therefore distinct. For an explicit count, choose \(K>0\) with \(G(u)\le Ku^D\) for every sufficiently large \(u\), and take \(T=\lfloor(X/K)^{1/D}\rfloor\). Eventually at least \(T/8\) parameters survive in the upper half. Since \(T\ge (X/K)^{1/D}/2\) for large \(X\), the choice \(c=1/(16K^{1/D})\) is safe.

Every coefficient, exponent, progression and cutoff parameter is fixed before \(T\) tends to infinity.

## 5. Why this does not finish #396

The smoothing argument bounds a factor value by a positive **integer degree** in the original parameter. Its largest displayed factor degree
\[
 D_{\max}=\max_i\frac{D\varphi(\gamma_i)}{\gamma_i}
\]
is at least two. By contrast the controlled prime cutoff in parameter space is \(T^{1/J}\), with \(J\ge2\). No choice of the fixed exponents puts the complete factor-value bound inside that cutoff.

The proof does not show that the factors in the intermediate range fail; it shows that they are still unaccounted for. A successful continuation would need a new carry mechanism for those factors, or a bound for their exceptional set relative to this same polynomial family.

Nor can one iterate the quantifiers by choosing a new \(\varepsilon<\alpha\) afterwards: that rebuilds \(D\), \(J\), and \(\alpha\). With the coefficient congruences and exponents fixed, changing the CRT exponent lifts in \(C\) only multiplies \(C\) by a rational \(D\)-th power, so it rescales the existing parameter rather than creating independent digit variables.

## Verification and provenance

- The joint implication was independently checked by the first-principles and asymptotic research agents, then audited by root.
- The exact finite carry counts were checked by two independent implementations; these tests support the counting ingredients but do not replace the analytic proof.
- The local carry and factor-packing diagnostics were separately checked by exact integer arithmetic.
- The three Lean files in this package prove narrower, explicitly identified lemmas. They do not formalize the theorem above.
- Primary construction source: A. Balog and T. D. Wooley, *On strings of consecutive integers with no large prime factors* (1998), [author manuscript](https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf), particularly the cyclotomic construction and Theorem 2.
- Carry interpretation: Kummer's theorem; see the references and precise Mathlib dependencies in the supporting notes and Lean files.

The original theorem
\[
 \forall w\ge1,\ \exists n,\quad W_w(n)\mid B(n)
\]
remains unproved.
