# Erdős #396: quartic-family and analytic-gap audit

Date: 2026-11-29. This is a bounded research handoff, not an unconditional solution of Erdős #396 and not a proof of an infinite four-row family. The numerical costs below are explicitly idealized models wherever they involve moving large primes. A number below one in such a model would still require the stated analytic estimates.

## Outcomes

1. A new, independently Mathlib-only Lean obstruction was proved in `AllWidthCompositeCarry.lean`: for a prime p>10 with p≡1 mod3, n=p(5p+1) and q=3p satisfy q|n and 2(n modq²)≥q², but p does not divide the central binomial coefficient. The concrete example n=858,q=39 has both n and q squarefree. Thus a carry in a composite base cannot substitute for the carries at each prime factor. All three exported theorems compiled with warnings as errors and depend only on propext, Classical.choice, and Quot.sound. Native receipt: job-90ad2ac1b9c1a3abd4f6e0d3d0ed2de9.
2. The strong automatic-carry search across 398 even quartic families and 829,382,720 parameter residue classes retained only the two existing families A=77,M=384 and A=109,M=3456.
3. Relaxing automatic payment produced a more favorable *model* family. Its exact residue counts give the approximate model cost 1.0331320853475305, still above one. The principal value of this candidate is that it identifies a precise analytic target, rather than another unqualified independence heuristic.
4. The even two-pure/two-mixed branch has a four-squares obstruction and a useful duality. The five viable dual families tested did not improve the model.
5. A separate bounded search of non-even quartics with two completely split fibers found no family with quadratic factorizations in the other two rows. Enumeration was stopped at the explicit domain below.

## 1. General even quartic and the finite carry test

Write

\[
 n(z)=\frac{(z^2-A)^2-C_0}{M},\qquad M>0.
\]

For three selected indices j in {0,1,2,3}, require C₀+jM=sⱼ². The corresponding **pure** row factors as

\[
 M(n-j)=(z^2-(A-s_j))(z^2-(A+s_j)).
\]

For the remaining index m, choose U with

\[
 A=\frac{C_0+mM}{U^2}+\frac{U^2}{4},\qquad B=U^2/2-A.
\]

Then the **mixed** row is

\[
 M(n-m)=(z^2-Uz+B)(z^2+Uz+B).
\]

These names refer only to these explicit factorizations. An integral residue z≡r modM makes n(r+Mt) an integer polynomial in t.

For a pure factor F=z²−D, let p|F(z), p∤M, and q=F(z)/p. The identity is

\[
 n=\frac{p^2q^2+2(D-A)pq}{M}+j.
\]

Consequently the second-cut carry is eventually determined, when p≫z, by q² modM and the sign of 2(D−A). For a mixed factor F=z²+σUz+B, the exact identity is

\[
 Mn=F^2-2\sigma UzF+mM.
\]

Its second-cut carry is determined in the same way when p≫z^(3/2), with correction sign −σ. If R is the canonical residue of q² modulo M and s is the relevant nonzero sign, the sufficient frozen-carry test is

\[
 2R>M,\quad\text{or}\quad 2R=M\text{ and }s>0,\quad\text{or}\quad R=0\text{ and }s<0.
\]

The last case is the wrap near one caused by a negative small remainder. At fixed z modM, q≡F(z)p⁻¹ modM. This gives a finite unit-class computation.

A quadratic prime divisor must also lie in a splitting class. If its primitive quadratic-character conductor divides M, unit classes are weighted by 1+χ(p); otherwise each unit class has average splitting weight one. Ignoring this distinction can incorrectly reject a family. The supplied final screen includes this correction. Finitely many primes dividing discriminants, M, or resultants are excluded from the moving-prime calculations and can be handled locally.

For a linear factor z−r, the frozen residues at cuts 2,3,4 are respectively

\[
\begin{aligned}
 C_2&=(z-r)^2(z^2+2rz+3r^2-2A)p^{-2}\pmod M,\\
 C_3&=(z-r)^3(z+3r)p^{-3}\pmod M,\\
 C_4&=(z-r)^4p^{-4}\pmod M.
\end{aligned}
\]

