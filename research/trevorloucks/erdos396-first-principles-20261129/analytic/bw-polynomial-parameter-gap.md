# A fixed smooth polynomial family, a growing-prime corollary, and the exact range gap

## Status

The polynomial construction and parameter-range estimates below are written mathematics, not Lean-checked theorems. The growing-prime corollary additionally uses the written theorem in ../fresh/moving_prime_reduction.md, independently reviewed by the root researcher. It is an unconditional partial result toward Erdős #396; it does not pay all prime divisors of the window.

For every fixed window width w and every epsilon > 0, one can put the entire window inside an explicit polynomial family whose rows are n^epsilon-smooth for every sufficiently large parameter. The small-prime counting theorem therefore applies to the same family. This avoids any assumption that a thin Balog–Wooley sequence meets an unrelated positive-density set.

## 1. Construction for every parameter

Fix w >= 1, B >= 2, and epsilon > 0. Put

    M = w! product_{p <= B} p,    b_i = M-i  (1 <= i <= w).

Then M>w and every b_i is positive. Choose pairwise coprime odd squarefree integers gamma_i >= 3 such that

    phi(gamma_i)/gamma_i < epsilon/2.

This is possible: after deleting any finite set of odd primes, the Euler product over the remaining primes still tends to zero, so finite disjoint blocks can be chosen successively. Let

    Gamma = product_i gamma_i,    Gamma_i = Gamma/gamma_i.

Choose positive multiples lambda_i and mu_i of Gamma_i with

    lambda_i = -1 (mod gamma_i),    mu_i = 1 (mod gamma_i).

The Chinese remainder step is possible because gcd(Gamma_i,gamma_i)=1. Define

    C = M^(sum_i lambda_i) product_i b_i^mu_i,
    F(t) = M C t^Gamma + M-1.

For each i, the integer M C/b_i is a gamma_i-th power. In fact, the exponent of M is 1+sum_j lambda_j, divisible by gamma_i; the exponent of b_i is mu_i-1, divisible by gamma_i and nonnegative; all other exponents mu_j are divisible by gamma_i. This argument remains valid when the displayed integer bases share prime factors.

Write M C/b_i = c_i^gamma_i and z_i(t)=c_i t^Gamma_i. The exact factorization is

    F(t)-(i-1) = b_i (z_i(t)^gamma_i+1)
               = b_i product_{d | gamma_i} Phi_(2d)(z_i(t)).

Because gamma_i is odd, these are precisely the plus-cyclotomic factors. Their degrees in t are Gamma_i phi(d), at most

    D_i = Gamma_i phi(gamma_i)
        = Gamma phi(gamma_i)/gamma_i < epsilon Gamma/2.

Every prime factor of a displayed positive value is bounded by that value. Thus, with D_max=max_i D_i, all primes in the window are O(t^D_max). Since F(t) is asymptotic to M C t^Gamma, every row is F(t)^epsilon-smooth for all sufficiently large positive integers t.

This is the fixed-exponent algebra behind the Balog–Wooley smoothing construction, stated here directly and proved explicitly. The stronger published theorem lets its exponent data vary to obtain n^o(1)-smooth sequences:

A. Balog and T. D. Wooley, “On strings of consecutive integers with no large prime factors,” Theorem 2 and its proof:
https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf

## 2. Local carries and separability

The family has F(t)+1 divisible by M. For p<=B, put a=v_p(w!), so v_p(M)=a+1. For 1<=i<=w,

    v_p(F(t)+1-i)=v_p(i),

because v_p(i)<=a<v_p(F(t)+1). Consequently the full window demand is exactly a. At each of the a+1 levels r<=a+1, F(t) mod p^r=p^r-1, so its central binomial coefficient has at least a+1 carries. Every fixed p<=B is paid with at least one extra carry, for every t.

Each shifted fiber F(t)-j, 0<=j<w, is squarefree over Q. Its derivative can vanish only at t=0, whereas its constant term is M-1-j>=M-w>0. Distinct fibers differ by a nonzero constant, so are coprime over Q. A nonconstant affine parameter substitution preserves these statements and preserves degree Gamma.

## 3. Growing-prime corollary

Let r be the actual number of irreducible factors over Q of

    product_{j=0}^{w-1} (F(t)-j).

Choose an integer J>=2 so large that

    r S(J,1) < 1/4,

where S(J,1) is the convergent failure sum defined in ../fresh/moving_prime_reduction.md. The bound S(J,1)<=4/(J 2^J) guarantees such J.

That theorem first makes a fixed affine parameter substitution G(u)=F(b+L u) which pays the finite exceptional primes. It then gives

    limsup_{T -> infinity} (1/T) #
      {u<=T : some p<=T^(1/J) has unpaid full window valuation}
      <= r S(J,1) < 1/4.

The interval T/2<=u<=T therefore contains at least (1/4-o(1))T good parameters. For every fixed

    0 < alpha < 1/(Gamma J),

we have G(u)^alpha < T^(1/J) throughout this interval for sufficiently large T. The following conclusion is therefore valid:

