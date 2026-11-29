# Independent review of the joint construction

Reviewed file: ../JOINT_CONSTRUCTION.md

SHA256 of the reviewed source:
9b8bbe848e1054e1c1996502eb6514cf3a079ffcaa7705c43f749ed385c7d8c4

Verdict: the written argument is endorsed. No mathematical correction is required. This is a mathematical review of a written proof using the separately stated analytic counting theorem; it is not a Lean or other kernel verification of the joint theorem.

## Checks

1. The CRT exponents produce positive integers A_i with MC=b_i A_i^gamma_i. Possible common prime factors among M and the b_i cause no problem because the exponent equations are imposed prime by prime.

2. Every row is smooth for every sufficiently large parameter, before any density selection. Each cyclotomic factor has degree strictly below eta D, while the endpoint grows as t^D. Fixed coefficients are absorbed by the strict exponent margin.

3. Each shifted fiber is squarefree over Q, and distinct fibers are coprime. The affine preparation preserves these properties, degree, smoothness, and the strict finite-prime surplus.

4. The counting input concerns full denominator valuations, including repeated prime powers. The proof does not identify the displayed cyclotomic compositions with irreducible factors; it correctly uses the safe coefficient wD.

5. J2^J>16wD makes the upper limit of the bad parameter proportion strictly below 1/4. Removing all bad parameters from [T/2,T] leaves at least (1/4-o(1))T good parameters.

6. With alpha=1/(2DJ), the endpoint cutoff n^alpha is O(T^(1/(2J))), hence eventually smaller than the proved cutoff T^(1/J).

7. The stated alpha<epsilon is valid. Indeed D_max>=2 and D_max<eta D<=epsilon D/2 imply epsilon>4/D, while alpha<=1/(4D). The final source explicitly proves the sufficient inequality 1/D<epsilon/2; the stronger bound here is an additional check.

8. The polynomial is eventually strictly increasing. The final source chooses K with G(u)<=K u^D and T=floor((X/K)^(1/D)). Its surviving count T/8 and floor estimate give the valid explicit constant c=1/(16 K^(1/D)).

9. All arithmetic progressions, coefficients, degrees, J and alpha are fixed before T tends to infinity. No thin-set intersection, degree-varying uniformity assumption, or exchange of the epsilon/alpha quantifiers occurs.

10. The unresolved interval n^alpha<p<=n^epsilon remains explicit. Changing epsilon rebuilds the construction. Changing only allowed coefficient exponent lifts rescales the parameter by a rational D-th power and does not create additional independent variables.

## Input assurance

The analytic counting theorem used here is the written result in ../fresh/moving_prime_reduction.md; its exact finite digit-count checks are supportive diagnostics, not a substitute for its limiting argument. The joint source accurately says that the analytic theorem has not been Lean formalized and that Erdős #396 remains unproved.

At review time the supporting file hashes were:

- fresh/moving_prime_reduction.md:
  71dc2804aee1d575e49152ec8526b296d7f9bfadda32fd2c3f95c65c92d95459
- conditional/conditional-reframe.md:
  9495ad791843c10cf8a78f75cf3f4a6802036bd21ee62481f8edfa5df5fc8498

The conditional report is not an input to the joint theorem; its hash is recorded only to identify the version independently audited in conditional-independent-audit.md.

Final-source update: independently read both additions in Section 4 (the explicit alpha/epsilon inequality and the endpoint count constant) and verified the final source hash recorded above.
