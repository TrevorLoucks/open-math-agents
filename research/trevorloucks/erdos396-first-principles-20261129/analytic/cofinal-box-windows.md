# Cofinal divisor-box windows from very smooth blocks

This is an ordinary mathematical deduction from the Balog–Wooley theorem, not a Lean formalization of that theorem and not a proof of Erdős 396. It establishes a true qualitative replacement for the nonemptiness part of the old overlap route. No priority claim is intended for the elementary packing argument.

## 1. Exact scope of the old reduction

The following repository modules were inspected:

- `reductions/Erdos396.erdos_396.R1.H2.R1.lean`: its H2 asks only for one width-18 witness. Its independent H3 asks for induction from width k+1 to k+2 for every k >=17.
- `reductions/Erdos396.erdos_396.R1.H2.R1.H2.R2.lean`: positive upper density of successful paired width-nine windows implies that H2, after removing a density-zero small-prime exceptional set.
- `reductions/Erdos396.erdos_396.R1.H2.R1.H2.R2.H2.R1.H2.R2.lean`: positive upper density of divisor-box nine-windows plus eventual positive-proportion overlap with the translate by nine implies the paired-window hypothesis.
- `reductions/Erdos396.erdos_396.R1.H2.R1.H2.R2.H2.R1.H2.R2.H1.R2.lean`: positive upper density of even-offset windows plus the uniformly false E_Y <= D A_Y is one proposed route to the nine-window density.

Consequently, repairing the latter fixed-width overlap hypothesis cannot by itself prove the all-width conjecture. Its root-facing conclusion is already known from the explicit width-18 witness. A useful new overlap argument must apply to arbitrary fixed width or yield a genuine extension operation.

## 2. Divisor packing lemma

Let B,Y,x be positive integers satisfying

1. B >=2;
2. 2 B^3 <= Y;
3. x >= Y^3;
4. every prime factor of x is at most B.

Then there are positive divisors a,b,c with a b c dividing x, each at most Y, and

    a b c > 2 Y^2.

No upper bound on x is needed for this packing assertion.

First prove a bounded-divisor lemma. If z >= Y and z is B-smooth, then z has a divisor d <= Y with d B > Y. Write z as a product of primes <=B and multiply successive factors until including the next factor would exceed Y. If the list is exhausted then d=z, so d=Y and dB>Y. Otherwise d times the next prime exceeds Y, hence dB>Y. The empty prefix causes no difficulty because every prime is <=B<=Y.

Apply this lemma to x, extracting a. The remaining quotient is at least Y^2 because a<=Y. Extract b from that quotient; the next quotient is at least Y because ab<=Y^2. Extract c from it. The three extractions are disjoint, so abc divides x. Multiplying the strict lower bounds gives

    abc B^3 > Y^3 >= 2 Y^2 B^3.

Cancel the positive factor B^3 to obtain abc>2Y^2.

This is also a lemma for any factorization into integers between 2 and B; primality is only needed to obtain such a factorization from smoothness.

If additionally x <=2Y^3, write x=abcd. The inequality abc>=2Y^2 then gives d<=Y. Thus the construction produces exactly the four-factor type that underlies the original divisor-box predicate.

## 3. Arbitrary-width cofinal nonemptiness

For fixed width w>=1 define

    P_Y(x) : there exist a,b,c<=Y with 2Y^2<=abc and abc|x,

and let A_(w,Y) count endpoints m in [Y^3+w,2Y^3-w] satisfying P_Y(m-i) for every 0<=i<w.

Balog and Wooley prove that, for each fixed u>1, infinitely many n have all of

    n+1,...,n+t(n),   t(n)=floor(log_4(n)/log(3u)),

n^(1/u)-smooth. Take u=12. Along their infinite sequence, t(n)>=w for all sufficiently large n. Put m=n+w and choose

    Y=floor((3m/4)^(1/3)).

Then, as m tends to infinity,

    Y^3=(3/4+o(1))m,

so eventually Y^3+w<=m<=2Y^3-w. In particular every row m-i is at least Y^3. All its prime factors are <=n^(1/12). With B=floor(n^(1/12)), eventually B>=2 and

    2B^3 <=2n^(1/4) <=Y,

because Y is asymptotic to (3/4)^(1/3)n^(1/3). The packing lemma applies separately to every row. Therefore A_(w,Y)>0 for arbitrarily large Y.

For w=9 this is the exact all-nine divisor-box count in the disproved overlap branch. For w=18 the analogous eighteen-row statement also follows. In particular, numerical vanishing A_Y=0 through 6144 cannot continue forever; the deduction provides no practical bound for the first nonzero scale.

## 4. What this does and does not repair

The established statement is

    for every w and J there is Y>=J with A_(w,Y)>0.

It does not give A_(w,Y)>=cY^3, even on a subsequence, and does not establish E_Y<=D A_Y eventually. Balog–Wooley explicitly describe their constructed set as exceedingly thin. Thus the existing density-zero removal of small-prime failures is not valid on that sparse set without a separate argument. Even the divisor-box certificate itself only eliminates large prime divisors; it does not pay the Kummer carry demands of the remaining primes.

A potentially useful route is consequently to retain the Balog–Wooley factorization and impose carry conditions within its parameters. Replacing their sparse sequence by an assumed positive-density smooth sequence would merely move the missing shifted correlation into another hypothesis.

## Primary sources

Antal Balog and Trevor D. Wooley, *On strings of consecutive integers with no large prime factors* (1998), Theorems 1 and 2; the paragraph following Theorem 1 explicitly contrasts their thin construction with positive-density results:
https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf

Repository reduction sources are pinned by the current research base commit 1ce2ae4d66808f10fd97e29c53f9f9388eade042.
