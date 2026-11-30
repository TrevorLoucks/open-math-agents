import Mathlib

/-!
# Exact carries from centered residue representatives

An integer representative strictly between minus half the modulus and
half the modulus gives a carry precisely when it is negative. The second
theorem applies this equivalence at all Kummer cuts. These local arithmetic
statements do not assert the distribution of polynomial prime factors.
-/

namespace Erdos396CenteredResidue

/-- A strictly centered representative determines the carry exactly. -/
theorem carry_iff_negative_centered {n q : ℕ} {r : ℤ}
    (hq : 0 < q)
    (hmod : (n : ℤ) % (q : ℤ) = r % (q : ℤ))
    (hlo : -(q : ℤ) < 2 * r) (hhi : 2 * r < (q : ℤ)) :
    q ≤ 2 * (n % q) ↔ r < 0 := by
  have hqz : (0 : ℤ) < q := by exact_mod_cast hq
  have hnat : ((n % q : ℕ) : ℤ) = r % (q : ℤ) := by
    rw [Int.natCast_emod]
    exact hmod
  by_cases hr : r < 0
  · have hsame : (r + (q : ℤ)) % (q : ℤ) = r % (q : ℤ) := by
      simp
    have hnonneg : 0 ≤ r + (q : ℤ) := by omega
    have hlt : r + (q : ℤ) < (q : ℤ) := by omega
    rw [Int.emod_eq_of_lt hnonneg hlt] at hsame
    rw [← hsame] at hnat
    have hc : q ≤ 2 * (n % q) := by omega
    simp only [hc, hr]
  · have hr0 : 0 ≤ r := by omega
    have hlt : r < (q : ℤ) := by omega
    rw [Int.emod_eq_of_lt hr0 hlt] at hnat
    have hc : ¬ q ≤ 2 * (n % q) := by omega
    simp only [hc, hr]

/-- The full central-binomial valuation equals the number of negative
centered representatives at the finite set of Kummer cuts. -/
theorem centralBinom_valuation_eq_negative_centered_count
    {p n b : ℕ} (hp : p.Prime) (hb : Nat.log p (n + n) < b)
    (R : ℕ → ℤ)
    (hR : ∀ e ∈ Finset.Ico 1 b,
      (n : ℤ) % (p ^ e : ℕ) = R e % (p ^ e : ℕ) ∧
      -((p ^ e : ℕ) : ℤ) < 2 * R e ∧
      2 * R e < ((p ^ e : ℕ) : ℤ)) :
    padicValNat p (Nat.centralBinom n) =
      ((Finset.Ico 1 b).filter fun e => R e < 0).card := by
  let : Fact p.Prime := ⟨hp⟩
  have hkum := padicValNat_choose' (p := p) (n := n) (k := n) hb
  rw [show n + n = 2 * n by omega, ← Nat.centralBinom_eq_two_mul_choose] at hkum
  rw [hkum]
  congr 1
  apply Finset.filter_congr
  intro e he
  obtain ⟨hmod, hlo, hhi⟩ := hR e he
  simpa only [two_mul] using
    carry_iff_negative_centered (pow_pos hp.pos e) hmod hlo hhi

end Erdos396CenteredResidue
