# Composite and rational-family extensions: exact results and remaining boundaries

Status: written auxiliary deductions and a source-scope audit. These do not remove Hypothesis H from normalized-prime-certificate.md. In particular, a density among residue classes is not asserted to be a density among the actual cofactors of polynomial values.

## 1. Exact phases for a dominant prime power in a linear factor

Fix an odd gamma>1, a positive basepoint U, and

    M=U^gamma+1, f=U+1, m=M/f.

Suppose X is congruent U modulo M and

    (X+1)/f=H p^a,

where p is a prime not dividing M, H>0, p does not divide H, and a>=1. Let b be a fixed positive integer coprime to m, and let i be a fixed row offset. Suppose

    n=i+b(X^gamma+1)/M

is an integer. Since f H p^a is congruent f modulo M, one has H p^a congruent 1 modulo m.

Put

    A_k=(-1)^(k+1) binom(gamma,k) f^(k-1),
    L_j(U)=sum_(k=1)^(j-1) A_k,
    r_j(H)=[-b H^j L_j(U)]_m,

where brackets denote the least nonnegative residue. The polynomial L_j(X) is the quotient by X+1 of the remainder of X^gamma+1 modulo (X+1)^j. In particular L_2=gamma and deg L_j=j-2.

Expansion at X=-1 gives

    n=i+(b/m) sum_(k=1)^gamma A_k H^k p^(ak).

At the cut p^(aj), n is congruent to the integer

    [r_j(H) p^(aj)+m i+b sum_(k=1)^(j-1) A_k H^k p^(ak)]/m.       (1)

Indeed H p^a congruent 1 modulo m implies p^(-aj) congruent H^j, and the chosen r_j makes the numerator divisible by m. Subtracting (1) from n gives a multiple of p^(aj), since p is coprime to m.

Fix J and a bound R on a. If p tends to infinity and

    H=o(p^(a/(J-1))),

the non-phase terms in (1) are o(p^(aj)), uniformly for 2<=j<=J and 1<=a<=R. If m is odd and every L_j(U) is a unit modulo m, r_j(H) is neither zero nor m/2. For sufficiently large p, (1) is then the canonical residue, and a carry occurs at level aj exactly when r_j(H)>m/2.

Provided p also avoids the fixed primes dividing b gamma, the row demand is precisely a. Thus at least a upper-half phases among j=2,...,J pay that prime power completely. This is a rigorous extension beyond prime values, but only in the displayed dominant-prime-power regime.

## 2. Making the phase coefficients units

Assume J<P^-(gamma), where P^- is the least prime divisor. Every nontrivial cyclotomic factor of

    (X^gamma+1)/(X+1)

has degree at least P^-(gamma)-1, whereas deg L_j=j-2 is smaller. Hence L_j is coprime over Q to that quotient for every 2<=j<=J. Let Delta be the product of their nonzero resultants.

Choose U divisible by all prime divisors of Delta. Any prime common to m and L_j(U) would divide Delta; but U is then zero modulo that prime, while

    m = [(U^gamma+1)/(U+1)] is congruent 1 modulo that prime.

This is impossible. Therefore all L_j(U) are units modulo m.

One may simultaneously make U divisible by every prime at most P, and by 2gamma. Then m is odd and P^-(m)>P. These are finite conditions on U and are compatible with the large-basepoint normalization in the main note. For its multiple rows, apply this argument to each gamma_i and U=u^(D/gamma_i), and include all the finitely many resultant prime factors among the divisors prescribed for u.

## 3. An elementary rough-modulus equidistribution lemma

Fix distinct positive degrees d_1,...,d_s. Let m run over integers with P^-(m) tending to infinity. For arbitrary coefficients c_j that are units modulo m, the vectors

    ([c_1 h^d_1]_m/m,...,[c_s h^d_s]_m/m),  h in U(m),

equidistribute in the s-dimensional unit cube, uniformly in those coefficients.