For every fixed w and epsilon>0, there exists alpha>0 and infinitely many arbitrarily large n for which every n-j, 0<=j<w, is n^epsilon-smooth and

    v_p(product_{j=0}^{w-1}(n-j)) <= v_p(binomial(2n,n))
    for every prime p<=n^alpha.

The family is smooth before any density filtering. No intersection claim about two arbitrary thin sequences occurs. The corollary does not assert a useful numerical size for alpha.

## 4. Why the full factor bound does not enter the proved range

Every nonconstant factor has positive integer degree. Here gamma_i>=3, so

    D_i = Gamma_i phi(gamma_i) >= 2 Gamma_i >= 2.

The available largest-factor bound is t^(D_max+o(1)), whereas the counting theorem reaches t^(1/J), J>=2. No choice of the fixed exponents gamma_i can turn the displayed whole-factor bound into a bound <=t^(1/J). Relative to n, the gap is

    n^(1/(Gamma J)) < p <= n^(D_max/Gamma+o(1)).

Making phi(gamma_i)/gamma_i small helps relative to n, but simultaneously increases the degree Gamma of n as a function of its parameter. It never reverses the integer-degree inequality D_max>1/J.

This is a limitation of these proved bounds, not a theorem that every parameter must have an unpaid prime in the gap. A factor value can have much smaller prime factors than its degree bound, and large primes can pay their carries.

Replacing t by a product t_1...t_s in this construction merely composes the same polynomial with a product. After fixing all but one coordinate, the same integer-degree obstruction remains. This observation does not exclude a genuinely different multivariable construction or stronger averaging theorem. Allowing gamma_i or the coefficients to vary with T also leaves the scope of the existing fixed-polynomial theorem; its constants and finite exceptional sets were not proved uniform in that regime.

## 5. How much denominator mass remains above the cutoff

The degree mismatch can be quantified without a randomness assumption about carries.

Let P(u) be a fixed squarefree integer polynomial of total degree D, positive for large u, with r irreducible factors over Q. Suppose finitely many exceptional primes have been prepared by an affine progression so their valuations on P(u) are bounded independently of u. For any fixed 0<theta<1, put y=T^theta. Then

    sum_{u<=T} log(product_{p<=y} p^v_p(P(u)))
       <= (r theta+o(1)) T log T.

Proof: at a good prime p, let rho(p) be the number of roots of P modulo p. Hensel lifting gives rho(p) roots modulo every p^a. Since P(u)=O(T^D) for u<=T,

    sum_{u<=T} v_p(P(u))
       <= T rho(p)/(p-1)
          + O(rho(p) log(T)/log(p)).

After multiplication by log p and summation over p<=y, the rounding term is O(T^theta log T)=o(T log T), with constants depending on the fixed polynomial. The prime ideal theorem supplies

    sum_{p<=y} rho(p) log(p)/(p-1) = r log y+o(log y).

The finitely many prepared primes contribute O(T). This proves the estimate.

The exact mean-root input is stated in section 5.1 of Rudnick–Zehavi, “On Cilleruelo's conjecture for the least common multiple of polynomial sequences”:
https://www.math.tau.ac.il/~rudnick/papers/RMI-2020-1234.pdf

An elementary weaker version uses only rho(p)<=D and the usual weighted prime sum, giving D theta in place of r theta.

Since

    sum_{u<=T} log P(u) = (D+o(1)) T log T,

the total logarithmic mass at primes above T^theta is at least

    (D-r theta+o(1)) T log T.

In particular r<=D, so the cutoff theta<=1/2 leaves at least half the total mass above it on average. Also the upper density of parameters for which P(u) is wholly T^theta-smooth is at most r theta/D. To obtain this last statement, first restrict to delta T<=u<=T, where log P(u)=D log T+O_delta(1), and then let delta tend to zero.

For the simple cyclotomic example P(u)=u^105+1, D=105 and r=8. At theta=1/2, at most 4/105 of its total logarithmic prime-factor mass is captured by this small-prime range. This is not a lower bound on carry failures: large prime factors may already have carries. It measures precisely the additional arithmetic that a carry proof still needs.

## 6. Multiplicative order does not supply the missing carry theorem

The independently certified example in cyclotomic-order-obstruction.md has

    N=6^105+1,
    p=271613602977153099649378586566681,
    p | Phi_210(6),    ord_p(6)=210,
    v_p(N)=1,         v_p(binomial(2N,N))=0.

Every prime divisor of N is below sqrt(2N). Thus the strong order condition and the necessary smoothness condition can both hold while a prime is unpaid.

The quotient-sign calculation gives a more structural distinction. For Phi_210(X),

    (X^105+1)/Phi_210(X)^2
      = an integer polynomial + 3/X + O(1/X^2).

A sufficiently large prime divisor p=Phi_210(X)/m with m^2=o(X) is therefore unpaid. For Phi_30030(X) in X^15015+1, the first remainder coefficient is instead -5850/X, so some conductor choices produce a useful carry band at the top. Neither sign supplies uniform control of all the possible cofactors m.

The useful positive outcome of this avenue is the simultaneous smoothness-and-growing-prime corollary in Section 3. The remaining problem is carry control in the explicitly identified complementary range.
