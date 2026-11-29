# Pure cyclotomic lifting and the remaining disjoint-exponent gap

Date: 2026-11-29. Track: conditional first-principles reframe, bounded follow-up.

## Outcome and scope

There is an elementary infinite family of odd squarefree exponents g for which every cyclotomic factor of X^g+1 has a negative-leading Euclidean remainder at a fixed power of that factor. Starting from g=165, adjoining any new prime ell>3 phi(g) preserves the property. The top factor uses its square; every proper factor uses its cube.

This does not remove the first use of Hypothesis H in the Balog–Wooley/Carman construction. Every exponent in this family is divisible by 165. Within the existing common-coefficient power representation, a common divisor m>=3 for three equally spaced row exponents is incompatible with their three distinct positive progression coefficients. This follows from the theorem excluding three distinct rational mth powers in arithmetic progression. Thus the shared core is an actual obstruction to this particular representation, not merely an inconvenient choice of CRT moduli.

The construction below is a written algebraic proof supported by two independent exact finite calculations. It is not a Lean theorem, an unconditional Erdős #396 result, or a construction of arbitrarily many pairwise-coprime usable exponents. No priority claim is made.

## 1. Definitions and what a negative remainder supplies

For odd e, put

F_e(X)=Phi_{2e}(X), d_e=phi(e), N_e(X)=X^e+1,
Q_e(X)=N_e(X)/F_e(X), H_e(X)=rem(Q_e(X)^2,F_e(X)).

All these polynomials have integer coefficients, because F_e is monic and divides N_e. The convention e=1 gives F_1=X+1, d_1=1, Q_1=H_1=1.

If N_g=A F_e^j+R with deg R<j d_e and negative leading coefficient, then for all sufficiently large positive integers X,

0 < -R(X) < F_e(X)^j/2.

When q=F_e(X) is prime, the residue of N_g(X) modulo q^j is q^j+R(X)>q^j/2. Hence doubling N_g(X) has a base-q carry at level j. This conclusion concerns the polynomial numerator. Integrality of quotients after any additional normalization by a modulus M still belongs to the full BW construction; it is not supplied by a bare negative remainder.

## 2. A proper-factor criterion using a square complement

Suppose H_e is nonzero, h_e=deg H_e, and

lc(H_e)>0,  e<3d_e,  2d_e+h_e>e.                 (P_e)

For every odd s>=3, expansion around N_e gives

N_{es}=(N_e-1)^s+1
       =s N_e-binomial(s,2) N_e^2+N_e^3 W

for some W in Z[X]. As N_e=F_e Q_e,

rem(N_{es},F_e^3)
 =s N_e-binomial(s,2) F_e^2 H_e.

Both displayed summands have degree below 3d_e. The second has strictly larger degree, so the remainder has negative leading coefficient. This proves the proper-factor criterion without asymptotic or numerical assumptions beyond (P_e).

The criterion is sufficient, not necessary. Its failure does not prove that some other power of F_e cannot supply a carry.

## 3. Two lifting identities

Let ell be an odd prime not dividing e. The cyclotomic identity is

F_{e ell}(X)=F_e(X^ell)/F_e(X),

deg F_{e ell}=d_e(ell-1).

### 3.1 Negative remainder lifting

Suppose for some odd g divisible by e,

N_g=A F_e^j+R,  deg R<j d_e,  lc R<0.

Substitution gives the exact identity

N_{g ell}(X)
 =A(X^ell) F_e(X)^j F_{e ell}(X)^j+R(X^ell).

Thus R(X^ell) is the Euclidean remainder modulo F_{e ell}^j whenever

ell (j d_e-deg R)>j d_e.

Its leading coefficient is unchanged and remains negative. In particular ell>j d_e suffices, because the degree gap is a positive integer.

### 3.2 Positive square-complement lifting

The quotient identity is

Q_{e ell}(X)=Q_e(X^ell) F_e(X).

Write Q_e^2=S F_e+H_e. Then

Q_{e ell}(X)^2
 =S(X^ell) F_{e ell}(X) F_e(X)^3
  +H_e(X^ell) F_e(X)^2.

Consequently, if

ell(d_e-h_e)>3d_e,

then

H_{e ell}(X)=H_e(X^ell) F_e(X)^2.

This is an exact remainder identity: its right side has degree h_e ell+2d_e<d_e(ell-1). In particular its leading coefficient equals lc H_e. Moreover

2d_{e ell}+h_{e ell}=(2d_e+h_e)ell.

The inequality 2d_e+h_e>e is therefore preserved. The remaining inequality e ell<3d_e(ell-1) is equivalent to ell(3d_e-e)>3d_e. Since both d_e-h_e and 3d_e-e are positive integers, ell>3d_e preserves all of (P_e).

