# Quadratic fibers: a five-row seed and scoped obstructions to composition

Status: written algebraic research note, 2026-11-30. The identities and finite arithmetic bounds have exact reproducible checks. The general varying-polynomial construction remains unresolved, and no carry-transfer theorem for arbitrary quadratic factors is asserted.

Call a polynomial fiber **quadratic-split** if every irreducible factor over \(\mathbb Q\) has degree at most two. Equivalently, every individual root has degree at most two over \(\mathbb Q\). Splitting over a compositum of quadratic fields is a weaker condition and is not a substitute.

The target is, for each fixed \(w\), a sequence \(N\in\mathbb Q[t]\) of unbounded degree for which \(N-i\) is quadratic-split for every \(0\le i<w\). Under the degree-two restriction, unbounded degree is exactly what would make the maximum factor degree divided by \(\deg N\) tend to zero.

## 1. A positive seed: five consecutive fibers in degree three

The rough-seed lane supplied the following construction; direct expansion independently verifies it. Put
\[
P(X)=X^3-31X,\qquad N(X)=\frac{P(X)+60}{30}.
\]
Then
\[
\begin{array}{c|l}
i&30(N-i)\\ \hline
0&(X-4)(X^2+4X-15)\\
1&(X-5)(X-1)(X+6)\\
2&X(X^2-31)\\
3&(X+5)(X+1)(X-6)\\
4&(X+4)(X^2-4X-15).
\end{array}
\]
The three displayed quadratic factors are irreducible over \(\mathbb Q\): their discriminants are \(76,124,76\).

Thus permitting quadratic factors really does exceed the available three-fiber fully split cubic example. This seed has degree ratio \(2/3\); an affine parameter change does not improve that ratio.

## 2. An exact composition criterion

Let \(N=F\circ G\) with \(F,G\in\mathbb Q[t]\) nonconstant. For a rational target \(a\), the fiber \(N-a\) is quadratic-split if and only if all the following hold:

1. Every root \(\alpha\) of \(F-a\) has degree at most two.
2. For every rational such \(\alpha\), \(G-\alpha\) is quadratic-split over \(\mathbb Q\).
3. For every quadratic such \(\alpha\), \(G-\alpha\) splits completely into linear factors over the **same field** \(\mathbb Q(\alpha)\).

Indeed, if \(G(\beta)=\alpha\), then \(\mathbb Q(\alpha)\subseteq\mathbb Q(\beta)\). When \(\alpha\) is quadratic and \(\beta\) has degree at most two, equality of these fields is forced. The converse follows from the same field-degree observation. Multiplicities cause no change.

For a quadratic inner polynomial \(G(t)=At^2+Bt+C\), condition 3 requires
\[
B^2-4A(C-\alpha)\quad\text{to be a square in }\mathbb Q(\alpha).
\]
A necessary condition is that its field norm be a rational square. Merely making this norm a square is not sufficient.

### An explicit obstruction curve for one step from the five-row seed

After a rational translation of the input, write \(G(t)=At^2+c\), \(A\ne0\). The nonrational roots in Section 1 are
\[
-2\pm\sqrt{19},\quad \pm\sqrt{31},\quad 2\pm\sqrt{19}.
\]
The norm-square conditions require rational \(u,v,z,c\) satisfying
\[
u^2=(c+2)^2-19,\qquad
v^2=c^2-31,\qquad
z^2=(c-2)^2-19.                                      \tag{1}
\]
The factor \(A^2\) in each norm does not affect this necessity.

The smooth projective normalization of (1) has genus five. The three square classes are independent in \(\overline{\mathbb Q}(c)^\times/\overline{\mathbb Q}(c)^{\times2}\), since their six simple zeros are distinct. The resulting degree-eight cover of the \(c\)-line has six branch points of inertia two and is unramified at infinity. Riemann–Hurwitz gives
\[
2g-2=-16+6\cdot4=8.
\]
This is a precise curve that a proposed quadratic amplification must address. No assertion is made here about its finite rational points or about the additional square conditions needed after solving (1).

