# Independent review of the normalized prime-value construction

Reviewer: separate alternative-construction agent in Trevor Loucks's research session, November 29, 2026. This is an AI mathematical review, not external peer review or Lean verification.

Reviewed source: `rough_seed_theorem/normalized-prime-certificate.md`.

SHA-256: `4e59d420f50180a2eb4f6b9254365cd8eae5a4039aee11fa1ffd3066cd43c72c`.

**Outcome:** no material mathematical gap found in the written implication from Schinzel's Hypothesis H to the full assertion of Erdős 396. Hypothesis H remains an essential unproved input. The review does not turn the conditional theorem into an unconditional solution.

## Checked components

1. **Both remainder signs.** The grouped spectral sum has nonzero total weight `mu(2e)` for squarefree odd `e`. Its eventual dominant sign is fixed. Alternating the parity of the large index `l` reverses the prefactor and produces either desired sign. The top coefficient is then eventually nonzero as the odd multiplier `s` increases. The direct `e=1` formulas have the stated signs.

2. **Common sign without top-quotient nonvanishing.** The top remainder cannot vanish because `X^h+1` is squarefree. Pigeonhole on `2w-1` pairwise disjoint supports gives `w` with one sign. For a proper radical support, the missing prime forces `s>=P^-(h)^K`, uniformly over all its exponent choices. This justifies the finite set of eventual thresholds. Full radical factors retain the remainder `s R_h`. The substitution multiplies degrees by `e/rad(e)` correctly.

3. **Denominator normalization.** The factors `f_i,e=Phi_(2e)(u^(D/gamma_i))` are positive integers and their product within each row is exactly `M=u^D+1`. Thus every `f_i,e` divides `M`. The strict degree bound makes `R_i,e(u_i)/M` tend to zero. The one choice of sufficiently large `u` meets every inequality because there are finitely many factors.

4. **Common-power parity.** Adding the odd integer `D` to one exponent preserves all exponent CRT conditions and toggles their total parity. With total exponent odd, `C` is congruent to `theta` modulo `M`. Each exponent sum defining `a_i` is `(sum E_j-1)/gamma_i`, an even integer because `gamma_i` is odd. Hence every `a_i` is congruent to one modulo `M`. The chosen residue `x=u mod M` is compatible with all rows. No cyclic-unit-group assumption is hidden here.

5. **Exact cancellation and integrality.** Along `x=u+Mt`, the numerator of each `q_i,e` has constant term divisible by `f_i,e`; its other coefficients contain a factor `M`, hence also `f_i,e`. The same reasoning makes `n` an integer polynomial. Multiplying the factor denominators cancels exactly one `M` in each row. The reversed row offset `w-1-i` is correct.

6. **Fixed primes.** All coefficient primes divide every `a_i`, so all variable factors are units there and the demand is exactly `sum_i v_p(b_i)`. For `a>v_p(D)`, the polynomial `((1+p^a z)^D-1)/p^(a+v_p(D))` has unit linear coefficient and all higher coefficients divisible by `p`; its stated bijective lifting argument is valid, including `p=2`. The resulting target ball permits arbitrarily many high digits equal to `p-1` while preserving the lower digits and fixed demand.

7. **Primes dividing the denominator and admissibility.** Such primes exceed `w` and divide none of `C,D,u`. Varying `x` by `M` changes `n` modulo `p` with unit derivative, so `n=-1 mod p` can be imposed. It makes each row and hence each integral variable factor a unit. The combined progression introduces no primes outside the coefficient and denominator sets. At any other prime, setting `x=0 mod p` avoids every factor. This establishes no fixed prime divisor of the whole product, which is the simultaneous local condition needed for Hypothesis H.

8. **Irreducibility.** At a private prime `r_j`, `v_(r_j)(a_i)=E_j/gamma_i` for `j!=i`; the private valuation is exactly one in `b_j` and zero in every other coefficient. For each prime `ell|Gamma_i`, choose a row `j` containing it. The valuation is nonzero modulo `ell`, and the cyclotomic field is unramified at `r_j`. If a monic factor of the binomial had degree `d`, its constant-term valuation would force `Gamma_i|d v(zeta/a_i)`. This implies the entire `ell`-power in `Gamma_i` divides `d`, not just one copy of `ell`. Repeating over all `ell` rules out every proper factor degree. The field-degree tower then proves the original composed cyclotomic polynomial irreducible. Linear parameter substitution and nonzero scalar division preserve irreducibility over `Q`.

9. **The carry itself.** The coefficient of `q^j` modulo `M` is `-theta R(u_i)`, whose representative is strictly between `M/2` and `M`. The displayed remainder in (9.1) is an integer because it differs from `n` by an integer multiple of `q^j`. The lower-degree error tends to zero relative to `q^j`, so this integer is eventually the canonical upper-half residue. It gives a carry when `q` is prime.

10. **Multiplicity and the final conditional step.** Different variable polynomials are coprime over `Q`: cyclotomic root sets are disjoint within a row, and different rows differ by a nonzero constant. Nonzero resultants restrict coincidences of prime values to finitely many primes. All simultaneous prime values eventually exceed those exceptions and the fixed coefficient primes. Thus each variable prime has demand one, and the complete product demand is covered. Hypothesis H is invoked only to obtain infinitely many simultaneous prime values.

11. **Optional smoothness observation.** For `e|gamma_i`, one has `phi(e)<=phi(gamma_i)`. Saturation preserves `phi(gamma_i)/gamma_i=phi(h_i)/h_i`. Hence the displayed degree-ratio bound holds, and it implies the stated uniform smoothness for every exponent strictly larger than that ratio. This is independent of prime-value existence.

## Corrections and limits

The original phrase that fixed primes were paid “for every t” needed the natural-index qualification. The reviewed version now states sufficiently large positive `t`, so that `n(t)>=w`.

The earlier abstract finite-abelian-group normalization was also mathematically valid, but the reviewed parity construction removes it and simplifies both compatibility and private-prime valuations.

I checked the mathematical scope of the bounded-diagnostic paragraph, but did not independently rerun that agent's diagnostic program in this review. Those computations are not used to justify the general existence argument. The spectral input, integer-polynomial construction, and analytic use of Hypothesis H remain written mathematics rather than kernel-checked declarations.

The unresolved unconditional step is unchanged in substance: a carry modulo an entire composite value raised to a power does not pay all actual prime-power components of that value. The proof carefully assumes prime values at precisely that point.
