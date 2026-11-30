# Independent audit of the quadratic carry transfer

Reviewer: rough_seed_theorem agent. Date: 2026-11-30.

**Outcome:** no material mathematical gap found in the reviewed written proof. This is an independent mathematical review, not a Lean verification and not an unconditional solution of Erdős 396.

Reviewed file:

    phase_geometry/quadratic_transfer.md

Body reviewed at SHA256:

    691cf361a5736619fa57beb8e1645e440210a20ce0bcf9ee83443cbbc44a7840

Final reviewed source SHA256:

    efaaf2926bbd3b82f85102f672120816885bcbf3da05df16cb66de483a9e05de

The final text changes the status and theorem heading to reviewed, adds the already satisfied source hypothesis D<=K to the Type I summary, and updates the last scope paragraph to reflect review. I inspected those four changes and verified the final hash. No mathematical estimate or formula changed. The frozen normalized-prime certificate and the split-linear census were not changed by this review.

## Scope of the conclusion

The proof establishes the proposed parameter-density bound for

    Phi_6(t) | binom(2(t^g+1),t^g+1),

with upper failure density O(1/g), for sufficiently large g congruent 3 modulo 6. Together with the stated, separately reviewed linear-factor estimate and the fixed-prime argument, it gives the same order of failure density for t^3+1. The bound concerns ordinary integer parameters t. It does not justify intersection with an arbitrary thinner polynomial parameter set, extension to every cyclotomic factor, or simultaneous shifted rows.

## Exact algebra and local demands

I independently expanded t^(3m)+1 at t^3=-1+F(t)(t+1), where F=t^2-t+1 and m is odd. The first two nonzero terms modulo F^3 are

    m F(t)(t+1) - binom(m,2) F(t)^2(t+1)^2.

The identity (t+1)^2=3t+F gives the draft's remainder

    R_3=m F(t)(t+1)-3 binom(m,2) F(t)^2 t.

Its degree is five and its leading coefficient is negative for m>=3. Consequently the threshold p>C_g T^(5/3) makes the remainder a negative centered residue at p^3, as claimed. This pays demand one; it is not used to pay a repeated prime factor without the separate tail estimate.

For p>3, F has at most two simple roots modulo p^2. The bound 2T sum_(p>P0) p^(-2)+O(pi(CT)) therefore controls repeated prime factors. Here p<=CT follows from p^2<=F(t), so the accumulated endpoint error is o(T). No general squarefree-values theorem is concealed in this step.

The fixed-prime lemma uses a uniform bound on the fibers of the power map on the unit group. Its digit count remains valid when p divides g; invertibility of g is needed only later, where p>g is explicitly imposed. Failure of the full valuation is bounded by failure to have a fixed number of carries plus the tail of the denominator valuation. This also covers the combined factor at p=3, where gcd(t+1,F(t)) can be nontrivial.

## Selberg weights and the marked main term

The quadratic-form diagonalization in Section 4 is correct:

    omega([d,e])=omega(d)omega(e) sum_(r | gcd(d,e)) h(r).

Möbius inversion gives the displayed minimizing weights, including lambda_1=1 and the crude bound |lambda_d|<=d. The Euler-product/Markov argument proves the lower bound for G(z) uniformly in H. Removing primes dividing H costs precisely the permitted factor U(H).

The majorant for rho(H)U(H) is valid prime by prime. At a split prime q, its required value is 2+4/(q-2); at exponent one the convolution majorant equals this, and higher exponents only increase it. The Dirichlet series of the auxiliary nonnegative factor converges absolutely at 1. This proves both cofactor-weight estimates used in summing the sieve.

The marked sieve is opened before equidistribution is invoked. For each least common multiple of sieve divisors, the proof controls every admissible residue class. Thus its main term really is

    c_0^r T / (H G_H(z)),

with the exponentially small mark retained. There is no inference that unweighted equidistribution automatically persists in the prime subset. The stated z^6 error loss is conservative; its saving survives the subsequent harmonic cofactor sum.

## Derivative uniformity above the parameter scale

