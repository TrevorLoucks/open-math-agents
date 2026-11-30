# Root review: optimized cubic and prime-product reduction

Research date: November29,2026, America/Chicago. Reviewer: root.

This is a written mathematical review, not external peer review or a formal verification of the analytic estimates.

## Optimized cubic

Reviewed sources:

- cubic-basepoint-optimum.md: d3467661f5d266845f85568dc68e8490cb9e4c2af30a3ea2bc1b6d474863a396.
- cubic_optimum_review_and_corollary.md: 02f7687bfb6d1ae93c8943d66184550ff40b2affea2c514f3e7b217f35b5cc5c.
- Frozen split_linear_density_transfer.md: 2cb64eb46cbd6e6e87f6df5e1299690980da9c1fc2d41f592876a2b8b0519114.

The contents, slopes, intercepts, and fixed coefficient product840 are consistent with X=83+105840000t. All intercepts are units modulo210 and coprime to their slopes. At N(0)=4732, the required cuts are 8,16,32 for2;9 for3;125 for5;49 for7. Their residues are respectively4,12,28;7;107;28. The endpoint coefficients preserve these cuts.

The reduction of unit classes by H->fH is valid: its image is gcd(f,120) times the unit group modulo120/gcd(f,120), with equal multiplicity. Since the full2,3,5-parts were extracted, this gcd equals gcd(X0-r,120). Thus the finite table genuinely covers every basepoint in the stated normalization class.

The new band weights are1/8,1/4,1/4,1/2 above the threshold1/2. The low band remains20*2^(-floor(3/u)), retaining the omitted cut3 at the zero quadratic coefficient. Their integral is exactly the stated Copt. The refinement quantifiers and limsup/liminf statements are correct; there is no assertion of an exact ordinary density of endpoints.

The strict rational comparison Copt<2471/8000, followed by epsilon=1/1000, proves lower parameter success density greater than5521/8000. The cubic is eventually strictly increasing, so a positive parameter proportion yields at least cX^(1/3) distinct endpoints.

Outcome: no substantive gap found in this optimized corollary, assuming the already reviewed analytic input. The independent finite programs are included in the package replay.

## Comparable-prime product variety

Reviewed prime_product_varieties_scout.md at hash8713df8d812603f75fb1e5c40bb30f8c1181cf67e2b7622b44333c6647ab02c6.

The product constraints, positive real box, distinct-prime requirement, and fixed-prime congruences imply every required carry. The small-prime local solution with coordinates minusone/one is exact, and its Jacobian is nonsingular over each Qp; the note appropriately distinguishes this from a unit minor modulo every p.

For D>=2, the ambient product gradient vanishes exactly with at least two zero coordinates. Two vanishing row blocks are necessary and sufficient for rank deficiency, giving ambient codimension4. After a nontrivial bihomogeneous split, one zero coordinate in the other block kills a partial gradient, giving partial codimension2.

I opened the primary source Yamagishi, Diophantine Equations in Semiprimes, arXiv1709.03605v4, and checked Theorem2.1 and its setting on page4. It permits inhomogeneous systems with bihomogeneous leading terms but requires both partial codimensions to exceed the displayed exponential threshold. Its bidegrees must both exceed1; where applicable, the computed codimension2 fails the hypothesis. The note does not import an unsupported prime-point theorem.

Outcome: the reduction is valid, but its prime-point existence assertion remains entirely unproved. No full-width conclusion follows unconditionally. Other source comparisons in the scout are retained as the lane's applicability audit, not as newly formalized assertions.

## Quadratic-fiber construction and composition limits

Reviewed quadratic_fiber_composition_obstructions.md at final hash59c1425ed31107380a8214182162ca67d10ccaa449293b1edaf0d0da45a08b03, and cubic-partial-fiber-note.md at84de297947049787ca3c48b739315ebbe6921e2b29e986c2dc400e80b6262e94.

I independently expanded the five cubic fibers. The normalized endpoint and twelve primitive factors are checked in the package replay. The bounded fourth-fiber scout is labeled with its actual root height; no inference of nonexistence is made.

For the finite-alphabet theorem, the displayed H is invariant under taking inverse images through any permitted polynomial. All bounded-degree inverse images therefore lie in one finite Northcott set. Counting multiplicities in the derivative gives at least D+1 distinct roots across two target fibers. This proves a degree bound without incorrectly assuming the fibers are squarefree. I opened Silverman's2024 notes and checked the exact height and Northcott statements in Theorem4.8.

The quadratic-field preimage criterion follows from Q(alpha) contained in Q(beta); if alpha is quadratic and beta has degree at most two, the fields must coincide. The three norm conditions have six distinct simple branch points and no branch at infinity, so their degree-eight cover has genus five by Riemann–Hurwitz.

For Chebyshev, every lifted z has degree at most four, and z1/z0 is a primitive Dth root of unity. Thus phi(D)<=16. The elementary bound phi(D)^2>=D/2 makes the finite totient audit exhaustive. The analogous power-family argument has bound phi(D)<=4. These are scoped upper bounds, not classifications of all polynomial constructions.

The final equal-moment formulation now explicitly requires Galois stability with multiplicities. Newton's identities give the stated sign D(i-j)/lambda for the top power-sum difference.

Outcome: no substantive gap found in these algebraic deductions. None proves the required carry estimate for the five-row seed or the general unbounded-degree construction.

## Symmetric cubic genus-two follow-up

Reviewed symmetric-cubic-genus-two.md at hash662ebffd7a92f4a45eafed889c0073e9743a39095a8a2e8e51db7bccb58fb360. I checked both explicit quotient maps and their differential pullbacks. The pullbacks span the regular differentials, so the Jacobian is isogenous over Q to the two elliptic quotients. I opened the primary LMFDB648.b1 and162.a2 records and verified the displayed short models, ranks, and generators.

The integral-denominator argument is valid: a rational number with integral square is integral; parity modulo8 excludes2 in the denominator, valuation3 excludes3, and reduction at any other denominator prime forces the quadratic character of minus3 to be positive. This proves the stated denominator restriction, without proving a descent.

The known six rational points, absence of rational points at infinity, and absence of other integral first coordinates follow directly from the sextic. The square-coordinate condition on multiples of the generator of648.b1 is an exact reformulation for nonintegral rational points, not a solved classification.

I also opened Bianchi–Padurariu arXiv2212.11635 and checked the rank-one setting of Theorem2.3 and the distinction between a p-adic superset and the subsequent Mordell–Weil sieve. Its existence does not certify a point list for this curve. The note explicitly leaves that computation unperformed. The new exact diagnostic checks the algebra and point counts; it does not verify the database's Mordell–Weil proofs or execute quadratic Chabauty.
