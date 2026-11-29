# Publication source and scope review

Date: 2026-11-29. Reviewed candidate: `research/trevorloucks/erdos396-first-principles-20261129`.

## Verdict and review boundary

**Publication scope and source-identity review passed.** The curated README accurately distinguishes the unconditional written partial theorem, the narrower Lean theorems, finite computational evidence, conditional routes, and unresolved parts of Erdős 396. The original mathematical endorsement carries over to the published central argument because its only byte change is removal of one redundant final newline.

The original `validation/final-math-audit.md` was preserved unchanged. This review is a separate pre-commit packaging review; it is not a new full mathematical review of every secondary investigation, a rerun of Lean or diagnostics, an official repository checker acceptance, or a literature-priority determination. Reviews by separately tasked AI agents are identified as such in the README, without an implication of external mathematical peer review.

At review time, copying this note into the curated package and regenerating the final checksum manifest remained pending. Those are final packaging steps, not mathematical defects. The integrator will finalize them before committing, followed by a separate exact-head hash confirmation.

## Exact reviewed identity

| Candidate file | SHA256 |
|---|---|
| `README.md` | `bd3bbdd5a3955ccaf2f49cfeccf29dd9af90e8c1df633ea14817bd04d8621b26` |
| `JOINT_CONSTRUCTION.md` | `43b2140959d363bf1925ba6a3fa85867450d8773c60fc5691e5d112633f4b88b` |
| `fresh/moving_prime_reduction.md` | `71dc2804aee1d575e49152ec8526b296d7f9bfadda32fd2c3f95c65c92d95459` |
| `prepare-verification.ts` | `2f915a5296d8000f914c0fb6651f6c8bb4e3bcc43b74f3a16049e079aeb7122e` |
| `run-diagnostics.ts` | `4338e2b86b716865f26019a8c45890e855dc1ed56111ba7ce3457b7a97cbd7a7` |
| `validation/diagnostics.json` | `b8de76533ad7724e13a7f1747f87eecb70ad07d974031e7faf72f1f0ecd3bc64` |
| `validation/reproduction-lean.json` | `85da126aae47127c23367b472d28dd2a5b615f2dbd84ef9c881d6a092cc1af5b` |
| `validation/publication-format-normalization.json` | `505a5349e9d8cd7e749f973c936bdc57d64c7bf6d5e7f54f925a919ec7ed7363` |
| `validation/final-math-audit.md` | `ca75dcc4ba94bccbb85c185c798b2d1ca3b65a7a44df9d9b237b0988c97fa924` |

These hashes were checked again immediately before this review was written.

### Exact newline normalization

The scratch `JOINT_CONSTRUCTION.md` retains SHA256

`9b8bbe848e1054e1c1996502eb6514cf3a079ffcaa7705c43f749ed385c7d8c4`.

Its length is 10,186 bytes; the curated file is 10,185 bytes. I verified the literal byte equality

    published_bytes == original_bytes[:-1]

and verified that the original ends in two LF bytes while the curated file ends in exactly one. No interior byte, mathematical symbol, statement, proof, reference, or scope language changed. The normalization provenance record reports the correct original and published hashes and the removal of exactly one byte. This change is endorsed as mathematically inert.

The same exact one-final-LF removal was verified for `witnesses/README.md`:

- Original SHA256: `27166094e36e03e59312cff325b76a66f1b07ec5434662894d6c1e50230b53cc`.
- Curated SHA256: `ddfb399c191a2d2ceece53db1bfee2b9e6ce7671e15573f5e0d6509fdc0fc4ff`.

The moving-prime proof is byte-identical to the original audited source. The original audit is also byte-identical in scratch and in the curated package.

### Other curated differences

Comparison with the same relative paths in the ignored scratch tree found 44 byte-identical files. The differing files were inspected as text diffs. In addition to the two newline normalizations, the edits are:

- Diagnostic input/output paths made relative to `import.meta.url` or to the repository root inferred from the script path, so the packaged runner works from its advertised location.
- One TypeScript type annotation changed from `Bun.JSONValue` to `Record<string,unknown>`; this is erased at runtime and does not change the arithmetic.
- The standalone periodic-coefficient audit import renamed to the packaged module name.
- The analytic source-scope note updated to say that third-party source provenance is packaged, while the third-party text itself is not copied.
- The independent-count observed-result JSON had only its machine-local stdout-log path removed. Its execution ID, exit code, original stdout, counts, and hashes were preserved. It remains explicitly labeled as a result summary rather than an executor-issued receipt.

None of these diffs changes a mathematical statement, arithmetic computation, finite result, or the original mathematical verdict. The diagnostic script changes are bound to the successful packaged-run source hashes discussed below.

## Claim and scope findings

### Central result

The README reproduces the audited quantifiers: fixed width, fixed finite-prime cutoff, and positive smoothness exponent; a positive exponent alpha smaller than epsilon; infinitely many endpoints; full product valuations at every prime up to n^alpha; and strict surplus at the prescribed fixed primes. The polynomial endpoint-count statement is accurately limited to c X^(1/D), with no positive natural-density claim or useful numerical-rate claim.

