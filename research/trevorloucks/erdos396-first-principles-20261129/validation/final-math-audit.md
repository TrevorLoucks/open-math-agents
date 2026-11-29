# Independent mathematical audit of the joint construction

Date: 2026-11-29. Scope: a fresh, skeptical read of the two source arguments, without relying on earlier agents' verdicts. No Git, Brain, desk, claim, publication, dependency installation, or full build operations were performed. The only repository write by this auditor is this note.

## Verdict

**No substantive mathematical gap or counterexample was found.** In my assessment, the written argument proves the stated unconditional auxiliary theorem: for each fixed width, fixed finite prime cutoff, and positive smoothness exponent, a fixed polynomial progression supplies a positive proportion of parameters with a fully smooth window, full valuation payment for every prime up to a positive power of the endpoint, and strict surplus at the specified finite primes. The lower bound of a constant times X^(1/D) endpoints also follows.

This is an endorsement of an **unformalized analytic argument**, not a Lean certificate, a novelty determination, or a proof of Erdős 396. The complementary moving-prime interval remains uncontrolled. The basic argument needs the standard prime harmonic asymptotic; the optional irreducible-factor refinement is unnecessary for this verdict.

## Exact audited sources

| Source | SHA256 |
|---|---|
| `JOINT_CONSTRUCTION.md` | `9b8bbe848e1054e1c1996502eb6514cf3a079ffcaa7705c43f749ed385c7d8c4` |
| `fresh/moving_prime_reduction.md` | `71dc2804aee1d575e49152ec8526b296d7f9bfadda32fd2c3f95c65c92d95459` |

The hashes were rechecked immediately before writing this note. A subsequent modification requires review of the changed mathematical claims; this verdict is bound to the bytes above.

## 1. Exact carry count, including powers of a prime

A useful independent description of the visible carry count is

    C_L(n) = sum_{j=1}^L 1{2(n mod p^j) >= p^j}.

Legendre's formula gives v_p(binomial(2n,n)) as the same sum over all j. Thus C_L(n) is determined by n modulo p^L and can never exceed the full valuation. This directly verifies the direction of the inclusion used in the proof: a global failure belongs to the insufficient-visible-carry set. Additional digits cannot invalidate an already established lower bound on the binomial valuation.

For p>2k and n congruent to i modulo p, write a=v_p(n-i). If a<L, the first a digits of n consist of i and zeros, so no carry enters the remaining block. Its first digit is nonzero. The demand is exactly a, and the event is counted by E_p(L-a,a). When a>=L, the residue is n=i modulo p^L, which is the extra terminal class. Therefore

    A_p(L)=1+sum_{a=1}^{L-1} E_p(L-a,a)

is exact. In particular, the terminal class is retained; the proof does not silently replace the actual valuation by one. The condition p>2k also ensures that at most one factor in the window is divisible by p, so there is no omitted cross-row demand.

The first-valuation count is h(h+1)^(L-2), where h=(p-1)/2: the first nonzero digit has h no-carry choices and every later digit has h+1 choices. Its coefficient after normalization is 2^(1-L)/p, which agrees with the displayed S(J,1).

For a>=2, the estimate H_p(L)/p^L <= 1/[p(p-1)] is safe. For fixed a and fixed p, the count of words with fewer than a carries is bounded by ((p+1)/2)^s times a fixed polynomial in s. Truncating the a-sum and bounding its geometric tail proves H_p(L)/p^L -> 0. Both ingredients are needed: the summable bound alone would not make the total higher-valuation contribution vanish.

## 2. Transfer through roots and treatment of multiplicity

On a simple root branch of F-i modulo a good prime, the map t -> F(t) is a bijection from that branch modulo p^L onto the residues n=i modulo p. At each lift, the derivative is a unit and makes the next output digit an affine bijection of the next input digit. Hence the use of exactly A_p(L) residues per branch is justified; no equidistribution theorem for polynomial values in intervals is being assumed.

