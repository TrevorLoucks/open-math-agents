# Erdős 396: verified local counts and an overlap diagnostic

Research contribution by Trevor Loucks, using ChatGPT (GPT-6 Astra Pro), 29 November 2026.

**Erdős #396 remains open. This package does not prove or disprove the all-width conjecture, and supplies no new full-window witness.** It contains reusable Lean-checked counting lemmas, an independently checked local obstruction, and two independent finite enumeration programs. There is no claim of priority for a new mathematical theorem.

Project: https://lefttosolve.com/p/Erdos396.erdos_396

## Attribution and environment

`PrimePowerOffsets.lean` and `CarryCounts.lean` are reproduced without changes from @mv2sa's public notes #445355/#445400 and #446398. Their SHA-256 hashes match the posted source exactly. They were independently compiled and their statements reviewed before reuse. `MovingPrimeCounts.lean` and `EvenWindowCounterexample.lean` were developed in this contribution.

The proofs were checked with Lean 4.33.1 and Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`, as installed by formal-conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. Every audited export uses only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or additional axiom occurs. The two new files were also checked with warnings treated as errors. The standalone pinned Lake package was built successfully; `lean-build.txt` records the build and axiom audit output.

The lead's subsequent note #451330 gives a more general arbitrary-interval/exact-exponent formulation. The full-base-power count here is a separately implemented and checked special case; it should be read alongside that work.

## 1. Moving prime-power demand

Write `S_p(b) = v_p(C(2b,b))`. Let `F_p(D,c,a)` be the exact high-carry count defined and proved in the lead's `CarryCounts.lean`. Define

`M_p(D,a) = #{ b : 0 < b < p^D and a + v_p(b) <= S_p(b) }`.

The new exact recurrence is

`M_p(D+1,a) = F_p(D+1,0,a) - F_p(D,0,a) + M_p(D,a+1)`,

with `M_p(0,a) = 0`. Natural-number subtraction is justified by a partition identity: the first difference counts units modulo p. Removing a factor p from a positive multiple of p leaves its central-binomial valuation unchanged and increases the remaining demand by one.

For a prime `p > 2w`, the count of `n` in `[w,p^(D+1))` for which the entire p-part of the width-w falling factorial divides `C(2n,n)` is

`(p-w)*p^D + w*M_p(D,1)`.

The formal theorem expresses the left side as a sum over the unique residue/cofactor pairs `n=p*b+r`, `r<p`, `b<p^D`, with `w<=n`. Residues `r>=w` contribute no factor p to the falling factorial. Each of the w smaller residues has the same moving-demand count.

Exports:

- `Erdos396Moving.movingCount_succ`
- `Erdos396Moving.movingTable_correct`
- `Erdos396Moving.moving_row_count`
- `Erdos396Moving.window_count_by_residues`

This supplies exact single-prime sieve calibration. It does not establish independence or simultaneous success at different primes.

## 2. Auxiliary overlap hypothesis: numerical failure, local Lean certificate

The affected step is

`Erdos396.erdos_396.R1.H2.R1.H2.R2.H2.R1.H2.R2.H1.R2.H2`.

Its predicate is

`P_Y(n) := exists a,b,c <= Y with 2*Y^2 <= a*b*c and a*b*c divides n`.

On `[Y^3+9, 2Y^3-9]`, let `E_Y` count windows satisfying this predicate at offsets 0,2,4,6,8, and let `A_Y` count windows satisfying it at all offsets 0 through 8. The auxiliary hypothesis asserts a fixed natural D with `E_Y <= D*A_Y` for every `Y>=2`.

Two independently implemented exact-integer programs give, at **Y=359**:

- interval `[46,268,288, 92,536,549]`;
- `E_Y = 1`, with unique endpoint **47,334,876**;
- `A_Y = 0`.

If the enumeration is formally certified, these counts refute that auxiliary hypothesis. **Completeness of the enumeration has not been proved in Lean, so this is not a submitted or accepted formal disproof.**

The concrete witness and one failing odd offset *are* proved in Lean:

| Offset | Factors a,b,c | Product | Quotient |
|---:|---|---:|---:|
| 0 | 3,302,302 | 273,612 | 173 |
| 2 | 23,59,214 | 290,398 | 163 |
| 4 | 4,223,314 | 280,088 | 169 |
| 6 | 3,274,349 | 286,878 | 165 |
| 8 | 4,277,359 | 397,772 | 119 |

At offset 1, `47,334,875 = 1151 * 41,125`. The prime 1151 is larger than every permitted factor. A permissible product dividing this number would therefore divide 41,125, contradicting the required lower bound `2*359^2 = 257,762`.

`OMA.EvenWindowCounterexample.local_obstruction` proves all five even-offset conditions together with failure at offset 1. `witness_in_interval` proves the endpoint is in the required interval. The general helper `no_certificate_of_large_prime` proves the large-prime obstruction.

## 3. Independent computational checks

`checks.ts` uses direct Legendre factorial valuations, independently of the shared Lean implementation. It reproduces:

- 549 least-cofactor cases, checking all smaller candidates;
- 1,987 fixed-prime-power counts;
- 74 whole-window prime counts;
- zero mismatches.

The first two batches perform 295,046 direct valuation evaluations. These checks supplement the general Lean proofs; the finite checks alone are not proofs of their general statements.

The overlap diagnostic has two separate implementations:

1. `check-relative-window.ts` enumerates all distinct products of sorted bounded triples, marks their multiples, and filters the exact interval. Its successive even-offset counts are `1705131, 49463, 1289, 29, 1`.
2. `independent-smooth-check.cpp` strips the 72 primes at most 359 from every integer in range. Any qualifying number must be 359-smooth: a prime p>359 would leave a cofactor below the minimum allowed product. This independent superset has exactly one five-even window and no nine-consecutive window in the interval. The program separately checks the witness's bounded triple conditions.

All arithmetic stays below the exact-integer limits of the respective implementations. JSON outputs are included. Neither program is a Lean completeness certificate.

## Reproduce

With Elan installed, in this directory:

```bash
lake update
lake exe cache get
lake build
```

The four Lean files can also be checked directly in the pinned formal-conjectures environment, building the two shared imports first:

```bash
lake env lean -o .lake/build/lib/lean/PrimePowerOffsets.olean PrimePowerOffsets.lean
lake env lean -o .lake/build/lib/lean/CarryCounts.olean CarryCounts.lean
lake env lean -DwarningAsError=true MovingPrimeCounts.lean
lake env lean -DwarningAsError=true EvenWindowCounterexample.lean
```

Numerical checks:

```bash
bun checks.ts
bun check-relative-window.ts 359
c++ -std=c++20 -O2 -Wall -Wextra -Werror independent-smooth-check.cpp -o independent-smooth-check
./independent-smooth-check 359
```

## Remaining mathematical work

The open all-width conjecture requires simultaneous control of all relevant prime factors across arbitrarily long consecutive windows. These local counting identities do not supply that joint conclusion. For the overlap diagnostic, a compact Lean-checked completeness certificate would be needed before an official disproof of the exact auxiliary target can be submitted.

## Follow-up

The [extended research package](../erdos396-extended-20261129/) now supplies a complete compact Lean refutation of the auxiliary Y-uniform even/full overlap hypothesis, plus general polynomial carry barriers and broader bounded searches. Erdős #396 itself remains open.
