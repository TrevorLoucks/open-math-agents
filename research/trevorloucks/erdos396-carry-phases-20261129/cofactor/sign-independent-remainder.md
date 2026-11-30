# Sign-independent remainder barrier and the genuine non-binomial escape

Research note, 2026-11-29. Status: the rational-field nonexceptional degree and half-degree inequalities are Lean-checked; the general-field proof and monomial-degeneracy classification below are written mathematics. This is not a solution of Erdős #396. The negative-remainder theorem in the preceding research phase is the starting point; the extension here removes the sign hypothesis and isolates its only degeneracy.

Write B(n) = binom(2n,n), and let the desired window be the product of n-i for 0 <= i < w.

## 1. Exact sign-independent theorem

Let K be a field of characteristic zero. Let a be a nonzero element of K, let b be any element of K, let g >= 1, and let j >= 1. Suppose F,Q,R are polynomials in K[X], F and Q are nonzero, and

    a X^g + b = Q F^j + R,       deg R < g.

Here deg 0 = -infinity. Then exactly one of the following alternatives applies:

1. R is not the constant polynomial b. In this case

       (j-1) natDegree F <= natDegree R.

   Here natDegree 0 = 0; for a nonzero polynomial, natDegree is its usual degree.

2. R is the constant polynomial b. In this case F = c X^d and Q = e X^(g-jd) for some nonzero c,e in K and some integer d >= 0 with jd <= g; also e c^j = a.

No irreducibility, monicity, positivity, or leading-coefficient sign is assumed for F. In particular, the exceptional conclusion covers reducible F, not just irreducible factors.

### Proof

Put T = Q F^j = a X^g + b - R. Both T and X T' are divisible by F^(j-1). Thus so is

    S = g T - X T' = g(b-R) + X R'.

If R has degree r > 0, then S has the same degree r, with nonzero leading coefficient (r-g) lc(R). This uses characteristic zero and r < g. If R is constant and R != b, then S = g(b-R) is a nonzero constant. Hence, whenever R != b, S is nonzero and natDegree S = natDegree R. Divisibility gives the inequality. The case R=0 and b!=0 is included: S is a nonzero constant, so F must be constant if j>=2.

If R=b, then Q F^j = a X^g. Unique factorization in K[X] says that every irreducible divisor of F or Q is associated to X. Therefore F and Q have the displayed monomial forms. Conversely, those forms give the exceptional identity.

### Degree convention

The use of natDegree handles R=0 and b!=0 without ambiguity. All later asymptotic statements use a nonzero remainder with a genuine leading term.

For j>=2 and nonconstant F, the exceptional-free bound yields

    deg R / j >= (1-1/j) deg F >= deg F / 2.

This is the existing Euler-operator mechanism with its exact sign-free scope, not a new obstruction to every rational-phase method.

## 2. What a rational quotient changes, and what it does not

Suppose after clearing denominators the evaluated identity is

    M N = A(t) F(t)^j + R(t),

with integer M>=2, integer-valued A,F,R at the parameters in question, and a prime-power component P=p^a dividing F(t). Write F(t)=P c. Put

    u = A(t) c^j mod M,       0 <= u < M.

For a positive error R(t)>=0, an interior upper-half quotient gives a carry at the cut P^j when

    u >= M/2,       R(t) < (M-u) P^j.

Indeed N/P^j is an integer plus u/M + R(t)/(M P^j). Its fractional part then lies in [1/2,1). For a negative error, the analogous margin is u/M-1/2.

The residue is A(t)c^j modulo M. A whole-factor phase A(t) modulo M does not survive division by an uncontrolled cofactor unless a separate invariance or class argument is supplied.

If the margin (M-u)/M stays bounded away from zero and R(t) has degree r, the sufficient size threshold is P >> t^(r/j), up to constants. For the binomial target a t^g+b and a non-monomial polynomial factor, Section 1 still forces r/j >= deg F/2 even when the error is positive. Thus positive remainders can improve constants and residue-class coverage at the square-root scale; their sign alone cannot improve the exponent.

At j=2, constants matter. With rational coefficients, no universal claim such as 2|R(t)| >= F(t) is available. The integral-monic constant comparison in the preceding negative-remainder result must not be transferred to positive rational remainders without checking its hypotheses.

