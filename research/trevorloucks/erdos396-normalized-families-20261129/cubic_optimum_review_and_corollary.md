# Optimized cubic basepoint: independent review and analytic corollary

Reviewer: phase_geometry. Date: 2026-11-30.

Outcome: no substantive gap found in the finite-phase theorem or the explicit certificate. The frozen split-linear analytic argument applies to this new certificate and gives the quantitative corollary below. This is a written proof using independently reviewed inputs, not a Lean formalization or an arbitrary-width solution of Erdős 396.

## 1. Frozen inputs and independent checks

- `cubic-basepoint-optimum.md`: SHA-256 `d3467661f5d266845f85568dc68e8490cb9e4c2af30a3ea2bc1b6d474863a396`.
- `cubic-residue-optimum.ts`: SHA-256 `869e1a72a35f6344c0bd8de72d138c4f8a0ff55ff0017008489cacea9fa095cf`.
- `cubic-residue-optimum.json`: SHA-256 `1175792ebb7806d8e31bd6534fa1f21a80f562be2ce6035cfbbc2d1f6aab2bbb`.
- Analytic input `split_linear_density_transfer.md`: SHA-256 `2cb64eb46cbd6e6e87f6df5e1299690980da9c1fc2d41f592876a2b8b0519114`.
- Independent check `cubic_optimum_independent_checks.ts`: SHA-256 `05f93f258199d9eba77c4904684b5095dfa98c10f3f0c7aefad827a3e8460047`.
- Its full JSON receipt `cubic_optimum_independent_checks.json`: SHA-256 `61032604fb8fe8903f04eaf6b5e7fb5af57188e1748532cb86fa4f251cbf0710`.

The finite proof was read at hash `052f71ac66668feadc10965eb267cef7d8bf9e377bfb8c9efe99cbecbdcf0cfa`; its final change is confined to the reviewed-status sentence. The mathematical body is unchanged. The frozen baseline analytic proof is unchanged.

The independent runner reconstructs the endpoint directly as 1+(X^3-49X)/120. For every one of the 45 admissible X0 classes modulo 120, it takes the positive representative X0+120, extracts the full {2,3,5,7}-parts, and creates compatible integer-modulus lifts. It compares every predicted finite flag with the actual residue N mod P^2 or P^3. It separately does the same for the small X0=83 progression. All 26,496 exact comparisons pass. The test moduli P are not asserted prime; this is an algebraic phase check. Three optimized row-product identities, all primitive and unit conditions, and eighteen coefficient congruences preserving the fixed carries also pass. The full receipt is written beside the TypeScript file; stdout is only a short JSON summary.

## 2. Audit of the exact finite theorem

For a root r and its positive content f, put Q=(X-r)/f. Its Taylor coefficients are

    A1=f(3r^2-49), A2=3r f^2, A3=f^3.

On a fixed progression preserving X0 modulo 120, the two finite phase residues are

    r2(H)=[(X0+2r)(fH)^2]_120,
    r3(H)=[(fH)^3]_120.

The lower-tail signs are sign(3r^2-49) and sign(r); at r=0 the second sign is negative because the quadratic coefficient vanishes. These signs correctly resolve residues 0 and 60. The derivation follows directly by taking the upper terms of N/p^j after Q=pH and replacing pH by the prepared intercept modulo 120.

For d=gcd(f,120), the image f U(120) is d U(120/d), with equal multiplicities. Reduction of unit groups onto a divisor modulus is surjective, and f/d is a unit modulo 120/d. Since f contains the complete 2-,3-,5-parts of X0-r, d=gcd(X0-r,120). Thus higher valuations and the extracted power of 7 cannot change the summed phase proportions. This validates a complete reduction to X0 mod120, rather than an extrapolation from a bounded search.

I independently enumerated all 45 classes using d_r=gcd(X0-r,120) in the two formulas above, before reading the full optimized source. The unique Pareto-minimal class is 83, with summed bad counts (32,16) across 32 unit classes per factor. It separately minimizes both coordinates. The independent direct-residue runner reproduces the same result using actual full smooth parts at positive representatives.

This is global optimality only within the fixed cubic, specified normalization class, unit cofactors modulo120, and cuts2/3. It does not optimize over other polynomials, further carry cuts, other moduli, or restrictions of the allowed prime classes.

## 3. Audit of the small progression

Set

    X=83+105840000t,
    N(t)=1+(X^3-49X)/120.

The nine contents are (7,80,6,90,1,4,8,2,75), and the nine intercepts are (13,1,13,1,83,19,11,43,1). Their exact row products give

    N=28 Q1 Q2 Q3,
    N-1=3 Q4 Q5 Q6,
    N-2=10 Q7 Q8 Q9.

