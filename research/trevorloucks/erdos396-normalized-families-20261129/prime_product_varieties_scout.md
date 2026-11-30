# Comparable-prime product varieties: a precise bridge and an applicability audit

Status: research scout, 2026-11-30. This note proves a reduction and rank obstructions; it does not prove the required prime-point assertion or solve the arbitrary-width case of Erdős 396. The existing fixed-width density proofs and their receipts are unchanged.

Write \(B(n)=\binom{2n}{n}\). The intended conclusion at width \(w\) is
\[
\prod_{i=0}^{w-1}(n-i)\mid B(n).
\]

## 1. A prime-point bridge with all carry conditions built into the box

Fix \(w,D\ge2\), put \(c_i=i+1\), and consider
\[
c_i\prod_{j=1}^D p_{ij}-\prod_{j=1}^D p_{0j}=-i
\qquad(1\le i<w).                                      \tag{1}
\]
Set \(n=\prod_jp_{0j}\). Thus \(n-i=c_i\prod_jp_{ij}\).

There are explicit fixed open intervals \(I_{ij}\subset(0,\infty)\), all pairwise disjoint, and an explicit fixed modulus \(M\), such that the following assertion would give infinitely many width-\(w\) witnesses:

> There are unbounded positive \(T\) and prime solutions of (1) with
> \(p_{ij}/T\in I_{ij}\), one designated coordinate in each row congruent to
> \(-1\pmod M\), and the other coordinates congruent to \(1\pmod M\).

The assertion is only needed for the particular boxes below, not for every box. It is the unproved bridge in this approach.

### The real box

For each row put \(a_i=c_i^D\), and first choose
\[
u_{iD}=a_i+\tfrac34,\qquad
u_{ij}=\left(\frac{a_i}{a_i+3/4}\right)^{1/(D-1)}
\quad(j<D).
\]
Their product is \(c_i^D\), and every fractional part lies strictly between \(1/2\) and \(1\): the first \(D-1\) values lie in \([4/7,1)\), and the last has fractional part \(3/4\). Perturb within each product constraint to make all the \(u_{ij}\) pairwise distinct, retaining these strict inequalities. Such perturbations exist because each product hypersurface has positive dimension and each forbidden equality is a proper subvariety.

Set \(x_{ij}=u_{ij}^{-1/D}\). Then
\[
c_i\prod_jx_{ij}=1,\qquad x_{ij}^{-D}=u_{ij}.
\]
Choose sufficiently small pairwise disjoint intervals \(I_{ij}\) about the \(x_{ij}\). For \(y_{ij}=p_{ij}/T\), equation (1) gives, in row \(i\),
\[
\frac{n}{p_{ij}^D}
=\frac{c_i\prod_\ell y_{i\ell}}{y_{ij}^D}
 +\frac{i}{T^D y_{ij}^D}.
\]
The first term is close to \(u_{ij}\) throughout the box; the second tends uniformly to zero. Consequently, for all sufficiently large \(T\),
\[
\left\{\frac{n}{p_{ij}^D}\right\}>\frac12.                \tag{2}
\]
This is a carry at cut \(D\), so \(v_{p_{ij}}B(n)\ge1\).

The disjoint intervals ensure that all moving primes are distinct. Eventually they exceed \(w\), so none divides any \(c_i\); each therefore requires exactly one carry. No equidistribution theorem for these carry phases is needed once the prime solutions lie in this box.

The limiting homogeneous equations have a positive nonsingular solution at \(\mathbf x\). The inhomogeneous real equations in the scaled variables also have solutions inside the box for all large \(T\): keep the row-0 product fixed and multiply one coordinate of row \(i\) by \(1-i/T^D\).

### Fixed primes and local admissibility

Take
\[
K_p=v_p(w!)+1,\qquad
M=\prod_{p\le w}p^{K_p}.
\]
The prescribed coordinate classes give \(\prod_jp_{ij}\equiv-1\pmod M\) for every row, consistently with (1), and \(n\equiv-1\pmod M\). Thus every \(p\le w\) has at least \(K_p\) carries, at cuts \(1,\ldots,K_p\). Its total required exponent is exactly
\[
\sum_{i=0}^{w-1}v_p(c_i)=v_p(w!),
\]
because the moving primes exceed \(w\). This pays every fixed coefficient.

There is no hidden prime-coordinate local obstruction: for every prime \(p\), take the designated coordinate in each row equal to \(-1\), all other coordinates equal to \(1\), and \(n=-1\). These are \(p\)-adic units satisfying (1) and the prescribed congruences. The Jacobian has full rank over \(\mathbb Q_p\). For primes dividing some \(c_i\), this is not a claim of a unit Jacobian minor modulo \(p\); ordinary nonsingularity over \(\mathbb Q_p\) still supplies a local unit solution.

Together with (2), this proves the stated reduction. Obtaining the required prime points for some \(D=D(w)\) at every width would prove the full Erdős assertion.

## 2. Exact ambient Birch rank: four, independently of the number of variables

More generally let \(c_i\ne0\), let
\[
P_i(\mathbf x_i)=\prod_{j=1}^D x_{ij},\qquad
F_i=c_iP_i-c_0P_0\quad(1\le i<w).
\]
Write \(g_i=c_i\nabla P_i\). Row \(i\) of the Jacobian has the shared block \(-g_0\), its own block \(g_i\), and zero elsewhere.

The Jacobian has rank less than \(w-1\) **if and only if at least two block gradients \(g_i\) vanish**. Indeed, a linear dependence with coefficients \(\lambda_i\) forces \(\lambda_i g_i=0\) in each own block and \((\sum_i\lambda_i)g_0=0\) in the shared block. One vanishing block cannot create a dependence; two can.

