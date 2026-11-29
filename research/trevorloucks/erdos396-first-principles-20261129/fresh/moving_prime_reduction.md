# First-principles moving-prime reduction for Erdős 396

Status: a proposed rigorous auxiliary theorem with a complete argument below and independently checked finite digit counts. This is not a proof of Erdős 396, is not yet formalized in Lean, and carries no priority claim. It isolates a uniform range of growing primes that can be handled along **any fixed nonconstant integer polynomial**. The unresolved range remains explicit.

## 1. Notation and precise statement

Write

- B(n) = binom(2n,n),
- P_k(n) = product_{i=0}^k (n-i),
- d = deg F, where F is a nonconstant integer polynomial, eventually greater than k on the positive integers.

For integers J >= 2 and e >= 1 define

    S(J,e) = sum_{j=J}^infinity Pr[Binomial(j-1,1/2) < e] log(1+1/j).

This converges and tends to zero as J tends to infinity, for each fixed e. In the squarefree case,

    S(J,1) = sum_{j=J}^infinity 2^(1-j) log(1+1/j)
           <= 4/(J 2^J).

### Proposed theorem

There are integers M >= 1 and b, depending on F and k, such that for G(u)=F(b+Mu), and every fixed J >= 2,

    limsup_{T -> infinity} (1/T) # {1 <= u <= T :
      some prime p <= T^(1/J) has v_p(P_k(G(u))) > v_p(B(G(u)))}
       <= d(k+1) S(J,d).

If every F-i, 0 <= i <= k, is squarefree over Q, the stronger bound

    d(k+1) S(J,1)

holds. In particular, for every delta>0, some J makes the upper density of small-prime failures on this parameter progression at most delta.

The progression corrects finitely many exceptional primes. Its modulus does not appear in the displayed bound because the counting variable is u and deg G = deg F. This is a positive relative-density statement inside one fixed progression, not a density-one statement in all parameters.

**Consequence conditional on a concrete large-prime construction:** if the same family and progression force the required valuations for every prime p>T^(1/J), for all sufficiently large u<=T (or with an exceptional set smaller than the surviving proportion), then a witness exists. We have no such all-prime large-prime result. The theorem also gives no permission to intersect with an arbitrary thin Balog-Wooley subsequence.

## 2. Exact universal digit count, with all valuation demands

Fix an odd prime p>2k. Let E_p(s,a) count the s-digit base-p words with nonzero first (least significant) digit for which doubling produces fewer than a carries. The incoming carry is zero. Empty words are not used below.

Put h=(p-1)/2. On subsequent digits the carry transition counts are

| incoming | outgoing 0 | outgoing 1 |
|---|---:|---:|
| 0 | h+1 | h |
| 1 | h | h+1 |

On the first digit, which must be nonzero, the counts to outgoing states 0 and 1 are both h. The transition to outgoing carry 1 increments the carry count. This gives an exact elementary recurrence for E.

For the simple-root case define

    A_p(L) = 1 + sum_{a=1}^{L-1} E_p(L-a,a).

This is **exactly** the number of residues n modulo p^L satisfying n=i (mod p), for any fixed 0<=i<p/2, for which the carries visible in the first L digits are insufficient for the truncated demand min(v_p(n-i),L).

Proof: if v_p(n-i)=a<L, the low a digits are the digits of i followed by zeros, and generate no carry. The remaining L-a digits have nonzero first digit, and the demand is a. If n=i modulo p^L, all L visible digits generate no carry, accounting for the extra 1.

The a=1 part has the exact form, for L>=2,

    E_p(L-1,1) = ((p-1)/2) ((p+1)/2)^(L-2).

Write H_p(L)=A_p(L)-E_p(L-1,1). All higher valuation demands, including p^L | n-i, satisfy

    0 <= H_p(L)/p^L <= 1/[p(p-1)].                         (2.1)

Indeed each a>=2 term counts at most p^(L-a) words, and the terminal residue contributes p^(-L).

For fixed p, moreover,

    H_p(L)/p^L -> 0.                                      (2.2)

For any fixed a, the probability of fewer than a carries among L-a digits tends to zero. An elementary bound is

    E_p(s,a) <= ((p+1)/2)^s sum_{r=0}^{a-1} binom(s,r),

