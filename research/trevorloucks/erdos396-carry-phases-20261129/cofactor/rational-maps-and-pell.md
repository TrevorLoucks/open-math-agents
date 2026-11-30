# Rational maps, split fibers, and a bounded Pell test

Research note, 2026-11-30. These are exact reductions and one bounded experiment. They neither extend the four-rational-squares obstruction to general rational maps nor solve the two-row or all-width problem.

## 1. Infinite totally split rational fibers need not give integer outputs

Consider

    psi(t) = (t^3-3t-1)/(t(t+1)).

For every rational t other than 0 and -1, put c=psi(t). Direct expansion gives

    X^3-cX^2-(c+3)X-1
      = (X-t)(X+1/(t+1))(X+(t+1)/t).

Thus psi has infinitely many rational levels with completely split rational fibers. This is a genuine phenomenon beyond the quadratic-polynomial four-squares obstruction.

Nevertheless psi(t) is never an integer for rational t. If c were an integer, the monic cubic above would have a rational root and the rational-root theorem would force that root to be 1 or -1. Substitution of 1 forces c=-3/2, while substitution of -1 gives 1 independently of c. Neither is possible for integer c.

## 2. The fixed-denominator resultant constraint

Let P(U,V),Q(U,V) be nonzero homogeneous integer polynomials of the same degree, coprime over Q, defining a nonconstant rational map. Let (u,v) be a primitive integer pair, gcd(u,v)=1, with Q(u,v)!=0. If

    P(u,v)/Q(u,v) is an integer,

then Q(u,v) divides a fixed nonzero integer C depending only on P,Q.

To prove this, apply the polynomial Bezout identity after dehomogenizing in each affine chart and clear denominators. Homogenization supplies identities

    A P+B Q=C1 V^L,       A' P+B' Q=C2 U^K

with nonzero integers C1,C2. Evaluation and Q(u,v)|P(u,v) imply that Q(u,v) divides both C1 v^L and C2 u^K. Since u and v are coprime, prime-by-prime valuation comparison gives Q(u,v)|C1 C2. Thus one may take C=C1 C2. No explicit optimal resultant bound is required here.

If Q has two nonproportional rational linear factors, this implies that only finitely many primitive pairs can give an integer output. After fixed denominator clearing, each of those linear forms takes an integer value dividing a fixed constant. Their two values determine u and v through an invertible linear system, leaving finitely many choices.

This finiteness statement is for one fixed map. It does not exclude choosing a different map with larger constants for each desired window.

An irreducible quadratic denominator can behave differently. For

    psi(t)=(t^2+1)/(t^2-2),       t=u/v,

one has Q(u,v)=u^2-2v^2. Every positive Pell solution Q(u,v)=1 gives the integer value

    n=u^2+v^2=3v^2+1.

Thus varying rational denominators can genuinely produce an infinite integral sequence outside a free integer polynomial parameter.

## 3. Quadratic rational maps lead to quadratic square values

Let

    P(T)=aT^2+bT+c,       Q(T)=dT^2+eT+f,

with no common factor and with the rational map P/Q of degree two. Its fiber over i splits over Q exactly when the binary quadratic P-iQ has square discriminant

    Delta(i)=(b-ie)^2-4(a-id)(c-if).

This is a quadratic polynomial in i, not generally a linear one. Consequently the four-squares-in-arithmetic-progression theorem does not rule out four such fibers.

The converse is explicit. If

    Delta(i)=A i^2+B i+C,       C=y0^2,

and Delta has nonzero discriminant, the line y=y0+Ti on the conic y^2=Delta(i) gives

    i=(B-2y0 T)/(T^2-A).

The fiber equation has discriminant 4 Delta(i). Hence a sequence of consecutive square values of a nonsquare quadratic supplies completely split consecutive fibers of a degree-two rational map, with the usual projective interpretation at an exceptional linear fiber.

