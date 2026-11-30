# The symmetric cubic obstruction: two elliptic quotients and the missing computation

Status: exact structural deduction and primary-source verification. No complete rational-point classification is claimed. This note is separate from the bounded scout and all frozen carry proofs.

## 1. The genus-two curve

The necessary curve from the symmetric three-split-fiber construction is
\[
\mathcal C:\quad v^2=16-27u^2(u^2-1)^2.
\]
The sextic has discriminant
\[
2^{22}3^{23}=394865111526801408\ne0,
\]
so its smooth projective model has genus two. It has the six evident rational points
\[
(0,\pm4),\qquad (1,\pm4),\qquad(-1,\pm4).
\]
There are no rational points at infinity, since the leading coefficient is \(-27\), a nonsquare in \(\mathbb Q\). These six are all points whose \(u\)-coordinate is an integer: for integer \(|u|\ge2\), the right side is negative. This does not classify nonintegral rational \(u\).

## 2. Both elliptic quotients have rank one

The involution \((u,v)\mapsto(-u,v)\) yields
\[
\phi_1:\mathcal C\longrightarrow E_1,\qquad
(u,v)\longmapsto(2-3u^2,v),
\]
where
\[
E_1:\quad y^2=x^3-3x+14.
\]
The other nonhyperelliptic involution gives, for \(u\ne0\),
\[
\phi_2:\mathcal C\longrightarrow E_2,\qquad
(u,v)\longmapsto\left(\frac{16}{u^2}-9,\frac{16v}{u^3}\right),
\]
where
\[
E_2:\quad Y^2=X^3+621X-594.
\]
This map extends over \(u=0\), sending both such points to the elliptic point at infinity.

The identities defining the maps follow by direct substitution. Their pullbacks of the invariant differentials are
\[
\phi_1^*\frac{dx}{2y}=-3u\frac{du}{v},\qquad
\phi_2^*\frac{dX}{2Y}=-\frac{du}{v}.
\]
They span the two-dimensional space of regular differentials on \(\mathcal C\). Consequently the induced homomorphism from its Jacobian to \(E_1\times E_2\) has full-dimensional image and finite kernel: it is a rational isogeny.

The primary LMFDB records identify