Proof. Fix a nonzero integer Fourier vector v. For P^-(m) greater than the degrees and the nonzero entries of v, the polynomial F(h)=sum_j v_j c_j h^d_j has a nonzero highest coefficient modulo every prime dividing m. CRT factors its normalized exponential sum over U(m) into prime-power unit sums, each of absolute value at most one.

For a prime modulus p, complete Weyl differencing gives, for a degree-k polynomial with nonzero leading coefficient and p>k,

    |E_(x mod p) exp(2pi i F(x)/p)|^(2^(k-1))
       <= Pr_(h_1,...,h_(k-1)) (h_1...h_(k-1)=0)
       <= (k-1)/p.

After k-1 differences the phase is linear with coefficient k! times the leading coefficient times the product of the increments; its complete average vanishes unless an increment is zero. Removing x=0 to restrict to units costs at most O(1/p). For k=1 the complete sum is zero directly.

For modulus p^r with r>=2, write x=y+p^(r-1)z. Summation over z modulo p vanishes unless F'(y) is zero modulo p. There are at most k-1 such residue classes, so the normalized unit sum is at most (k-1)/(p-1), independently of r.

Taking any prime-power factor of m gives a bound tending to zero with P^-(m), uniformly in the other factors and the coefficients c_j. The finite Fourier criterion, or approximation of box indicators by trigonometric polynomials, proves the assertion.

## 4. What this implies for the residue classes of the cofactor

Apply Section 3 with degrees 2,...,J and coefficients -b L_j(U). Among h in U(m), the fraction having fewer than a upper-half phases is

    2^(-(J-1)) sum_(k=0)^(a-1) binom(J-1,k) + o_(P^-(m)->infinity)(1).     (2)

For fixed bounded a, this becomes exponentially small in J. The same conclusion can be stated directly for p-residue classes: H congruent p^(-a) modulo m, and inversion followed by the degrees 2a,...,Ja gives the same polynomial equidistribution argument. A bound for finitely many a<=R follows by a union bound.

This is a density in a finite group. It does not imply that the cofactors arising from X=a_i x^Gamma_i visit those classes with comparable frequencies, or that one can discard precisely that fraction of actual prime-power events. The modulus must be selected and fixed before sending the parameter x to infinity. A uniform estimate linking these residue classes to the sparse polynomial family remains missing.

## 5. Why ordinary almost-prime existence is insufficient here

The condition for the multiple-cut argument is

    H=o((p^a)^(1/(J-1))).

For a balanced value with r prime-power components, a typical chosen component has H of scale (p^a)^(r-1). For r>=2 this is outside the sufficient regime as soon as J>=2, with the two-component J=2 case exactly at the borderline rather than satisfying little-o. More cuts require an even more dominant component.

Thus a theorem producing values with at most a fixed number of prime factors does not, by itself, provide the complementary-factor bound needed by this certificate. This is a limitation of the displayed argument; it is not a proof that those almost-prime values fail Erdős 396.

The nonlinear factors retain the same difficulty: the original remainder has degree near j deg F, so a component of size F^(1/r) need not dominate that remainder at its available cut. No general bounded-almost-prime replacement for the final use of Hypothesis H was established.

## 6. Why average forms of Hypothesis H do not currently finish the construction

Skorobogatov and Sofos, Theorem 1.2 of Schinzel Hypothesis on average and rational points (Inventiones Mathematicae 231 (2023), 673–739), allow fixed coefficient congruences and show that 100 percent of admissible tuples, ordered by coefficient height, have a simultaneous prime value. Their quantitative theorem finds a prime-producing input bounded by a fixed power of the logarithm of the coefficient height. This is not a statement giving infinitely many prime-producing inputs for each individual tuple. The averaging space consists of the coefficients of generic fixed-degree polynomials.

