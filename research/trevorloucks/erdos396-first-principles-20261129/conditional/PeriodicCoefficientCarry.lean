/-
Copyright (c) 2026 Trevor Loucks. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Trevor Loucks
-/
import Mathlib

/-!
# Periodic carries for fixed composite coefficients

An elementary modular lemma: a sufficiently small positive coefficient residue
forces a carry at every sufficiently large modulus that is 1 modulo the fixed
denominator. Primality is not required for the modular statement.
-/

namespace Erdos396PeriodicCoefficient

/-- Periodic inverse residues lie in the upper half. -/
theorem carry_of_inverse_period {M n c a q : ℕ}
    (hM : 2 ≤ M) (hq : 0 < q) (ha : 0 < a)
    (haM : 2 * a ≤ M) (hca : c % M = a) (hqm : q % M = 1)
    (hn : (M * n) % q = c) : q ≤ 2 * (n % q) := by
  let r := n % q
  let d := M * r / q
  have hr : r < q := Nat.mod_lt n hq
  have hMpos : 0 < M := by omega
  have hmr : (M * r) % q = c := by
    simpa only [r, Nat.mul_mod, Nat.mod_mod] using hn
  have hdec : M * r = d * q + c := by
    have h := Nat.mod_add_div (M * r) q
    rw [hmr] at h
    dsimp [d]
    nlinarith
  have hd : d < M := by
    dsimp [d]
    exact (Nat.div_lt_iff_lt_mul hq).mpr (Nat.mul_lt_mul_of_pos_left hr hMpos)
  have ham : a < M := by omega
  have hmod : (d + a) % M = 0 := by
    have h := congrArg (fun x : ℕ => x % M) hdec
    simpa [Nat.add_mod, Nat.mul_mod, hqm, hca, Nat.mod_eq_of_lt hd,
      Nat.mod_eq_of_lt ham] using h.symm
  have hdiv : M ∣ d + a := Nat.dvd_of_mod_eq_zero hmod
  have hle : M ≤ d + a := Nat.le_of_dvd (by positivity) hdiv
  have hsmall : d + a - M < M := by omega
  rw [Nat.mod_eq_sub_mod hle, Nat.mod_eq_of_lt hsmall] at hmod
  have heq : d + a = M := by omega
  have hdm : M ≤ 2 * d := by omega
  have hmul := Nat.mul_le_mul_right q hdm
  have hbound : M * q ≤ M * (2 * r) := by nlinarith
  by_contra h
  have hlt : 2 * r < q := by simpa only [r] using Nat.lt_of_not_ge h
  have hbad := Nat.mul_lt_mul_of_pos_left hlt hMpos
  omega

/-- The modular carry applies to a fixed coefficient plus a highly divisible term. -/
theorem carry_of_divisible_perturbation {M n C x g c a q : ℕ}
    (hM : 2 ≤ M) (hq : 0 < q) (hc : c < q) (ha : 0 < a)
    (haM : 2 * a ≤ M) (hca : c % M = a) (hqm : q % M = 1)
    (hC : q ∣ C) (hn : M * n = C * x ^ g + c) : q ≤ 2 * (n % q) := by
  apply carry_of_inverse_period hM hq ha haM hca hqm
  rw [hn, Nat.add_mod, Nat.mul_mod, Nat.mod_eq_zero_of_dvd hC]
  simp [Nat.mod_eq_of_lt hc]

/-- Every distinct periodic exponent contributes a genuine prime carry. -/
theorem finite_periodic_carries {M n c a p : ℕ} (hp : p.Prime)
    (hM : 2 ≤ M) (ha : 0 < a) (haM : 2 * a ≤ M) (hca : c % M = a)
    (S : Finset ℕ)
    (hS : ∀ e ∈ S, 0 < e ∧ p ^ e % M = 1 ∧ (M * n) % p ^ e = c) :
    S.card ≤ padicValNat p (Nat.centralBinom n) := by
  let : Fact p.Prime := ⟨hp⟩
  let b := S.sup id + Nat.log p (n + n) + 1
  have hb : Nat.log p (n + n) < b := by dsimp [b]; omega
  have hkum := padicValNat_choose' (p := p) (n := n) (k := n) hb
  rw [show n + n = 2 * n by omega, ← Nat.centralBinom_eq_two_mul_choose] at hkum
  rw [hkum]
  apply Finset.card_le_card
  intro e he
  obtain ⟨hepos, hemod, heval⟩ := hS e he
  have hesup : e ≤ S.sup id := Finset.le_sup (f := id) he
  have heb : e < b := by dsimp [b]; omega
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_Ico.mpr ⟨hepos, heb⟩, ?_⟩
  simpa only [two_mul] using
    carry_of_inverse_period hM (pow_pos hp.pos e) ha haM hca hemod heval

/-- One sufficiently long periodic inverse congruence pays any prescribed power of a prime. -/
theorem prime_power_dvd_of_periodic_coefficient {M n c a p h : ℕ}
    (hp : p.Prime) (hM : 2 ≤ M) (hcop : p.Coprime M)
    (ha : 0 < a) (haM : 2 * a ≤ M) (hca : c % M = a)
    (hn : (M * n) % p ^ ((c + h) * M.totient) = c) :
    p ^ h ∣ Nat.centralBinom n := by
  let : Fact p.Prime := ⟨hp⟩
  have hphi : 0 < M.totient := Nat.totient_pos.mpr (by omega)
  let f : ℕ → ℕ := fun i => (c + i + 1) * M.totient
  have hf : Function.Injective f := by
    intro i j hij
    dsimp [f] at hij
    have hh := Nat.eq_of_mul_eq_mul_right hphi hij
    omega
  let S := (Finset.range h).image f
  have hcard : S.card = h := by
    dsimp [S]
    rw [Finset.card_image_of_injective _ hf, Finset.card_range]
  have hS : ∀ e ∈ S, 0 < e ∧ p ^ e % M = 1 ∧ (M * n) % p ^ e = c := by
    intro e he
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp he
    have hih : i < h := Finset.mem_range.mp hi
    have hepos : 0 < f i := by dsimp [f]; positivity
    have hce : c ≤ f i := by
      dsimp [f]
      nlinarith
    have hcp : c < p ^ f i := lt_of_le_of_lt hce (Nat.lt_pow_self hp.one_lt)
    have hemax : f i ≤ (c + h) * M.totient := by
      dsimp [f]
      exact Nat.mul_le_mul_right M.totient (by omega)
    have hdvd : p ^ f i ∣ p ^ ((c + h) * M.totient) := Nat.pow_dvd_pow p hemax
    have hmod := Nat.mod_mod_of_dvd (M * n) hdvd
    rw [hn, Nat.mod_eq_of_lt hcp] at hmod
    have hperiod : p ^ f i % M = 1 := by
      dsimp [f]
      simpa [Nat.mod_eq_of_lt (by omega : 1 < M)] using Nat.pow_add_mul_totient_mod_eq (x := p) (k := 0)
        (l := c + i + 1) (by omega : 1 < M) hcop
    exact ⟨hepos, hperiod, hmod.symm⟩
  have hval := finite_periodic_carries hp hM ha haM hca S hS
  rw [hcard] at hval
  exact (padicValNat_dvd_iff_le (Nat.centralBinom_ne_zero n)).mpr hval

end Erdos396PeriodicCoefficient
