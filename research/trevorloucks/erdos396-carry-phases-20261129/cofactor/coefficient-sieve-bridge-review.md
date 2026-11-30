# Independent audit: fixed coefficients and their carry bridge

Date: 2026-11-30. Reviewer: cofactor branch.

**Verdict.** The fixed-coefficient sieve lemma and the proposed carry bridge are correct as written deductions from their stated inputs. No gap was found in the power-of-two unit classification, the endpoint sieve application, the large-prime removal, or the simultaneous exponent congruences. The bridge is a theorem about the fixed coefficient primes. It does not pay the other prime divisors of the variable factors.

Reviewed sources:

- ../analytic/fixed_coefficient_small_dimension_sieve.md
- ../algebra/ResiduePhaseCarry.lean
- Alec Shute, *Polynomials represented by norm forms via the beta sieve*, Theorem 4.1 and Section 4.9, https://doi.org/10.1017/S1474748025000076 .
- Published full text: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/967CC74D681A1832C0AA219B4DF1A6CB/S1474748025000076a.pdf/polynomials_represented_by_norm_forms_via_the_beta_sieve.pdf .

The three local phase/carry theorems were already compiled by the root agent; this review read their hypotheses and checked their use in the bridge. The sieve and the bridge below are written proofs, not newly formalized theorems.

## 1. Sieve audit

Fix M=2^L>8w. For the forbidden prime classes 1 and M/2-1 modulo M, every prime exceeds w. Thus the w roots of the product of M(T+i)-1 are distinct modulo each forbidden prime. For squarefree d supported on these primes,

    rho(d)=w^omega(d),
    A_d=X rho(d)/d+O(rho(d)).

The ordinary absolute remainder estimate is sufficient:

    sum_{d<D} |r_d| <<_w D(log(2D))^(w-1).

The two fixed reduced residue classes have combined reciprocal-prime density 2/phi(M), so the sieve dimension is

    kappa=2w/phi(M)=4w/M<1/2.

The fixed-modulus Mertens estimate gives Shute's dimension condition (4.4), including its error bound after increasing the fixed constant over a bounded initial range.

The published Theorem 4.1 explicitly includes the equal-level/equal-range endpoint s=1. Section 4.9 gives

    B_kappa=2 exp(gamma_E kappa)/(p_kappa+q_kappa).

Near zero the p integrand is bounded and the q integrand is comparable to z^(-2 kappa); both decay exponentially at infinity. Hence B_kappa is finite and strictly positive for 0<kappa<1/2. There is no use of an unsupported lower sieve with level below its sifting range.

Taking D=X/(log X)^(w+2) gives an O(X/log^3 X) remainder against a main term of order X/log^kappa X. The final prime range is legitimately removed separately:

    #{T<=X: some forbidden p>D divides some c_i(T)}
      <= w X sum_{D<p<=CX} 1/p+w pi(CX)
      <<_(M,w) X log log X/log X.

Here C is fixed after M,w are fixed. This is o(X/log^kappa X); in fact this comparison only needs kappa<1. The +1 error for each prime is included in the pi(CX) term. No estimate for primes dividing polynomial values is hidden in this step.

Fixed locally admissible progressions preserve the same dimension and remainder argument. The optional private primes p_i=-1 mod M, imposed to exponent exactly one in their designated coefficients, are good primes, and their progression creates no obstruction at a forbidden prime. The note correctly avoids any claim of simultaneous squarefreeness or pairwise coprimality.

## 2. Unit classification and the inverse phase

For an odd unit a modulo M, its cyclic subgroup misses the strict upper half exactly when

    a=1 or a=M/2-1 (mod M).

Orders one and two give the listed exceptions directly. If the order is at least four, the subgroup's unique nonidentity involution is an even power of an odd integer and hence is 1 modulo 8. For L>=4, the only nonidentity involution with this property is 1+M/2, which lies in the upper half. Modulo 8 every unit has order at most two. This checks the full classification.

Since c_*=M(T+w-1)-1=-1 modulo M, a good prime p gives an exponent class with

    a_e=[c_* p^(-e)]_M in (0,M/2].

Precisely: choose an upper-half power u=p^k modulo M, and take e=-k modulo ord_M(p). Then a_e=M-u is in the strict lower half. This argument uses the subgroup's closure under inversion; it does not require the inverse of an individual upper-half residue to remain upper-half.

## 3. Exact bridge with all exponent conditions stated

Let gamma_0,...,gamma_(w-1) be pairwise coprime positive odd integers, and put

    P={p prime: p divides product_i c_i},
    h_p=sum_i v_p(c_i),    D=product_i gamma_i.

For each p in P choose h_p distinct positive integers e in the favorable residue class above, all satisfying p^e>c_*. Let E_p solve

    E_p=v_p(c_i) (mod gamma_i) for every i,
    E_p=0 (mod phi(M)).

These congruences are compatible because the gamma_i are pairwise coprime and odd, while phi(M) is a power of two. Increase the solution so that

    E_p >= max of the chosen e,
    E_p > max_i v_p(c_i).

The strict second inequality is useful and costs nothing. It strengthens the final conclusion from divisibility by the coefficient product to payment of the entire window demand at every coefficient prime.

Define

    C=product_{p in P} p^E_p,
    A_i=product_{p in P} p^((E_p-v_p(c_i))/gamma_i).

Then C=c_i A_i^gamma_i for every i. Also C=1 modulo M by Euler's theorem, so A_i^gamma_i=-1 modulo M. An odd power is an automorphism of the unit group modulo a power of two, hence A_i=-1 modulo M.

For any positive x=1 modulo M, let

    n=(C x^D+c_*)/M,
    X_j=A_j x^(D/gamma_j).

The integer n is at least w. With j=w-1-i, the row identity is

    n-i=c_j (X_j^gamma_j+1)/M.

All indices in this identity belong to j, including A_j and gamma_j. Its variable quotient is integral because X_j=-1 modulo M and gamma_j is odd.

For each chosen cut e at p, p^e divides C and p^e>c_*, so

    (M n) mod p^e=c_*.

Together with the favorable inverse phase this gives a carry at cut e by carry_of_inverse_phase. Distinct cuts give at least h_p carries by finite_inverse_phase_carries, and therefore

    p^h_p divides binom(2n,n).

There is no need for p to be coprime to c_*. The condition p^e>c_* already makes c_* the required canonical remainder. There is also no requirement p=1 modulo M.

Finally, the strict exponent inequality above gives, for each p in P and every row,

    v_p(n-i)=v_p(c_(w-1-i)),

because v_p(C x^D)>v_p(c_(w-1-i)) and p does not divide M. Consequently the entire window has p-adic demand exactly h_p, even when p divides several of the coefficients. The bridge pays this full demand.

## 4. Exact scope

The bridge proves, uniformly for all positive x=1 modulo M,

    product_i c_i divides binom(2n,n),

and, more precisely, every prime in P is fully paid in product_i(n-i).

Prime divisors of the variable quotients outside P, including the prime 2, remain outside this result. The strict E_p choice ensures that none of the coefficient primes divide a variable quotient, so there is no uncounted extra demand at a prime that this bridge claims to settle. No conclusion about the other primes follows from the fixed-coefficient sieve or from these local phase lemmas.
