# Analytic inputs: what they now establish and what is still missing

Date: 2026-11-29. This note audits mathematical scope. It does not claim a new proof of the cited papers, a new all-width carry estimate, or priority for the deductions below.

## 1. A newly found two-point input

The September 24, 2026 OpenAI preprint *The joint Dickman law for consecutive integers* states an unconditional ordinary-density theorem:

    lim_(X→∞) X^(-1) #{2<=n<=X: P⁺(n)<=n^a, P⁺(n+1)<=n^b}
      = ρ(1/a)ρ(1/b),       0<a,b<1.

Pinned primary source:
https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf

Theorem 1.1 is also in the pinned preprint directory's `build/sections/introduction.tex`; its statements and quantifiers were read directly. The corresponding `OAI.JointDickmanPaper.joint_law` declaration in `lean/OAI/NumberTheory/JointDickman/PaperMain.lean` calls `jointDickmanLaw_unconditional`. Its Comparator configuration names the three usual axioms and no definition holes. The original source bytes were inspected and hashed; this research package includes only their provenance in `source-provenance.json`, rather than copies of the third-party text.

This research phase has NOT compiled that external dependency tree or independently reviewed its full proof. The supplied declaration is a complete proof term relative to its imports; the existence of that source and configuration is distinct from a fresh kernel check by this phase. The paper is a preprint. Any consequence using it below explicitly takes its stated theorem as an input.

### A precise consequence for Erdős 396

Let E_w be the positive endpoints n for which the descending product of w rows divides the central binomial coefficient, and suppose w>=2. Then every n in E_w has

    P⁺(n)<=sqrt(2n),   P⁺(n−1)<=sqrt(2n).

Indeed, if p divides either row and p>sqrt(2n), then n modp is respectively 0 or 1, and neither produces a carry (apart from irrelevant initial tiny n). Higher levels cannot produce a carry because p²>2n. Such p could not divide the central binomial coefficient.

For any fixed η>0 with η<1/2, sufficiently large n satisfy

    sqrt(2n) <= (n−1)^(1/2+η).

Apply the stated joint law with m=n−1 and a=b=1/2+η, then let η decrease to zero. Continuity of ρ and the identity ρ(2)=1−log2 give

    upper natural density(E_w) <= (1−log2)² = 0.0941586527983108... .

This is an ordinary upper-density consequence. The older logarithmic two-point theorem only supplied the corresponding logarithmic conclusion. The bound gives no lower bound or existence result for any new width. No extension of the preprint to arbitrary fixed shifts or three-point correlations has been assumed.

### Why its method does not immediately import the carry labels

The preprint's prime-bin labels are unchanged by every fixed multiplier once the original scale is large: the fixed multiplier's primes lie below the monitored bins. Its introduction explicitly uses this invariance in the amplification step.

The carry labels lack the analogous identity. For any odd prime p, put N=p(p+1)/2. In base p, N has digit (p+1)/2 in the p-place and zero in the units place, so p divides binomial(2N,N). But 2N=p(p+1) has base-p digits 1,1,0, which double without a carry. Thus p does not divide binomial(4N,2N). The obstruction occurs at arbitrarily large moving primes and under the fixed multiplier 2.

This example concerns the local p-carry label. It does not assert that the whole N divides its central binomial coefficient for every p. Enlarging the state to record residues {N/p^j} gives a natural dilation action α↦dα modulo one, but a theorem controlling those marked states jointly across shifts is still required. The unmarked joint Dickman theorem alone does not supply it.

## 2. Smooth-number linear-forms results

Lilian Matthiesen and Mengdi Wang, *Smooth numbers are orthogonal to nilsequences*, Algebra & Number Theory 19 (2025), 1881–1946, Theorem 1.3, treats finite-complexity systems with pairwise linearly independent linear parts. The consecutive forms n,n−1,... have identical linear parts, so the theorem does not give the required fixed-width smooth-block density.

Primary sources:
https://arxiv.org/abs/2211.16892
https://msp.org/ant/2025/19-10/ant-v19-n10-p01-p.pdf

Introducing another free variable does not make this restriction disappear: specializing that variable to force common difference one returns to the excluded dependent system, and an average over arbitrary differences does not prove anything at difference one.

## 3. Ford–Konyagin's carry theorem

Ford and Konyagin's Theorem 1 proves positive density of n with n^ℓ dividing binomial(2n,n), for every fixed ℓ. Proposition 3 controls carry labels while independently varying prime factors in a product n=mq_1...q_r over a region whose one-dimensional slices have a bounded number of intervals. Requiring nearby values n−i to have their own specified factors or carry labels is not such a region without a new argument. The one-integer theorem does not by itself imply joint shifted carry control.

Primary source:
https://arxiv.org/abs/1909.03903

## 4. Consequence for the research plan

The exact sparse construction in `local-carries-smooth-blocks.md` is unconditional using the older Balog–Wooley theorem. It simultaneously removes every fixed finite set of prime obstructions and all prime factors larger than n^ε. Its unpaid range is B<p<=n^ε. The cited analytic results do not currently supply a relative estimate on that thin construction or all-width joint carry statistics.

The most concrete analytic continuation is therefore a result for marked prime factors of the constructed window, with the marks recording the actual residues n/p^j. Replacing those marks by smoothness alone, or replacing the thin construction by an unjustified positive-density model, would leave the central difficulty unresolved.