For a genuine degree-two map, Delta is not a square polynomial: P(T)-YQ(T) is irreducible in Q(Y)[T], since any factor independent of Y in a polynomial factorization would divide both P and Q. A square discriminant would contradict that irreducibility.

This identifies the general quadratic-square-values problem as the exact degree-two rational-map target. It is distinct from the elementary four-squares theorem.

Primary source: N. Garcia-Fritz, *Quadratic sequences of powers and Mohanty's Conjecture*, https://arxiv.org/abs/1610.05340, Theorems 5, 7 and 9. Theorem 9 gives a uniform bound under Bombieri-Lang for the surface X_(11,2). Theorems 5 and 7 give unconditional restrictions on genus-zero or genus-one families.

In particular, a rational-function family of eleven square values of a quadratic is either a square of a linear polynomial in the index, or its square-value vector is proportional to a constant vector. In the degree-two-map setting the former would be degenerate, so the discriminant configuration is fixed up to square scaling. This does not assert that an individual fixed map cannot have eleven split rational fibers, and no higher-degree rational-map impossibility is claimed.

## 4. The bounded Pell doubling experiment

Define

    u_r+v_r sqrt(2) = (3+2sqrt(2))^(2^r),       n_r=3v_r^2+1.

Then

    u_(r+1)=2u_r^2-1,       v_(r+1)=2u_r v_r,
    v_r=2^(r+1) product_(0<=j<r) u_j.

Only r=0,...,6 was tested. The reproducible exact script is `pell-doubling-audit.ts`, and its output is `pell-doubling-audit.json`. Trial division was capped at 100000; there was no unbounded factorization or search. Two independent formulas, Legendre floors and Kummer residues, agreed for every tested prime.

The n_r-1 row fails at p=3 for r=0,1,2, with demand/payment respectively 1/0, 3/2 and 3/2. At r=1 the necessary prime-power size bound is nevertheless met: n=433, the demanded component is 27, and 27^2=729<=2(n-1)=864. Thus that size condition does not itself supply the missing third carry. For r=3,4,5 every prime factor of n_r-1 is fully paid. The factorization data needed for those complete statements is

    u_0=3, u_1=17, u_2=577, u_3=665857,
    u_4=886731088897=257*1409*2448769.

Each displayed prime is certified by bounded trial division. At r=6, the old primes and the new prime 11777 are paid, but

    u_5=11777*133530105122944606721

has an unresolved last factor in this experiment. Therefore no full-row statement is made for r=6. Nothing in this experiment checks the entire n_r row, so these are not width-two witnesses.

### A precise carry mechanism at the newest factor

The Pell identity gives

    n_(r+1)=6u_r^4-6u_r^2+1.

Suppose p^a exactly divides u_r, write u_r=p^a c, and assume

    p>12c^2.

Then p>=13 and p^a is coprime to 6. The demand in n_(r+1)-1 is exactly 2a. At each of the 2a cuts e=2a+k, 1<=k<=2a, one has

    n_(r+1) = 1-6p^(2a)c^2 modulo p^e.

Since 6c^2<p/2<=p^k/2, the canonical residue is above p^e/2. All 2a cuts carry, paying the entire demand. In particular this pays a newest factor u_r that is a prime power p^a with p>=13.

For an arbitrary composite u_r, the cofactor condition remains substantial. At u_4, for example, p=257 has c=3450315521, far outside it, although the direct exact carry count still pays that prime. The criterion is sufficient and is not an upper bound on carries elsewhere.

### The unit-order congruence, with its scope

For r>=1 and a prime p|u_r, the recurrence gives 2u_(r-1)^2=1 modulo p, so sqrt(2) exists in F_p. For alpha=3+2sqrt(2), the equation u_r=0 gives

    alpha^(2^(r+1))=-1.

Thus alpha has exact order 2^(r+2), and

    p=1 modulo 2^(r+2).

This prime-class constraint alone supplies no cofactor bound such as p>12c^2. The bounded check found no new large-prime counterexample, but did not prove that all Pell components are paid. The n_r row and an arbitrary-width extension remain uncontrolled.