## 4. Verified seed and infinite shared-core family

For the eight divisors of 165 the finite data are:

| e | d_e | deg H_e | lc H_e | power j for N_165 | degree of remainder | leading coefficient |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 | 3 | 2 | -13530 |
| 3 | 2 | 1 | 3 | 3 | 5 | -4455 |
| 5 | 4 | 2 | 1 | 3 | 10 | -528 |
| 11 | 10 | 2 | 1 | 3 | 22 | -105 |
| 15 | 8 | 7 | 18 | 3 | 23 | -990 |
| 33 | 20 | 15 | 3 | 3 | 55 | -30 |
| 55 | 40 | 30 | 1 | 3 | 110 | -3 |
| 165 | 80 | 79 | 96 | 2 | 159 | -1 |

All eight satisfy (P_e). These seed facts are verified finite inputs, not unproved assumptions: both the reciprocal-series calculation (for e>1, with e=11 obtained directly from the prime formula) and the independent direct-division audit support them; the latter explicitly checks every row, including e=1 and e=11. The general induction in this report is a written proof whose hypotheses are exactly these verified seed facts. The proper-factor remainder entries follow directly from Section 2. For the top entry, phi(165)=80, and the Laurent quotient for N_165/F_165^2 stops after reciprocal-series index 5. Up to index 6,

F_165(x)^(-2)=(1+x)^2(1+x^3)^(-2)(1+x^5)^(-2) mod x^7,

whose coefficient of x^6 is -1. Therefore the square remainder has degree 159 and leading coefficient -1. Independent ordinary polynomial division confirms every entry in the table.

Now assume g is squarefree and odd, every e|g satisfies (P_e), and the top remainder rem(N_g,F_g^2) has negative leading coefficient. Adjoin any prime ell>3phi(g). Every divisor of g ell is either e or e ell for e|g. The old divisors retain (P_e); the new divisors acquire it by Section 3.2, since phi(e)<=phi(g). The top negative square remainder lifts by Section 3.1, since ell>2phi(g). Every proper divisor is then handled by Section 2.

Induction proves that

g=165 q_1 ... q_r,
q_i>3phi(165 q_1 ... q_{i-1}),

has the stated all-factor negative-remainder property, for arbitrary r and arbitrary prime choices meeting these inequalities. For example the first new prime may be 241. No large polynomial computation is needed for this conclusion.

## 5. Why retaining a common core obstructs the existing coefficient construction

Consider the standard common coefficient representation

C/c_i=u_i^{g_i},  u_i in Q_{>0},

for positive coefficients c_i in a nonconstant arithmetic progression. Equivalently the valuations must satisfy

v_p(C) congruent v_p(c_i) mod g_i

for every prime p and each row i. If m>=3 divides three row exponents, subtraction of these congruences forces each ratio c_i/c_j to be a rational mth power.

For three equally spaced rows, write c_i=c_0 t_i^m with positive rational t_i. The progression identity becomes

t_0^m+t_2^m=2t_1^m.

Clearing denominators and dividing out the gcd would give a nontrivial positive primitive solution to x^m+y^m=2z^m. Darmon and Merel's Main Theorem, part 1, excludes such solutions for every m>=3. In particular, the common factor 3 of all exponents in the family above already rules out three such rows. The case m=3 is classical; the cited primary source states the uniform theorem.

This does not rule out other coefficient ansatzes, non-power constructions, or isolated rows from the family. It does show that this lifting family cannot be inserted wholesale into the existing common-C power CRT mechanism for arbitrary width.

## 6. Necessary density and the prescribed coefficient problem

The top factor imposes a degree obstruction. If phi(g)>g/2 and q=F_g(X) is prime, then q^2>2N_g(X) for sufficiently large X. Since q divides N_g(X), there is no lower first-level carry and no higher carry. Thus the pure cyclotomic prime-value route needs

phi(g)<g/2.

For odd g equality is impossible. If every prime divisor of g is at least B, and r is the number of distinct prime divisors, then

log 2 < sum_{p|g} -log(1-1/p)
      <= sum_{p|g} 1/(p-1)
      <= r/(B-1).

Therefore r>(B-1)log 2. A family with arbitrarily large least prime factor must use an increasing number of prime factors, with enough total reciprocal mass. Merely adjoining widely separated large primes preserves an existing seed but does not provide a fresh seed above an arbitrary threshold.

For three distinct odd prime factors, phi(g)<g/2 leaves only g=105,165,195. Indeed a least prime at least 5 already makes the product ratio greater than 1/2; with least prime 3, a second prime at least 7 does the same; with 3 and 5 the last prime must be below 16. The exact top square-remainder leading coefficients are +3,-1,-4, respectively. Thus even within the three-factor degree range there is no uniform sign.

