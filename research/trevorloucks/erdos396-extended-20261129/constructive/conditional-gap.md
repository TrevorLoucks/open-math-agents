# Can the Aurifeuillian prime-value hypothesis be weakened unconditionally?

## Outcome

The exact cofactor criteria do not convert the known conditional construction into an unconditional proof. Applying their small-error condition to every actual prime divisor effectively recovers a prime-value requirement. There is a clear next mathematical target: an additional carry estimate for the smaller prime factors of composite polynomial values, where the unreduced polynomial error is much larger than the relevant prime-power modulus.

This is a barrier for the particular sufficient argument investigated here, not a claim that no different unconditional construction can work.

## The cofactor obstruction is formalized

For an integer F>=2 that is composite, there is a prime q|F with

    F <= (F/q)^2.

Use q=minFac(F): q<=F/q, and multiply by F/q. Hence if b^2<F and every prime divisor q satisfies F/q<=b, then F is prime.

These are `Constructive396.composite_large_cofactor` and `Constructive396.small_cofactors_force_prime` in `Constructive396CofactorTransfer.lean`. They compile with warnings as errors and the standard three axioms (receipt job-20be9bd86b50e7484e755814773bc634).

In the polynomial carry application, F(Y) is of degree d>=2 and the available error is asymptotic to a nonzero constant times Y^(2d-1). For q=F/t, its size relative to q^2 grows like t^2/Y. A fixed positive fractional margin therefore permits the direct small-error argument only for t=O(sqrt(Y)) with a sufficiently small constant, or safely for t=o(sqrt(Y)). Every composite F has a prime divisor with t>=sqrt(F), which grows like Y^(d/2), exceeding that threshold.

Carman's normalized polynomial factors are coprime to the fixed small-prime modulus. Thus this leftover prime divisor is not automatically covered by the separate Hensel carry block. A bounded number of prime factors does not resolve the issue; it leaves exactly the uncontrolled cofactors.

## The leading polynomial error cannot be canceled by choosing a special prime

The following is a written algebraic derivation, not a Lean theorem in this package. An independent exact group-ring computation verifies the coefficients for p=3,7,11,19,23,31,43.

Let p=3 mod4 be prime, let chi be its quadratic character, and orient the Aurifeuillian factor L by replacing Y with -Y if necessary so that its leading coefficients begin with 1,-1 after dividing by A=p^((p-1)/2). Set d=p-1. The next two normalized coefficients are

    L(Y)/A = Y^d - Y^(d-1)
             + (p-1)/(2p) Y^(d-2)
             - (p-3-2chi(3))/(6p) Y^(d-3) + ... .

For p=3, the last displayed coefficient is zero and is read as the coefficient below the constant term.

Derivation: write the Gauss-sum factor as a product of (Y+r_t), where the r_t are the signed cyclotomic units divided by the Gauss sum tau with tau^2=-p. After the orientation above, their first three power sums are

    S1=-1, S2=1/p, S3=chi(3)/p.

Newton's identities give the displayed coefficients. Squaring L and multiplying by

    Q(Y)=pY^2+2pY+(2p+1)

cancels the three highest terms of p^pY^(2p)+1. The next remainder coefficient, at degree 2d-1, is exactly

    p^(p-1) * (4p+6-2chi(3))/3,

which is positive for every such p. The factor M=L(-Y) has the opposite sign at that odd degree. Thus the remainder has degree exactly 2d-1; choosing a different prime, translating Y, or applying a nonconstant monomial substitution does not eliminate this leading term. The quadratic quotient is uniquely forced by cancellation of the three higher degrees, leaving no coefficient free to cancel the next term.

`aurifeuillian-leading-error.ts` computes the top four coefficients directly in the integral group ring Z[C_p], reduces modulo the cyclotomic relation, and compares this formula. The seven exact checks are in its JSON output. These checks supplement the written derivation; they do not replace its general proof.

## Comparison with unconditional prime-factor results

Grimmelt and Merikoski, arXiv:2505.00493v2, show that the greatest prime factor of n^2+h is at least n^1.312 infinitely often. That result does not supply the simultaneous cofactor-and-residue requirements above. Even the elementary quadratic-factor/cubic-remainder branch would require a prime exceeding Y^(4/3+epsilon) under the analogous small-error estimate; the larger Aurifeuillian factors have a much stronger near-primality threshold. This numerical comparison is illustrative, not a proof that no stronger relevant theorem exists.

Known weighted-sieve results providing a bounded number of prime factors likewise do not control all the complementary factors or the required residues. For example, Irving's primary paper arXiv:1410.3333 controls the number of prime factors of polynomial values at prime arguments; that conclusion is different from the condition needed here.

Primary sources:

- https://arxiv.org/abs/2505.00493v2
- https://arxiv.org/abs/1410.3333
- https://github.com/benthecarman/erdos-389-396-hypothesis-h

## Stronger finite p>modulus obstruction

A bounded search checked 19 values in Y=1003+10k, with capped Pollard-rho splits and no completeness claim for partial factorizations. It found Y=1183 for p=11 and modulus10. All three whole factor bases have carries, but the prime

    q=73419999610159159

has no carry. Its primality is proved by a Lucas certificate with witness3 and

    q-1=2*3*11*66993737*3739*4441,
    66993737-1=2^3*17*492601.

`Constructive396AurifeuillianPrimeDivisor.lean` proves the entire finite statement, including primality, the exact factorization identity, the three factor-base carries, the rejecting prime's zero valuation, and nondivisibility. It passes with warnings as errors and the standard three axioms (receipt job-46ece5be3e40c86b7f03da58f53d1736). The modular exponentiation and Lucas helpers are adapted with attribution from @Salofe's accepted width-18 proof.

This example satisfies p>modulus and uses a parameter where the whole-factor carry tests succeed. It does not satisfy the full construction's additional modulus>4*y^4 and Hensel conditions. No refutation of Carman's conditional theorem, no full weakening theorem, and no #396 witness is claimed.
