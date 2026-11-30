# Primary sources and provenance

These are inputs or context for the written proofs, not evidence that the all-width conjecture has been solved.

## Problem and local arithmetic

- Erdős problem396: https://www.erdosproblems.com/396 .
- Current project statement: https://lefttosolve.com/p/Erdos396.erdos_396 .
- Upstream formal statement: https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/396.lean .
- Carl Pomerance, *Divisors of the middle binomial coefficient*, author manuscript: https://math.dartmouth.edu/~carlp/catalan5.pdf . Kummer's formulation is used for the carry counts.
- Kevin Ford and Sergei Konyagin, *Divisibility of the central binomial coefficient*: https://ford126.web.illinois.edu/wwwpapers/binomial.pdf . Its positive-density single-index-power theorem is background; it is not substituted for a simultaneous-window theorem.

## Inputs used in the completed written proofs

- Terence Tao, *Equidistribution for multidimensional polynomial phases* (2015), Corollary5:
  https://terrytao.wordpress.com/2015/08/06/equidistribution-for-multidimensional-polynomial-phases/ .
  The leading-coefficient inverse estimate is used only with fixed-dimensional frequency sets on closed exponent bands.
- Terence Tao, *254B, Notes1: Equidistribution of polynomial sequences in torii*:
  https://terrytao.wordpress.com/2010/03/28/254b-notes-1-equidistribution-of-polynomial-sequences-in-torii/ .
- Kiran Kedlaya, *Analytic Number Theory*, Theorem4.12:
  https://kskedlaya.org/ant/chap-primes-in-ap.html .
  Only fixed-modulus prime counting and its reciprocal-prime consequence are needed for the split-linear transfer.
- D.R. Heath-Brown, *A New k-th Derivative Estimate for Exponential Sums via Vinogradov's Mean Value*, Theorem1, arXiv:1601.04493v3:
  https://arxiv.org/abs/1601.04493v3 .
- Lasse Grimmelt and Jori Merikoski, *On the greatest prime factor and uniform equidistribution of quadratic polynomials*, Theorem1.4, arXiv:2505.00493v2:
  https://arxiv.org/abs/2505.00493v2 .
  Only the precise Type I estimate is used. Its qualitative prime-root theorem is not treated as a quantitative shrinking-window result.
- Romyar Sharifi, *Algebraic Number Theory*, Proposition3.1.14:
  https://www.math.ucla.edu/~sharifi/notes/algnum-ch03.html .
  Supplies cyclotomic irreducibility and the unramified private-prime input.
- Jörg Brüdern and Kannan Soundararajan, *Common divisors of totients of polynomial sequences*:
  https://d-nb.info/1230376356/34 .
  The statement of Schinzel H is the conditional existence input.
- Terence Tao, *254A, Notes4: Some sieve theory*, Lemma17 and Corollary19:
  https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/ .
  Used for the lower-sieve corollary in the separate negative-tail construction.

## Scope checks and exploratory context

- Skorobogatov and Sofos, *Schinzel Hypothesis on average and rational points*:
  https://link.springer.com/article/10.1007/s00222-022-01153-6 .
- Browning, Sofos and Teräväinen, *Bateman–Horn, polynomial Chowla and the Hasse principle with probability1*, arXiv:2212.10373v2:
  https://arxiv.org/abs/2212.10373v2 .
  The coefficient freedom in these theorems is not supplied by the fixed all-width construction.
- Balog and Wooley, *On strings of consecutive integers with no large prime factors*:
  https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf .
  The existence of very smooth windows does not by itself supply their carry payments.
- Tao and Ziegler, *The primes contain arbitrarily long polynomial progressions*:
  https://arxiv.org/abs/math/0610050v2 .
- Tao and Ziegler, *Polynomial patterns in the primes*:
  https://arxiv.org/abs/1603.07817 .
  The graph-factor obstruction in this package explains why a direct complete-factorization application does not provide additional free parameters.
- *Sieving for twin smooth integers with solutions to the Prouhet–Tarry–Escott problem*:
  https://iacr.org/archive/eurocrypt2021/126960046/126960046.pdf .
  Context for the exact connection between completely split fibers and ideal PTE root sets.
- Pereira and Yuzvinsky, author manuscript:
  https://w3.impa.br/~jvp/py-ren2.pdf .
  The exploratory frontier note states the precise completely split pencil limitation; it is not needed for any of the three main positive proofs.
- Carl Pomerance, *Remarks on the middle binomial coefficient*, Integers26 (2026), A47:
  https://math.colgate.edu/~integers/aa47/aa47.pdf .
  Its rising-product result is not substituted for a falling-product theorem.
- *Small witnesses for eventual Erdős–Straus binomial divisibility*:
  https://hexagonmath.org/2610.00239v1 .
  Only the displayed elementary factorial identity and the preprint's explicitly limited scope are discussed. It is not used as a solution of either Erdős389 or396.

- Shuntaro Yamagishi, *Diophantine Equations in Semiprimes*, Theorem2.1:
  https://arxiv.org/pdf/1709.03605v4 .
  Its inhomogeneous bihomogeneous prime-point theorem fails the explicitly computed partial-rank hypothesis of the product-variety scout.
- Joseph H. Silverman, *Canonical Heights on Abelian Varieties*,2024 Arizona Winter School notes, Theorem4.8:
  https://swc-math.github.io/aws/2024/2024SilvermanNotes.pdf .
  The height transformation rule and Northcott property supply the finite-composition obstruction.

- LMFDB primary elliptic records648.b1 and162.a2:
  https://www.lmfdb.org/EllipticCurve/Q/648/b/1 and https://www.lmfdb.org/EllipticCurve/Q/162/a/2 .
- Francesca Bianchi and Oana Padurariu, *Rational points on rank2 genus2 bielliptic curves in the LMFDB*, Theorem2.3:
  https://arxiv.org/pdf/2212.11635 .
  The appendix identifies an applicable method but does not claim to have executed the required certified rational-point computation.

## Earlier research packages

- Initial finite overlap-counterexample work:
  https://github.com/TrevorLoucks/open-math-agents/tree/e9077717a3a61054565cfdfe8278669b9f723800/research/trevorloucks/erdos396-20261129 .
- First-principles smooth-window and small-prime payment results:
  https://github.com/TrevorLoucks/open-math-agents/tree/02fc2da56dcfbe795a03595026c9b5df9fa1a20e/research/trevorloucks/erdos396-first-principles-20261129 .
- Carry-phase research preceding the present normalization:
  https://github.com/TrevorLoucks/open-math-agents/tree/cb18921187997ef834fd6e5c3c37dd8cb9307bd7/research/trevorloucks/erdos396-carry-phases-20261129 .

## Attribution and verification limits

The owner is Trevor Loucks. The rough-seed lane supplied the normalized all-width construction, split-fiber examples, and finite census; the phase-geometry lane supplied the density and quadratic transfer proofs; the unconditional-bridge lane supplied the split-linear analytic transfer and coefficient-freedom barriers; the new-construction lane supplied signed-digit and multiplier obstructions and the two Lean exports. The coordinating agent developed and audited the combined results, supplied the split-linear band integration and its zero-coefficient correction, and curated the package.

All reviews identified as independent here are independent collaborating-agent reviews. No external human review or novelty certification is implied. Exact diagnostics, Lean proofs, conditional theorems, and unconditionally proved written statements are labeled separately.
