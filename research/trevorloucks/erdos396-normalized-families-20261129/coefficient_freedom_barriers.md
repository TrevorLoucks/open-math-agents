# Unconditional bridges: exact coefficient-freedom barriers and one compatible payment construction

Status: written elementary lemmas and a standard-sieve corollary, for independent review. No unconditional proof of Erdős 396 is claimed. This note does not replace the normalized Schinzel-H certificate.

The target remains, for every fixed width w, an integer n such that
\[
\prod_{i=0}^{w-1}(n-i)\mid B(n),\qquad B(n)=\binom{2n}{n}.
\]
The work below asks whether coefficient freedom or known polynomial prime-pattern theorems can remove the prime-value hypothesis. It proves two exact obstructions to such direct replacements, and records a construction that pays all preselected moving prime powers but exposes the unavoidable new cofactors.

## 1. A large-prime obstruction

**Lemma 1.** Suppose n>=w, 0<=i<w, and a prime p divides n-i. If p>2(w-1) and p^2>2n, then p does not divide B(n).

Indeed n mod p=i<p/2, so there is no carry at the first p-adic cut. For every j>=2 one has p^j>2n, so n mod p^j=n<p^j/2. Kummer gives v_p B(n)=0.

Consequently, along any successful unbounded family, every prime divisor of every target row is at most sqrt(2n), apart from the fixed finite set p<=2(w-1), which also lies below sqrt(2n) eventually.

## 2. Generic polynomial CRT perturbation cannot finish with one prime cofactor per row

Work over Q[t]. Let Q_0,...,Q_(w-1) be pairwise coprime nonconstant polynomials, with degrees d_i, and set
\[
L=\prod_i Q_i,\qquad d=\deg L=\sum_i d_i.
\]
Let P be the reduced polynomial CRT solution
\[
P\equiv i\pmod {Q_i},\qquad \deg P<d.
\]
Every polynomial solution of these congruences is uniquely
\[
N=P+LV.
\]

**Proposition 2.** Suppose V is nonzero, N(t) is a positive integer for all sufficiently large parameters under consideration, and the only unpaid cofactor in each row is a polynomial R_i(t) taking prime values:
\[
N(t)-i=c_i Q_i(t)R_i(t),
\]
where each c_i is a fixed nonzero rational number. If there are infinitely many successful simultaneous prime-value parameters, then necessarily
\[
\frac{wD}{2}\le \sum_i d_i=D-\deg V,
\qquad D=\deg N.
\]
Thus the inequality is necessary for any completion scheme that both promises unbounded simultaneous-prime parameters and asserts that those parameters solve the target. A claim only about all sufficiently large prime-value parameters, without their existence, could be vacuous.

**Proof.** Since P is reduced and V is nonzero, the two summands in P+LV have different degrees. Thus there is no leading-term cancellation and
\[
D=d+\deg V.
\]
Also e_i:=deg R_i=D-d_i. Clear the finitely many fixed rational denominators. Any sufficiently large prime value p=R_i(t) avoids them, and hence divides the integer N(t)-i. If e_i>D/2 then
\[
p/\sqrt{2N(t)}\longrightarrow\infty,
\]
contradicting Lemma 1 at every sufficiently large parameter. Therefore e_i<=D/2, or d_i>=D/2. Summing proves the assertion. ∎

Exact consequences:

* For w>=3, even a nonzero constant V is impossible in this completion scheme.
* If deg V>0, then w<2. Thus a genuinely nonconstant perturbation already rules out width 2.
* The only width-2 degree possibility with V nonzero is constant V and d_0=d_1=D/2.
* V=0 is a real exception. The reduced CRT interpolant can have D<sum d_i; this argument does not exclude it.
* If an unreduced P is initially used, reduce it and absorb its quotient into V. It is the resulting effective V that matters.
* Fixed integer contents, fixed denominators, or invertible affine changes of the parameter do not change these degree comparisons.
* A degree-D/2 prime cofactor is not automatically paid. If N~c t^D and R_i~b_i t^(D/2), the leading-coefficient condition b_i^2<=2c is necessary, and the actual cut still depends on the residue of N modulo R_i^2. Equality is a boundary requiring lower terms.
* This is a barrier only to the displayed architecture. It says nothing against a different nonlinear identity, multiple genuinely small factors in a row, or a proof that pays composite cofactors directly.

In particular, adding free coefficients through V and then appealing to an averaged prime-values theorem for one final cofactor per row cannot solve the all-width problem. The obstruction persists even if the averaged prime-values theorem were perfect.

## 3. Polynomial graph factors collapse to one effective variable

The unconditional theorems of Tao and Ziegler produce prime patterns a+P_r(s), with an additive parameter a shared by all forms. One might hope to choose many auxiliary variables s and factor all target rows into such forms.

The following obstruction is stronger than the affine-hyperplane version: the shifts P_r may be arbitrary polynomials, in any number of auxiliary variables.

**Lemma 3 (graph separation).** Let K be an algebraically closed field. Let N(a,s) belong to K[a,s_1,...,s_m]. Suppose
\[
a+P(s)\mid N(a,s)-i,\qquad a+Q(s)\mid N(a,s)-j,
\qquad i\ne j.
\]
Then P-Q is a nonzero constant.

