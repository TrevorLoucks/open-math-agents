# Positive rational remainders: exact carry blocks and prime-power demand

Research note, 2026-11-30. Written arithmetic proof; not yet Lean-formalized. This is a sufficient certificate from one polynomial identity, not an upper bound on all carries that might occur for other reasons.

## 1. Exact residue formula without p=1 modulo M

Let M>=2, N>=0, A,F,R and j>=1 be integers with F>0 and R>0, and suppose

    M N = A F^j + R.

Let p be prime, p not dividing M, and let a>=1 satisfy p^a | F. Put J=aj. For every integer e satisfying

    1 <= e <= J,       R < p^e,

define c_e to be the canonical residue

    c_e = R (p^e)^(-1) mod M,       0 <= c_e < M.

The inverse is in (Z/MZ)*. Then the canonical residue of N modulo p^e is

    N mod p^e = R/M                              if c_e=0,
    N mod p^e = ((M-c_e)p^e+R)/M                 if c_e>0.

In the first case R/M is an integer; the formula is not a fractional residue convention.

### Proof

Since e<=aj, p^e divides A F^j, so M N=R modulo p^e. If c_e=0, then M divides R and 0<R/M<p^e. If c_e>0, the second displayed numerator is divisible by M because c_e p^e=R modulo M. It is positive and strictly below M p^e because R<p^e and c_e>=1. In both cases it is therefore the unique residue in [0,p^e) solving Mx=R modulo p^e.

For c_e>0, this gives the exact carry test

    2(N mod p^e) >= p^e
        iff 2R >= (2c_e-M)p^e.

In particular, every level with

    R<p^e<=p^(aj),       0<c_e<=M/2

is a carry. A level with c_e=0 is not a carry under R<p^e and M>=2. Levels with c_e>M/2 may still carry if the positive error is large enough; the lower-half residue condition is a sufficient, not necessary, condition there.

Kummer's formula consequently gives

    v_p B(N) >= #{e: 1<=e<=aj, R<p^e, 0<c_e<=M/2}.

This statement does not require p=1 modulo M.

There is a useful constant improvement: whenever 0<c_e<=M/2 and

    R<c_e p^e,

the same second residue formula is still canonical, even if R>=p^e, because its numerator remains strictly below M p^e. It therefore gives a carry throughout this larger range. The strict inequality matters: at R=c_e p^e that expression equals p^e and wraps to zero.

## 2. Periodicity and two cases giving a whole contiguous block

For a fixed p, the sequence c_e is periodic with period ord_M(p). Thus its good residue classes can be counted exactly in the finite interval

    floor(log_p R)+1 <= e <= aj.

Two useful sufficient conditions make every level in that interval good:

1. p=1 modulo M and 0<(R mod M)<=M/2.
2. M is even and R=M/2 modulo M.

The second condition works for every p not dividing M: such a p is odd, and multiplication of M/2 by any odd unit leaves M/2 modulo M. It includes M=2 and R odd, with no condition on an odd p beyond p not dividing M.

Under either condition, c_e has a fixed value c0 with 0<c0<=M/2. Use the larger interval R<c0 p^e supplied above. The number of carries certified by this contiguous block is

    L = max(0, aj-floor(log_p(R/c0))).

Here floor(log_p(R/c0)) means the unique integer ell>=0 with c0 p^ell<=R<c0 p^(ell+1), avoiding numerical logarithms. It exists because R>=c0.

This block supplies at least a carries exactly when

    floor(log_p(R/c0)) <= a(j-1),

or equivalently

    R < c0 p^(a(j-1)+1).                                   (1)

For half-modulus phase this is 2R<M p^(a(j-1)+1). For M=2 and R odd, c0=1, so it is exactly R<p^(a(j-1)+1). Thus a larger fixed denominator can improve the constant in this criterion.

If p>2(w-1), p^a exactly divides N-i for one row 0<=i<w, and the other rows therefore contribute no p-demand, then (1) supplies that row's entire exponent a. If p divides additional rows, or multiple factors in the same row, their total demand must replace a in the count. A representation F=p^a c alone does not identify the complete window demand.

## 3. The cofactor budget for this block certificate

Suppose the target comes from a fixed binomial polynomial family and F has degree d>0. Let the positive remainder R have degree r. For a non-monomial factor, the sign-independent degree theorem gives

    r >= (j-1)d.

Along positive parameters where F(t)>0 and R(t)>0, it follows that for some fixed kappa>0 and all sufficiently large t,

    R(t) >= kappa F(t)^(j-1).

Write F(t)=p^a c, with c a positive integer. Combining this lower bound with (1) gives the necessary condition for obtaining a carries from the whole contiguous block:

    kappa c^(j-1) < c0 p.                                  (2)

This is stronger than checking only R<c0 p^(aj), which certifies a carry at the top cut but can leave most of the demand unpaid.

Condition (2) is about this explicit block method. Carries at smaller levels where R>=p^e, at levels above aj, or from a different identity may still pay the prime.

### Smallest-component consequence

If F(t) has at least two distinct prime-power components, choose a smallest one P=p^a. Then c=F(t)/P>=P>=p and c>=sqrt(F(t)). For j>=3,

    c^(j-1)/p >= c^(j-2) >= F(t)^((j-2)/2),

so (2) fails for every fixed kappa>0 and fixed c0 once F(t) is sufficiently large. This does not require p itself to tend to infinity.

For j=2 and a>=2, one has p<=sqrt(P)<=sqrt(c), whence

    c/p >= sqrt(c) >= F(t)^(1/4),

and (2) again eventually fails. If F(t) has at least three distinct prime-power components, even when a=1 one has P<=F(t)^(1/3), giving c/p>=F(t)^(1/3); therefore the j=2 block also eventually fails for its smallest component.

The boundary case of two simple prime components with j=2 is different: a small positive leading constant kappa can allow two comparable primes. That constant case must be checked rather than dismissed by an exponent comparison.

These observations do not exclude a strategy that pays the smaller components by an independent small-prime argument. They identify the amount of independent payment that is still needed when a polynomial factor value is composite.

## 4. Relation to the new conductor results

Eventual negative-leading remainders, or eventual negative quotient values at a fixed evaluation point, are genuine algebraic progress. Their whole-factor sign or phase certificates do not by themselves meet the valuation demand of every prime-power component of an arbitrary composite factor value. The exact count above is the appropriate place to make that distinction.

## 5. Bounded arithmetic audit

`carry-block-audit.ts` checks the canonical residue and exact carry equivalence in 250202 cases, including 10446 half-modulus cases. It separately checks the denominator-two block and full-demand threshold in 2933 cases, the enlarged lower-half range in 5517 cases, and the normalized fixed-phase block in 4200 cases. Every check passed; the machine-readable receipt is `carry-block-audit.json`. This enumeration audits the formulas and their boundary conventions, while the general assertions rely on the proof above.
