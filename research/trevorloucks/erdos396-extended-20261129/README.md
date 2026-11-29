# Erdős #396: extended research and an exact auxiliary refutation

**Date:** 29 November 2026. **Main problem status:** not solved in this work.

This extends [the first research package](../erdos396-20261129/). The main advance is a complete, compact Lean certificate refuting one auxiliary overlap hypothesis that was being used in an attempted reduction. A separate general polynomial lemma explains a limitation of several proposed constructions. The broader analytic search produced explicit targets and identified the estimates still missing; it did not establish a new infinite four-row family or the all-width conjecture.

## Results and their scope

| Result | Status | Source |
|---|---|---|
| Exact registered auxiliary hypothesis is false | Complete Lean proof; official step-disproof gate remains blocked | [OverlapDisproof.lean](OverlapDisproof.lean) |
| All-nine count at Y=359 is zero; even-offset count is positive | Explicit consequences of the kernel certificate | [CertificateConsequences.lean](CertificateConsequences.lean) |
| Every nine-integer window in the stated interval contains a prime factor greater than 359 | Consequence of the same cover, with no new enumeration | [CertificateConsequences.lean](CertificateConsequences.lean) |
| General degree barrier for negative polynomial remainders | Lean-checked algebraic theorem | [Constructive396CyclotomicDegreeBarrier.lean](lemmas/Constructive396CyclotomicDegreeBarrier.lean) |
| Correct cofactor carry criteria and obstruction to tiny cofactors at every prime | Lean-checked | [Constructive396CofactorTransfer.lean](lemmas/Constructive396CofactorTransfer.lean) |
| A composite-base carry need not give a prime-base carry | General Lean theorem and exact examples | [AllWidthCompositeCarry.lean](lemmas/AllWidthCompositeCarry.lean), [constructive report](constructive/README.md) |
| Quartic parameter searches and model costs | Bounded exact residue computations plus explicitly unproved analytic models | [Analytic report](analytic/README.md), [independent analytic audit](constructive/quartic-audit.md) |
| Erdős #396 for every k | **Not proved or disproved** | Remaining problem described below |

Every audited Lean theorem in this package depends only on `propext`, `Classical.choice`, and `Quot.sound`. No additional axiom or native-evaluation shortcut is used. No priority claim is made for the mathematical lemmas or the auxiliary refutation.

## 1. The exact auxiliary statement that fails

The main problem asks whether, for every nonnegative integer k, some n satisfies

\[
 n(n-1)\cdots(n-k)\mid\binom{2n}{n}.
\]

The certificate here concerns a **different statement inside a proposed reduction**. Define

\[
 P_Y(x)\iff\exists a,b,c\le Y:\quad 2Y^2\le abc\quad\text{and}\quad abc\mid x.
\]

For endpoints in the inclusive interval

\[
 I_Y=[Y^3+9,\,2Y^3-9],
\]

let E_Y count endpoints satisfying P_Y(n-i) at the five even offsets i=0,2,4,6,8. Let A_Y count endpoints satisfying it at all nine offsets i=0,...,8. The registered hypothesis asserts

\[
 \exists D\in\mathbb N\ \forall Y\ge2:\quad E_Y\le D A_Y.
\]

The exact registered identifier is:

```text
Erdos396.erdos_396.R1.H2.R1.H2.R2.H2.R1.H2.R2.H1.R2.H2
```

At **Y=359**, the proof establishes

\[
 E_{359}>0,\qquad A_{359}=0.
\]

No D can satisfy the proposed inequality. This refutes that hypothesis as written. A version that applies only for sufficiently large Y is **not** refuted by this finite example and could still support the parent reduction.

### The positive even-offset witness

Take n=47,334,876. The following products give the five certificates; each of a,b,c is at most 359 and each product is at least 2·359²=257,762.

| Offset i | a,b,c | abc | (n-i)/(abc) |
|---:|---|---:|---:|
| 0 | 3,302,302 | 273,612 | 173 |
| 2 | 23,59,214 | 290,398 | 163 |
| 4 | 4,223,314 | 280,088 | 169 |
| 6 | 3,274,349 | 286,878 | 165 |
| 8 | 4,277,359 | 397,772 | 119 |

