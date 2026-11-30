# Erdős 396: carry phases, conductor saturation, and the variable-prime gap

**Status: Erdős 396 remains open.** This package contains five new kernel-checked supporting lemmas, written algebraic and analytic results, and thirteen bounded exact diagnostic programs. It is a continuation of the first-principles package at commit [02fc2da56dcfbe795a03595026c9b5df9fa1a20e](https://github.com/TrevorLoucks/open-math-agents/tree/02fc2da56dcfbe795a03595026c9b5df9fa1a20e/research/trevorloucks/erdos396-first-principles-20261129). It is not an official solution submission or a claim of literature priority.

The exact problem is to prove that for every \(w\ge1\), some \(n\) satisfies
\[
\prod_{i=0}^{w-1}(n-i)\mid B(n),\qquad B(n)=\binom{2n}{n}.
\]
The upstream Lean statement uses \(w=k+1\). None of the results below proves that statement.

The strongest progress in this pass is a compatible pair of reductions:

1. For a fixed odd radical support, every proper cyclotomic factor can be assigned a favorable quotient phase after increasing the exponents of the support primes. One suitable top quotient is enough.
2. A published sieve theorem supplies the fixed coefficients for the positive-quotient orientation without requiring those coefficients to be prime. An exponent-CRT construction then pays their complete prime-power demand, even when different coefficients share primes.

The remaining variable polynomial values are still the decisive gap. A prime factor of a composite value is not automatically paid by a carry certificate for the whole value.

## Assurance map

| Result | Assurance in this package | Limit |
|---|---|---|
| Arbitrary inverse phase implies a carry; finite phase sets pay a prime power | Three Lean-checked exports | Requires the displayed favorable phases and congruences |
| Sign-independent binomial remainder degree inequalities | Two Lean-checked exports over \(\mathbb Q\) | The general-field and exceptional-case statements are written proofs |
| Eventual negative leading remainder for fixed squarefree conductor | Written proof, two independent mathematical reviews, exact diagnostics | Threshold depends on the conductor; no all-width conclusion |
| Eventual signed quotient at \(-1\), including nonsquarefree conductors | Written Hermite interpolation proof, independent review and direct-division checks | Top seed and actual composite values require separate treatment |
| Simultaneous fixed-coefficient prime-class restriction | Written deduction from a published endpoint beta-sieve theorem, independently reviewed | Fixed coefficients only; modulus is fixed before the limit |
| Positive-density cofactor obstruction and exact denominator repair test | Written proof from fixed-modulus PNT, bounded exact checks | Parameter density, not endpoint density; one identified branch |
| Two-row analytic claim | Targeted audit of selected central steps | Imported long theorem, full quadrature and progression proof not independently verified |
| Arbitrary-width construction | **Unproved** | Variable prime-power payment remains open |

“Independent review” here means separate mathematical review within this research pass. The spectral, sieve, and asymptotic claims are not being represented as Lean proofs.

## 1. A signed quotient theorem that simplifies the proper factors

For odd \(e>1\), put \(F=\Phi_{2e}\). For odd positive \(s\), write
\[
X^{es}+1=A_{e,j,s}(X)F(X)^j+R_{e,j,s}(X),
\qquad \deg R<j\varphi(e).
\]

On the odd integers \(s\), the value \(A_{e,j,s}(-1)\) is a rational polynomial in \(s\). At \(j=4e\), it has degree \(j-1\) and strictly negative leading coefficient. At \(j=2e\), it instead has strictly positive leading coefficient. Neither assertion requires squarefreeness.

The proof uses the derivative data at the primitive roots \(\zeta\). Reciprocity gives
\[
F'(\zeta)=i r_\zeta\zeta^{\varphi(e)/2-1},\qquad r_\zeta\ne0\text{ real}.
\]
For \(j=4e\), the leading coefficient becomes
\[
-\frac{e^{j-1}}{(j-1)!}
\sum_{\text{conjugate pairs}}|r_\zeta|^{-j}<0.
\]
The decisive identity is
\[
\frac{\zeta}{1+\zeta}+
\frac{\overline\zeta}{1+\overline\zeta}=1.
\]
Thus the sign follows from a sum of positive quantities.

For a squarefree odd top support \(h\), assume its own square quotient satisfies \(A_h(-1)<0\), or the boundary condition \(A_h(-1)=0\) with negative leading remainder. Raising the conductor to \(G=h^K\) then makes the multiplier for every proper radical support arbitrarily large. The theorem handles all those proper factors at once. The top radical retains its own square identity. One sufficiently large power-of-two denominator gives favorable phases simultaneously.

There is an analogous positive orientation when \(A_h(-1)>0\): use the eventual-positive theorem and coefficient residue \(-1\) modulo the denominator. The fixed-coefficient sieve below makes that orientation arithmetically usable.

Full proofs and limitations:

- [Negative quotient saturation](conductors/negative-quotient-saturation.md)
- [Positive quotient orientation and the nonvanishing frontier](conductors/positive-quotient-and-nonvanishing.md)

### Two exact supports avoiding the old prime 3

| \(h\) | Prime support | \(A_h(-1)\) | Leading square-remainder coefficient |
|---:|---|---:|---:|
| 37,182,145 | \(5,7,11,13,17,19,23\) | −176,477,141,303,352,762,683 | +82,409,319,267,826,633 |
| 59,814,755 | \(5,7,11,13,17,19,37\) | −7,562,123,296,517,902 | −74,322,712,269,080 |

The first has a positive remainder, so its favorable quotient phase is essential. These are conductor seeds, not numerical witnesses to Erdős 396. They have overlapping prime support and do not supply arbitrary many disjoint seeds.

The rough-support question is now: can one find a nonzero top quotient outside every finite set of primes? We have not proved this. A parity certificate and a one-prime zero-escape identity are recorded, with their remaining hypotheses. A tempting nonnegativity assertion about the complementary polynomial is explicitly disproved.

## 2. Fixed coefficients can be selected and fully paid

Fix \(w\), and choose a power of two \(M>8w\). Define
\[
c_i(T)=M(T+i)-1,\qquad 0\le i<w.
\]
The only odd unit classes whose cyclic subgroups stay in the lower half modulo \(M\) are
\[
1,\qquad M/2-1.
\]

The endpoint beta sieve gives
\[
\#\{T\le X:\text{ no }c_i(T)\text{ has a prime factor in those two classes}\}
\gg_{M,w}\frac{X}{(\log X)^\kappa},
\qquad \kappa=\frac{4w}{M}<\frac12.
\]

The input is Shute’s published Theorem 4.1 at equal sieve level and sifting range. Its endpoint lower constant is positive below dimension one half. We sieve only to
\[
D=X/(\log X)^{w+2}.
\]
The residue-count error is \(O(X/\log^3X)\). A separate bound removes the final prime interval \(D<p\ll_M X\) at cost
\[
O_{M,w}(X\log\log X/\log X),
\]
which is negligible relative to the lower bound. No lower sieve is applied beyond its level.

The theorem persists on a fixed admissible progression, including one prescribing a distinct private prime of valuation one for each coefficient. It does not assert squarefreeness or pairwise coprimality; both are unnecessary here.

For any pairwise coprime odd exponents \(\gamma_i\), an exponent CRT now constructs
\[
C=c_iA_i^{\gamma_i},\qquad C\equiv1\pmod M,\qquad A_i\equiv-1\pmod M.
\]
Its exponents are enlarged to provide enough favorable carry cuts at every prime dividing the fixed coefficient product. Thus for \(x\equiv1\pmod M\),
\[
n(x)=\frac{Cx^{\prod\gamma_i}+c_{w-1}}M
\]
pays the entire fixed coefficient product, including shared-prime multiplicities. At those primes the variable factors add no extra valuation.

- [Complete sieve proof](analytic/fixed_coefficient_small_dimension_sieve.md)
- [Exact coefficient-to-carry bridge](algebra/fixed-coefficient-carry-bridge.md)
- [Three local Lean theorems](algebra/ResiduePhaseCarry.lean)

This resolves the fixed coefficient restriction. It does not control the new primes dividing the variable factors.

## 3. A separate eventual negative-remainder theorem

For every odd squarefree \(e>1\), some even
\[
j\le2e(\varphi(e)+1)
\]
has the following property: for every sufficiently large odd \(s\),
\[
\operatorname{rem}(X^{es}+1,\Phi_{2e}(X)^j)
\]
has degree \(j\varphi(e)-1\) and negative leading coefficient.

The proof reduces the leading-in-\(s\) coefficient to a finite real exponential sum. Its weights cannot all cancel because their sum is \(\mu(2e)=\pm1\). A zero-count bound gives the explicit finite range for \(j\). Exact Newton interpolation gives a finite procedure for a sufficient threshold in \(s\); the diagnostic includes cases where a small multiplier still has the opposite sign.

- [Proof and prime-power saturation consequence](algebra/eventual_negative_remainders.md)
- [Independent review](cofactor/eventual-remainder-review.md)
- [Exact diagnostics and threshold certificates](algebra/eventual-remainder-diagnostics.json)

The signed quotient theorem is stronger for denominator phases. This theorem independently establishes the bare negative-remainder statement and explains where squarefreeness enters that proof.

## 4. The full multiplicity requirement cannot be skipped

The sign-free degree theorem says that if
\[
aX^g+b=QF^j+R,\qquad \deg R<g,\qquad R\ne b,
\]
then
\[
(j-1)\deg F\le\operatorname{natDegree}R.
\]
Changing the remainder sign therefore does not remove the degree threshold for this binomial family.

For a positive normalized remainder identity
\[
MN=AF^j+R,\qquad F=p^ac,
\]
a fixed good inverse phase \(c_0\) gives a contiguous block of carries. That block pays all \(a\) required copies of \(p\) exactly when
\[
R<c_0p^{a(j-1)+1}.
\]
If \(R(t)\ge\eta F(t)^{j-1}\), the necessary cofactor condition for that particular certificate becomes
\[
\eta c^{j-1}<c_0p.
\]

This is why a carry for a whole prime polynomial value does not automatically survive when that value is composite. The notes carefully limit the obstruction to this block certificate; other carries or a separate small-prime argument could still succeed.

- [Sign-independent barrier and exact exceptional case](cofactor/sign-independent-remainder.md)
- [Full carry-block criterion](cofactor/positive-remainder-carry-block.md)
- [Lean degree inequalities](cofactor/SignIndependentRemainder.lean)

## 5. A positive-density stress test for the missing analytic estimate

For every fixed \(m\ge1\), in every fixed parameter progression, the family
\[
n=t^m-1
\]
has an unpaid prime on relative lower parameter density at least
\[
\log(1+1/m).
\]
The construction sums the small-cofactor pairs \(t=Hp+1\), with \(H\ll T^{1/(m+1)}\). Their binomial expansion has every base-\(p\) digit below \(p/2\), while \(v_p(n)=1\).

This strengthens the fixed-\(H\) obstruction in @mv2sa’s desk note #519467. Choosing a suitable fixed exponent and using the earlier small-prime theorem on the same progression gives positive parameter density of examples that are arbitrarily smooth, meet the strong prime-power size bound, and pay all primes up to a growing cutoff, yet still have an unpaid larger prime.

A second note gives an exact denominator-phase classification for this branch. It shows both preservation of the obstruction and an actual repair: denominator \(3\), residue \(t=-1\pmod3\), and \(m=4\pmod6\) remove the selected linear-factor obstruction.

- [Positive-density proof and strong-smoothness corollary](analytic/positive_density_cofactor_obstruction.md)
- [Exact denominator phases](analytic/linear_factor_denominator_phases.md)

These are parameter-density assertions. They do not claim positive density of the endpoints \(n=t^m-1\), and they do not refute the original problem.

## 6. What the next genuine analytic input would need to prove

Joint independence of all prime factors is stronger than necessary. For the displayed cyclotomic factors, and any fixed \(s>1\),
\[
\sum_{d\mid\gamma}\left(\frac{\varphi(d)}{\gamma}\right)^s
\le
\left(\frac{\varphi(\gamma)}{\gamma}\right)^s
\prod_{p\mid\gamma}(1+(p-1)^{-s}).
\]
Equality holds for squarefree \(\gamma\); the inequality also covers the saturated prime-power conductors. The product is uniformly bounded; for \(s=2\) it is less than \(1.51\). Therefore a uniform, phase-aware one-factor failure bound with a superlinear degree cost would sum by a union bound. The necessary constant uniformity and exceptional cofactor phases are explicit in the [first-moment target](analytic/factor_weighted_first_moment_target.md). The estimate is unproved, and the generic version is false by the preceding counterfamily.

On the ordinary integer line, the [three-row moment note](analytic/three_row_moment_frontier.md) isolates a different gap. Even accepting the claimed common-scale pair comparisons, one needs a genuine three-point inequality. For the three giant-prime indicators, the sufficient strict threshold is
\[
\limsup \mathbb E(G_1G_2G_3)
<
1-3\log2+3(\log2)^2
=0.361917500074768\ldots.
\]
First and second moments alone cannot force this: the note gives an explicit probability law demonstrating the missing information.

Our [targeted audit](analytic/two_row_central_step_audit.md) found no gap in the selected derivative-test and shared-prime Kátai steps of @parton69’s written two-row argument. It did not independently verify the long imported theorem, full quadrature, or progression amplifier, and does not certify that entire claim.

## 7. Other first-principles avenues examined

The [non-binomial note](cofactor/nonbinomial-composition.md) gives a radical-degree allowance and checks the exact limitations of transplanting the known trinomial smoothing constructions to several shifted rows.

The [rational-map and Pell note](cofactor/rational-maps-and-pell.md) separates rational splitting from integer outputs. It relates degree-two rational split fibers to quadratic sequences of squares, and records a small Pell experiment. Only one row was certified in that experiment; it is not a new two-row witness or an all-width construction.

The [conductor checkpoint](conductors/rough-conductor-checkpoint.md) retains the crossing interval, quartic repair, and exact counterexamples to overly strong all-factor inferences.

## Reproduction

All programs use Bun/TypeScript and exact integer arithmetic. There are no new dependencies or unbounded background searches.

From this directory:
~~~bash
bun run-diagnostics.ts --record
bun prepare-verification.ts /path/to/prepared/formal-conjectures --check --record
~~~

The Lean command requires an already prepared checkout at the pins below; it installs nothing. It stages sources under a separate CarryPhaseCheck module directory and rejects conflicting staged source.

| Component | Pin |
|---|---|
| Lean | leanprover/lean4:v4.33.1 |
| Formal Conjectures | 9097e2f90e66d2f6244209cb1c07f7120d17ec53 |
| Mathlib | 0df444a360eaa60ab8c11dca51a86af692955474 |

The final package reproduction checked three modules including the previous degree-barrier dependency, audited all five new exports, and replayed all thirteen diagnostic programs. Only propext, Classical.choice, and Quot.sound appear in the five axiom audits.

Receipts: [Lean](validation/lean-reproduction.json), [diagnostics](validation/diagnostic-reproduction.json), [source provenance](validation/source-manifest.json). The rough support computation retains a 200 MiB observed-RSS guard and a 45-second guard per support. Finite computations do not certify the sieve or asymptotic theorems.

## Credit and scope

The new deductions were developed in this continuation for Trevor Loucks. The polynomial smoothing framework is due to Balog–Wooley and Bober–Fretwell–Martin–Wooley. The endpoint sieve is a published theorem, applied here to the fixed coefficient restriction. The density obstruction builds explicitly on @mv2sa’s previously posted deterministic digit construction. @parton69’s analytic manuscripts were audited only in the stated scope. The earlier package supplies the moving small-prime theorem and the negative degree-barrier dependency.

No result in this package is a proof or refutation of Erdős 396. The precise remaining demand is full payment of the actual variable prime powers across every row, with an unconditional argument valid for arbitrary fixed width.
