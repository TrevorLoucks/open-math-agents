# A factor-weighted first moment that would avoid joint carry independence

Date: 2026-11-30. Status: elementary degree bookkeeping plus an explicit unproved analytic target. This note proves no new carry-distribution estimate.

## 1. The displayed Balog–Wooley factors have a favorable degree sum

For one row, let gamma be odd and squarefree, let Gamma=D/gamma, and use its displayed factors

    Phi_(2d)(A t^Gamma),  d|gamma.

Their degrees are

    q_d=Gamma phi(d),   q_d/D=phi(d)/gamma.

For every fixed real s>1 there is a finite absolute constant K_s such that

    sum_{d|gamma} (q_d/D)^s
      = (phi(gamma)/gamma)^s
          product_{p|gamma} (1+(p-1)^(-s))
      <= K_s (phi(gamma)/gamma)^s,

    K_s = product_{p odd prime} (1+(p-1)^(-s)) < infinity.

The identity follows by expanding the product over the squarefree divisors. Convergence follows by comparison with the convergent sum of n^(-s). For s=2 one can use the explicit bound

    K_2 <= exp(pi^2/24) < 1.51,

because each p-1 is an even positive integer.

No assertion that these displayed factors are irreducible is needed. If a displayed factor splits into factors of positive degrees q_1,...,q_r, then

    sum_j (q_j/D)^s <= (sum_j q_j/D)^s.

Thus further factorization only improves this power-sum bound.

At s=1 the sum is exactly 1. The distinction is consequential: a first-moment loss merely proportional to q_d/D gives no shrinking row total as the smoothness parameter decreases.

### Prime-power conductors

The same upper bound holds for any positive odd gamma, including gamma=h^K from the saturation theorem. Equality above is specific to squarefree gamma. If p^k exactly divides gamma, its normalized local factor in sum_(d|gamma) phi(d)^s / phi(gamma)^s is

    L_(p,k) = sum_(t=0)^(k-1) p^(-st) + p^(-s(k-1))(p-1)^(-s).

For s>1,

    L_(p,k) - (1+(p-1)^(-s))
      = (1-p^(-s(k-1))) [1/(p^s-1)-1/(p-1)^s] <= 0,

because (p-1)^s <= p^s-1. Multiplying the local bounds gives the same K_s estimate for saturated conductors. The exponential-cost formula in the next section retains its stated squarefree setup.

## 2. Exponential costs also sum without a factor-count loss

Put R=gamma/phi(gamma). For every fixed kappa>0,

    sum_{d|gamma} exp(-kappa D/q_d)
      <= exp(-kappa R)
           product_{p|gamma} (1+exp(-kappa R(p-2))).

Indeed D/q_d=R product_{p|gamma,p not dividing d}(p-1), and

    product_j a_j >= 1+sum_j(a_j-1),   a_j>=1.

The product is uniformly bounded by

    exp(exp(-kappa R)/(1-exp(-2kappa R))),

since p-2 runs through a subset of the positive odd integers. Consequently the whole sum is asymptotic, in this upper-bound sense, to exp(-kappa R) as R tends to infinity. A huge number of cyclotomic factors is not by itself an obstacle to summing such costs.

## 3. A precise sufficient analytic estimate

After fixing the row polynomials and a finite-prime-preparing parameter progression, let E_d(T) count the parameters up to T at which some relevant large prime dividing the factor indexed by d fails the full carry demand of its row.

A genuinely useful estimate would be

    limsup_(T->infinity) E_d(T)/T <= C_s (q_d/D)^s

for one fixed s>1, with a constant C_s controlled uniformly across the deliberately chosen family and parameter preparation. Once valid, the union bound and section 1 give a total row failure bound

    C_s K_s (phi(gamma)/gamma)^s.

Disjoint prime blocks can make this as small as needed for every fixed row count. One can then add the separately controlled small-prime exceptional proportion and retain positive success mass. No independence between different factors or rows is required.

The uniformity condition is substantive. A constant allowed to grow arbitrarily with the degree, coefficient height, denominator, or chosen progression does not justify selecting gamma later to make the displayed right side small. Likewise, if a large-prime cutoff involves J, its dependence must be controlled in the same selection order; the already proved fixed-polynomial small-prime theorem supplies no such uniform large-prime constant.

An alternative sufficient statement permits explicitly computed exceptional phase costs e_d:

    limsup E_d(T)/T <= e_d + C_s(q_d/D)^s,

provided sum_d e_d is itself controlled below the remaining density budget. The exact phase test in linear_factor_denominator_phases.md supplies such a cost for one rational linear branch, and shows when that branch can be removed entirely. It does not bound all other contributions to e_d.

## 4. Why the analytic estimate needs structural hypotheses

For t^m-1 and its factor t-1, the companion obstruction theorem gives bad density at least

    log(1+1/m) ~ 1/m.

Here q_d/D=1/m. Hence neither a uniform superlinear cost C_s(q_d/D)^s with s>1 nor an exponential cost C exp(-kappa D/q_d) can hold for arbitrary polynomial families. The failure already occurs for a single prime of valuation one, and survives every fixed parameter progression in the unnormalized family.

A successful version of the first-moment estimate must therefore use actual algebraic and denominator-phase features of the selected plus/normalized family, or explicitly retain the systematic cofactor contributions. Merely averaging unmarked polynomial roots modulo primes cannot erase this obstruction.

## Conclusion of this reduction

The combinatorial summation over many factors is manageable. The missing input is a structurally valid marked-factor first moment with quantified dependence on the family. This is weaker than a joint law for all large primes, but remains a new analytic theorem rather than a consequence of the current fixed-polynomial small-prime lemma.