Every slope is positive, divisible by120, and coprime to its intercept. Every factor is a constant unit at2,3,5,7. The fixed coefficients multiply to840=2^3*3*5*7. The initial endpoint N(0)=4732 supplies the full demand through the following moduli and residues:

| Prime | Required valuation | Moduli of the selected cuts | Residues |
|---|---:|---|---|
| 2 | 3 | 8,16,32 | 4,12,28 |
| 3 | 1 | 9 | 7 |
| 5 | 1 | 125 | 107 |
| 7 | 1 | 49 | 28 |

Each residue is in the upper half. Every positive-degree coefficient of N(t) is divisible by the corresponding modulus, so these cuts persist for all t and under every further progression refinement.

For any new prime p>7 there are at most nine forbidden classes among the primitive linear forms, and p>=11. A class avoiding all of them therefore exists. CRT can remove any prescribed finite set of additional primes while preserving the fixed carries and all intercepts modulo120. Factor resultants remove common moving primes; the linear-factor square tail is exactly the one already proved in the frozen analytic argument.

Only roots -8 and5 contribute bad finite classes in the optimized profile: each has bad proportions (1/2,1/4). The other seven factors have an always-good finite cut2. Thus B2=1 and B23=1/2. In particular the root0 factor has A2=0 but a good finite cut2 above the exponent1/2 threshold.

## 4. Quantified analytic corollary

Write B(n)=binom(2n,n) and

    I(6)=sum_{k=6}^infinity 2^(-k) log(1+1/k).

Define

    Copt = 20 I(6) + (1/8)log(6/5)
           + (1/4)log(10/9) + (1/4)log2
         = 0.3082126366137439... .

**Corollary.** For every epsilon>0, there exist fixed integers a>=0 and b>=1 such that

    limsup_{S->infinity} (1/S) #{1<=s<=S:
      N(a+bs)(N(a+bs)-1)(N(a+bs)-2)
      does not divide B(N(a+bs))}
    <= Copt+epsilon.

The same upper bound holds on sufficiently large dyadic parameter intervals in the limsup sense. This does not assert the exact bound Copt on the unrefined progression, nor the existence of a limiting density on a single progression.

### Proof by checking every reused hypothesis

The endpoint has degree3 and positive leading coefficient. Every factor is primitive with positive slope and a unit intercept modulo120; the denominator divides its slope. Every A1 and A3 is nonzero. Exactly the root0 factor has A2=0. All finite coefficient primes are paid persistently as checked above. A finite refinement can eliminate every other fixed exceptional prime. These are precisely the hypotheses used by Sections3-7 of the frozen split-linear proof, whose argument was given factorwise before its original tables were inserted.

For u=log p/log S, the replacement band weights are:

| Prime-exponent band | Finite bad sum | Remaining random cuts | Sum of failure weights |
|---|---:|---|---:|
| 0<u<1/2 | none | 2,...,floor(3/u), omitting3 at root0 | 20*2^(-floor(3/u)) |
| 1/2<u<3/5 | B2=1 | 3,4,5 | 1/8 |
| 3/5<u<2/3 | B2=1 | 3,4 | 1/4 |
| 2/3<u<3/4 | B23=1/2 | 4 | 1/4 |
| 3/4<u<1 | B23=1/2 | none | 1/2 |

The small-prime weight remains20, not18: below1/2 there are eight factors with all the indicated cuts and one with cut3 omitted. Above1/2 that exceptional factor already has a good finite cut2. Conditional Weyl counting for each fixed prime and the fixed-modulus prime theorem then give these mixed weights exactly as in the frozen proof; no new independence assertion is introduced.

Integration against du/u gives

    20 I(6) + (1/8)log(6/5) + (1/4)log(10/9)
    + (1/4)log(9/8) + (1/2)log(4/3).

The last two terms equal (1/4)log2. The small-prime remainder, the moving-prime-square tail, and the transition neighborhoods can jointly be made smaller than epsilon with a fixed refinement. All choices are fixed before S tends to infinity. This proves the corollary.

The existing rational bounds I(6)<43/10000, log(6/5)<183/1000, log(10/9)<106/1000 and log2<694/1000 give

    Copt < 2471/8000 = 0.308875.

Taking epsilon=1/1000 therefore gives a fixed refinement whose lower relative success density exceeds5521/8000=0.690125, hence exceeds69%. This strict positivity does not rely on the floating-point diagnostic.

Since N is strictly increasing for t>=0 and has degree3, the corollary supplies at least c X^(1/3) distinct successful endpoints n<=X for all sufficiently large X, for some fixed c>0. It proves this width-three statement only.

## 5. Scope of the review

The finite source note deliberately makes no analytic density claim. Section4 above is the explicit mathematical bridge to the new quantitative claim, obtained by reusing the already frozen analytic proof after checking its hypotheses and replacing its finite table. No frozen baseline file was edited, and no new prime-distribution theorem is required.