The complementary interval (n^alpha,n^epsilon] is explicitly unresolved. The README explains why decreasing epsilon changes the family and alpha and therefore does not finish the conjecture. It identifies the analytic theorem and its counting input as unformalized, and explicitly says the finite diagnostics do not prove the limiting argument.

### Secondary investigations

The table and accompanying sections retain the actual limitations of the sources:

- Successful coefficient tuples are candidates, not conjecture witnesses. Arbitrary-width top-factor bands and simultaneous prime values remain hypotheses.
- Cyclotomic propagation is described as a written, independently reviewed argument, with exact finite seed checks; it is not represented as Lean-formalized. Its common-core obstruction is limited to the stated coefficient representation.
- The overlap result is cofinal existence, not eventual uniform overlap or positive density. The earlier fixed-width dependency is explicitly corrected.
- The two large endpoints are credited as existing witnesses. Their extension failures are not presented as nonexistence of larger-width witnesses elsewhere.
- The September 2026 preprint is described through the inspected primary statement and declaration, while the absence of a rebuilt external Lean dependency tree is explicit. The central construction does not rely on it.
- The proposed average-defect inequality is presented as a sufficient future proof target, not an estimate already established.

One scope omission was found in the initial candidate README: the logarithmic-mass sentence omitted the source's fixed range 0<theta<1 and finite-prime preparation. The integrator added both qualifiers. The README hash above binds the corrected sentence. The theta=1/2 example and central theorem were unaffected.

The witness summary values were checked against the recorded profile JSON and its exact proof-source hashes: width 17 has 74 denominator primes, 33 zero-slack primes, and 19 primes paid only at p^2; width 18 has 85, 32, and 18 respectively. The quadratic record has seven split rows and fourteen components, with seven favorable and seven adverse stable-carry classifications. The README's finite-count summaries agree with the recorded outputs, including 45,000 carry comparisons, 825 generating-function coefficients, 4,473 packing cases, and the Lucas verifier's 26 certified primes and 94 modular checks.

## Runners and recorded validation

No diagnostic, build, or theorem compilation was rerun for this review. I inspected the runner sources, compared recorded source and reference hashes with the curated files, and read the already completed gateway stdout/stderr logs identified by the integrator.

### Lean reproduction

`prepare-verification.ts` checks the stated Formal Conjectures and Mathlib HEAD pins and the Lean toolchain, stages the three new modules plus their prior published dependency, performs the documented import-path rewrite for the dependency, refuses to replace a different staged source, compiles in dependency order with warnings as errors, and checks all thirteen expected public axiom reports. It contains no explicit dependency-install command; the README requires an already prepared checkout.

All four recorded original-source hashes match the current package or its referenced dependency. The recorded staged hashes also match the documented import rewrite. The successful original output for execution

`job-71f1ed80226628e832d1f912ad6c6a76`

reports four compiled modules and thirteen audited new public theorems, with empty stderr. `validation/reproduction-lean.json` records the same scope, pins, sources, successful module checks, and thirteen theorem reports. The only listed axioms are `propext`, `Classical.choice`, and `Quot.sound`.

I also inspected the three new theorem source files. The README's module counts and descriptions match their declarations; the files contain no proof holes, added axioms, or `native_decide`. The distinction between three new modules and four compiled modules including the prior dependency is maintained consistently. None of this validation is claimed to formalize the analytic joint theorem or the general cyclotomic propagation proof.

### Finite diagnostics

`run-diagnostics.ts` executes fifteen bounded checks, reads each reference before execution, compares parsed structured output, fails on unsuccessful exit or mismatch, and records the diagnostic source hash and reference hash. Its file-producing subprocesses use the curated script-relative paths. The README does not claim that the runner is read-only; file-producing diagnostics rewrite their output files.

Every source and reference hash in `validation/diagnostics.json` matches the curated file bytes. All fifteen entries record exit code zero and `passed`. The successful original output for execution

`job-ad97700143ede3bbc3051159cdd23154`

lists all fifteen passing checks and a final successful summary, with empty stderr. The diagnostic code paths and runner contain no requested network access or dependency installation.

The separate historical Python script remains byte-identical to the originally executed script, SHA256 `bdb28350f65bce8c8e680d317f0519858f6e84bca08457a260f2504e3cdbea54`. Its packaged observed-result summary preserves the original execution provenance and the 45/48/72 passing case counts. That Python script was not part of the fifteen-check runner and is accurately described as an additional available historical check.

## Remaining packaging steps

At inspection time the intermediate `validation/files.sha256` still contained old hashes for the joint note, README, and witness README, and did not yet list the normalization record. The integrator explicitly confirmed that the manifest will be regenerated after this review is copied into the package, then checked against every final file before commit. The review file itself was the only presently unresolved local link in the README; every other local README link resolved.

Therefore publication should use the final regenerated manifest, not the intermediate manifest inspected here. A subsequent exact-head confirmation should establish that the committed candidate retains the reviewed hashes above and that this review was copied unchanged. No further mathematical correction or validation rerun is required by this source/scope review.

Only this new note was written by this review. The original audit and all tracked candidate files were left unchanged by the reviewer; no Git mutation, build, or diagnostic rerun was performed.