For a factor occurring with multiplicity e, the p-adic expansion around its simple root alpha has the form

    F(alpha+p^s u)-i = p^(es) H_s(u),
    H_s(u) = c u^e modulo p,

with c a unit. This follows by factoring off (t-alpha)^e; the remaining factor is a unit on the branch. The coefficients may be viewed in Z_p, which is sufficient for all finite residue counts. Since p does not divide e, H_s has unit derivative on each unit residue branch. A target unit modulo p^N has at most e preimages. The proposed bound e E_p(L-s,es), capped by the total number of unit parameters, is consequently valid.

The precision es+L-s is also justified: t modulo p^L determines u modulo p^(L-s), and therefore determines H_s(u) to that precision. This supplies L-s high digits after the es initial digits. The bound is a superset of genuine failures, and the exceptional residue t=alpha modulo p^L is explicitly included.

Thus the general multiplicity extension does not assume that integer values are squarefree. For the joint theorem the fibers are squarefree as polynomials, but arbitrarily high valuations of their integer values remain covered by the preceding a>=2 argument.

## 3. Varying moduli and all rounding terms

The modulus p^L is at most T, where L=floor(log_p T). Each exceptional residue contributes at most T/p^L+1 parameters. For the higher-valuation part this implies the normalized bound

    (T/p^L+1) H_p(L)/T <= 2/[p(p-1)].

For each fixed prime the left side tends to zero, and the right side is summable over primes. The degree and window width only multiply this bound by a fixed constant. Dominated convergence therefore applies to the entire moving set of primes, including its residue-class rounding terms.

The first-valuation rounding terms require a separate estimate, which the source supplies correctly. For L=j,

    E_p(j-1,1) <= p^(j-1)(2/3)^(j-1)

for every odd p. With y=T^(1/j), Chebyshev's bound yields

    sum_{p<=y} E_p(j-1,1)
      <= C j T (2/3)^(j-1)/log T.

Summing over j>=J is legitimate because sum j(2/3)^(j-1) converges. Consequently the complete first-valuation rounding error is O(T/log T), not merely a per-prime error left unsummed.

For each fixed j, the band T^(1/(j+1))<p<=T^(1/j) has prime harmonic mass tending to log((j+1)/j). Partial summation gives a uniform upper bound

    C j/log T + C log(1+1/j)

for its harmonic mass. Multiplication by (2/3)^(j-1) makes the tail uniformly summable. This validates the passage from individual band limits to the infinite sum. In the repeated-factor version the additional fixed-degree polynomial in j remains summable against the geometric factor.

These checks establish the coefficient d(k+1) S(J,1) for squarefree fibers, and the coarser d(k+1) S(J,d) otherwise. The proof does not require a uniform prime distribution result as the polynomial varies: the polynomial is fixed first.

## 4. Finite exceptional-prime correction

The Taylor correction is valid even at primes where the original polynomial has no unit derivative. Choose t0 with F(t0)>k and F'(t0) nonzero. With b=v_p(F'(t0)) and h>b,

    F(t0+p^h z)=F(t0)+p^(h+b) H(z),

where H is an integer polynomial and H modulo p is a nonzero linear polynomial with zero constant term. Indeed, the linear coefficient is F'(t0)/p^b, and each higher Taylor coefficient acquires a positive p-adic valuation because h>b. H is therefore bijective modulo every power of p.

Taking h+b greater than all existing row valuations preserves every valuation in the denominator product. Assigning V=sum_i v_p(F(t0)-i) consecutive high digits to p-1 forces at least V outgoing carries, independent of the incoming carry. A congruence on z modulo p^V fixes these digits throughout a fixed congruence class on t. The case V=0 only needs preservation of the original unit values.

CRT combines the finitely many classes. The resulting parameter modulus has prime support inside the original exceptional set. Outside that set, affine substitution is invertible modulo p, so it preserves simple root structure, multiplicities, and coprimality of the shifted factors. No new exceptional primes appear outside the set already corrected. This resolves the potential circularity in applying the moving-prime estimate after changing parameters.

