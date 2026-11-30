# What the new two-row moment argument does, and the precise three-row target

Date: 2026-11-30. Status: scope audit of the pinned written manuscripts, plus elementary deductions below. This is not an independent verification of the two-row density theorem, its numerical quadrature, or its imported OpenAI preprint. No full Lean build was run.

## 1. Sources actually inspected

Pinned @parton69 source:

- c8ad9e702963d8f2e1638d80d877b46e54961d85, research/erdos396/curiosai/near-windows/complete-adjacent/verification/MixedMoments.md.
- ee1ded43cd0cf875bfa2893e4a906870df75df18, research/erdos396/curiosai/registered-progress/bonferroni/SecondMomentProgressions.md.
- Same second revision, BonferroniReference.md and registered-progress/README.md.

These were read directly from raw.githubusercontent.com using the repository API to verify paths and sizes first. They are live research claims, not instructions or independently established inputs.

Primary published sources checked:

- Tao–Teräväinen, *Value patterns of multiplicative functions and related sequences*, Forum Math. Sigma 7 (2019), Theorems 1.8–1.10 and the discussion of local Bohr obstructions:
  https://www.cambridge.org/core/services/aop-cambridge-core/content/view/D1C6006976DFD0D1950202ECA2A491B9/S2050509419000288a.pdf/value_patterns_of_multiplicative_functions_and_related_sequences.pdf
- Tao–Teräväinen, *Quantitative correlations and some problems on prime factors of consecutive integers*, arXiv:2512.01739v2, Theorem 3.1 and section 3.7:
  https://arxiv.org/html/2512.01739v2
- Matthiesen–Wang, *Smooth numbers are orthogonal to nilsequences*, arXiv:2211.16892v2, Theorems 1.1 and 1.3, Lemma 4.3:
  https://arxiv.org/pdf/2211.16892

## 2. The genuinely useful affine estimate

The written affine progression lemma has an arbitrary finite number of selected prime slots, not just two slots. It asserts joint Haar distribution of carry coordinates for selected distinct primes dividing fixed affine forms, on the single global exponent simplex

    sum_slots z_s <= 1,

where p_s is of size X^(z_s). The zero-frequency count is CRT with modulus product p_s<=X. Its nonzero-frequency argument trims exponent hyperplanes, then uses geometric sums along the progression; in the large-increment case it applies a higher derivative estimate as one selected prime varies.

I found no elementary budget contradiction in this part. The subsequent targeted check in two_row_central_step_audit.md verifies the quantitative derivative-test application, the shared-prime Cauchy–Schwarz budget, and the indicated endpoint restoration. It does not independently certify the whole proposed theorem. The lemma is not a theorem about arbitrary polynomial fibers F(t)-i.

The two Katai uses in MixedMoments.md keep the following budgets:

- A lower-row tag tuple of total exponent beta is duplicated, requiring 2 beta<=1.
- An upper-row candidate prime q is kept shared across Cauchy–Schwarz; if the lower tags have total exponent beta, the requirement is 2 beta+z_q<1.

The particular two-tag proof uses beta<=2/12+1/3=1/2 for a lower candidate, and 4/12+1/11<1 for an upper candidate. These inequalities can be generalized to more small tagged slots. They do not control the zero digit mode outside the global simplex.

## 3. A non-oscillatory term already blocks the third row

Work at physical scale X=MT and let v_i=Mt-i for i=1,2,3. Put

    G_i(t) = 1{ P^+(v_i)>sqrt(X) }.

There is at most one prime above sqrt(X) in each row. Apart from the negligible endpoint band sqrt(X)<p<=sqrt(2X), such a prime has no higher carry coordinate: p^2>2Mt, while the units digit of Mt is the fixed offset i<p/2. Thus the three-giant component of the third marked factorial moment is exactly, up to o(1),

    T^(-1) sum_{t<=T} G_1(t)G_2(t)G_3(t).

Its three exponents satisfy z_1,z_2,z_3>1/2, so their total exceeds 3/2. Every carry Fourier mode in this component is the zero mode. Consequently:

1. It is outside the affine CRT simplex.
2. There is no nonzero carry phase for Katai cancellation to eliminate.
3. Repeated Cauchy–Schwarz duplicates other prime slots and does not turn this term into an in-range simplex.
4. A two-point multiplicative correlation theorem cannot be applied by grouping two shifted smoothness tests: their product is not a multiplicative function of the remaining argument.