with binomial coefficients outside [0,s] interpreted as zero. This is exponential decay times a fixed polynomial in s. Truncate the sum over a at a fixed A and bound the rest by sum_{a>=A}p^(-a). This proves (2.2).

The point of (2.1)-(2.2) is that prime-power demands are not discarded. They form a summably dominated term that becomes o(T) after summing over a growing set of primes.

## 3. Passing through a simple polynomial root

Suppose F-i is squarefree modulo p and r_{p,i} is its number of roots modulo p. On each root branch, Hensel lifting gives a bijection

    t mod p^L, t=alpha mod p
        <-> F(t) mod p^L, F(t)=i mod p.

This follows directly by lifting one digit at a time; the derivative is a unit. Therefore r_{p,i} A_p(L) is the exact number of parameter residues with an insufficient visible carry certificate on these branches.

A genuine global valuation failure is contained in this visible failure set. Additional high digits can supply additional carries; they cannot remove visible carries.

Let L=floor(log_p T). For p<=T^(1/J), L>=J. Counting integers 1<=t<=T in residue classes modulo p^L gives the finite upper bound

    (T/p^L + 1) r_{p,i} A_p(L).                            (3.1)

Because p>2k, a prime can divide at most one of F(t),...,F(t)-k. Hence its demand from the full product is exactly v_p(F(t)-i) on the corresponding branch. Summing root counts gives r_p <= d(k+1).

For the H_p terms, (3.1), p^L<=T, and (2.1) bound the normalized contribution by

    2 d(k+1) / [p(p-1)].

The series over primes converges. For each fixed prime the normalized term tends to zero by (2.2). Dominated convergence therefore makes the entire contribution of all a>=2 demands o(1), uniformly over the moving cutoff p<=T^(1/J).

## 4. Summing the first-valuation term and the residue rounding error

For L=j the relevant prime band is

    T^(1/(j+1)) < p <= T^(1/j).

On any fixed band j, as T grows,

    E_p(j-1,1)/p^j = (2^(1-j)+o(1))/p.

Mertens' prime harmonic estimate gives

    sum over that band 1/p -> log((j+1)/j).

Consequently the principal term in (3.1), normalized by T, is at most

    d(k+1) S(J,1) + o(1).

Here is a uniform tail/rounding justification, so no convergence exchange is hidden. For p>=3 let theta_p=(p+1)/(2p)<=2/3. Then

    E_p(j-1,1) <= p^(j-1) (2/3)^(j-1).

Using a Chebyshev bound pi(y)<=C y/log y,

    sum_{p<=T^(1/j)} E_p(j-1,1)
      <= C j T (2/3)^(j-1) / log T.

Sum over j>=J. The series sum j(2/3)^(j-1) converges, so all +1 residue-class rounding errors total O(T/log T)=o(T).

For the main-term tail, partial summation and the same Chebyshev bound give

    sum_{T^(1/(j+1))<p<=T^(1/j)} 1/p
       <= C j/log T + C log(1+1/j).

Weighting by (2/3)^(j-1) proves a uniformly summable tail. Fixed-band Mertens limits may therefore be summed. The Mertens input can be replaced by an elementary Chebyshev upper bound if only an unspecified bound tending to zero with J is wanted; the displayed constant S(J,1) uses the standard Mertens limit.

## 5. Repeated factors: full extension to arbitrary F

Factor each F-i over Q into pairwise distinct primitive factors g with multiplicities e. Exclude finitely many primes dividing contents, leading coefficients, discriminants of the squarefree factors, pairwise resultants, or multiplicities e. Also exclude primes <=max(2,2k). At all other primes each root belongs to a unique factor and a unique shift i, and has its fixed multiplicity e.

Let alpha in Z_p be the Hensel root of g, and write

    t = alpha + p^s u,  p does not divide u.

Then

    F(t)-i = p^(es) H_s(u),
    H_s(u) = c u^e (mod p),  c nonzero (mod p).

The derivative of H_s is a unit on every unit residue branch because p does not divide e. Each target unit residue has at most e preimages modulo every p^N: modulo p this is the root bound for c u^e, and each such root lifts uniquely.