## 3. Fixed finite collections of composing polynomials cannot amplify indefinitely

**Theorem.** Fix distinct \(a,b\in\mathbb Q\), an integer \(r\ge1\), and a finite collection \(\mathcal F\subset\mathbb Q[t]\), every member of degree at least two. There is a bound on the degrees of all compositions of members of \(\mathcal F\) for which every root of both \(N-a\) and \(N-b\) has degree at most \(r\) over \(\mathbb Q\).

**Proof.** Let \(h\) be the absolute logarithmic Weil height. For each \(f\in\mathcal F\), with \(d_f=\deg f\), choose \(C_f\ge0\) such that
\[
h(f(\alpha))\ge d_fh(\alpha)-C_f
\quad\text{for every }\alpha\in\overline{\mathbb Q}.
\]
Set
\[
H=\max\left\{h(a),h(b),\,\max_{f\in\mathcal F}
\frac{C_f}{d_f-1}\right\}.
\]
If \(h(\beta)\le H\) and \(f(\alpha)=\beta\), then
\[
h(\alpha)\le\frac{H+C_f}{d_f}\le H.
\]
Working backwards along any composition shows that every root of either target fiber has height at most \(H\). Northcott's theorem makes
\[
U=\{\alpha:[\mathbb Q(\alpha):\mathbb Q]\le r,\ h(\alpha)\le H\}
\]
a finite set independent of the composition.