The first package checked this witness and one failing odd offset. The additional work here closes the exhaustive part: **no endpoint in the entire interval works at all nine offsets**. The earlier numerical result E_359=1 is not promoted to a formal uniqueness theorem; positivity is all the disproof requires.

### Why the exhaustive cover is a proof

If 0<x≤2Y³ and P_Y(x) holds, write x=abcd. The lower bound abc≥2Y² forces d≤Y. Thus every prime divisor of x is at most Y, and in fact x divides (Y!)⁴.

The cover certifies, for every endpoint n in

\[
 [46,268,288,\,92,536,549],
\]

an offset i<9 whose row n-i has a nontrivial divisor coprime to 359!. That row cannot satisfy P_359. Extracting a prime divisor also proves that no block of nine consecutive 359-smooth integers lies wholly inside

\[
 [46,268,280,\,92,536,549].
\]

There are exactly **46,268,262 endpoints**, partitioned into **177 contiguous blocks**: 176 blocks of 262,144 endpoints and a final block of 130,918. The [interval manifest](certificate/interval-manifest.json) records every boundary.

The bitmask implementation uses 1,828 shared periodic divisors and generates additional obstructing rows inside Lean. It then checks the completed `Covered` proposition with `decide +kernel`. The generator is not trusted: incorrect generated rows would simply fail that check.

The expensive checks are fields of `BlockCertificate : Type` values built by synchronous `def` declarations. This prevents overlapping large theorem checks on a machine with many threads. It changes scheduling, not the mathematical obligation.

### Attribution and validation

The rough-row covering definitions and soundness proof are by **@mv2sa**, shared in project notes **462105, 462524, and 462528**. @mv2sa independently completed the mathematical refutation before this compact representation. The witness at Y=359 came from Trevor Loucks's first research package. The present session contributes compact kernel-generated extra rows, sequential certificate construction, the exact-target bridge, the explicit consequences, and independent verification.

The single-file deliverable is **87,481 bytes**, below the standard 512 KiB cap. Its SHA-256 is:

```text
d17b3ed178019375eb6041d12bd7605c57796ba64d1b799fe030fc8fe1fc5e28
```

The 177-block component file and exact registered negation passed with warnings treated as errors in **799.828 seconds**, with **2,912,403,456 bytes** of cgroup peak memory under a 6 GiB cap and no OOM events. This is an observed local resource measurement, separate from official project acceptance. The original whole-range bitset and asynchronous full-file variants failed their memory budgets; those failures are not mathematical results.

The exact assembled source independently passed in **819.596 seconds (13m40s)** with **2,940,399,616 bytes** of cgroup peak memory under the same 6 GiB cap and zero memory-pressure/OOM events. A separate successful run checked the root-qualified target guard, all explicit consequences, and the five additional Lean files. Its **21 printed axiom audits** all contain only the standard three axioms. See [the final verification record](validation/assembled-verification.json) and [axiom output](validation/final-axiom-audit.txt).

### Official project gate

The unchanged project linter rejects the step-disproof form with one error: it requires a positive `OMA.solution : H2` for reduction steps. `VERIFY.md` describes step refutations, but the current step branch in `tools/lint.py` does not implement them. This was also rechecked against upstream commit `38ef944b14cfea1fe6773e376b06e04a4ff9a8c7`.

The [static-gate receipt](validation/static-gate.json) records that rejection. The mathematical theorem is a negation of the exact imported H2, not a renamed positive proof. **No official accepted-proof status, upstream merge, or main-problem solution is claimed.**

## 2. A general limitation on the negative-remainder construction

Suppose F,Q,R are rational polynomials and

\[
 aX^g+b=QF^j+R,\qquad b\ge0,\qquad \deg R<g,\qquad\operatorname{lc}(R)<0.
\]

The new formalization proves

\[
 (j-1)\deg F\le\deg R.
\]