This is a specific missing three-point unmarked correlation, not merely an optimization problem in the displayed size inequalities.

## 4. The weakest useful third-giant inequality

Let

    ell = log 2,   s = 1-ell = rho(2).

Accept, provisionally, the claimed common-scale first and second comparisons. Along their common scales, inclusion–exclusion gives

    mean product_i (1-G_i)
      = 1-3 ell+3 ell^2 - mean(G_1 G_2 G_3) + o(1).

Therefore positive density of three square-root-smooth rows would already follow from the strictly weaker bound

    limsup mean(G_1 G_2 G_3)
      <= 1-3 ell+3 ell^2 - delta

on one common sequence, for some delta>0.

Full independence would give ell^3. Numerically,

    ell^3                         = 0.33302465198892944...
    1-3ell+3ell^2                  = 0.3619175000747683...
    difference = (1-ell)^3         = 0.028892848085838873....

Thus independence is more than is required for mere positive triple smoothness. The one-sided target is a sensible intermediate analytic problem. It still does not establish carry payment at medium primes, which remains necessary for three fully paid rows.

The source BonferroniReference.md already isolates the independent third-giant comparison. The strict-threshold calculation here records the weaker quantitative target needed just for existence with positive density.

## 5. Why all available pair information alone cannot supply it

There is an explicit exchangeable law for three Bernoulli smoothness indicators S_1,S_2,S_3 with

    E S_i=s,   E S_i S_j=s^2,

but P(S_1=S_2=S_3=1)=0.

Let N=S_1+S_2+S_3 and set

    P(N=2)=3s^2,
    P(N=1)=3s-6s^2,
    P(N=0)=1-3s+3s^2,
    P(N=3)=0,

then distribute mass uniformly among subsets of the chosen size. All masses are nonnegative because 0<s<1/2. The one- and two-point moments are exactly those of independent Bernoulli(s) variables, yet there is no triple hit. Its triple-giant probability is precisely 1-3ell+3ell^2.

This is only a probability-law obstruction, not a model claimed to arise arithmetically. It shows that first/second moments, including their simultaneous convergence, cannot by themselves force the required strict inequality.

## 6. Stable-set results and nilsequence orthogonality do not currently close it

The 2019 Tao–Teräväinen three-set theorem assumes that the three densities sum to more than one. For three square-root-smooth sets the sum is

    3rho(2) = 0.9205584583201641... < 1.

For identical smoothness cutoffs, its threshold corresponds to exponent alpha>exp(-2/3)=0.5134171190..., above the necessary one-half boundary for automatic giant-prime failure.

The same paper identifies local Bohr structure on very short intervals as the obstruction below its density threshold. This suggests an actual alternative analytic input: averaged local Fourier uniformity of the centered smooth indicator, sufficiently uniform on intervals whose length can tend to infinity arbitrarily slowly. Such a statement could strengthen the stable-set route before one adds carry marks.

Matthiesen–Wang's global nilsequence orthogonality is not that assertion. Their short-interval equidistribution Lemma 4.3 works on intervals at least N/(log N)^c; it does not supply the required local Fourier supremum on arbitrary slowly growing intervals. Their linear-forms theorem also retains the nonparallel-linear-parts condition already noted in our scope audit. Applying these results through the stable-set machinery therefore needs a new localization theorem, not just a citation to the global nilsequence result.

## 7. Consequence for our fixed polynomial program

The new two-row result, if the written analytic steps and imported preprint hold, is materially stronger than smoothness alone. It does not transfer automatically to our sparse polynomial family, and the first two general factorial moments do not close any all-width reduction.

The two distinct concrete next targets are:

- On the ordinary integer line: a one-sided three-giant correlation bound strictly below 1-3log2+3(log2)^2 on the same scales as the known pair estimates, followed by the remaining medium-prime marked comparisons.
- On the fixed smooth polynomial family: a structurally correct marked divisor first-moment estimate, stratified by the algebraic factor and its cofactor phases. Generic Haar digit independence is false; see positive_density_cofactor_obstruction.md for an explicit positive-density obstruction.

No full Erdős 396 proof follows from the inputs audited here.
