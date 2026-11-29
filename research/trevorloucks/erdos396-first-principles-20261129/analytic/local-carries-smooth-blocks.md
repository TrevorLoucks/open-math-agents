# Smooth consecutive blocks with every fixed-prime carry condition paid

This is an unconditional mathematical corollary of Balog–Wooley (1998) and Kummer's theorem. It is not a formalization of Balog–Wooley in Lean. It does not settle Erdős 396 because the carry conditions at the remaining moving primes are not proved. No mathematical priority claim is made for this deduction.

## Statement

Fix a width w>=1, an integer prime cutoff B>=2, and a real ε>0. There are infinitely many integers n>=w such that:

1. Every prime divisor of every n−i, 0<=i<w, is at most n^ε.
2. For every prime p<=B,

   v_p(product_{0<=i<w}(n−i)) = v_p(w!) < v_p(binomial(2n,n)).

The strict inequality in (2) is intentional: the construction supplies at least one extra carry at every tested prime.

In fact, the same sequence (for fixed w,B) has the first property for every fixed ε>0 after discarding a finite prefix. Its prime-factor bound is n^o(1), with the o(1) quantified below.

## The primary theorem used

Balog and Wooley, *On strings of consecutive integers with no large prime factors* (1998), Theorem 2, printed page 2 of the author's seven-page manuscript:

For fixed t>=2 and arbitrary nonzero integers a_i,b_i (1<=i<=t), there is a strictly increasing sequence m for which m and all a_i m±b_i have no prime factor exceeding

    y(m) = exp(6 log(m)/(log_3(m))^(1/t)).

Here log_3 denotes the third iterated logarithm. Both signs are covered. The theorem has no coprimality, discriminant, or pairwise independence hypothesis. Its proof on printed pages 6–7 applies the preceding binomial construction to a_i² x²−b_i² and then factors that expression. We use only the positive-sign factors, which are positive in our application.

Primary source:
https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf

Theorem statement: PDF page index 1. Proof: PDF page indices 5–6.

## 1. A fixed congruence pays every prime up to B

Let

    Q_B = product_{p prime, p<=B} p,
    M = w! Q_B.

The product is finite and squarefree. Since B>=2, M>=2w!>w for every w>=1. Put

    n = M(m+1)−1.

Fix a prime p<=B and write a=v_p(w!), e=a+1. Because Q_B is squarefree and contains p, v_p(M)=e. Consequently p^e divides n+1. For j in {1,...,w}, j divides w!, and hence

    v_p(j) <= a < e <= v_p(n+1).

The valuation of a difference with unequal valuations is the smaller valuation. Therefore

    v_p(n+1−j)=v_p(j).

Multiplying the w rows, or adding their valuations, gives the exact demand

    v_p(product_{j=1}^w(n+1−j)) = sum_{j=1}^w v_p(j) = a.

On the supply side, for each 1<=r<=e,

    n mod p^r = p^r−1.

Since p^r>=2,

    2(n mod p^r)=2p^r−2 >=p^r.

Each such r contributes one carry to n+n in base p. Kummer's theorem thus gives

    v_p(binomial(2n,n)) >=e=a+1.

This argument holds for every positive integer m, once n>=w. It does not assume that the primes divide any particular row, and it pays the valuation of the entire product, not just its least common multiple.

## 2. The same progression contains very smooth full windows

Assume first w>=2 and apply Balog–Wooley Theorem 2 with t=w and

    a_j=M,  b_j=M−j,   1<=j<=w.

All coefficients are nonzero positive integers because M>w. Their positive-sign forms are precisely

    a_j m+b_j = M(m+1)−j = n+1−j.

Thus every row of the descending width-w window is y(m)-smooth along a strictly increasing sequence m. The fixed-prime carry proof from section 1 applies to every term of this same sequence.

For w=1, use t=2, including our desired form M m+M−1 and any extra form with nonzero coefficients, for example M m+M+1. This extra form does not affect the asserted conclusion.

For t=max(w,2),

    log y(m) / log n
      = 6/(log_3 m)^(1/t) · log m / log(M(m+1)−1)
      ->0.

Therefore y(m)<=n^ε for every fixed ε>0 and all sufficiently large sequence terms. The coefficients, modulus, and t are fixed before m tends to infinity. No quantitative bound uniform in w or B is asserted.

## 3. Combine with the divisor-box construction

Take ε=1/12 along the preceding sequence. Let

    Y=floor((3n/4)^(1/3)),
    C=floor(n^(1/12)).

For all sufficiently large n,

    Y^3+w <= n <= 2Y^3−w,
    C>=2,
    2C^3<=Y.

Every row n−i is at least Y^3 and C-smooth. The packing lemma in `cofinal-box-windows.md` supplies a_i,b_i,c_i<=Y with

    2Y² < a_i b_i c_i,  a_i b_i c_i | n−i.

Thus for every fixed width w, fixed B and arbitrarily large Y, there are exact divisor-box windows in the old sense that simultaneously satisfy the full-product carry inequalities at every prime <=B.

This combines the two previously separate ingredients without using a density or independence claim.

## 4. The remaining statement and its quantifiers

For any chosen w,B,ε, the only unpaid primes of the denominator lie in

    B < p <= n^ε.

We have proved the order of quantifiers

    for every fixed w,B,ε, there are infinitely many suitable n.

Erdős 396 requires a single n paying every prime divisor of its denominator. One cannot choose B or ε after seeing n, and the construction gives no bound n^ε<=B. Taking a diagonal sequence B→infinity merely moves the possible bad prime to larger values. Density-zero exceptional sets cannot be removed from this sparse sequence without an additional property of the sequence.

A genuine continuation would establish carry control for the remaining prime factors inside this same Balog–Wooley construction, or prove a weighted estimate relative to its parameter sequence. The theorem above isolates that moving-prime problem; it does not assume it away.