For t modulo p^L with s<L, the variable u is known modulo p^(L-s), hence H_s(u) is known modulo p^(L-s). Thus we know F(t) through p^(es+L-s). Its low es digits are i and zeros, so the remaining L-s known digits must supply es carries. A genuine failure is counted by

    e E_p(L-s,es),

and also by the trivial total number (p-1)p^(L-s-1) of such unit u. The branch bound is therefore

    B_{p,e}(L) = 1 + sum_{s=1}^{L-1}
      min((p-1)p^(L-s-1), e E_p(L-s,es)).                   (5.1)

The terminal 1 counts the residue t=alpha modulo p^L. It is an upper bound, not an assertion that every member of that residue class globally fails.

The sum over s>=2 again has normalized upper bound 1/[p(p-1)] and tends to zero for each fixed p by the same fixed-s carry-tail argument. Consequently it contributes o(T) after summing over the moving primes.

For s=1, the normalized first-valuation bound is

    e E_p(L-1,e)/p^L.

For fixed L=j, as p tends to infinity,

    E_p(j-1,e)/p^(j-1) -> Pr[Binomial(j-1,1/2)<e].

Indeed every fixed carry pattern has asymptotic frequency 2^(-(j-1)); the nonzero restriction on the first digit has asymptotically negligible cost. If r_{p,i,e} counts roots of multiplicity e, then

    sum_{i,e} e r_{p,i,e} <= d(k+1).

Since the binomial tail is increasing in e and e<=d, the total main term is bounded by d(k+1) S(J,d).

The rounding proof is unchanged except for a fixed polynomial factor in j:

    E_p(j-1,e) <= p^(j-1)(2/3)^(j-1)
                   sum_{h=0}^{e-1} binom(j-1,h).

This remains summable after multiplication by j. The same tail argument permits the fixed-band Mertens limits. This proves the asserted general bound.

## 6. Correcting every exceptional finite prime by one progression

This step needs no squarefree assumption on F-i and no hypothesis that F takes a particular root modulo p.