The correction signs are 4r(r²−A), 6r²−2A, and r; the corresponding thresholds are p≫z^(1/2), z^(2/3), and z^(3/4).

## 2. Exact bounded search domains

### Three pure rows and one mixed row

`generate_even_families.ts` permits any exceptional row m. For each other-row triple it enumerates integers 1≤a<b≤320 with a<320, solves for the third square, and removes an available common scale. This gives 207 base configurations. It takes scale in 1..64 and an auxiliary u in 1..192, deduplicating the rational ratio u²/scale, for 10,233 variants. Rationally equivalent variable scalings are normalized to integer coefficients.

The resulting 2,118,231 shapes had split-factor counts [2,096,458,20,304,1,390,73,6,0,0] for zero through six split pure quadratics. Retaining at least two such splits and normalized M≤10⁷ leaves 398 families. This is not an enumeration of all rational quartics or all such parameterizations.

`screen_automatic_carries.ts` checks every z modM for every retained family: 829,382,720 classes in total. For M≤10,000 it uses every unit class; for larger M it uses a deterministic subset only to find a counterexample to the strong test. A rejection is valid for the stated strong criterion because a single allowed prime class failing its frozen test is enough. Every surviving family has M≤10,000 and was therefore checked on every unit class. Results:

| A | C₀ | M | U | B | admissible z classes | linear weights | modeled small-prime cost |
|---:|---:|---:|---:|---:|---:|---|---:|
| 77 | 16 | 384 | 4 | −69 | 16 | 4,3,2,3/2 | 0.9344939392604452 |
| 109 | 144 | 3456 | 12 | −37 | 48 | 8,5,7/2,2 | 0.9663759223095046 |

This bounded negative conclusion concerns only universal payment by the frozen second-cut tests, not the actual divisibility conjecture. A class failing that test can still have other carries.

`explore_ideal_budgets.ts` ranks the 398 families on 0≤z<min(M,5000), using deterministic samples of prime classes for large M. Its output is a screening device, not an exact optimizer. `audit_candidates.ts` then uses **all** unit classes for the selected candidates. Extra full-z screening of the strongest denominators yielded apparent sampled improvements that disappeared in the exact audits. No global optimality claim follows from this workflow.

### Non-even branch