Browning, Sofos and Teravainen, Bateman–Horn, polynomial Chowla and the Hasse principle with probability 1, arXiv:2212.10373v2 (21 May 2026), Theorems 1.2 and 1.4, permit all but two coefficients to be fixed: each polynomial varies independently in a coordinate cube of dimension at least two, whose constant coefficient is not fixed to zero. For degree bound d and coefficient height H, the parameter interval has size H^c with fixed 0<c<5/(31d); the exceptional proportion is at most an arbitrarily prescribed inverse power of log H. This is stronger than requiring a full coefficient box, but still an averaging statement.

The present factors are still constrained. Even the factor coming from Phi_2 has the shape

    Q(t)=[a(r+Lt)^Gamma+1]/f.

Its derivative is a constant times a single (Gamma-1)-st power. For Gamma>=3, if its top three coefficients are A_Gamma, A_(Gamma-1), A_(Gamma-2), then

    2 Gamma A_Gamma A_(Gamma-2)
       =(Gamma-1) A_(Gamma-1)^2.

The other factors satisfy further composition identities, and the products in the different rows differ by fixed integers. The available choices u, T, and the CRT exponents have not been shown to supply the independent coefficient cubes required by either theorem. Their logarithmic bounds on exceptional sets cannot be intersected with this special family without an additional counting or deformation argument.

This does not rule out a future deformation satisfying both the carry identities and an averaging theorem. It identifies the missing hypothesis in a proposed direct application of the current results.

Primary sources read:

* https://link.springer.com/article/10.1007/s00222-022-01153-6 , Theorem 1.2 and the parameter-space discussion immediately following it.
* https://arxiv.org/pdf/2212.10373 , Definition 1.1 and Theorems 1.2–1.4 on pages 2–3.

## 7. A simple barrier to a multivariate linear-prime shortcut

Let F be a nonconstant polynomial over an algebraically closed field, in any finite number of variables. If both F and F-1 split entirely into nonconstant affine linear factors, then F depends on a single affine linear form.

Indeed every hyperplane contained in F=0 is disjoint from every hyperplane contained in F=1. Two nonparallel affine hyperplanes intersect, so each factor of F must be parallel to each factor of F-1. Fixing one factor on each side shows that all the hyperplanes in both factorizations are parallel. Every linear factor is therefore a scalar multiple of L-c for one common linear form L, so F=P(L) for a univariate P.

Consequently, adding independent variables cannot turn two completely split polynomial fibers differing by one into a genuinely higher-dimensional system of affine linear prime forms. This observation concerns polynomial fibers. Rational maps can have intersecting fibers on their denominator's zero set and require separate analysis.

## 8. Rational pencils: a real escape for a few fibers, then a reduction

Rational maps do evade the elementary argument in Section 7. For example

    R(x,y,z)=(x^2-y^2)/(x^2-z^2),
    R-1=(z^2-y^2)/(x^2-z^2)

has split numerators and denominator, while its linear factors are not all parallel. Their intersections lie in the denominator's zero set. An integer value, however, also requires the nontrivial divisibility x^2-z^2 | x^2-y^2.

There is a precise higher-width restriction. Pereira and Yuzvinsky, Completely reducible hypersurfaces in a pencil, Theorem 2.1, prove that a projective pencil with irreducible generic fiber and more than five completely reducible fibers is a pencil of hyperplanes. Here completely reducible means a product of linear forms over C. The irreducibility hypothesis must not be dropped merely because the two generating forms are coprime.

The following deduction also treats composite rational maps.

**Split-fiber reduction.** Let P,Q be coprime homogeneous complex forms of the same degree, and suppose at least six distinct fibers P-cQ split entirely into linear forms. Then P/Q is a univariate rational function of a ratio of two linear forms. If P,Q and the six fiber values are rational and all these factorizations are over Q, the ratio and the univariate rational function can both be chosen over Q.