Fix a finite prime set S. Choose an integer t0 with F(t0)>k and F'(t0) != 0. For each p in S let

    b_p = v_p(F'(t0)),
    A_p = max_{0<=i<=k} v_p(F(t0)-i),
    V_p = sum_{i=0}^k v_p(F(t0)-i).

Choose h_p>b_p with D_p=h_p+b_p>A_p. Taylor expansion gives an integer polynomial H such that

    F(t0+p^(h_p) z) = F(t0)+p^(D_p) H(z),
    H'(z) = F'(t0)/p^(b_p) (mod p).

The latter is a nonzero constant modulo p; higher Taylor terms are divisible by p because h_p>b_p. Thus H is a bijection modulo p^m for every m, by elementary digit-by-digit lifting.

Choose z modulo p^(V_p) so that the digits of F(t0+p^(h_p)z) in positions D_p,...,D_p+V_p-1 are all p-1. The digits below D_p are unchanged, so all v_p(F(t)-i) remain those at t0. The V_p high digits p-1 supply at least V_p carries when F(t) is doubled. The desired valuation inequality therefore holds throughout a suitable fixed residue class of t modulo a power of p. If V_p=0, simply preserve the low digits.

The Chinese remainder theorem combines these finitely many parameter classes into t=b+Mu. Every prime dividing M is in S. Replacing F by G(u)=F(b+Mu) adds no new exceptional prime outside S to the discriminants/leading coefficients. Apply the preceding count to G. For sufficiently large u its values are positive and greater than k.

## 7. Exact prime-power barrier from the same digit decomposition

Let n>k, 0<=i<=k, p prime, a=v_p(n-i)>0, and suppose p^a>2k. Set

    e = v_p(i! (k-i)!),
    c = v_p(B(i)),
    m = (n-i)/p^a.

Then exactly

    v_p(P_k(n)) = a+e,
    v_p(B(n)) = c+v_p(B(m)).                              (7.1)

For the first identity, all other factors n-j have valuation v_p(i-j), because |i-j|<p^a. For the second, the low a digits of n are the digits of i, and 2i<p^a prevents a carry across the block boundary. The high block is m.

Since the number of carries in m+m is at most floor(log_p(2m)), a witness necessarily satisfies

    p^(a+e-c) <= 2m,

when a+e-c>=0, equivalently

    p^(2a+e-c) <= 2(n-i).

For p>2k, e=c=0, so every exact prime power p^a dividing one of the window factors must obey

    p^(2a) <= 2(n-i).

This is an elementary prime-power refinement of the familiar large-prime/small-prime barrier, not a claimed new priority result. It is compatible with, and stronger than, merely requiring all prime divisors <=sqrt(2n). Smooth blocks can fail because of exponents or because their high digits still do not carry.

## 8. Independent finite verification

`small_prime_counts.ts` uses two independent implementations: a carry-state dynamic program and brute enumeration of digit words/residues. Run with Bun. `small_prime_counts_results.json` records the result.

Observed run on 2026-11-29:

- 72 exact digit-count cases passed (p=3,5,7,11; lengths 1..4; multiple demands).
- 60 exact A_p(L) residue counts passed (L=2..5, every 0<=i<p/2).
- 24 repeated-root bound cases passed for F(t)=t^e+i, e=2,3,4, p not dividing e, L=2..4.
- 8,109 exact block decompositions (7.1) passed for 2<=n<=500, k<=8, six small primes.

Representative numerical constants (floating approximations, not certified interval bounds):

| J | S(J,1) | S(J,2) | S(J,4) |
|---|---:|---:|---:|
| 4 | 0.0478675930 | 0.2268577490 | 0.7652332660 |
| 6 | 0.0085795518 | 0.0583104868 | 0.3711632552 |
| 8 | 0.0016759150 | 0.0148022383 | 0.1582858514 |
| 12 | 0.0000730458 | 0.0009404985 | 0.0219639030 |
| 16 | 0.0000035086 | 0.0000592977 | 0.0024519330 |

The tests do not prove the asymptotic theorem. They check its exact finite counting ingredients and the separate digit-block identity. This asymptotic/counting theorem is not Lean formalized; the separate induction counterexample was checked as described in alternative_routes.md.

## 9. Sources and relation to known work

Kummer's carry interpretation and the standard large-prime obstruction are reviewed directly in Carl Pomerance, *Divisors of the middle binomial coefficient* (2015), author manuscript:
https://math.dartmouth.edu/~carlp/catalan5.pdf

The positive-density theorem for n^ell|B(n) is Ford-Konyagin; this note does not assume its difficult large-prime density machinery. Their Proposition 1 already discards small-prime failures for a single row in the linear parametrization. The present argument extends that kind of reduction through arbitrary fixed polynomial root branches and a full window, without claiming priority:
https://www.ford126.web.illinois.edu/wwwpapers/binomial.pdf

Balog-Wooley supplies arbitrarily long, arbitrarily relatively smooth blocks through sparse polynomial values. Section 11 uses the fixed-family form so the parameter-count theorem applies directly:
https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AD82FC41D44AEF6E34BB638E58D8AC8F/S1446788700001750a.pdf/on_strings_of_consecutive_integers_with_no_large_prime_factors.pdf

This note's small-prime count should be compared to the team's existing `MovingPrimeCounts` recurrence before any novelty or duplication claim. It makes the full valuation demand, polynomial branch multiplicities, rounding error, and prime summation explicit. The open step remains simultaneous control of the complementary moving primes in a family that supplies all consecutive window factors.

## 10. Sharpening by the number of irreducible factors (root suggestion, checked)

The coarse degree coefficient can be improved with an additional standard analytic input. Write

    product_{i=0}^k (F(X)-i) = c product_f f(X)^(e_f)

over Q, with distinct primitive irreducible nonconstant f. Affine substitution X=b+Mu preserves these irreducible factors and their multiplicities over Q.

For each such f let rho_f(p) be its number of roots modulo a good prime. The prime ideal theorem (equivalently, Chebotarev plus the average-fixed-points identity) gives

    sum_{p<=x} rho_f(p) ~ pi(x).

A primary-source statement of this exact mean-root fact appears in Rudnick-Zehavi, *On Cilleruelo's conjecture for the least common multiple of polynomial sequences*, section 5.1, pp. 13-14:
https://www.math.tau.ac.il/~rudnick/papers/RMI-2020-1234.pdf

For completeness, partial summation on the moving band a=T^(1/(j+1)), b=T^(1/j), with j fixed, gives

    sum_{a<p<=b} rho_f(p)/p -> log((j+1)/j).

To see that the o-term really disappears on such a band, write the cumulative root count as li(x)+o(x/log x), uniformly for x>=a as a tends to infinity. In the partial-summation integral the error is bounded by o(1) times integral_a^b dx/(x log x), whose value is the fixed number log((j+1)/j); the endpoint errors also vanish. No assertion of a full constant-term expansion for the cumulative harmonic sum is needed.

Keep rho_f(p), rather than replacing it by deg f, in the finite branch counts. The same dominated tail and rounding estimates still use the coarse degree bound and therefore remain valid. The fixed-band limits now give the sharper conclusion

    limsup small-prime failure proportion <= sum_f e_f S(J,e_f).  (10.1)

If all shifted fibers are squarefree, all e_f=1. With r distinct irreducible factors the bound is simply

    r S(J,1).

This refinement uses an unconditional theorem for each fixed polynomial; its constants are not uniform as F, its coefficient heights, or its degree vary with T. In particular it cannot be applied to a changing Balog-Wooley family without proving the needed uniformity. It also leaves the complementary large-prime range unresolved.

## 11. Joint smoothness and payment of a power-sized prime range

Combine the theorem with the parallel fixed-family Balog–Wooley construction in [bw-polynomial-parameter-gap.md](../analytic/bw-polynomial-parameter-gap.md). For every fixed width \(w\ge1\) and \(\varepsilon>0\), that construction supplies a fixed positive-leading integer polynomial \(F\) of degree \(D\) such that, for every sufficiently large positive parameter, all \(F(t),\ldots,F(t)-w+1\) have no prime divisor exceeding \(F(t)^\varepsilon\). Its shifted fibers are squarefree over \(\mathbb Q\): each is \(A t^D+b_i\), with \(A,b_i\ne0\). Distinct fibers are coprime because they differ by a nonzero constant.

It follows unconditionally that there exists \(\alpha>0\) and infinitely many \(n\) for which:

1. all \(w\) rows \(n,\ldots,n-w+1\) are \(n^\varepsilon\)-smooth;
2. for every prime \(p\le n^\alpha\),
   \[
   v_p\left(\prod_{i=0}^{w-1}(n-i)\right)
       \le v_p\binom{2n}{n}.
   \]

Here all prime-power demands are included. A completely explicit safe choice after \(F\) is fixed is
\[
J\ge2,\quad J2^J>16wD,\qquad \alpha=\frac1{2DJ}.
\]

**Proof.** Apply the fixed exceptional-prime correction to obtain \(G(u)=F(b+Mu)\). Affine substitution preserves the degree, squarefreeness, pairwise coprimality, and eventual smoothness statement. The basic coefficient \(wD\), with no root-average theorem needed, gives
\[
\limsup_{T\to\infty}\frac{\#\{\text{bad }u\le T\}}T
 \le wD S(J,1)\le\frac{4wD}{J2^J}<\frac14.
\]
Thus the upper half \([T/2,T]\) contains at least \((1/4-o(1))T\) good parameters. Since \(G(u)\ll T^D\) there and \(D\alpha<1/J\), eventually
\(G(u)^\alpha\le T^{1/J}\). Good parameters therefore satisfy the claimed cutoff. The polynomial is eventually strictly increasing, producing infinitely many distinct \(n\).

The sharper constant \(rS(J,1)\) can reduce \(J\), where \(r\) is the actual number of irreducible factors over \(\mathbb Q\) across all fibers. A displayed cyclotomic composition need not be irreducible, so its displayed factor count must not be substituted for \(r\) without proof.

All quantities \(F,D,b,M,J,\alpha\) are fixed before \(T\to\infty\). This is not positive natural density in \(n\), does not permit a degree growing with \(T\), and leaves the interval \((n^\alpha,n^\varepsilon]\) unpaid. For the known construction \(\alpha\) is much smaller than the requested smoothness exponent.
