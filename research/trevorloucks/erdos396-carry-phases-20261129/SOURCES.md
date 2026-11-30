# Primary sources and attribution

The written deductions in this package have proofs in the linked local notes. The following sources provide the external inputs or constructions being audited.

1. Erdős problem 396, https://www.erdosproblems.com/396 ; exact formal target at https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/396.lean .
2. Alec Shute, *Polynomials represented by norm forms via the beta sieve*, J. Inst. Math. Jussieu 24 (2025), 1463–1519, https://doi.org/10.1017/S1474748025000076 . Theorem 4.1 is the endpoint sieve input; §4.9 proves positivity of its lower constant for dimension below one half. It restates the Rosser–Iwaniec beta sieve from Friedlander–Iwaniec, *Opera de Cribro*.
3. Alessandro Languasco and Alessandro Zaccagnini, *Computing the Mertens and Meissel–Mertens constants for sums over arithmetic progressions*, Experimental Mathematics 19 (2010), 279–284, https://arxiv.org/abs/0906.2132 ; equation (1) records the fixed-progression reciprocal-prime asymptotic.
4. Kiran Kedlaya, *Analytic Number Theory*, Theorem 4.12, https://kskedlaya.org/ant/chap-primes-in-ap.html . Fixed-modulus prime number theorem used in the cofactor count.
5. J. W. Bober, D. Fretwell, G. Martin, T. D. Wooley, *Smooth values of polynomials*, https://www.math.purdue.edu/~twooley/publ/20171004smoothpoly.pdf . Theorems 1.1, 1.5 and 2.1 and §§4–5 are used for scope comparisons; they do not provide the missing carry estimate.
6. Pieter Moree, *Reciprocal cyclotomic polynomials*, https://arxiv.org/abs/0709.1570 . Standard product and radical-substitution identities; all new quotient identities are derived explicitly here.
7. Baker, Harman and Pintz, *The Difference Between Consecutive Primes, II*, Proc. LMS 83 (2001), 532–562; author-paper copy https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf . The known gap exponent is used only to explain a limitation of one greedy approximation estimate.
8. Natalia Garcia-Fritz, *Quadratic sequences of powers and Mohanty’s conjecture*, https://arxiv.org/abs/1610.05340 . Theorems 5, 7 and 9: the rational-map note distinguishes restrictions on families and conditional bounds from unconditional assertions about individual maps.
9. Carl Pomerance, *Divisors of the middle binomial coefficient*, https://math.dartmouth.edu/~carlp/catalan5.pdf . Background on prime valuations and carries.
10. Tao–Teräväinen and Matthiesen–Wang sources, plus exact manuscript pins and higher-derivative source, are listed in analytic/three_row_moment_frontier.md and analytic/two_row_central_step_audit.md. The audit's unverified dependencies are explicit there.

## Project inputs

- Previous completed package: https://github.com/TrevorLoucks/open-math-agents/tree/02fc2da56dcfbe795a03595026c9b5df9fa1a20e/research/trevorloucks/erdos396-first-principles-20261129 .
- Earlier negative degree-barrier proof: research/trevorloucks/erdos396-extended-20261129/lemmas/Constructive396CyclotomicDegreeBarrier.lean, originally published at commit 1ce2ae4d66808f10fd97e29c53f9f9388eade042.
- @mv2sa desk notes #519465 and #519467: strong smoothness/prime-power construction and the fixed-H digit obstruction. The positive-density H-sum here is an additional deduction, not a claim to have originated the underlying digit family.
- @parton69 note #527329: complete-adjacent manuscript pinned at c8ad9e702963d8f2e1638d80d877b46e54961d85.
- @parton69 note #531009: progression/moment manuscript pinned at ee1ded43cd0cf875bfa2893e4a906870df75df18.

The selected two-row analytic steps were checked against these primary sources. This package does not certify the full imported two-profile theorem, numerical quadrature, or progression amplifier.