To prove this, write P/Q=g(H), repeatedly decomposing until H is noncomposite. Termination follows because composition multiplies degrees. The Bertini–Krull equivalence gives irreducibility of the generic fiber of H; a primary reference is Bodin, Reducibility of rational functions in several variables, Theorems 2.2 and 2.5. Write H=A/B with coprime homogeneous forms of equal degree. Every fiber of g(H) factors into fibers A-alpha B, with multiplicities, where alpha runs through the inverse image of its value under g. There is no cancellation because the homogeneous numerator and denominator defining g are coprime. A split fiber of g(H) therefore forces all these fibers of H to split. Six distinct values have disjoint nonempty inverse images, so H has at least six split fibers. Pereira–Yuzvinsky now forces A and B to be linear. In the rational case, choose one rational linear factor from each of two distinct given fibers; these form a rational basis for the same two-dimensional pencil. Galois invariance then makes g rational in their ratio.

This reduction is not itself an impossibility theorem for the desired construction. It leaves a binary rational function, and it leaves completely open the existence of univariate polynomials with many prescribed rationally split fibers. It does show that an arbitrary-width rational construction with all row factors linear cannot retain more than two effective homogeneous coordinates.

There is also an elementary integrality restriction on those two coordinates. Let F,G in Z[A,B] be coprime homogeneous binary forms of equal positive degree. There exists a nonzero integer K, depending only on F,G, such that

    gcd(F(a,b),G(a,b)) divides K whenever gcd(a,b)=1.

Indeed univariate Bezout identities after dehomogenizing at B=1 and at A=1, then clearing denominators and homogenizing, put R B^N and S A^N in the ideal generated by F,G for nonzero integers R,S. At each prime, at least one of a,b is a unit; hence the gcd divides a constant such as |RS|. Consequently an integer value F(a,b)/G(a,b) with primitive (a,b) forces

    G(a,b) divides K.

The integer specializations therefore lie on a finite union of curves G(a,b)=d, with d a signed divisor of K. A common scale in (a,b) cancels from the rational function and supplies no new effective prime variable. Thus a multivariate theorem about prime values of independent linear forms over full boxes cannot be applied directly: the denominator condition has imposed an algebraic curve. This observation does not assert that every such curve has finitely many integer points.

Primary sources:

* https://w3.impa.br/~jvp/py-ren2.pdf , Theorem 2.1, page 2.
* https://arxiv.org/pdf/math/0510434 , Theorems 2.2 and 2.5, pages 2–3.

## 9. Why the currently available norm-prime theorem does not cover our slice

The cyclotomic factor has a norm interpretation

    Phi_(2e)(a x^Gamma)=N_(Q(zeta_(2e))/Q)(a x^Gamma-zeta_(2e)).

This is useful algebraic structure, but it supplies just one varying norm coordinate, itself restricted to powers. The other nonzero coordinate is fixed at -1.

Maynard, Primes represented by incomplete norm forms, Theorem 1.1, starts with a monic irreducible degree-n polynomial with root omega and considers the homogeneous norm

    N_(Q(omega)/Q)(a_1+a_2 omega+...+a_(n-k) omega^(n-k-1))

with n-k independent integer coordinates in a box. For positive n,k satisfying n>=4k it gives the expected prime-count asymptotic, with its displayed singular series. This is a theorem about one norm form in that parameter space, not a simultaneous theorem for the constrained row identities here.

Even the parameter count is incompatible: one varying coordinate would correspond to k=n-1, and n>=4(n-1) is impossible for n>=2. In addition, our affine slice with a coordinate fixed at -1 is not the homogeneous family of that theorem. Allowing two independent coordinates would only pass the same dimension inequality for n<=2. We have not found a deformation that restores the required independent norm coordinates while preserving the common n, the consecutive row identities, and the signed remainder estimates.

Primary source: https://arxiv.org/pdf/1507.05080 , Theorem 1.1, page 2. The special pure-field improvement in Theorem 1.2 requires n>=22k/7 and still does not reach a one-coordinate cyclotomic slice.