The normalization is in the new variable u; hence the progression modulus need not occur in the degree coefficient. It only changes fixed endpoint-size constants.

## 5. Cyclotomic family and finite-prime strict surplus

For M=w! times the product of primes up to B0, M>w. If n=-1 modulo M, then for each p<=B0 the modulus contains p^(v_p(w!)+1). Every j<=w has valuation at most v_p(w!), so v_p(n+1-j)=v_p(j). The denominator demand is exactly v_p(w!), while the low v_p(w!)+1 digits p-1 give a strict surplus of carries. This includes w=1 and primes larger than w.

Disjoint finite blocks of odd primes produce pairwise coprime squarefree gamma_i with arbitrarily small phi(gamma_i)/gamma_i. The exponent congruences for C have pairwise coprime moduli gamma_i. Adding a sufficiently large multiple of their product makes every exponent of C and every exponent of MC/b_i nonnegative. This proves that MC/b_i is an integer gamma_i-th power, not merely a rational power.

The identity x^gamma+1=product_{d|gamma} Phi_(2d)(x) holds for odd gamma. Every displayed factor then has degree at most D phi(gamma_i)/gamma_i < eta D. Because eta<epsilon and all coefficients and factors are fixed, every such factor value, as well as every constant factor b_i, is at most F(t)^epsilon for all sufficiently large t. This is an all-parameters smoothness statement, so its later intersection with the positive-proportion carry set is valid.

Each fiber MC t^D+b_i has nonzero constant term and derivative MC D t^(D-1), so it is squarefree over Q. Different fibers differ by a nonzero constant and are coprime. The proof does not identify the displayed cyclotomic compositions with irreducible factors, and does not need to do so.

## 6. Exponents, quantifiers, and endpoint count

The bound S(J,1)<=4/(J 2^J) follows directly from log(1+1/j)<=1/j. Thus J 2^J>16wD makes the bad-parameter upper density less than 1/4. At least (1/4-o(1))T good parameters lie in [T/2,T].

For alpha=1/(2DJ), G(u)^alpha is at most a constant times T^(1/(2J)), and is therefore eventually at most T^(1/J). The endpoint cutoff is consequently contained in the proved parameter cutoff. Also 1/D<=1/gamma_i<=phi(gamma_i)/gamma_i<epsilon/2, so alpha is positive and strictly less than epsilon.

A positive-leading nonconstant polynomial is eventually strictly increasing. Choose K with G(u)<=K u^D for all sufficiently large u and take T=floor((X/K)^(1/D)). The retained upper-half parameters give at least T/8 distinct endpoints below X for all sufficiently large X. Since T>= (X/K)^(1/D)/2 eventually, c=1/(16K^(1/D)) is valid. There is no claim of positive natural density in n.

All choices precede the limit T->infinity. Choosing a smaller epsilon afterwards changes the family and the resulting alpha, so this does not eliminate the remaining prime interval. The proof correctly states that limitation.

## Independent finite diagnostics

A separate short Python enumeration was run without using the repository's existing counting implementations. Carry counts were computed by the floor/residue indicator formula above.

- 45 exact truncated-demand counts passed for p=3,5,7,11 and L=2,3,4, over every allowed i.
- 48 simple-root branch bijection and exact-count cases passed for F(t)=t^2+c, c=-2,-1,1,2, on its unit-derivative root branches at those primes and lengths.
- 72 nonlinear repeated-root upper-bound cases passed for F(t)=(t^2+1)^e+i, p=5,13, L=2,3, e=2,3,4, i=0,1,2, on both root branches.

The Linux execution receipt is `job-7db2421dafb9fd40a1febc2262ebef65`; it exited successfully. These are diagnostic finite checks, not a substitute for the analytic arguments above.

## Required scope of the conclusion

The note may be presented as a rigorously argued and independently audited unconditional **partial result**, with explicit unformalized status. It must not be presented as a formal proof accepted by the repository checker or as a solution of Erdős 396. This audit did not establish mathematical priority or independently survey the literature. No mathematical correction to the two audited sources is required by this review.