For j≥2, this gives

\[
 \frac{\deg R}{j}\ge\left(1-\frac1j\right)\deg F\ge\frac{\deg F}{2}.
\]

The argument is short. Apply the Euler differential operator g−X d/dX to QF^j. It shows that F^(j−1) divides

\[
 S=g(b-R)+XR'.
\]

This polynomial is nonzero and has degree at most deg R. Divisibility therefore gives the degree bound.

This matters because, for **integral-valued** polynomial division and a prime p dividing F(y), a negative remainder forces a carry if

\[
 p^j>2|R(y)|.
\]

One proposed improvement was to raise j or arrange additional cyclotomic cancellation until this size test also covered much smaller prime factors. The degree theorem rules out lowering its threshold below the square-root-of-factor scale in exponent. It applies to arbitrary F and to nonmonic binomials, including the motivating Aurifeuillian shapes.

This is a limitation of that sufficient test. It does not prove that a prime has no carry at another digit. Prime multiplicities need separate care: p^e dividing F(y) can supply a test at p^(ej). The [full note](constructive/cyclotomic-degree-barrier.md) treats that distinction, the monic integer equality case, and why factors with at least two distinct prime divisors still leave a small prime-power component outside this direct method. It makes no claim about obtaining prime-power values.

## 3. Why a composite factor cannot simply replace a prime factor

A second general Lean theorem gives a small, transparent counterexample to an invalid shortcut. For a prime p>10 with p≡1 mod3, put

\[
 n=p(5p+1),\qquad q=3p.
\]

Then

\[
 q\mid n,\qquad q^2\le2(n\bmod q^2),\qquad
 p\nmid\binom{2n}{n}.
\]

The base-p digits of n are 5,1,0; doubling causes no carries. The composite base q nevertheless has a carry. For p=13 this becomes n=858, q=39, with both numbers squarefree.

The correct transfer conditions depend on the complementary factor t when F=pt. If the whole-factor identity is

\[
 mN=a(pt)^2+R,
\]

the relevant fractional residue is **a t² modulo m**, and the error must be small relative to **p²**. The [cofactor lemmas](lemmas/Constructive396CofactorTransfer.lean) prove exact positive- and negative-error versions and prove that requiring complementary factors below sqrt(F) at every prime divisor already forces F to be prime.

Two additional [finite Aurifeuillian examples](constructive/README.md) show the same failure with all three whole-factor carry tests satisfied. Their scope is deliberately narrow: neither meets all hypotheses of Carman's full conditional construction, so neither refutes his theorem or every possible weakening of it.

## 4. Broader analytic and computational investigation

The [analytic package](analytic/README.md) records six reproducible TypeScript searches and exact finite audits. Among the completed searches were:

- 2,118,231 even quartic shapes, retaining 398 normalized families with at least two split pure factors and modulus at most 10⁷;
- all 829,382,720 parameter residue classes for a strong automatic-carry criterion, leaving only two previously known families;
- a separate non-even search using roots in [0,150], 626 primitive nonsymmetric equal-moment pairs, and 3,756 placements, with no qualifying factorization in that domain.

These are bounded searches. They are not universal classifications. A separate exact-integer cross-check verified all 398 retained identities and the arithmetic ranges used by the modular programs.

The strongest selected candidate audited over every unit class is

\[
 n(z)=\frac{(z^2-5225)^2-10816}{9,085,440},\qquad
 z\equiv1591\pmod{9,085,440}.
\]

Its exact finite residue counts give an **approximate model cost 1.0331320853475305**. A first-moment proof would need a valid failure bound below one. This figure is not such a bound: its moving-prime terms rely on estimates not proved here.

A negative-discriminant family has a conditional model figure below one if discarded digit tests are restored. That does not close the argument, because its large-prime counting terms also require unproved estimates with sufficiently good constants.

The [independent analytic audit](constructive/quartic-audit.md) isolates two separate requirements:

1. Joint control of the second and third carry digits, involving Hensel lifts R²≡D modulo p² and Fourier phases of the form (A+Bp)R/p².
2. Prime-weighted quadratic roots in intervals of relative length about T/p when p exceeds the parameter range T, with the carry restrictions included.

Ordinary prime residue-class frequencies do not supply these root-window estimates. A generic upper-sieve constant cannot simply be replaced by an ideal prime-density constant. Fixed finite primes can be handled separately by Hensel lifting and CRT; the unresolved primes grow with the parameter.

These quartic families concern four consecutive rows. Even a successful density proof for one would still be a partial result toward the all-k problem.

## 5. Reproduction

The environment is pinned to:

- Lean **4.33.1**;
- formal-conjectures commit **9097e2f90e66d2f6244209cb1c07f7120d17ec53**;
- Mathlib commit **0df444a360eaa60ab8c11dca51a86af692955474**.

From the repository root, with the pinned formal-conjectures checkout and its Mathlib cache already installed:

```bash
bun research/trevorloucks/erdos396-extended-20261129/assemble-overlap.ts
bun research/trevorloucks/erdos396-extended-20261129/derive-consequences.ts
bun research/trevorloucks/erdos396-extended-20261129/prepare-verification.ts
```

The preparation script copies only the exact target's merged reduction dependencies and the research sources into the pinned checkout. It leaves the official checker unchanged. With the pinned Lean toolchain active, enter `.oma/formal-conjectures` and run:

```bash
lake build OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2
lake env lean -DwarningAsError=true -o .lake/build/lib/lean/OverlapDisproof.olean OverlapDisproof.lean
lake env lean -DwarningAsError=true OverlapDisproofAudit.lean
lake env lean -DwarningAsError=true CertificateConsequences.lean
```

Each file in `lemmas/` can then be checked with `lake env lean -DwarningAsError=true FILENAME.lean`. The audit includes a root-qualified exact-target guard, not just an axiom listing. The final mathematical source contains no extra imports beyond the exact target and Mathlib.

The [analytic README](analytic/README.md) gives the Bun commands for its finite searches. [Validation records](validation/) include source hashes, terminal checks, the static rejection, and the distinction between successful checks and failed resource experiments. Cgroup peak and process maximum RSS are different measurements; raw records retain both where available.

## 6. Remaining mathematical problem and sources

The full conjecture still requires one integer satisfying the valuation demands at **all** primes dividing an arbitrarily long descending product. Smoothness controls how large those primes are. It does not by itself supply the simultaneous base-prime carries. The work here removes a false auxiliary comparison and several invalid shortcuts, but does not fill that joint-carry gap.

Primary sources used in the investigation:

- [Erdős Problem #396](https://www.erdosproblems.com/396) and its [formal statement](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/396.lean).
- [Ford and Konyagin, Divisibility of the central binomial coefficient](https://arxiv.org/abs/1909.03903): positive density for powers of one n does not establish the needed consecutive correlations.
- [Balog and Wooley, On strings of consecutive integers with no large prime factors](https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf): long smooth blocks, without the additional carry conclusion.
- [Carman's conditional construction at the inspected commit](https://github.com/benthecarman/erdos-389-396-hypothesis-h/blob/e16ea877bb29654c3a0b05621089cc9612159905/PAPER_389_396.md): the Schinzel-H assumptions remain substantive.
- [Grimmelt and Merikoski, On the greatest prime factor and uniform equidistribution of quadratic polynomials](https://arxiv.org/abs/2505.00493v2), with further source-scope checks in the analytic audit.
- [Pomerance, Remarks on the middle binomial coefficient](https://math.dartmouth.edu/~carlp/binomint.pdf): its upward-product conclusion does not establish the descending-product question.

Additional attribution: the Lucas/modular-exponentiation helpers in the larger finite Aurifeuillian example are adapted from @Salofe's accepted length-18 witness proof, as recorded in that Lean file.

Follow-up: [first-principles construction and all five directions](../erdos396-first-principles-20261129/README.md) gives a joint smoothness/growing-prime partial theorem, three further checked Lean modules, and the exact remaining gaps. Erdős 396 remains open.
