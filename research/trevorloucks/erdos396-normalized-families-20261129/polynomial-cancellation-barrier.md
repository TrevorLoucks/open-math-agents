# A barrier to polynomial coprimality reductions for Erdős 396

Research note, November 29, 2026. Written elementary proof; not Lean formalized. This is a limitation of a specified method, not a disproof of Erdős 396.

Put `B(n)=binom(2n,n)` and `W_w(X)=product_{0<=i<w}(X-i)`.

## 1. A universal polynomial multiplier must contain the target product

**Theorem.** Fix integers `w>=1`, `L>=1`, and `r`. Suppose `P` is an integer polynomial and

    W_w(n) divides B(n) P(n)

for every sufficiently large positive integer `n` with `n=r mod L`. Then `W_w(X)` divides `P(X)` in `Z[X]`.

**Proof.** Fix an offset `0<=i<w`. For every sufficiently large prime `p` not dividing `L`, choose the representative `1<=h<=L` satisfying

    h p = r-i mod L.

This is possible because `p` is a unit modulo `L`; the representative `L` is used for residue zero. Let `n=i+h p`. Then `n=r mod L`, and `n` tends to infinity as `p` tends to infinity. For `p>2 max(L,w)` its base-`p` digits are exactly `(i,h)`, both smaller than `p/2`. Doubling has no carries, so Kummer's theorem gives `v_p B(n)=0`.

On the other hand `p` divides the factor `n-i` of `W_w(n)`. The assumed divisibility forces `p|P(n)`. Reduction modulo `p` gives `p|P(i)`. This holds for every sufficiently large prime outside a fixed finite set, so the fixed integer `P(i)` is zero. All offsets `0,...,w-1` are therefore roots of `P`. Successive division by the monic factors `X-i` takes place over `Z`, proving the assertion. No theorem about primes in progressions is needed. QED.

The same argument works for a rational polynomial that is integer-valued on the progression: clear a fixed denominator and omit its finitely many prime divisors. The conclusion is divisibility in `Q[X]`.

## 2. Adding a polynomial auxiliary parameter does not avoid the obstruction

**Corollary.** Let `Q(X,Y)` be in `Z[X,Y]`. Suppose `H(n)` tends to infinity along `n=r mod L`, and for every sufficiently large such `n` one has

    W_w(n) divides B(n) Q(n,t) for every integer 1<=t<=H(n).

Then `W_w(X)` divides `Q(X,Y)` in `Z[X,Y]`.

Fix any positive integer `t`. Eventually `t<=H(n)`, so the theorem applied to `P_t(X)=Q(X,t)` yields `Q(i,t)=0` for each `i<w`. Since this holds for every positive integer `t`, the polynomial `Q(i,Y)` is identically zero. Division by the monic linear factors in `X` now proves the claim.

In particular the prospective universal multiplier is divisible by the full target at every integer input. Requiring `gcd(W_w(n),Q(n,t))=1` cannot produce a nontrivial large witness. This covers universal polynomial cancellation identities, including ones stated only on a fixed progression and with a growing permitted range for an auxiliary variable.

It does not cover identities valid only on a nontrivial nonlinear subfamily, nonpolynomial multipliers, or a cancellation argument whose validity already imposes additional arithmetic conditions on the chosen pair `(n,t)`.

## 3. Audit of the related Erdős–Straus identity

The October 2026 Hexagon preprint *Small witnesses for eventual Erdős–Straus binomial divisibility* uses the correct factorial identity

    binom(m+k,k) binom(m,n)
      = binom(n+k,n) binom(m+k,n+k).

For fixed `n` and prescribed large `m`, it chooses `k` so that `binom(n+k,n)` is coprime to `binom(m,n)`. Then Euclid's lemma gives the desired divisibility. The multiplier and prospective divisor depend on different free variables.

The PDF explicitly states that this does **not** resolve Erdős problem 389: that problem is the boundary specialization `m=n+k`, where the needed freedom disappears. The paper also does not claim Erdős 396. The limited human-checking provenance is stated on its landing page.

After central specialization `m=k=N`, the identity is

    B(N) binom(N,w) = binom(N+w,w) binom(2N,N+w).

Its prospective divisor is a rising product. Reversing it to ask for the falling product does not preserve the coprimality criterion. The theorem above explains why a universal polynomial multiplier cannot repair this by a direct coprimality sieve.

## 4. Scope of two other references

Harborth's 1979 theorem concerns almost all entries `binom(m,k)` in the whole Pascal triangle. It does not control the central diagonal, which is a vanishing fraction of the triangle.

Pomerance's 2026 Theorem 1 gives density-one divisibility by the rising product `(m+1)...(m+k)` for `k<=eta log m`, `eta<1/log 4`. It does not give the corresponding falling product. Indeed

    B(m+w)/B(m) = 2^w product_{j=1}^w (2m+2j-1) / product_{j=1}^w (m+j).

For a prime `p>2w` dividing one of the rising factors, none of the displayed odd factors is divisible by `p`. Moving the endpoint from `m` to `m+w` therefore loses exactly the valuation of that rising factor. Two copies would be needed before this shift supplies the one-copy falling demand. This is the same second-order difficulty discussed through the governor set in Pomerance's earlier paper.

## Sources

- Kummer valuation/carry formulation: Carl Pomerance, *Divisors of the middle binomial coefficient*, author manuscript https://math.dartmouth.edu/~carlp/catalan5.pdf , Section 3.
- Kripner, Rozhoň, Šámal, Šindelář, Zámečník, *Small witnesses for eventual Erdős–Straus binomial divisibility*, https://hexagonmath.org/pdf/2610.00239v1 , Sections 1.3, 1.4, 2.1. This note uses only the elementary displayed identity and the explicitly stated scope, not the preprint's existence theorem.
- Carl Pomerance, *Remarks on the middle binomial coefficient*, Integers 26 (2026), A47, https://math.colgate.edu/~integers/aa47/aa47.pdf . Author version https://math.dartmouth.edu/~carlp/binomint.pdf .
- Heiko Harborth, *Divisibility of binomial coefficients by m(m-1)...(m-h+1)*, American Mathematical Monthly 86 (1979), 115–117, DOI https://doi.org/10.1080/00029890.1979.11994746 .

The polynomial obstruction is derived in this note; no literature-priority claim is made.