A carry at P^j=p^(aj) is just one base-p carry. If p^a exactly divides a row, the window requires at least a carries (and potentially more for primes that divide several rows). A successful phase at one prime-power cut is not full payment.

## 3. The monomial degeneracy is not an automatic carry certificate

If F divides the shifted fiber a X^g+b-i and F=c X^d is nonconstant, then b=i: evaluation at X=0 proves this. Thus the exceptional factor belongs to the row a t^g itself.

Here assume a is a positive integer. For a prime p not dividing a and larger than 2(w-1), write e=v_p(t). That row has demand g e. The exact cofactor reduction and the elementary carry-count upper bound give the necessary condition

    p^(2g e) <= 2 a t^g

when a>0. Equivalently, its full prime-power component p^e must satisfy

    (p^e)^2 <= (2a)^(1/g) t.

This condition is necessary, not sufficient. It explains why the exact-remainder degeneracy cannot simply be treated as a free payment of every prime dividing t.

## 4. A real algebraic escape exists outside the binomial family

The sign-independent theorem cannot be extended unchanged to arbitrary target polynomials. Let f=X^2+1 and

    N = f^3+f = f (f^2+1).

For division by f^3, the remainder is R=f, so deg R=2 while (3-1)deg f=4. This directly violates the proposed generalized degree inequality. More generally N=f^J+f, J>=3, has remainder f modulo f^J.

This is an actual low-degree remainder, not a flaw in the sign-independent proof: the binomial Euler identity is unavailable for this target.

It does not give an Erdős #396 construction. It creates the complementary factor h=f^(J-1)+1. For J>=3, deg h=(J-1)deg f > deg N/2. Consequently, for sufficiently large positive t, a prime value h(t) would already violate the necessary large-prime condition. At any parameter with N(t)>0, every prime divisor of h(t) larger than sqrt(2N(t)) is unpaid. Factoring h cyclotomically when J-1 is odd can make its irreducible factors smaller, but says nothing yet about the shifted fibers N-i for i>0 or the carries of all their actual prime divisors.

This identifies the missing construction requirement precisely: low-degree remainders must cover every variable factor in every consecutive shifted fiber; creating one inexpensive factor while leaving one large complementary factor does not close the problem.

## 5. A jet-budget obstruction for one simple non-binomial strategy

Let G in K[X] have degree D, fix an integer h>=0 with h<D, and take distinct points r_1,...,r_s in K. Suppose for each nu,

    G = Q_nu (X-r_nu)^j_nu + R_nu,
    deg R_nu <= h,       j_nu >= h+1.

Differentiating h+1 times gives

    (X-r_nu)^(j_nu-h-1) | G^(h+1).

The factors at distinct points are coprime, while G^(h+1) is nonzero of degree D-h-1. Hence

    sum_nu (j_nu-h-1) <= D-h-1.

For h=1, a cubic-or-higher modulus with only a linear remainder uses at least one zero of G''. In particular, a polynomial cannot have this j>=3, degree-at-most-one certificate at all D distinct roots of even one completely split simple fiber G-i. The total capacity is D-2, while those D roots would require at least D.

There is a corresponding factor version. If pairwise coprime nonconstant polynomials f_nu satisfy G=Q_nu f_nu^j_nu+R_nu with deg R_nu<=h and j_nu>=h+1, then the same differentiation gives

    sum_nu (j_nu-h-1) deg f_nu <= D-h-1.

This only rules out that uniform low-jet strategy. Different remainder degrees, rational functions, and other carry mechanisms are outside it.

## Current conclusion

The positive-remainder loophole is real for general target polynomials, but does not improve the exponent for non-monomial factors of the current binomial family. A useful future construction must both leave that family and control the complementary factors and all shifted fibers. No such construction has been established in this note.

## Formal assurance

`SignIndependentRemainder.lean` proves the nonexceptional degree and half-degree inequalities over Q, by applying the existing negative-remainder theorem to R-C(b) or its negative. The integrator checked both exports in pinned Lean 4.33.1 with Mathlib commit 0df444a360eaa60ab8c11dca51a86af692955474. The axiom audit lists only propext, Classical.choice and Quot.sound. The receipt is `../validation/lean-reproduction.json`.

The characteristic-zero generalization, the exceptional monomial classification, the jet-budget lemma, and the arithmetic/asymptotic interpretations in this note are written proofs; they are not claimed to have been formalized by this file.
