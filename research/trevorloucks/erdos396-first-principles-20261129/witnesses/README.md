# Reverse-engineering the width-17 and width-18 witnesses

This is a structural audit of two already known witnesses. It is not a new record search, a minimality claim, or an induction proof. Prime lists come from the accepted Lean files in the repository; all row products and carry counts were independently recomputed with exact integers.

## Exact valuation profiles

For a prime dividing the whole descending window, define its slack to be
\[
v_p\binom{2n}{n}-v_p\!\left(\prod_{i=0}^{w-1}(n-i)\right).
\]
A zero slack prime is fully paid, but has no spare carry for any additional demand.

| Width \(w\) | Endpoint \(n\) | Distinct denominator primes | Zero-slack primes | Primes whose only carry is at \(p^2\) |
|---:|---:|---:|---:|---:|
| 17 | 20,021,368,432,952,099 | 74 | 33 | 19 |
| 18 | 70,020,105,129,170,771,310,930,252 | 85 | 32 | 18 |

The complete factorization of each individual row, exact carry levels, valuations, and source hashes are in [profiles.json](profiles.json). The script [profile-witnesses.ts](profile-witnesses.ts) extracts the certified prime lists and verifies that every row factors completely over its list.

Source proofs:

- Width 17: repository file proofs/Erdos396.erdos_396.R1.H2.R1.H1.lean. Its header credits Justin Dehorty's witness and the prime list from Genbox's certificate.
- Width 18: repository file proofs/Erdos396.erdos_396.R1.H2.R1.H2.lean, Salofe's checked factorization and Kummer certificate.

These files are read from the research base commit 1ce2ae4d66808f10fd97e29c53f9f9388eade042; the JSON records each exact source hash.

## The larger witness has an identifiable quadratic structure

As recorded independently in @fabiengrilleau's desk note and rechecked here,
\[
q=341614073503,\qquad
n=600q^2-50q+2.
\]
Put
\[
t=120q-5=40993688820355.
\]
Then
\[
n=\frac{t^2+23}{24},\qquad
n-i=\frac{t^2-(24i-23)}{24}.
\]

The offsets
\[
                     i=1,2,3,6,8,13,16
\]
have \(24i-23=s^2\), with \(s=1,5,7,11,13,17,19\), respectively. Thus seven rows factor into two linear expressions in \(t\).

This explains part of the witness's structure. It does not make all their prime factors carry automatically.

## Actual prime factors see different carry regimes

For a split row choose \(\sigma\in\{-1,1\}\) and put
\[
F=t+\sigma s,\qquad F=pf,\qquad
E=-2\sigma sF+24i.
\]
The exact identity is
\[
                       24n=p^2f^2+E.
\]
For every prime \(p>3\), \(p^2\equiv1\pmod{24}\). Consequently
\[
                       f^2\equiv F^2\pmod{24}.
\]
The leading residue is therefore independent of which actual prime divisor of \(F\) was chosen. This is a legitimate cofactor calculation, not an inference from a composite-base carry.

If \(p^2>|E|\), the carry at level \(p^2\) is determined by the following table:

| \(F^2\bmod24\) | Sign of \(E\) | Carry at \(p^2\) |
|---:|---|---|
| 0 | negative | yes |
| 0 | positive | no |
| 4 | either | no |
| 12 | nonnegative | yes |
| 12 | negative | no |
| 16 | either | yes |

The table follows by reducing \((ap^2+E)/24\), where \(a=F^2\bmod24\), into \([0,p^2)\). The condition \(|E|<p^2\) keeps the residue away from the other interval boundaries.

For the actual endpoint the split components divide as follows:

| Offset | \(s\) | Component with eventual \(p^2\) carry | Component with eventual \(p^2\) failure |
|---:|---:|---|---|
| 1 | 1 | both \(t-1,t+1\) | neither |
| 2 | 5 | \(t+5\) | \(t-5\) |
| 3 | 7 | neither | both \(t-7,t+7\) |
| 6 | 11 | \(t-11\) | \(t+11\) |
| 8 | 13 | both \(t-13,t+13\) | neither |
| 13 | 17 | \(t+17\) | \(t-17\) |
| 16 | 19 | neither | both \(t-19,t+19\) |

Here “eventual” is shorthand for the displayed exact condition \(p^2>|E|\), within this fixed residue class of \(t\); it is not a density assertion.

The adverse components succeed because their actual primes have other available carry levels. For example:

- \(499642747\mid n-3\) has no carry at \(p^2\), but does have a carry at \(p^3\).
- \(56040433\mid n-6\) likewise relies on \(p^3\).
- \(416399407\mid n-16\) relies on \(p^3\).

Conversely, the primes \(q\) and \(10q+1\) see \(n/p^2\) just below the integers \(600\) and \(6\), while \(20q-1\) sees it just above \(3/2\). These are exact favorable residues, not floating-point evidence; the JSON retains the integer residues and denominators.

The structural script [quadratic-structure.ts](quadratic-structure.ts) checks the identity, every component factorization, the carry classification wherever its inequality applies, and the next-row obstructions.

## Extending either particular endpoint fails immediately

For the width-17 endpoint,
\[
 n-17=2\cdot3\cdot7\cdot39679\cdot12013892699.
\]
The prime \(12013892699\) has square exceeding \(2n\), and \(n\bmod p=17<p/2\), so it contributes no carry.

For the width-18 endpoint,
\[
 n-18=2\cdot3\cdot311\cdot4817\cdot7789946459403533897.
\]
Again the last prime has \(p^2>2n\), while \(n\bmod p=18<p/2\), so its central-binomial valuation is zero.

The factor products and inequalities were rechecked exactly. The numerical primality checks use GNU factor; the width-18 prime was also reported as proven in @mv2sa's desk note 469395. These additional two-row diagnostics have not been newly formalized in Lean here.

These facts reject adding one row to the **same endpoint**. They do not exclude another endpoint at width 18 or 19.

## What this suggests for a construction

Optimizing only the number of reducible rows is insufficient. One must also classify the individual components into favorable and adverse carry regimes and control the actual prime divisors in the adverse components.

The known width-18 witness uses both mechanisms: algebraic residue control for some large prime factors, and favorable higher-digit carries for others. A successful general construction needs a replacement for the latter coincidence at arbitrary width.

This phase therefore used the witness audit to motivate the growing-prime counting theorem and the composite-coefficient construction, rather than repeating the already extensive local neighborhood enumerations.
