# Independent review: eventual negative remainders

Reviewed the root note `../algebra/eventual_negative_remainders.md` in the research continuation. No gap was found in the theorem or the prime-power saturation consequence as presented.

The residue calculation has the correct sign: the coefficient at degree jd-1 is the coefficient of X^-1 in the rational function at infinity, equal to the sum of its finite residues. On odd s, its leading coefficient in s is

    -e^(j-1)/(j-1)! * sum zeta^(1-j)/F'(zeta)^j.

For reciprocal F of even degree d, writing F'(zeta)=i r_zeta zeta^(d/2-1) and taking j=2e*l reduces this to the stated real exponential sum with sign -(-1)^l. The identity zeta^(-jd/2)=1 uses d even. Conjugate roots have the same absolute r, so grouping gives at most d/2 positive bases.

Nonvanishing of at least one group follows from S_0=sum zeta=mu(2e)!=0 for squarefree odd e. The zero-count argument is sound: the r closed intervals [2k,2k+1] are pairwise disjoint, so failure of the desired alternating sign on l=2,...,2r+1 supplies r distinct zeros, contradicting the r-1 bound.

For saturation, e=dA with d=rad(e) gives Phi_(2e)(X)=Phi_(2d)(X^A). A missing prime q from d forces g/e>=q^K, so the large-s thresholds are met uniformly for the finitely many proper radicals. At the full radical, writing U=X^h+1 gives (U-1)^s+1=sU modulo U^2 for odd s, proving persistence of the seed square remainder. The e=1 cubic remainder has the asserted negative quadratic term.

The theorem proves an algebraic sign supply. It does not prove carries for all prime-power components of composite factor values, and the root note correctly states that limitation. The separate positive-remainder block note in this directory supplies the full-exponent arithmetic accounting for one denominator-phase mechanism.