For a nonzero Fourier vector, its smallest selected index j_* dominates. The ratio of the next phase to it is O(H/T^2), uniformly over the allowed H. Taking any fixed derivative order multiplies this ratio only by a constant depending on g and that order. The negative exponent g-2j_* is never annihilated by differentiation, so the leading derivative cannot disappear.

On a sieve progression of step d, the summation length is V comparable to T/(Hd). With the draft's k and z, one has

    V >= T^(delta/2),  T <= A <= T^(g+1),
    lambda comparable to A V^(-k),  lambda <= T^(-(g+1)).

I checked the primary statement of Heath-Brown's Theorem 1. Its three terms yield the claimed saving here. In particular the third term simplifies exactly to A^(-2/[k^2(k-1)]); the first two also save more than the chosen 1/(100k^3). Constants depending on the fixed derivative order and Fourier coefficients affect the eventual threshold, not the limiting main term. The extra V^epsilon factor can be absorbed by selecting epsilon after g and delta.

Primary source: D. R. Heath-Brown, *A New k-th Derivative Estimate for Exponential Sums via Vinogradov's Mean Value*, Theorem 1, https://arxiv.org/pdf/1601.04493 .

## The central band and the external Type I theorem

I read Grimmelt–Merikoski's Theorem 1.4 directly. Its conditions are 1<=D<=K<=X^2, D<=X^(1/2), positive squarefree h, coprime a,h, and the stated smooth supported weights. The specialization a=1,h=3 satisfies the arithmetic hypotheses. The actual application has X=8T, D=T^.02 and T^.9<=K<=T^1.1, so all size conditions hold, also after replacing D by 6D for coprimality inclusion-exclusion.

The mean local factor is 2/(q+1), as in the draft, rather than 2/q. The displayed Dirichlet series for rho(dn) with (n,6)=1 is correct; the factor at 3 removes the ramified prime, and the factor at 2 is already trivial. The error in its weighted mean is small enough after opening the Selberg weights. Each coefficient of a spectral error R_m is at most D^(1+o(1)), so the Type I estimate gives a power saving well stronger than the stated T^(4/5) upper bound.

This establishes O(T/log T) for each smooth modulus block. Only O(delta log T+1) blocks occur. The fixed weights and the absolute sieve constants do not deteriorate as delta decreases in (0,1/10], which is the necessary point for the eventual O(1/g) estimate.

Primary source: L. Grimmelt and J. Merikoski, *On the greatest prime factor and uniform equidistribution of quadratic polynomials*, Theorem 1.4, https://arxiv.org/pdf/2505.00493 . The proof uses Type I, not an unsupported shrinking-window version of the prime-modulus equidistribution theorem.

## Remaining bands and order of limits

Below the parameter scale, terms of degree at least j in the expansion of N(r+pv)/p^j are integral. The highest surviving coefficient has reduced denominator p. At the lowest selected index, V^(j-1)/p is at least a positive power T^(3/g). This is the contradiction required by the cited inverse Weyl statement, uniformly over roots and primes in the indicated band.

For smaller primes, the polynomial N(r+pv)/p has a unit linear coefficient modulo p and all higher coefficients divisible by p. Digit lifting makes it bijective modulo every p^K. The no-carry residue count and the total O(T^(1/2+1/g)) endpoint error therefore follow. Partial summation produces the stated exponentially decaying reciprocal-prime integral.

The order of choices is consistent: g is fixed, delta=2/g and alpha=1/g are then fixed, T tends to infinity, and P0 is subsequently allowed to tend to infinity. The central contribution is O(1/g); the polynomial factors in g multiplying exponentially small terms tend to zero faster. Dyadic decomposition preserves the upper natural-density bound. The combination with t+1 separately handles its shared prime 3.

## Precision note and limits

The only requested textual correction was to include D<=K in the summary of the Type I theorem. This hypothesis already holds in the proof. I found no need to change an estimate, a parameter choice, or the claimed scope.

This audit does not certify priority or compare the result exhaustively with the literature. It does not convert a density result in t into a density statement on a thinner parametrization. It also does not validate any separate split-linear analytic theorem currently being assembled; only its exact finite phase census has been checked in this lane.