Write \(D=\deg N\), and let \(s_a,s_b\) count distinct roots of the two fibers. A root of multiplicity \(m\) in a fiber contributes \(m-1\) to the zero divisor of \(N'\). The two fibers are disjoint, so
\[
(D-s_a)+(D-s_b)\le D-1,\qquad s_a+s_b\ge D+1.
\]
Therefore \(D+1\le |U|\), proving the bound. This proof includes repeated roots and the case of exceptional individual fibers. \(\square\)

The external height inputs are the height transformation rule and Northcott finiteness. They are stated together in J. H. Silverman's authored [2024 Arizona Winter School notes, Theorem 4.8(a–d)](https://swc-math.github.io/aws/2024/2024SilvermanNotes.pdf), applied to the morphism \(f:\mathbb P^1\to\mathbb P^1\) and the hyperplane divisor. The original Northcott paper is [*An inequality in the theory of arithmetic on algebraic varieties*, 1949](https://doi.org/10.1017/S0305004100025202).

In particular, iterating one fixed polynomial cannot accomplish the target at any width at least two. The two-target hypothesis matters: \(t^{2^k}\) has the single fully split fiber above zero at every depth.

**Scope.** The theorem assumes fixed target values and a fixed finite collection of degree-at-least-two maps. It does not exclude arbitrarily varying polynomials or unrestricted coefficient growth. Rational affine changes of the input preserve root degrees and cannot evade its conclusion for an underlying composition; varying affine changes of the output can change the target heights and are outside these hypotheses.

More generally, the same proof applies to any collection for which the height defects admit a uniform bound \(C_f/(d_f-1)\le H_0\). No assertion that an arbitrary varying collection satisfies this condition is intended.

## 4. Chebyshev and power families have absolute degree bounds

Let \(T_D\) be the Chebyshev polynomial defined by
\[
T_D\left(\frac{z+z^{-1}}2\right)
=\frac{z^D+z^{-D}}2.
\]

**Proposition.** If \(T_D(t)-q\), \(q\in\mathbb Q\), is quadratic-split, then
\[
\varphi(D)\le16,\qquad D\le60.                         \tag{2}
\]

**Proof.** Choose a nonzero root \(s\) of \(s^2-2qs+1=0\), choose \(z_0^D=s\), and put \(z_1=z_0\zeta_D\) for a primitive \(D\)-th root of unity. Each
\[
x_j=(z_j+z_j^{-1})/2
\]
is a root of \(T_D-q\), hence has degree at most two. Since \(z_j\) solves \(z^2-2x_jz+1=0\), each \(z_j\) has degree at most four. Consequently
\[
\varphi(D)=[\mathbb Q(\zeta_D):\mathbb Q]
\le[\mathbb Q(z_0,z_1):\mathbb Q]\le16.
\]
The maximum integer with totient at most 16 is 60, giving (2). \(\square\)

The same conclusion holds for
\[
N(t)=A\,T_D(Bt+C)+E,\qquad A,B\in\mathbb Q^\times,\quad C,E\in\mathbb Q,
\]
if even one rational fiber is quadratic-split. Thus arbitrary rational affine parameters, even varying with \(D\), do not permit unbounded degree within the Chebyshev family. The bound 60 is a necessary upper bound, not a claim that degree 60 is attainable.

For completeness the totient maximum has a finite, certified verification: the prime-power formula gives \(\varphi(n)^2\ge n/2\), so \(\varphi(n)\le16\) implies \(n\le512\). Exact evaluation on this complete interval gives
\[
\{n:\varphi(n)\le16\}=
\{1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,
20,21,22,24,26,28,30,32,34,36,40,42,48,60\}.
\]
This is an exhaustive arithmetic consequence of the proved bound, not a bounded search for polynomial families.

Similarly, for
\[
N(t)=A(Bt+C)^D+E,
\]
a quadratic-split fiber at any rational value different from \(E\) forces \(\varphi(D)\le4\), hence \(D\le12\). Two nonzero roots in the transformed coordinate differ by a primitive \(D\)-th root of unity; the compositum of their degree-at-most-two fields has degree at most four. At two distinct targets one is necessarily different from \(E\).

## 5. What Belyi constructions do and do not establish

Belyi theory supplies maps with prescribed limited branch loci; it does not bound the number-field degrees of the individual points in a fiber. For the precise distinction between a map and its field of definition, see [Sijsling–Voight, *On computing Belyi maps*, Introduction and Section 1](https://www.numdam.org/item/10.5802/pmb.5.pdf).

A concrete counterexample to the proposed implication is enough: \(t\mapsto t^\ell\) is a Belyi map defined over \(\mathbb Q\), but for a prime \(\ell\) its fiber above one contains \(\zeta_\ell\) of degree \(\ell-1\). Rational coefficients and a two-point finite branch description therefore supply no quadratic-splitting guarantee.

Repeated compositions from a fixed finite collection of Belyi polynomials are covered by Section 3. General families of varying Shabat/Belyi polynomials are not excluded by that theorem. A construction in that class must prove the arithmetic fiber condition separately.

## 6. Exact form of the unresolved general algebraic problem

Let \(\lambda\) be the leading coefficient of a putative degree-\(D\) polynomial \(N\), and let \(R_i\) be the multiset of roots of \(N-i\). Newton's identities show that the construction is equivalent to finding multisets of \(D\) algebraic numbers, each of individual degree at most two, that are stable under every automorphism of \(\overline{\mathbb Q}/\mathbb Q\) (with multiplicities), such that
\[
\sum_{\alpha\in R_i}\alpha^k
\quad\text{is independent of }i\quad(1\le k<D),
\]
while
\[
\sum_{\alpha\in R_i}\alpha^D-\sum_{\alpha\in R_j}\alpha^D
=\frac{D(i-j)}{\lambda}.
\]
Each quadratic pair can be written \(a\pm\sqrt b\), \(a,b\in\mathbb Q\), so all these conditions become rational polynomial equations. Conversely these equalities recover monic root polynomials differing only in the required constant terms.

This is a conjugate-pair version of the ideal equal-moment problem. The five-row seed solves it at \(D=3\). This note supplies no unbounded-degree construction and no general impossibility theorem for those rational equations.

## Verification record

The companion `quadratic_fiber_obstructions_audit.ts` verifies all five polynomial identities by exact integer convolution, all three nonsquare discriminants, and the complete totient lists underlying the bounds 60 and 12. Its JSON receipt records the results. These finite checks do not verify the height theorem or replace the written field-degree and ramification arguments. No Lean verification is claimed.

