# Publication review and assurance record

This package is a research continuation, not an official proof submission. The exact Erdős 396 target is unchanged and remains unproved here.

## Mathematical reviews

- The eventual negative-leading-remainder proof was independently checked by both the conductor and cofactor research branches. The cofactor written review is in ../cofactor/eventual-remainder-review.md. Root separately checked the residue formula, conjugate pairing, finite zero-count bound and saturation identity.
- The signed quotient theorem was derived by the conductor branch and independently checked by root, including the Hermite basis normalization, the sign at j=4e and j=2e, and preservation under radical substitution. Exact direct-division finite differences include nonsquarefree e=9.
- The fixed-coefficient sieve and its carry bridge were independently reviewed in ../cofactor/coefficient-sieve-bridge-review.md. Root also read the actual published Shute Theorem 4.1 and §4.9. The proof uses equal level and sifting range, followed by a separate removal of the last prime interval.
- The bridge's final CRT inequality is strict: E_p exceeds every coefficient valuation at p. This proves that all fixed coefficient primes have their entire window demand paid, with no extra demand in the variable quotients. It does not pay other variable primes.
- Root independently checked the H-summed positive-density obstruction, fixed-progression normalization, dyadic-to-lower-density passage, and the strong-smoothness corollary's same-progression subtraction.
- The exact carry-block note includes the improved fixed-phase constant c0, not only the conservative c0=1 range. Its full-multiplicity assertions remain explicitly about the stated block certificate.
- The two-row manuscript review is targeted. No full certification of its imported two-profile theorem, quadrature or progression amplifier is asserted.

These reviews are internal research checks by separately tasked agents, not external mathematical peer review. No literature-priority claim is made.

A final independent read caught an implicit squarefreeness restriction in the README's divisor-moment equality. The final README uses the general inequality; the analytic note now proves the prime-power local-factor bound, so it also covers saturated conductors. No diagnostic or Lean source changed.

## Final Lean reproduction

The published source files, including their final headers, were staged in a separate CarryPhaseCheck directory and checked with warnings treated as errors under the pinned Lean/Mathlib environment. The final receipt is lean-reproduction.json.

Three modules compiled: one existing degree-barrier dependency and two new modules. All five new exports were separately audited. The reported axioms were exclusively propext, Classical.choice and Quot.sound. No sorry, admitted theorem, new axiom or native_decide is used by the new modules.

The signed spectral theorems, coefficient sieve, CRT bridge, density statements and analytic targets are written mathematics rather than Lean formalizations.

## Exact diagnostic reproduction

The portable copies of all thirteen bounded programs were executed. Every mathematical output matched the saved evidence. The comparison excludes only timing and observed-RSS metadata, which are naturally run-dependent. The final receipt is diagnostic-reproduction.json.

The programs validate identities, explicit coefficients, residue formulas, finite maps, finite case bounds and interpolation certificates. They do not turn a finite check into an infinite existence theorem or an asymptotic limit.

The rough support calculation retains its 200 MiB observed-RSS guard and 45-second per-support guard. No large polynomial of degree h was materialized.

## Provenance and publication boundary

source-manifest.json records hashes of the scratch inputs and published copies. Publication edits make program paths portable, normalize final line feeds, fix relative links, and record current reproduction timing metadata. The strengthened strict-exponent bridge was reviewed before publication.

Downloaded manuscript source files, raw desk/API responses, native claim data and raw gateway logs are excluded. Only research notes, code, bounded mathematical outputs and selected verification receipts are included.

The prior package README has one navigation link to this continuation. No official root proof file is created or submitted.