**Proof.** If P-Q vanished at some s=s_0, setting a=-P(s_0) would make N equal both i and j. Thus P-Q has no zero in affine m-space. A nonconstant polynomial over an algebraically closed field has a zero, so P-Q is constant. The constant cannot be zero for the same reason. ∎

For m=1 the zero-existence step is just the fundamental theorem of algebra; the multivariable statement follows by restricting to a suitable affine line.

**Proposition 4 (two complete fibers).** Suppose two distinct fibers factor completely as
\[
N-i=c_i(s)\prod_r(a+P_r(s)),\qquad
N-j=c_j(s)\prod_\ell(a+Q_\ell(s)),
\]
with nonempty products. Then there are a polynomial P_*(s) and a univariate polynomial H in K[z] such that
\[
N(a,s)=H(a+P_*(s)).
\]
All graph shifts P_r and Q_\ell differ from P_* by constants.

**Proof.** Apply Lemma 3 to every cross-fiber pair. Fix one Q_\ell to see that all P_r differ from it by constants; then fix one P_r to do the same for every Q_\ell. Both products have the same degree in a, and the leading coefficient of N shows c_i(s)=c_j(s)=c(s). Their difference is the nonzero constant j-i, so c(s) divides a nonzero constant and is itself constant. Substituting z=a+P_*(s) in either complete factorization gives H. ∎

Constant nonzero slopes alpha_r a+P_r(s) are included by dividing each factor by alpha_r.

This has two consequences for a direct prime-pattern replacement:

1. The auxiliary variables do not provide new freedom for the prime values. They merely reparametrize a fixed linear constellation H(z)-i and H(z)-j.
2. In the common-zero-constant-term version P_r(0)=0, cross-fiber graph factors are impossible at all: they would coincide at (a,s)=(0,0). In the distinct-leading-coefficient version of the later theorem, the graph separation conclusion makes the required distinctness fail.

If only selected factors are graph forms, the same separation conclusion applies to those factors, but the other factors remain an unpaid burden. This is exactly the distinction relevant to the original problem.

## 4. A variable denominator does not rescue large prime patterns by itself

A rational function can avoid the preceding intersection argument because two products may differ by a nonconstant denominator. There is then an elementary arithmetic obstruction.

**Lemma 5.** Let M be a nonzero integer and c a nonzero integer. If
\[
\frac{c\prod_r q_r}{M}
\]
is an integer and all q_r are primes exceeding |M|, then M divides c.

**Proof.** Every q_r is coprime to M, so the product is coprime to M. ∎

Thus a proposed variable denominator M(s), with fixed numerator coefficient c, cannot be unbounded in a regime where all prime-pattern values exceed |M(s)|. This includes the narrow-shift regime after choosing the shift exponent small enough relative to deg M.

A concrete example is
\[
(a+t)(a+2t)-a(a+3t)=2t^2.
\]
The quotient
\[
n=\frac{(a+t)(a+2t)}{2t^2},\qquad
n-1=\frac{a(a+3t)}{2t^2}
\]
would turn four prime terms of an arithmetic progression into adjacent rows, but if all four terms are primes greater than 2t^2, neither quotient can be an integer. Setting a=tb cancels the denominator, but then each prime-pattern term is t times a linear factor, so it is composite when t>1 and the factor exceeds 1.

Normalizing each graph factor by a variable divisor can evade Lemma 5, but it produces prime forms with parameter-dependent slopes after an integral substitution. The quoted polynomial-progression theorems do not supply such simultaneous prime values. No general impossibility claim is made for these more complicated rational constructions.

## 5. A positive compatible payment construction

There is a simple way to pay all moving prime powers of a preselected short block while making them divide the correct target rows. It shows that the obstruction in Section 2 is about the newly introduced cofactors, rather than an inability to pay the selected factors.

Fix w and set
\[
L(t)=\prod_{i=0}^{w-1}(t+i),\qquad
N_J(t)=L(t)^J-t,\qquad J\ge2.
\]
Then
\[
N_J(t)-i=(t+i)\left(\frac{L(t)^J}{t+i}-1\right).       \tag{5.1}
\]

**Lemma 6 (negative-tail block).** Let t be a positive integer. If p^a exactly divides L(t) and
\[
p^{a(J-1)+1}>2t,
\]
then v_p B(N_J(t))>=a.

**Proof.** For every integer e in
\[
a(J-1)+1,\ldots,aJ
\]
one has p^e|L(t)^J and p^e>2t. Therefore
\[
N_J(t)\bmod p^e=p^e-t>p^e/2.
\]
These are a distinct Kummer carries. ∎

Moreover the entire target-window demand at a prime p|L(t) is exactly a=v_p L(t). For each row in which p divides t+i, the quotient in parentheses in (5.1) is -1 modulo p, since
\[
Jv_pL-v_p(t+i)\ge1.
\]
For the other rows, N_J-i is nonzero modulo p. Thus no hidden extra demand from the new cofactors occurs at a selected prime.