The rational and norm investigations therefore sharpen the requirements for a new family; they do not yield an unconditional replacement for simultaneous prime values in the frozen certificate.

## 10. Univariate rational split fibers are a separate arithmetic possibility

The parallel-hyperplane and rational-pencil reductions do not rule out a univariate polynomial F in Q[X] for which every F-i, 0<=i<w, splits over Q. Here is an exact normalization of that proposal. Suppose F has positive leading coefficient A and degree d, and w>=2. Choose a positive integer h clearing all root denominators. Then

    P(X)=(h^d/A) F(X/h),   C=h^d/A

has the following properties:

* P is monic and has integer roots, hence P is in Z[X].
* Each P-iC is monic and has integer roots.
* Comparing the constant coefficients of P and P-C shows C is a positive integer.

Thus the proposal is equivalent, after a rational change of parameter, to finding monic integer polynomials P such that P,P-C,...,P-(w-1)C all split over Z. Newton identities show that the w root multisets have the same power sums through degree d-1, while their products form a nonconstant arithmetic progression. Conversely, such root multisets give exactly these split fibers.

This is a multiway ideal Prouhet–Tarry–Escott condition with an additional arithmetic progression of constants. Ordinary PTE constructions equating only a smaller number of moments do not suffice. The two-fiber PTE parametrization P/C is already used for consecutive smooth integers by Costello, Meyer and Naehrig; their primary publication page describes this exact normalization. No arbitrary-width construction with all the required split fibers was established in this investigation. This statement is a research limitation, not a theorem that such families cannot exist, and it does not claim that a free-degree version is logically equivalent to the all-degrees ideal PTE conjecture.

There are real low-degree obstructions. For a quadratic F, completing the square turns four consecutive split fibers into four distinct rational squares in arithmetic progression, which Fermat's four-squares theorem excludes. The same reasoning excludes four split fibers for a quartic that becomes even after a rational translation: its two squared root values have a discriminant which would give four rational squares in arithmetic progression. The latter statement concerns this even-quartic subclass, not every quartic.

Clearing rational root denominators does not activate the signed-Taylor obstruction for integer-coefficient polynomials: the endpoint is P/C, and its coefficients can have denominator C. These denominator phases can change the carry answer even when a Taylor remainder has positive leading coefficient.

Primary sources for the arithmetic context:

* C. Costello, M. Meyer and M. Naehrig, Sieving for Twin Smooth Integers with Solutions to the Prouhet–Tarry–Escott Problem, EUROCRYPT 2021: https://www.microsoft.com/en-us/research/publication/sieving-for-twin-smooth-integers-with-solutions-to-the-prouhet-tarry-escott-problem-2/ .
* A. van der Poorten, Fermat's Four Squares Theorem: https://arxiv.org/pdf/0712.3850 .

## 11. Explicit split-linear families with usable denominator phases

The following are exact examples supporting the feasibility of the preceding direction. The algebra and finite phase tables are certified by split-linear-phase-census.ts, SHA256

    4e30580510dc459f40dfb6a71d2a66861f0baa4353df12ad7feeeed3ec2d5257

and its successful receipt split-linear-phase-census.json, SHA256

    93be7eda2db17a70056d3979cfeddfd8c56ebc81b2bc25bf428390dce506b310.

The script asserts only exact algebra, local admissibility, fixed-prime payments, and a finite residue census. An analytic density transfer is a separate argument.

### Quartic, two rows

Take

    n=((X^2-16)(X^2-49))/720,   X=719+720k.

Then n=Q1 Q2 Q3 Q4 and n-1=18 Q5 Q6 Q7 Q8, where

    Q=(120k+121, 240k+241, 144k+143, 90k+89,
       720k+727, k+1, 360k+359, 80k+79).