More generally put Psi_g=(x^g-1)/Phi_g(x)=sum a_i x^i, L=g-phi(g), and r=g-2phi(g)>=0. The coefficient controlling the first possible top remainder term is

[x^(r+1)] Phi_g(x)^(-2)
 =[x^(r+1)] Psi_g(x)^2
 =[x^(g-1)] Psi_g(x)^2
 =-sum_i a_i a_{i-phi(g)+1}.

The first equality uses r+1<g; the second uses reciprocity of Psi_g^2, since 2L-(r+1)=g-1; the last uses anti-reciprocity a_{L-i}=-a_i. The index r+1 is even for odd g, so passing from Phi_g(x) to Phi_{2g}(x)=Phi_g(-x) does not change this coefficient. A negative nonzero coefficient supplies the desired sign. If it vanishes, later reciprocal-series coefficients must be inspected.

This is a specific signed autocorrelation, not an arbitrary coefficient-realization problem. Uniform height bounds, coefficient convexity, or the ability to realize a chosen coefficient at some index do not by themselves control it. The proper divisors impose further simultaneous conditions. For example, the sufficient invariant H_e has negative leading coefficient at e=195 (degree 95, leading coefficient -558) and e=385 (degree 238, leading coefficient -6). The good top sign at 195 therefore does not supply the invariant needed for the lifting proof above; it does not imply the original all-factor property fails.

The bounded primary-source review found identities and coefficient results useful for the formulation, but no theorem establishing this prescribed autocorrelation sign together with all proper-factor signs for exponents of arbitrarily large least prime factor. That is the surviving gap. This is a report of the bounded review, not a claim that the literature contains no relevant result.

## 7. Source and computation record

Primary sources checked:

1. Pieter Moree, *Reciprocal cyclotomic polynomials*, arXiv:0709.1570 (2007), especially Section 2, Lemma 2. The polynomial Psi_g, its anti-reciprocity, the prime-extension identity, and periodicity of reciprocal cyclotomic coefficients are explicit there. Published under the title *Inverse cyclotomic polynomials*, Journal of Number Theory 129 (2009), 667–680. https://arxiv.org/pdf/0709.1570
2. Henri Darmon and Loic Merel, *Winding quotients and some variants of Fermat's Last Theorem*, Main Theorem, part 1. The author-hosted version explicitly states nonexistence of nontrivial primitive solutions of x^n+y^n=2z^n for n>=3. https://www.math.mcgill.ca/darmon/pub/Articles/Research/18.Merel/paper.pdf
3. Ben Carman's pinned exposition, which supplies the starting g=165 direction rather than a new seed claimed here: https://github.com/benthecarman/erdos-389-396-hypothesis-h/blob/e16ea877bb29654c3a0b05621089cc9612159905/PAPER_389_396.md

Files alongside this report:

- cyclotomic-extension.ts: exact truncated Mobius-product inverse series, bounded to 16 stated conductors, largest 15015.
- cyclotomic-extension.json: exact leading coefficients for the top square remainder and H_e. Completed job 07becb242a0e5bc51e54bf94720f536f, exit 0, 87 ms.
- cyclotomic-extension-audit.ts: independent construction of F_e by exact division of X^e+1 by its proper cyclotomic factors; direct Euclidean remainders. It does not reuse the inverse-series routine.
- cyclotomic-extension-audit.json: independent confirmation of all eight base rows and the two negative-H examples. Completed job 3e6f19d3c4c53caa41eb296f80ebfedc, exit 0, 79 ms.

The inverse-series H routine returns only the leading term: it scans the negative-power Laurent coefficients of N_e^2/F_e^3=Q_e^2/F_e from x^(-1) downward. Until the first nonzero coefficient, this equals the leading term of H_e/F_e; it does not incorrectly identify every Laurent coefficient with an individual coefficient of H_e.

No additional Lean build or package installation was used for this follow-up. The original periodic fixed-coefficient carry theorem and generalized composite-conductor report remain separate deliverables.

## Reproduction commands

From `/home/trevor/Work/left-to-solve/open-math-agents`:

```bash
bun .oma/research/first-principles-20261129/conditional/cyclotomic-extension.ts > .oma/research/first-principles-20261129/conditional/cyclotomic-extension.json
bun .oma/research/first-principles-20261129/conditional/cyclotomic-extension-audit.ts > .oma/research/first-principles-20261129/conditional/cyclotomic-extension-audit.json
```

The first command reproduces the fixed 16-conductor coefficient table. The second reproduces the eight exact base-conductor verifications and two failures of uniform H positivity. Neither command tests the infinite theorem by brute force; its general part is the two degree-controlled polynomial identities proved above.
