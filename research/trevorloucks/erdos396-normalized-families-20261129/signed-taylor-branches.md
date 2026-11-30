# Exact signed Taylor branches and a positive-density obstruction

Research note, November 29, 2026. Written proofs and bounded exact diagnostics. These results characterize one small-cofactor branch; they do not solve or refute Erdős 396.

Let `B(n)=binom(2n,n)`. Let

    N(Y)=i+sum_{k=1}^D A_k Y^k in Z[Y],

where `i>=0`, `A_D>0`, and `D>=1`. Let `r` be the least index with `A_r!=0`. Define `b_k` for `1<=k<=D` by reading the coefficient signs from low degree to high degree:

- `b_k=1` if the most recent nonzero coefficient among `A_1,...,A_k` is negative;
- `b_k=0` if there has been none or if that most recent coefficient is positive.

Put `nu=sum_{k=1}^{D-1} b_k`. The leading positivity makes `b_D=0`.

## 1. Exact carry count for a sufficiently small cofactor

**Lemma.** Let `p` be an odd prime and `H` a positive integer. Suppose

    i <= (p-3)/2,
    |A_k| H^k <= (p-3)/2 for every k,
    p does not divide H A_r.

Then

    v_p B(N(Hp)) = nu,
    v_p(N(Hp)-i) = r.

**Proof.** The raw base-`p` coefficient at place `k` is `A_k H^k`. Converting this signed representation to canonical digits needs at most one borrow from the next position. A negative coefficient starts a borrow; a zero coefficient propagates it; a positive coefficient clears it. Hence the borrow after position `k` is exactly `b_k`, and the canonical digit is

    d_k = A_k H^k - b_(k-1) + p b_k,

with `b_0=0` and constant digit `d_0=i`.

If `b_k=0`, then `0<=d_k<=(p-3)/2`. If `b_k=1`, then `(p+1)/2<=d_k<=p-1`. Consequently, when the canonical number is doubled, a carry leaves position `k` exactly when `b_k=1`: an incoming carry cannot make a lower digit cross the threshold, and an upper digit carries regardless of its incoming carry. The top coefficient is positive and clears the final borrow; its digit is also below the threshold. Kummer gives the first identity. The term `A_r H^r p^r` and the unit hypothesis give the second. QED.

The number `N(Hp)` is positive under these assumptions: the signed-to-canonical calculation ends in a nonnegative top digit, and its first nonzero canonical digit is positive. In asymptotic applications positivity also follows directly from the positive leading coefficient.

If `nu<r`, every such parameter is a failing endpoint for a window containing offset `i`. If `nu>=r`, this prime's row demand is paid on this branch. Other primes are not covered.

## 2. Density theorem

**Theorem.** Let `F` be an integer polynomial of degree `D>=1` with positive leading coefficient. Suppose `a` is an integer, `F(a)=i>=0`, and the signed Taylor coefficients of `F(a+Y)` have `nu<r` as above. In every fixed arithmetic progression of the parameter, the set of positive `t` for which some prime satisfies

    v_p(F(t)-i) > v_p B(F(t))

has relative lower density at least

    log(1+1/D).

This is parameter density. It is not positive density of the endpoints `F(t)` when `D>1`.

### Proof on a dyadic interval

Fix `t=R mod L`, `L>=1`. For `T` large, use pairs

    t=a+Hp in (T/2,T],
    H <= c T^(1/(D+1)),

where `c>0` is a sufficiently small fixed constant depending on the coefficients. The prime interval is

    (T/2-a)/H < p <= (T-a)/H.

Choose `c` so small that all coefficient bounds in the lemma hold for large `T`, and, when `D=1`, also ensure `p>sqrt(T+|a|)`. For `D>=2` that last inequality holds automatically for large `T`. The finitely many primes dividing a nonzero coefficient or `L` are absent once `T` is large, and `H<p` ensures the unit hypothesis.

Each pair therefore produces a failure with exact demand `r` and exact payment `nu`. The map `(H,p)->t` is injective, since two distinct primes exceeding `sqrt(T+|a|)` cannot both divide `t-a`.

Put `d=gcd(R-a,L)` and `q=L/d`. The progression condition is possible exactly for `H=dK` with `gcd(K,q)=1`, and then prescribes the one invertible class

    p = ((R-a)/d) K^(-1) mod q.

