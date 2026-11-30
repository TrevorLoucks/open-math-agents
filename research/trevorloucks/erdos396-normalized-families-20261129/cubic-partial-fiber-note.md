# Bounded partial-fiber scout and a width-five algebraic seed

Status: exact algebra and bounded search only. This note proves no new carry-transfer theorem and makes no unconditional Erdős 396 claim. The frozen width-three carry proof and its optimized finite census are unchanged.

## 1. A cubic with five consecutive fibers of factor degree at most two

Put
\[
P(X)=X^3-31X,\qquad N(X)=\frac{P(X)+60}{30}.
\]
There are the exact identities
\[
\begin{aligned}
30N&=(X-4)(X^2+4X-15),\\
30(N-1)&=(X-5)(X-1)(X+6),\\
30(N-2)&=X(X^2-31),\\
30(N-3)&=(X+5)(X+1)(X-6),\\
30(N-4)&=(X+4)(X^2-4X-15).
\end{aligned}
\]
Thus two fibers split completely over the rationals; the remaining three consist of one linear and one irreducible quadratic factor. Their quadratic discriminants before normalization are 76, 124, and 76, respectively.

A particularly simple integral normalization is
\[
X=30t+1,\qquad n(t)=900t^3+90t^2-28t+1.
\]
It gives
\[
\begin{aligned}
n&=(10t-1)(90t^2+18t-1),\\
n-1&=2t(15t-2)(30t+7),\\
n-2&=(30t+1)(30t^2+2t-1),\\
n-3&=2(5t+1)(15t+1)(6t-1),\\
n-4&=(6t+1)(150t^2-10t-3).
\end{aligned}
\]
Every displayed nonconstant factor is primitive in \(\mathbb Z[t]\). The normalized quadratic discriminants are 684, 124, and 1900, all nonsquares. The source `cubic-width-five-seed-checks.ts` multiplies every identity exactly with BigInt arithmetic and checks all factor contents. These identities only supply an algebraic target: a quadratic-factor carry theorem for this cubic endpoint has not been established here.

## 2. Search for the more favorable three-split-plus-one-quadratic pattern

The requested bounded scout asks for three completely split cubic fibers whose constants form a nonconstant arithmetic progression, followed or preceded by a fourth fiber having a rational root. A rational root of a monic integral cubic is integral. It is therefore sufficient to search integral roots after the three split fibers have been normalized to centered integer roots.

For each height \(H\), the runner enumerates every sorted integer triple
\[
-H\le a\le b\le c\le H,\qquad a+b+c=0.
\]
It groups the triples by
\[
A=(a^2+b^2+c^2)/2,
\]
and records their products \(v=abc\). The associated cubic is
\[
(X-a)(X-b)(X-c)=X^3-AX-v.
\]
For each three-term arithmetic progression \(v,v+d,v+2d\), \(d>0\), it searches every integer root of the two adjacent cubics having products \(v-d\) and \(v+3d\). Negation of all roots treats the two orientations uniformly. Candidate witnesses, if any, are reduced by their common root scale and certified by exact BigInt multiplication.

### Why the fourth-root search is exhaustive at each height

The height bound and zero root sum imply \(A\le H^2\), and each product has absolute value at most \(H^3\). Hence an adjacent fourth product has absolute value at most \(2H^3\). If \(|y|>2H\), then
\[
|y^3-Ay|>6H^3,
\]
so such a \(y\) cannot be a fourth root. The runner searches all three monotonic branches of \(y^3-Ay\) in \([-2H,2H]\), with branch endpoints rounded inward or outward around \(\pm\sqrt{A/3}\). This covers every integer in the interval. Its comparisons are exact: all integer values at the stated maximum height are much smaller than the JavaScript exact-integer limit.

### Results and stopping point

The bounded stages were:

| Height | Enumerated triples | Groups with at least three split fibers | Split three-term APs | Adjacent-root searches | Witnesses |
|---:|---:|---:|---:|---:|---:|
| 128 | 8,321 | 926 | 49 | 98 | 0 |
| 512 | 131,585 | 17,173 | 281 | 562 | 0 |
| 2,000 | 2,002,001 | 276,547 | 1,436 | 2,872 | 0 |

All three stages were exhaustive at their stated height; none stopped early. At height 2,000 the fourth roots were searched throughout the sufficient range \([-4000,4000]\). The last run used about 200 MB RSS and took 253 ms on the connected Linux workstation. No search beyond height 2,000 was performed for this partial-fiber target.

All observed three-term progressions were symmetric around zero. This is a bounded observation, not a theorem that every rational three-fiber progression is symmetric. The negative result likewise does not exclude larger rational-root height, other polynomial degrees, fibers with a different split pattern, or other normalizations.

For completeness, any rational centered-root example can be scaled so its split roots become integers. Thus the enumeration searches a natural increasing family of rational examples, but its finite height restriction remains essential.

## 3. A necessary curve for the symmetric case

Suppose the three split fibers have products \(-C,0,C\), with \(C\ne0\). The middle split fiber forces \(A=s^2\) for some nonzero rational \(s\). If a fourth root \(y\) satisfies
\[
y^3-s^2y=2C,
\]
put \(u=y/s\). Complete splitting of \(X^3-s^2X-C\) forces its discriminant \(4s^6-27C^2\) to be a square. Consequently a rational point must lie on
\[
v^2=16-27u^2(u^2-1)^2,
\qquad u(u^2-1)\ne0.
\]
This is a necessary condition only; square discriminant alone does not establish complete splitting. The quotient coordinates \(x=2-3u^2\) and \(v\) satisfy
\[
v^2=x^3-3x+14.
\]
No rational-point classification is asserted here. This gives a concrete arithmetic reduction if that restricted direction is revisited.

## 4. Frozen bounded-search provenance

The files live beside this note in the agent's authorized research lane.

| File | SHA-256 |
|---|---|
| `cubic-partial-fiber-scout.ts` | `5fe3dd767f45d45d7fe0542462ea82348919ea5553e4576f793e2daeeee1d17e` |
| `cubic-partial-fiber-scout-128.json` | `bc8e89e045e62de21e29870e5c8bf7ca570908d5d746c3ed0351069033980ec5` |
| `cubic-partial-fiber-scout-512.json` | `0f17d7ee18772750748da87164ea5e74d6f2dad3dccbe4d8b3a3c4021abd0585` |
| `cubic-partial-fiber-scout-2000.json` | `ec101aa61949b8361820ef88668eed125fa3d8a9f2bfbf0defa36b32b8cc0f66` |

The receipt fields record counts, elapsed time, memory, examples of split three-fiber progressions, no witnesses, and the fact that the scan completed exhaustively at each height.