`search_noneven_quartics.ts` compares two sets of four distinct integer roots in [0,150], translating the smaller overall root to zero. Equal first three power sums mean the corresponding monic quartics differ only in their constants. It excludes common integer dilations and polynomials that become even after centering, then tries all six placements of the two completely split rows among four consecutive rows, with M≤10⁷. The remaining rows are tested for monic quadratic factors by exact divisor enumeration (Gauss's lemma makes this sufficient for rational quadratic factorization).

The search considered 551,300 initial triples and 20,260,275 second quadruples, found 2,727 matching moment pairs, and retained 626 primitive nonsymmetric pairs. None of their 3,756 placements had both remaining rows split into quadratics. This is the terminal scope of this enumeration; it is not a universal impossibility result. The moment reformulation is the degree-three ideal Prouhet–Tarry–Escott problem; see Choudhry [5].

## 3. Strongest exactly audited model candidate

Take

\[
 M=9,085,440,\qquad z\equiv1591\pmod M,\qquad
 n=\frac{(z^2-5225)^2-10816}{M}.
\]

The four identities are

\[
\begin{aligned}
 Mn&=(z^2-5329)(z^2-5121),\\
 M(n-1)&=(z^2-2209)(z^2-8241),\\
 M(n-2)&=(z^2-961)(z^2-9489),\\
 M(n-3)&=(z^2-104z+183)(z^2+104z+183).
\end{aligned}
\]

Thus there are six linear factors with roots ±73,±47,±31, three irreducible pure quadratics, and two irreducible mixed quadratics. The finite computation checks integrality and the polynomial identities and enumerates all φ(M)=1,916,928 unit classes. It finds:

- Frozen linear survivor weights after zero, one, two, three tests: 6, 19/9, 19/18, 23/52.
- Pure-factor frozen failure proportions for D=5121,8241,9489: 0,1/3,0.
- Mixed-factor frozen failure proportions for the minus and plus signs: 0,1/6.
- Linear model contribution L=0.18325686458739288.

Raw integer numerators and denominators for the curated exact audits are included in `candidate-audit.json`. The fixed inputs contain 15 records representing 14 distinct candidates; the A=109, z=31 record is repeated.

## 4. What the model assumes

Set α=log_z p and b=floor(4/α), ignoring exponent boundaries by the usual compact subintervals. The cost model treats available moving digit tests as providing a failure factor one-half each, with appropriate joint distribution. That assertion must be proved in the actual prime-divisor sums; finite congruence counts do not prove it.

Define

\[
 S=\sum_{b\ge4}2^{1-b}\log(1+1/b)
 =0.047867593009904036,
\]

\[
 E=\sum_{b=4,5}2^{1-b}\log(1+1/b)
 =0.03928804121389838,
\]

and

\[
 I=\tfrac14\log(4/3)+\tfrac12\log(9/8)
 =0.1308120359411369.
\]

The pure-quadratic cost S+E deliberately discards the third-cut test for 2/3<α<1; the mixed-quadratic small-prime cost is S. If w_f is the number of surviving linear tests after the f frozen cuts, then L integrates

\[
 w_f\,2^{-(b-1-f)}\,\frac{d\alpha}{\alpha},
\]

where f counts the thresholds 1/2,2/3,3/4 below α.

For a pure factor whose frozen second cut is unsafe, the model high-prime cost is

\[
 \tfrac12\log(4/3)+\log(3/2)=\tfrac12\log3.
\]

The half-factor on 1<α<4/3 uses the moving third cut. Above 4/3 no further cut remains. A mixed factor has moving-band cost I on 1<α<3/2; if its eventual frozen test is unsafe, it incurs the further cost log(4/3) on 3/2<α<2.

For the displayed candidate the model therefore gives

\[
\begin{aligned}
 B_{\rm small}&=L+5S+3E=0.5404589532786083,\\
 B_{\rm ideal}&=B_{\rm small}+\tfrac16\log3+2I+
 \tfrac16\log(4/3)\\
 &=1.0331320853475305.
\end{aligned}
\]

The terms are additive because this is a first-moment/union-bound strategy over factor/prime failure events. The calculation does not assert independence of different primes. The half- and quarter-factors within a single prime event nevertheless require joint digit equidistribution, and for p>z also require prime-weighted distribution of polynomial roots in short windows. Neither is established here in the needed strength. In particular, an upper-bound sieve can have a constant larger than the ideal prime density; it cannot silently be replaced by the ideal main term.

This is a diagnostic model budget, not a rigorous upper bound and not a proved lower bound for any true density.

### A sign-sensitive alternative

A second exactly audited family is

\[
 n=\frac{(z^2+515)^2+1087344}{1088640},\qquad
 z\equiv2579\pmod{1088640}.
\]

It has mixed row 0, U=36,B=1163; its four pure quadratics have D=−551,−479,−1559,−1991, and its mixed discriminant is −3356. The four linear roots are ±23,±31. Its ideal budget is 1.1477428740511177. Restoring all four discarded pure third-cut tests would reduce that model to 0.9905907091955242. This is only a conditional numerical target. The negative discriminants make some literature more relevant, but do not supply the missing joint estimates automatically.

## 5. Precise remaining analytic obstacles

For p>z, a divisor p of a quadratic F(z) corresponds to a root modulo p lying in a window of length about z/p. Prime-residue frequencies alone do not count these root windows, let alone the windows conditioned on two carry digits. Existing all-moduli equidistribution must not be substituted for the required prime-weighted result.

For the lost pure third cut, write r²=D+ph with 0≤r<p and let R=r+pk be its lift satisfying R²≡D modp². Then rh≡−2Dk modp. The surviving third-cut frequency satisfies

\[
 \frac{4r(r^2-D)}{p^2}
 \equiv -\frac{8DR}{p^2}+O(1/p)\pmod1.
\]

The second-cut frequency also involves r/p. Joint Fourier modes therefore have the form (a+bp)R/p², not just a fixed multiple of R/p². Near resonance leads to divisibility conditions of the shape

\[
 p^2\mid s^2-D(a+bp)^2,
\]

with a shrinking range for s. A fixed-shift square-divisor theorem or standalone equidistribution of R/p² does not immediately give this twisted, joint estimate. The constructive audit explored this point separately; no theorem resolving it is claimed here.

An overlap correction would also need genuinely new information. Within this same model, all events involving p≤sqrt(z) have total mass at most

\[
 11\sum_{b\ge8}2^{1-b}\log(1+1/b)
 =0.01843506545810249.
\]

Eleven is the number of linear or irreducible quadratic factors. Even removing all such events cannot recover the 0.033132... model gap. A useful larger overlap must involve two primes both exceeding sqrt(z), whose product exceeds the parameter interval length. The elementary joint-CRT range does not count these intersections. This is a diagnostic for the first-moment model, not an unconditional estimate for the actual candidate set.

Repeated large prime factors must also be controlled: outside fixed resultant primes, a prime can occur in only one polynomial factor and one row, but its valuation in that factor may exceed one. A proof must provide the corresponding square-divisor tail bounds or pay the extra carries.

### Fixed primes are a separate, manageable issue

For a nonconstant P(t)∈Z[t] with positive leading coefficient, finitely many fixed primes can be paid by refining the parameter progression. At a noncritical integer t₀, the p-adic inverse-function/Hensel lemma puts a ball P(t₀)+p^sZ_p inside the image P(Z_p). Choose a larger S and a residue b with k<b<p^S inside that ball. Every P(t)≡b modp^S then has v_p(P(t)−j)<S for 0≤j≤k. Impose H successive higher digits p−1 with H>(k+1)(S−1); these create at least H Kummer carries while all denominator valuations stay fixed. Hensel lifting gives a congruence class for t, and CRT combines finitely many such classes. Here P(t)=n(r+Mt) is an integer polynomial. This is an ordinary mathematical argument, not an additional Lean theorem in this handoff.

It explains why fixed p|M, discriminant primes, and resultant primes are not the same obstacle as the moving-prime estimates. It does not make the latter uniform or independent.

## 6. Four-squares obstruction and duality

For an even quartic, a completely split pure row

\[
 (z^2-r^2)(z^2-s^2)
\]

has square constant (rs)². A mixed row

\[
 (z^2+Uz+B)(z^2-Uz+B)
\]

has square constant B². If two pure rows were both completely split and the other two rows were mixed, all four constants A²−C₀−jM would be rational squares in a nonconstant arithmetic progression. Clearing denominators contradicts the four-squares-in-arithmetic-progression theorem. A sourced Lean proof is `no_four_squares_in_ap` in Carman's pinned `Erdos389General.lean` [2]; that third-party module was read, not independently rebuilt in this subtask. No ready theorem was located in the pinned Mathlib, so no redundant formalization was attempted.

The maximally split remaining two-pure/two-mixed case has three split pure quadratics. It is related to a three-pure/one-mixed family with split pattern (1,2,1) by

\[
 A^*=2A,\quad M^*=4M,\quad
 C_0^*=4(A^2-C_0-3M),\quad j^*=3-j.
\]

An original fully split row with roots ±r,±s becomes a fully split row with roots ±(r+s),±(r−s). A half-split pure row with A±s=t² becomes a mixed row with U*=2t and B*=2(t²−A). The original mixed row becomes a half-split pure row with one square D*=U². This is an exact algebraic transformation.

For A=109,C₀=144,M=3456 it gives A*=218,C₀*=5476,M*=13824. Its pure rows are 0,2 and its mixed rows are 1 (U=10,B=−168) and 3 (U=22,B=24). The five generated dual families were checked with all z classes for M≤20,000 and z<5000 otherwise, and all unit classes for M≤20,000 with deterministic samples otherwise. The strongest model among those tested was still 1.4738938928086838. This bounded experiment does not exclude every two-pure/two-mixed family.

## 7. Reproduction and numerical scope

Run with Bun from this directory (the scripts resolve input files relative to themselves):

```bash
bun generate_even_families.ts > even-families.json
bun screen_automatic_carries.ts > automatic-carries.json
bun explore_ideal_budgets.ts > exploratory-all.json
bun audit_candidates.ts > candidate-audit.json
bun audit_dual_families.ts > dual-all.json
bun search_noneven_quartics.ts > noneven-search.json
```

`exploratory-top12.json` and `dual-families.json` are compact curated outputs. `candidate-inputs.json` fixes the finite candidate list for the exact audits. The generic grid and congruence searches are not Lean-certified enumerations. Modular products are bounded by M²≤10¹⁴<2⁵³ and are exact JavaScript integers; the larger linear-coefficient expressions use BigInt before reduction. The exact candidate audit additionally checks the polynomial identities and integrality with BigInt. Analytic integrals and reported logarithmic costs are floating-point numerical evaluations, not interval-certified inequalities.

Full automatic-screen receipt: job-88bed159aa041f6773db6a9908421663, exit0,45.1s. Bounded non-even receipt: job-647e54989fad233b6c8936daeb5e44c2, exit0,2.46s. Exact all-unit candidate receipt: job-2a071dc6d003ae9206c3b1bdbdbb75ba, exit0,2.51s. The complete curated six-script reproduction passed in native job-8a6039fca27db969227e38a7ee469c9b (exit0,59.3s). These are research receipts, not proof of the analytic estimates.

## 8. Sources and attribution

The small-prime budget model was adapted from the live written quartic analysis by @ritikx01, Left-to-Solve note #460443 (2026-11-29 18:43 UTC). The present calculations independently reproduce its A=77,M=384 constant and extend the parameter search. They do not certify that note's full analytic argument.

1. Ben Carman, conditional Hypothesis-H solution, pinned commit `e16ea877bb29654c3a0b05621089cc9612159905`: https://github.com/benthecarman/erdos-389-396-hypothesis-h/blob/e16ea877bb29654c3a0b05621089cc9612159905/PAPER_389_396.md . The two uses of H are substantive: the fixed-step prime tuple and simultaneous prime values of the polynomial factors. Green–Tao does not automatically replace the first use, because it changes the already selected step and quotient-carry modulus.
2. Carman, four-square AP theorem and general reductions at the same commit: https://github.com/benthecarman/erdos-389-396-hypothesis-h/blob/e16ea877bb29654c3a0b05621089cc9612159905/Erdos389396/Erdos389General.lean .
3. Kevin Ford and Sergei Konyagin, *Divisibility of the central binomial coefficient*, Trans. AMS374(2021),923–953: https://arxiv.org/abs/1909.03903 . Positive density for n^ℓ dividing its own central binomial coefficient does not give the required consecutive correlations.
4. Antal Balog and Trevor Wooley, *On strings of consecutive integers with no large prime factors* (1998): https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf . Smooth consecutive blocks alone do not guarantee the carry conditions, and a density-zero exceptional set cannot simply be removed from an arbitrary sparse polynomial family.
5. Ajai Choudhry, *New solutions of the Tarry–Escott problem of degrees2,3 and5* (2021): https://arxiv.org/abs/2106.13944 . Used for the broader moment-based polynomial direction; the bounded enumeration above is independent elementary arithmetic.
6. Carl Pomerance, upward-product central-binomial divisibility: https://math.dartmouth.edu/~carlp/binomint.pdf . The product begins at m+1; it is not the descending product in Erdős #396.