| Quotient | LMFDB label | Mordell–Weil group | Generator in the displayed short model |
|---|---|---|---|
| \(E_1\) | [648.b1](https://www.lmfdb.org/EllipticCurve/Q/648/b/1) | \(\mathbb Z\) | \((-1,4)\) |
| \(E_2\) | [162.a2](https://www.lmfdb.org/EllipticCurve/Q/162a2/) | \(\mathbb Z\) | \((39,288)\) |

For the second record the minimal equation is
\[
y_0^2+x_0y_0=x_0^3-x_0^2+39x_0-19;
\]
the change \(X=4x_0-1\), \(Y=8y_0+4x_0\) gives the displayed short model and sends its generator \((10,31)\) to \((39,288)\).

It follows that
\[
\operatorname{rank}\operatorname{Jac}(\mathcal C)(\mathbb Q)=2.
\]
The Jacobian conductor is \(648\cdot162=104976\). Neither quotient supplies a rank-zero shortcut, and the classical Chabauty condition \(\operatorname{rank}J<\operatorname{genus}\mathcal C\) fails.

As independent exact arithmetic checks, on \(E_1\) the point \(P=(2,4)\) has
\[
2P=\left(-\frac{175}{64},\frac{679}{512}\right).
\]
On \(E_2\), the point \(Q=(7,64)\) has
\[
2Q=(22,-154),\qquad
3Q=\left(\frac{40999}{225},\frac{8378432}{3375}\right).
\]
Thus both are nontorsion by the integral-coordinate conclusion of Nagell–Lutz. In terms of the generators above, \(P=-2(-1,4)\) and \(Q=-3(39,288)\).

## 3. An elementary restriction on denominators

Write \(u=a/b\), with \(a,b\in\mathbb Z\), \(b>0\), and \(\gcd(a,b)=1\). If \((u,v)\in\mathcal C(\mathbb Q)\), then \(c=vb^3\) is an integer and
\[
c^2=16b^6-27a^2(a^2-b^2)^2.\tag{1}
\]

If \(2\mid b\), then \(a\) is odd and the right side of (1) is \(5\pmod8\), impossible. If \(3\mid b\), then the two terms on the right have respective 3-adic valuations at least 6 and exactly 3, so the sum has odd valuation 3, also impossible.

For any other prime \(p\mid b\), reduction modulo \(p\) gives
\[
c^2\equiv-27a^6\pmod p.
\]
Since \(p\nmid a\), this forces \(-3\) to be a quadratic residue modulo \(p\). Quadratic reciprocity gives \(p\equiv1\pmod3\). Hence:

**Every prime divisor of the reduced denominator of a rational \(u\)-coordinate is congruent to 1 modulo 3.** In particular \(b\equiv1\pmod6\).

This necessary restriction leaves infinitely many possible denominators. It is not a terminating descent and does not prove that the six evident points are complete.

## 4. Exact remaining rational-point problem

Put \(G=(-1,4)\in E_1(\mathbb Q)\). The first quotient and the primary Mordell–Weil data show that classifying \(\mathcal C(\mathbb Q)\) is equivalent to determining all nonzero integers \(m\) such that
\[
\frac{2-x(mG)}3\in\mathbb Q^2.\tag{2}
\]
Here \(0\) counts as a square. The known six points arise from \(m=\pm1,\pm2\). Any further index satisfying (2) gives a further rational point on \(\mathcal C\), and conversely. No proof excluding further indices has been obtained.

An applicable established method is Bianchi–Padurariu, [*Rational points on rank 2 genus 2 bielliptic curves in the LMFDB*, Theorem 2.3 and Sections 3–4](https://arxiv.org/pdf/2212.11635). Its rank-one hypotheses hold for both quotients. Their method constructs a finite collection of possible \(p\)-adic points using local heights, then uses a Mordell–Weil sieve to exclude remaining candidates. Their precision analysis and [author-maintained SageMath implementation](https://github.com/bianchifrancesca/QC_bielliptic) apply to integral even sextics with both elliptic quotient ranks one.

For this curve the bad primes are contained in \(\{2,3\}\). Direct point counts verify that \(5,13,17\) are good ordinary primes for both quotients:

| \(p\) | \(a_p(E_1)\) | \(a_p(E_2)\) |
|---:|---:|---:|
| 5 | -1 | -3 |
| 13 | -5 | -1 |
| 17 | -5 | -3 |

The canonical even-sextic input coefficients, in ascending even powers, are \([16,-27,54,-27]\). The quoted theorem does not, without its curve-specific computation, prove that there are only six rational points.

The missing computation is therefore precise: compute the local height sets and the certified quadratic-Chabauty loci for this curve; obtain the full Jacobian Mordell–Weil group, or a subgroup with a proven index and saturation certificate sufficient for the chosen sieve; then eliminate every extra local candidate with a rigorous Mordell–Weil sieve. An equivalent elementary or elliptic descent resolving (2) would also suffice. Neither was performed here.

## 5. Scope of the source check

The LMFDB elliptic records above directly verify both ranks and generators. Bianchi–Padurariu's published finite classification does not automatically cover this curve. Their accompanying [OrderedLabels.m](https://github.com/oana-padurariu/MWSieveForDatabase/blob/main/OrderedLabels.m), checked in this task, contains no conductor 104976 entry. The LMFDB's [genus-two completeness page](https://www.lmfdb.org/Genus2Curve/Q/Completeness) describes a discriminant-bounded database, not a classification of every genus-two curve of modest conductor.

No published complete rational-point list for this particular curve was located in the targeted primary-source search. No installations, large rational-point searches, or additional cubic endpoint searches were performed. The bounded absence of a fourth root in the earlier scout is not promoted to a proof about all rational points.

The companion `symmetric-cubic-genus-two-checks.ts` and its JSON receipt verify the three substitution identities, sextic discriminant, five elliptic group identities, and the displayed ordinary-prime counts. The dependency-free Bun runner uses exact BigInt polynomial arithmetic, a fraction-free Bareiss determinant for the resultant, normalized rational arithmetic for elliptic addition, and exact finite-field counts. Its output was replayed and matched the original independent audit receipt byte for byte. The rank and generator claims use the cited primary records, not this checker.

Replay command:

```sh
bun symmetric-cubic-genus-two-checks.ts > symmetric-cubic-genus-two-checks.json
```

| File | SHA-256 |
|---|---|
| `symmetric-cubic-genus-two-checks.ts` | `8a52a1f7da9ed686a362dc6debfb65d894beb8b1c117257271a95303b314ae7f` |
| `symmetric-cubic-genus-two-checks.json` | `ec3924d8ece97f6227a8a3e7150616b803ea6f9caabe2d74b034d58c8eac2d13` |
