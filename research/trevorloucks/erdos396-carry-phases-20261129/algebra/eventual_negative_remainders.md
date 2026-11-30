# Eventual negative remainders for every fixed odd squarefree conductor

Status: written proof in the 2026-11-29 research continuation; independently being reviewed. This is not a proof of Erdős 396, is not a claim of novelty, and is not yet formalized in Lean.

## Theorem

Let e>1 be odd and squarefree, let d=phi(e), and put F(X)=Phi_(2e)(X). There is an even integer j, with 2<=j<=2e(d+1), and a number S such that for every odd integer s>=S the remainder

    R_(s,j)(X) = rem(X^(es)+1, F(X)^j)

has degree jd-1 and negative leading coefficient. In particular there are suitable j of arbitrarily large size if no upper bound on j is required.

The power j and threshold S may depend on e. This theorem does not assert that s=1 works, or that one power works for all conductors.

## 1. The coefficient as a residue sum

Let a_j(s) denote the coefficient of X^(jd-1) in R_(s,j), with zero allowed. Since F is monic, a_j(s) is the coefficient of X^(-1) in the Laurent expansion of (X^(es)+1)/F(X)^j at infinity. Equivalently it is the sum of the residues at the simple roots zeta of F, counted as poles of order at most j.

For odd positive s each such root satisfies zeta^(es)=-1. The derivatives of X^(es)+1 at zeta, through order j-1, are consequently polynomials in s. Thus a_j(s), on the odd positive integers, is represented by a polynomial in s of degree at most j-1. The coefficient of s^(j-1) is

    - e^(j-1)/(j-1)! * sum_{F(zeta)=0} zeta^(1-j) / F'(zeta)^j.       (1)

To see the coefficient directly, expand F(X)=(X-zeta)G_zeta(X), with G_zeta(zeta)=F'(zeta). In the residue only the (j-1)-st derivative of the numerator can contribute degree j-1 in s; all lower derivatives have smaller degree. Its leading term is -e^(j-1) zeta^(1-j) s^(j-1).

## 2. Reciprocity makes a finite real exponential sum

The polynomial F is real and reciprocal of even degree d. Differentiating F(X)=X^d F(1/X) at a root gives

    F'(zeta) = -zeta^(d-2) conjugate(F'(zeta)).

Hence

    F'(zeta) = i r_zeta zeta^(d/2-1)

for some nonzero real r_zeta. Conjugate roots have opposite r and therefore the same absolute value.

Set j=2e*l. Since e is odd and d is even, zeta^(-jd/2)=1 and i^(-j)=(-1)^l. Formula (1) is therefore

    -(-1)^l e^(j-1)/(j-1)! * S_l,
    S_l = sum_zeta zeta |r_zeta|^(-2e*l).                            (2)

Pair conjugates, and group equal positive values u=|r_zeta|^(-2e). We obtain

    S_x = sum_{nu=1}^r v_nu u_nu^x,

where the u_nu are distinct positive real numbers, all v_nu are real and nonzero after zero groups are discarded, and r<=d/2.

At least one group survives. Otherwise sum_zeta zeta would be zero, whereas for squarefree e this sum is mu(2e)=-mu(e), which is either 1 or -1.

For sufficiently large l, S_l has the sign of the coefficient belonging to the largest surviving u. Choosing the parity of l accordingly makes (-1)^l S_l positive. The coefficient (2) is then strictly negative. It follows that a_j(s)<0 for every sufficiently large odd s. Since no remainder can have degree above jd-1, this proves the claimed degree and sign.

## 3. A finite bound on j

A nonzero real exponential sum with r distinct positive bases has at most r-1 distinct real zeros. This follows inductively by dividing by the smallest exponential, differentiating, and applying Rolle's theorem.

Suppose there were no l in {2,3,...,2r+1} for which (-1)^l S_l>0. We would then have S_(2k)<=0 and S_(2k+1)>=0 for k=1,...,r. Continuity would give a zero in each of the r pairwise disjoint intervals [2k,2k+1], contradicting that zero bound. Thus a successful l exists with l<=2r+1<=d+1, and j=2el<=2e(d+1).

This finite bound is coarse. It does yield an exact finite algorithm: test the finitely many allowed j by interpolating a_j(s) at j positive odd values; a negative leading coefficient is certified by its final forward difference. A coefficient-dominance root bound on that rational polynomial then gives an explicit S. The companion diagnostic implements this with integer Newton interpolation for e=3,5,15,21, including cases where small s still has a positive top coefficient. No practical size bound for large conductors is claimed.

## 4. Prime-power saturation consequence

Suppose h>1 is odd and squarefree and its own square remainder

    rem(X^h+1, Phi_(2h)(X)^2)

has negative leading coefficient. Then, for some sufficiently large integer K, the conductor g=h^K has the following property: for every divisor e of g there is a positive integer j_e such that

    rem(X^g+1, Phi_(2e)(X)^(j_e))

has negative leading coefficient and degree less than j_e phi(e).

Here is the finite reduction. Write e=dA, where d=rad(e)|h and every prime of A divides d. Then

    Phi_(2e)(X)=Phi_(2d)(X^A),   g/A=d*(g/e).

For d a nontrivial proper divisor of h, the multiplier s=g/e is odd and at least q^K for a prime q|h/d. It therefore exceeds the preceding theorem's threshold for d, uniformly over every e with radical d, once K is large. Substitution X^A preserves the remainder identity, its degree bound, and its leading sign. There are only finitely many such d.

For d=h, the own square remainder persists under every odd multiplier s. Indeed if U=X^h+1 then X^(hs)+1 is congruent to sU modulo U^2, and Phi_(2h)^2 divides U^2. Thus the square remainder is s times the original one, with the same negative leading sign.

For d=1 the only divisor e is 1. Modulo (X+1)^3 the remainder of X^g+1 is

    g(X+1) - binom(g,2)(X+1)^2,

which has negative leading coefficient for g>=3.

The common choice K is finite because h has finitely many radical divisors. This removes the need to check a separate inherited remainder invariant for every proper divisor of a good top radical seed.

## 5. Exact limits of the consequence

This does not construct good top seeds with arbitrarily large least prime factor. Prime-power saturation retains the same prime support h. It therefore does not solve the shared-conductor obstruction in a simultaneous common-coefficient construction.

A negative remainder relative to a polynomial factor value controls that whole value at a chosen power. It does not automatically provide carries for every prime power dividing a composite factor value. In particular the binomial-family degree barrier remains relevant. No conclusion of full divisibility in Erdős 396 follows from the theorem alone.

A separate conductor note develops a denominator version, using eventual negativity of the quotient evaluated at -1. Its conjugate-pair positivity has a different proof and does not require squarefreeness for the fixed-conductor step.
