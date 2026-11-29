/-
Copyright (c) 2026 Trevor Loucks. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Trevor Loucks
-/
import PrimePowerOffsets

/-!
# Prime-power components of successful descending windows

This is a short consequence of @mv2sa's checked `valuation_low_offset` lemma
and Mathlib's binomial prime-power bound. It strengthens a cutoff on the
largest prime to a cutoff on every prime-power component. No priority is claimed.
-/

namespace Erdos396PrimePowerWindow

/-- With a low offset, the cofactor must be large enough to supply all demanded carries. -/
theorem cofactor_lower_bound {p e b i : ℕ} (hp : p.Prime) (he : 0 < e)
    (hb : 0 < b) (hi : i + i < p)
    (hpay : p ^ e ∣ (p ^ e * b + i).centralBinom) : p ^ e ≤ 2 * b := by
  have hval := (hp.pow_dvd_iff_le_factorization
    (Nat.centralBinom_ne_zero (p ^ e * b + i))).mp hpay
  rw [Erdos396Offsets.valuation_low_offset hp he hi] at hval
  calc
    p ^ e ≤ p ^ b.centralBinom.factorization p := Nat.pow_le_pow_right hp.pos hval
    _ ≤ 2 * b := by
      simpa only [Nat.centralBinom_eq_two_mul_choose] using
        (Nat.pow_factorization_choose_le (p := p) (n := 2 * b) (k := b) (by omega))

/-- The square of a demanded prime power cannot exceed twice its row. -/
theorem prime_power_square_bound {p e b i : ℕ} (hp : p.Prime) (he : 0 < e)
    (hb : 0 < b) (hi : i + i < p)
    (hpay : p ^ e ∣ (p ^ e * b + i).centralBinom) :
    p ^ (2 * e) ≤ 2 * (p ^ e * b) := by
  have h := cofactor_lower_bound hp he hb hi hpay
  rw [two_mul, pow_add]
  nlinarith [Nat.mul_le_mul_left (p ^ e) h]

/-- Every prime-power divisor of a low-offset row obeys the square-root barrier. -/
theorem prime_power_component_of_window {p e n i w : ℕ}
    (hp : p.Prime) (he : 0 < e) (hn : w ≤ n) (hi : i < w)
    (hsmall : i + i < p) (hdiv : p ^ e ∣ n - i)
    (hsol : n.descFactorial w ∣ n.centralBinom) :
    p ^ (2 * e) ≤ 2 * (n - i) := by
  obtain ⟨b, hb⟩ := hdiv
  have hnexpr : n = p ^ e * b + i := by omega
  have hbpos : 0 < b := by
    by_contra h
    have hz : b = 0 := by omega
    simp only [hz, Nat.mul_zero] at hb
    omega
  have hrow : n - i ∣ n.descFactorial w := by
    rw [Nat.descFactorial_eq_prod_range]
    exact Finset.dvd_prod_of_mem _ (Finset.mem_range.mpr hi)
  have hpay : p ^ e ∣ n.centralBinom := by
    apply dvd_trans (show p ^ e ∣ n - i from ⟨b, hb⟩)
    exact dvd_trans hrow hsol
  rw [hnexpr] at hpay
  rw [hb]
  exact prime_power_square_bound hp he hbpos hsmall hpay

end Erdos396PrimePowerWindow