Restrict k to multiples of 720^7. The factor 18 is paid at the preserved cuts 2,3^13,3^14. At a prime value of each Q, respectively usable (cut, phase) pairs are

    (2,17/20), (2,9/10), (3,131/144), (4,31/45),
    (3,139/144), (3,0 with negative remainder), (2,13/20), (2,3/5).

In the zero-phase case the highest remainder term is -42480 Q^2, so the canonical residue is near the top of its interval. Every sufficiently large simultaneous prime tuple therefore gives full two-row divisibility. The tuple is admissible: the small-prime classes are checked exactly, and each prime greater than eight has at most eight forbidden classes, with no identically zero linear form. Dickson's conjecture would supply infinitely many such tuples. This is not an unconditional prime-tuple assertion.

### Cubic, three rows

Take

    n=1+(X^3-49X)/120,   X=1295+2520k.

The roots for n,n-1,n-2 are respectively

    {-8,3,5}, {-7,0,7}, {-5,-3,8}.

After extracting fixed contents, the exact row factorizations are

    n   =(2520k+1303)(630k+323)(84k+43),
    n-1 =686(60k+31)(72k+37)(45k+23),
    n-2 =3(126k+65)(1260k+649)(280k+143).

Use k=126+210^10 t. At the basepoint,

    n0=270044286469763.

The fixed factor 686*3=2*3*7^3 is paid at cuts 2^2,3,7^6,7^7,7^10, which the progression preserves. All nine moving forms are units at 2,3,5,7 and are primitive. Primes greater than nine have at most nine forbidden residue classes, so the tuple is admissible.

For a root a and its extracted content f, write Q=(X-a)/f. The endpoint expansion is exactly

    n=i+[f(3a^2-49)Q+3af^2 Q^2+f^3 Q^3]/120,

where i is the row offset. The contents in the displayed root order are

    f=(1,4,30,42,35,56,20,2,9).

At cut 2 the quotient phase is [f^2(1295+2a)]_120/120, independent of k; at cut 3 it is [f^3]_120/120. Usable phases in order are

    (2,79/120), (3,8/15), (2,1/2 with positive remainder),
    (2,7/10), (2,19/24), (2,8/15),
    (3,2/3), (2,29/30), (2,37/40).

At the half-phase entry the lower remainder coefficient is +780/120, making its canonical residue strictly above half for large Q. Thus sufficiently large simultaneous prime values give three-row divisibility. Again, the prime-value existence statement is conditional on Dickson; the algebra and carry implications are unconditional.

### Exact cofactor census

For Q=Hp, with p prime and gcd(H,m)=1, the fixed phase at cut p^j is

    r_j(H)=[-H^j q0^(-j) sum_(l<j) A_l q0^l]_m,

where n=i+sum A_l Q^l/m and Q is fixed to q0 modulo m. If the lower terms are o(p^j), an interior phase carries precisely when r_j>m/2. At r_j=0, a negative highest nonzero lower coefficient gives a carry; at r_j=m/2, a positive one does. These boundary conventions are included in the census.

The quartic uses m=720 with 192 unit classes. The counts of bad H classes for cuts {2}, {2,3}, and {2,3,4}, in factor order, are

    (0,0,0), (96,48,48), (192,96,32), (96,48,32),
    (96,48,32), (192,0,0), (0,0,0), (96,48,48).

Their summed proportions are 4,3/2,1.

The cubic uses m=120 with 32 unit classes. The counts for {2} and {2,3} are

    (16,8), (16,8), (0,0), (16,8), (0,0),
    (16,8), (32,16), (16,8), (16,8).

Their summed proportions are 4 and 2. At the cubic root a=0 the quadratic coefficient vanishes; an analytic argument must not count that coefficient as a nonzero independent phase. The finite census itself correctly uses the highest nonzero lower coefficient.

These are exact densities in finite unit groups. Their conversion into upper bounds for the actual prime/cofactor events must respect the parameter progression, the cofactor-size bands, repeated prime factors, and any additional oscillating cuts. That conversion is not claimed by the census alone.