For \(D\ge2\), a product gradient vanishes exactly when at least two coordinates in its block vanish. Its zero locus has codimension two. The full rank-deficiency locus is therefore a union, over pairs of blocks, of coordinate loci of codimension four. In the ambient space,
\[
\operatorname{codim}\{\operatorname{rank}\operatorname{Jac}\mathbf F<w-1\}=4. \tag{3}
\]

In contrast, the actual affine variety \(F_i=-i\) is smooth everywhere over \(\mathbb C\). Two vanishing block gradients would make two products zero, forcing the common \(n\) to equal two distinct indices. Smoothness of the affine fiber consequently does not remedy the low rank of its leading forms.

## 3. The specialized bihomogeneous theorem also fails: partial ranks are two

Split each product as \(P_i=X_iY_i\), with \(X_i,Y_i\) products in disjoint groups of variables of positive degrees \(d_1,d_2\), \(d_1+d_2=D\). The partial block gradient in the \(X\)-variables is
\[
c_iY_i\nabla X_i.
\]
Its vanishing locus has codimension one, since setting any one \(Y_i\)-coordinate to zero suffices. The same block-dependence argument now gives
\[
\operatorname{codim}V^*_{\mathbf F,1}
=\operatorname{codim}V^*_{\mathbf F,2}=2.                \tag{4}
\]

This addresses a particularly close existing result. Yamagishi's *Diophantine Equations in Semiprimes*, Theorem 2.1, treats inhomogeneous systems whose leading forms are bihomogeneous. Writing \(R=w-1\) and \(b\) for the ratio of the logarithms of its two scales, its hypothesis is
\[
\operatorname{codim}V^*_{\mathbf F,k}>
2^{d_1+d_2}
\max\{2R(R+1)(d_1+d_2-1),\,R(bd_1+d_2)\}
\quad(k=1,2).
\]
Whenever the bidegrees are within that theorem's scope, (4) fails this hypothesis by a fixed, explicit amount. Increasing \(D\) worsens the required bound while leaving the available codimension unchanged. The same paper's Theorem 1.3 requires codimension \(>4^D\,8(2D-1)\) for its semiprime hypersurface result.

Primary source: [Yamagishi, arXiv:1709.03605v4, Theorems 1.3 and 2.1](https://arxiv.org/pdf/1709.03605v4).

The more recent prime-hypersurface result, *Diophantine equations in primes: density of prime points on affine hypersurfaces II*, Theorem 1.2, also requires an explicit rank threshold far exceeding four. It concerns a homogeneous hypersurface, not the present affine system, and does not repair (3).

Primary source: [Yamagishi, published 16 November 2026](https://link.springer.com/article/10.1007/s00605-026-02251-w).

## 4. Why the available prime-orbit and affine-sieve results do not supply the bridge

Nevo–Sarnak's determinant result, Theorem 1.4, obtains Zariski-dense all-prime matrices for matrix size at least three, subject to its congruence condition. Its proof uses a linear equation in at least three prime variables after exploiting determinant linearity. Their Remark 1.5 explicitly distinguishes the binary case. This old remark is evidence about the method's scope, not a claim here about the current open status of every binary prime-product equation.

Freezing all but one prime per row in (1) instead gives
\[
a_i p_i-a_0p_0=-i\qquad(1\le i<w).
\]
There are \(w\) prime variables and \(w-1\) independent linear equations: one affine parameter remains. Each individual equation is binary, and the full system asks for a one-parameter prime constellation. A linear combination with three terms does not eliminate the other constraints.

Primary source: [Nevo–Sarnak, *Prime and Almost Prime Integral Points on Principal Homogeneous Spaces*, Theorems 1.2, 1.4 and Remark 1.5](https://web.math.princeton.edu/sarnak/NS-final-Oct-08.pdf).

Horesh–Nevo's extension, Theorem E, explicitly assumes a form
\(\sum_{j=1}^s A_j(\mathbf y)\xi_j+G(\mathbf z)\) with \(s\ge3\), as well as an intertwined-coefficient condition. The two-monomial product difference has only two separately linear coordinates of this kind; the freezing above does not establish its hypotheses.

Primary source: [Horesh–Nevo, *Prime Points in Orbits*, Theorem E](https://arxiv.org/pdf/1707.04746).

The general affine-sieve lower bound in Nevo–Sarnak Theorem 1.2 yields a bounded number of prime factors, not prime coordinates. No applicable semisimple orbit and counting theorem for the present arbitrary-width variety has been supplied. Even if almost-prime coordinates of size \(T\) were obtained, (2) for a composite coordinate would not imply a carry for each of its prime divisors: replacing that coordinate by a divisor multiplies the phase by an uncontrolled power of its cofactor. Bounded \(\Omega\) alone does not remove that issue.

Finally, Zariski density by itself would not ensure points in these specified real boxes with every coordinate comparable to \(T\). That quantitative location requirement must be proved, not inferred from algebraic density.

## 5. Outcome and scope

The comparable-prime model provides a concrete alternative to split polynomial fibers. All local constraints and all carry payments can be prepared explicitly; the necessary prime-point existence statement is isolated in Section 1.

The checked primary theorems do not establish that statement. The exact obstructions are ambient Birch rank four, partial bihomogeneous ranks two, and the one-parameter prime-constellation problem left by freezing. These are failures of particular existing theorem hypotheses, not impossibility proofs for the prime-product construction itself.

