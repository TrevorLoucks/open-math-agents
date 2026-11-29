# Independent audit: pure cyclotomic lifting

Reviewed 2026-11-29 by the asymptotic research agent.

Source: ../conditional/pure-cyclotomic-lifting.md

Source SHA256:
6515fbe0555d68de2a2330cb7c94aa4c076eecf3fc0a90ad91def16e7d4d97bf

Finite direct-division output: ../conditional/cyclotomic-extension-audit.json

Output SHA256:
b9c60bef0e28f3a2dc48ef1d55827c3553f2a90084b67a401e519439b1517e47

## Verdict

The written lifting theorem, its all-divisor induction, and the stated common-exponent obstruction are endorsed. No mathematical correction is required. This review read the frozen source, the independent direct-division program, and its exact output. It did not rerun computations or a Lean build. It does not independently endorse a claim of literature completeness or mathematical priority.

## 1. Proper-factor sign criterion

With F=F_e, N=N_e, Q=N/F, and H=rem(Q^2,F), the odd-power expansion gives

    N_(es) = sN-binomial(s,2)N^2+N^3 W.

Modulo F^3, this is exactly sN-binomial(s,2)F^2 H. The assumptions e<3d and deg H<d put both terms below the divisor degree; 2d+deg H>e makes the second term dominant. Its leading coefficient is negative because H has positive leading coefficient and s>=3. The resulting expression is the Euclidean remainder, not merely a congruence.

## 2. Both lifting identities

For an odd prime ell not dividing e,

    F_(e ell)=F_e(X^ell)/F_e(X),
    Q_(e ell)=Q_e(X^ell)F_e(X).

These give the source's two identities exactly.

For the negative remainder, the decisive degree condition is

    ell deg R < j d_e(ell-1),

equivalent to ell(j d_e-deg R)>j d_e. Thus ell>j d_e suffices.

For the square complement, the candidate remainder is H_e(X^ell)F_e(X)^2. Its degree is h_e ell+2d_e, below d_e(ell-1) precisely when ell(d_e-h_e)>3d_e. Its leading coefficient is unchanged because F_e is monic. The equality

    2d_(e ell)+h_(e ell)=(2d_e+h_e)ell

is correct. Together with ell(3d_e-e)>3d_e, it preserves all three conditions P_e. Each positive integer degree gap is at least one, so ell>3d_e suffices for both inequalities.

## 3. Seed and induction

The eight exact base entries are e=1,3,5,11,15,33,55,165. I checked all their displayed degrees and leading coefficients against the direct-division output and verified that each satisfies P_e. The proper-factor negative coefficients also follow immediately from -binomial(165/e,2) lc(H_e). The top factor has degree 80; the coefficient at reciprocal-series index 6 is -1, independently consistent with remainder degree 159 and leading coefficient -1.

The direct-division implementation is structurally independent of the reciprocal-series calculation: it constructs each monic F_e recursively from X^e+1 and performs ordinary exact polynomial division.

The induction covers every divisor. Each divisor of g ell is either e or e ell with e|g. The old P_e conditions remain; the new ones follow from ell>3phi(g)>=3phi(e). The top square remainder lifts because ell>2phi(g). Every proper divisor then has an odd quotient s>=3, so Section 1 applies at power three.

The prime is automatically new: every prime p|g obeys p<=3phi(g), so ell>3phi(g) excludes ell|g. Arbitrarily large primes give an infinite sequence of such extensions.

These are verified finite seed inputs to a written general induction. The general theorem itself was not checked by a proof assistant.

## 4. Common-exponent obstruction

I directly checked Darmon–Merel's author-hosted paper, Main Theorem part 1, printed page 2:

https://www.math.mcgill.ca/darmon/pub/Articles/Research/18.Merel/paper.pdf

It gives the required unconditional nonexistence of nontrivial primitive integer solutions to x^m+y^m=2z^m for m>=3. The source's application is valid: if m divides three exponents and C/c_i is a rational g_i-th power, their coefficient ratios are rational mth powers. Three equally spaced positive, distinct coefficients yield three distinct positive rational mth powers in arithmetic progression. Clearing denominators and removing their common gcd gives the excluded solution.

This conclusion is restricted to the stated common-C power representation. It does not exclude other coefficient representations or constructions. Since every exponent in the lifted family contains 3, the family cannot supply three such equally spaced rows wholesale.

## 5. Ancillary checks and remaining scope

The top-factor degree obstruction and the lower bound on the number of distinct primes in a conductor with large least prime factor are correct. The three-prime classification is understood within the report's squarefree-conductor setting. The signed-autocorrelation identity also checks algebraically, taking coefficients outside the polynomial's support to be zero.

A negative polynomial remainder supplies a carry only when the relevant factor value is prime and the parameter is sufficiently large. No simultaneous prime-value assertion is established. Normalizing the numerator by another modulus requires its own integer-quotient argument, as the source explicitly says.

The result constructs infinitely many all-factor-good exponents with a shared core. It does not construct arbitrarily many pairwise-coprime usable exponents, resolve the common-coefficient compatibility problem, eliminate Hypothesis H from the full construction, or solve Erdős #396.