The prime number theorem in this fixed modulus, uniformly for prime interval endpoints at least a fixed power of `T`, gives the count

    (1+o(1)) T/(2d phi(q))
      sum_{K<=c T^(1/(D+1))/d, gcd(K,q)=1}
          1/[K log(T/(dK))].

Partial summation of the harmonic sum over integers coprime to `q` yields

    sum ... = (phi(q)/q) log((D+1)/D) + o(1).

Thus the dyadic count is

    T/(2L) log(1+1/D) + o(T).

For any fixed number of preceding dyadic intervals, sum the same bound. Dividing by `T/L`, taking the lower limit, and then letting that fixed number tend to infinity proves the claimed relative lower density. QED.

The use of a fixed modulus is essential to the written proof. There is no uniform claim as the progression varies with `T`.

## 3. Nonnegative coefficients and completely real split fibers

If all nonconstant Taylor coefficients are nonnegative, then `nu=0<r`; this includes multiplicities `r>1`. Hence such a fiber has bad relative parameter density at least `log(1+1/D)` in every fixed progression.

In particular, suppose every root of `F(X)-i` is real and its largest root `a` is an integer. Expanding

    F(a+Y)-i = A_D product_j (Y+a-r_j)

shows that every Taylor coefficient is nonnegative. Thus this branch is an obstruction even for a completely split fiber. Rational nonintegral roots require a different denominator-phase analysis; this theorem does not discard that possibility.

The positive-density construction generalizes the `t^m-1` case in the previous research package, which itself credited @mv2sa's earlier fixed-cofactor observation. No priority claim is made here.

## 4. Explicit Chebyshev example

The attractive two-row factorization

    N(t)=(T_6(t)+1)/2=t^2(4t^2-3)^2,
    N(t)-1=(t^2-1)(4t^2-1)^2

has a fully split second row. Nevertheless

    N(1+Y)=1+18Y+105Y^2+224Y^3+216Y^4+96Y^5+16Y^6.

The theorem gives an unpaid prime in `N(t)-1` on relative lower parameter density at least `log(7/6)` in every fixed progression. Thus the factorization does not supply a deterministic all-parameter two-row construction. It does not exclude a successful subset.

The first row has a separate size obstruction. For `p>3` with `p^a` exactly dividing `4t^2-3`, one has `v_p N(t)=2a`. Successful divisibility would require `p^(4a)<=2N(t)`, so a sufficiently large prime-power component of that quadratic is automatically fatal. These are different obstructions.

## 5. A simple polynomial induction also has a bad branch

For positive integers `K,L,w`, consider

    F(t)=t+K [product_{j=0}^{w-1}(t-j)]^L.

It fixes each desired row offset. At `a=w-1`, however,

    F(a+Y)-a=Y+K [Y product_{d=1}^{w-1}(Y+d)]^L,

which has nonnegative coefficients. Its degree is `wL` (including the linear case), so it has the preceding obstruction of relative lower parameter density at least `log(1+1/(wL))`. This excludes a universal induction of this particular positive orientation. It does not exclude opposite orientations or other maps.

## Verification and source

`signed-taylor-checks.mjs` verifies the finite signed-digit lemma against independent Legendre floor counts and direct product valuations, and checks the Chebyshev expansions. The asymptotic argument is not established by that finite verification.

`CenteredResidueCarry.lean` separately formalizes the exact arithmetic bridge: a residue represented strictly between minus half and half the modulus carries exactly when its representative is negative, and the central-binomial valuation equals the number of negative centered representatives at the finite Kummer cuts. Both exports compiled in Lean 4.33.1 with warnings as errors and used only `propext`, `Classical.choice`, and `Quot.sound`. The Taylor coefficient estimates and the density argument above are not represented as Lean proofs. Reproduction is `bun verify-centered-residue.ts /path/to/prepared/formal-conjectures --record`, with the existing toolchain on PATH; the script installs nothing. Pins, source hashes, and axiom audits are in `centered-residue-lean-receipt.json`.

External input: fixed-modulus prime number theorem, for example Kiran Kedlaya's *Analytic Number Theory*, Theorem 4.12, https://kskedlaya.org/ant/chap-primes-in-ap.html . The signed-digit argument itself is elementary Kummer arithmetic.