**Standard-sieve corollary.** For every w there is a fixed integer J and infinitely many t such that every prime dividing L(t) pays its full demand in the target window at N_J(t). Equivalently,
\[
L(t)\mid B(N_J(t)),
\]
with the selected factors embedded as in (5.1), and with no additional target-window valuation at their prime support. One obtains at least cT/(log T)^w such t up to T on a fixed progression, for some c>0.

Here is a proof with the finite-prime and repeated-prime issues explicit.

Choose S to contain every prime at most w. On a sufficiently small p-adic ball about any fixed positive t_0, all v_p(t+i) are fixed for p in S. Write their sum as H_p. Since
\[
N_J'(t)=J L(t)^{J-1}L'(t)-1\equiv-1\pmod p
\]
whenever p|L(t), the polynomial is a p-adic bijection on that ball onto a ball of the same radius. By further digit lifting, arrange H_p successive higher digits of N_J to be p-1. This supplies H_p carries without changing the row valuations. Primes in S with H_p=0 impose no demand. CRT combines these finitely many preparations into t=r+Ms.

Take S to be exactly the primes at most w; the final modulus M has prime support in S. Divide each t+i by its fixed S-part g_i. The resulting linear forms are primitive, because their constant terms are p-adic units at primes p in S while their leading coefficients M/g_i have no prime divisors outside S. They have no roots modulo p in S. At every p outside S their leading coefficients are nonzero, and the w roots are distinct: any equality of two roots would imply p divides j-i, impossible for 0<|j-i|<w<p. Consequently their product has root count exactly 0 for p in S and exactly w for p outside S. This local density is independent of J and of the Hensel progression.

The standard lower-bound sieve therefore gives a delta>0 depending only on w, and c>0 depending on the fixed family, such that at least cX/(log X)^w parameters s<=X have every prime factor of the normalized forms greater than X^delta. Thus delta may be fixed before choosing J; there is no circular dependence on the subsequent progression. Choose J with delta(J-1)>1. As t is comparable to X on the final progression, every moving p satisfies
\[
p^{a(J-1)+1}\ge p^{J}>X^{\delta J}>2t
\]
for large X. Lemma 6 pays the full exponent a, with no squarefree assumption.

One way to justify the sieve input is to use the root count
\[
\#\{s\le X:d\mid F(s)\}
 =X\rho_F(d)/d+O(\rho_F(d))
\]
for squarefree d and the fundamental lemma with level D=X^(1/2). Since rho_F(d)<=w^omega(d), the sum of the remainder terms up to D is O(D(log D)^(w-1)); choosing delta small enough makes the lower sieve constant positive. This is far below the prime-value boundary.

**Limit.** The remaining cofactors
\[
L(t)^J/(t+i)-1
\]
have degree wJ-1, while N_J has degree wJ. For w>=2 their prime values are fatal by Lemma 1. They must be factored and their composite prime powers paid by an additional idea. For a small exact illustration, take w=3, t=1, J=2. Then L=6 and N=35. Both selected primes 2 and 3 satisfy Lemma 6, but the three target rows are 35, 34, 33 and the new cofactors are 35, 17, 11. The primes 17 and 11 exceed sqrt(70), so the full window fails by Lemma 1. Thus this construction does not solve the original problem, even though every prime in a growing initial block has been paid compatibly.

## 6. Exact implications for the next bridge

The preceding lemmas narrow three proposed escapes:

* Generic CRT coefficient freedom plus one prime cofactor per row fails by degree alone for width at least 3, and already for width 2 if the free perturbation is nonconstant.
* Complete factorizations into currently available additive polynomial prime patterns collapse to one effective variable.
* Variable denominators require cancellation inside the prime factors; in the large-prime/narrow-shift regime they cannot be ignored.

The positive construction shows a concrete way to pay arbitrary multiplicities of selected moving primes without assuming that their factors are prime. Its new cofactors remain the precise outstanding obligation. A successful extension would need either a structured factorization of those cofactors into many smaller factors together with a new carry mechanism, or a genuinely different parametrization outside the two prime-pattern architectures excluded above.

No claim is made that these barriers rule out all coefficient averaging, all multivariable prime results, all almost-prime methods, or an unconditional solution.

## Primary sources checked

1. Terence Tao and Tamar Ziegler, *The primes contain arbitrarily long polynomial progressions*, Acta Mathematica 201 (2008), 213–305; corrected arXiv version:
   https://arxiv.org/abs/math/0610050v2 .
   The applicable pattern is a+P_r(s), with the P_r(0) all zero and a freely varying additive center.

2. Terence Tao and Tamar Ziegler, *Polynomial patterns in the primes*, Forum of Mathematics Pi 6 (2018), e1:
   https://arxiv.org/abs/1603.07817 .
   The introduction/abstract states the extension with distinct top-degree coefficients and local admissibility. This is still an additive-center pattern.

3. Terence Tao, *254A, Notes 4: Some sieve theory*, Lemma 17 and Corollary 19:
   https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/ .
   This supplies the lower-bound fundamental-lemma input used in Section 5. The displayed root-count verification and the application are given above.

The elementary obstructions and negative-tail calculation in this note are proved directly. No novelty or literature-priority claim is made.

