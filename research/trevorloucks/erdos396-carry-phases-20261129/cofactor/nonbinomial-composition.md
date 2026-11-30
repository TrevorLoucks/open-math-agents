# Non-binomial composition: two exact scope results

Research note, 2026-11-30. Written proofs only. This note narrows two concrete routes; it does not rule out a general non-binomial construction for Erdős #396.

## 1. A radical-degree version of the remainder barrier

Let K have characteristic zero, let H be a nonconstant polynomial of degree m, and let g,j>=1. Suppose a!=0 and

    a H^g + b = Q F^j + R,       deg R < gm.

Let s be the number of distinct roots of H over an algebraic closure, equivalently deg rad(H). If R is not the constant b, then

    (j-1) deg F <= natDegree R + s - 1.

The zero remainder uses natDegree 0=0. This is an actual weakening of the pure-monomial barrier when s>1; it must not be presented as excluding non-binomial composition.

### Proof

Put U=R-b and T=QF^j=aH^g-U. Let G=gcd(H,H'), and define polynomial coefficients

    A=H/G,       B=g H'/G.

Then deg A=s and deg B=s-1. As before, F^(j-1) divides both T and T', and therefore divides

    A T' - B T = B U - A U'.

Since U!=0 and deg U<gm, this last polynomial is nonzero. Indeed multiplying it by G gives

    g H' U - H U',

whose leading coefficient is (gm-deg U) lc(H) lc(U), nonzero in characteristic zero. Its degree is m+deg U-1; after dividing by G of degree m-s, its degree is s+deg U-1. Thus

    (j-1) deg F <= s+deg U-1 <= s+natDegree R-1.

If R=b instead, then F^j divides aH^g, so every root of F is a root of H. In particular, a nonconstant factor F of a shifted fiber aH^g+b-i with i!=b cannot be exceptional: that shifted fiber is coprime to H.

When H is a monomial, s=1 and the earlier sign-independent bound is recovered. When H has many distinct roots, the additional s-1 is a quantified place where a non-binomial construction could gain room.

## 2. Why the individual trinomial substitutions do not immediately work for a whole window

Primary source inspected: J. W. Bober, D. Fretwell, G. Martin, T. D. Wooley, *Smooth values of polynomials*, Theorems 1.1 and 1.5, and Sections 4 and 5:

https://www.math.purdue.edu/~twooley/publ/20171004smoothpoly.pdf

Their Theorem 1.5 treats individual trinomials t^k+a t^(k-1)-b and a t^k-t+b by explicit substitutions turning the value into a difference of powers. Their quadratic theorem uses a root-field identity gamma^k=A alpha+B and an affine monomial substitution. The observations below concern simultaneous use of those displayed constructions; they are not impossibility results for all simultaneous polysmoothness methods.

### 2.1. The family a t^k-t+b

Write F(t)=a t^k-t+b and consider the row F-i. The displayed substitution in Section 5 takes the shape

    G = a^(k+1) H_i^k + b-i,

which makes

    F(G)-i = a (G^k-(a H_i)^k).

If one common nonconstant polynomial G had this form for two distinct rows i and j, subtraction would give

    a^(k+1) (H_i^k-H_j^k) = i-j != 0.

Over an algebraic closure, the left side factors into the k linear combinations H_i-zeta H_j. Their product is a nonzero constant, so each factor is constant. Taking two distinct kth roots of unity shows that H_i and H_j are constant, a contradiction.

Thus the exact Section 5 substitution cannot simultaneously serve even two different shifts through this direct common-G mechanism. This elementary polynomial statement is independent of integrality issues and holds for every k>=2.

### 2.2. The family t^k+a t^(k-1)-b

Here the displayed substitution for the row with constant b_i=b+i is

    G = b_i^k H_i^(k-1)-a,

so that the translation -a is common. Assuming b_i,b_j are nonzero, a common G would imply

    b_i^k H_i^(k-1) = b_j^k H_j^(k-1).

Hence H_i/H_j is constant. Over Q, the equality forces b_i/b_j to be a (k-1)th power in Q: in Q*/(Q*)^(k-1), raising to k is the identity because k=1 modulo k-1.

This gives an exact rational power-class compatibility condition on the consecutive constants b_i. It is a condition for this particular common substitution, not a classification of all possible substitutions.

### 2.3. The simultaneous quadratic target

For each irreducible quadratic f_i, the proof of Theorem 1.1 constructs its own root-field data

    gamma_i^k_i = A_i alpha_i + B_i,

and thereby a substitution with translation -B_i/A_i. A direct attempt to produce a common affine monomial substitution has to align these translations and compatible power classes. The theorem for each f_i separately does not supply that alignment.

More abstractly, to use the same G for shifted quadratic fibers one needs simultaneous power representations of affine functions of their roots in the corresponding root fields. This is a genuine extra algebraic condition. No construction of that alignment, and no proof that it is impossible, is claimed here.

## 3. Practical implication

A non-binomial family may have smaller remainder degrees than the existing binomial family; the radical-degree theorem explicitly allows it. The unresolved work is to arrange that improvement at every factor in every shifted row, while retaining enough factorization to prevent a large unpaid prime. Applying an individual polysmoothness theorem separately to each row does not automatically produce one common parameter family.
