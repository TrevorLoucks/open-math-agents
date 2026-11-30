import Mathlib

/-!
# Carries from an arbitrary inverse residue phase

The modulus need not equal one modulo the fixed denominator.
These are local arithmetic statements; they do not assert the existence
of a suitable phase for every variable prime of a polynomial value.
-/

namespace Erdos396ResiduePhase

/-- A lower-half inverse coefficient phase puts the original residue
in the upper half. No primality is needed for this local statement. -/
theorem carry_of_inverse_phase {M n c a q : ℕ}
    (hM : 2 ≤ M) (hq : 0 < q) (hcop : q.Coprime M)
    (ha : 0 < a) (haM : 2 * a ≤ M)
    (hphase : c % M = (a * q) % M)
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
    exact (Nat.div_lt_iff_lt_mul hq).mpr
      (Nat.mul_lt_mul_of_pos_left hr hMpos)
  have hmod : ((d + a) * q) % M = 0 := by
    have h := congrArg (fun x : ℕ => x % M) hdec
    have hzero : (d * q + c) % M = 0 := by
      simpa only [Nat.mul_mod_right] using h.symm
    calc
      ((d + a) * q) % M = (d * q + a * q) % M := by rw [add_mul]
      _ = (d * q + c) % M := by
        calc
          (d * q + a * q) % M = ((d * q) % M + (a * q) % M) % M :=
            Nat.add_mod _ _ _
          _ = ((d * q) % M + c % M) % M := by rw [hphase]
          _ = (d * q + c) % M := (Nat.add_mod _ _ _).symm
      _ = 0 := hzero
  have hdiv : M ∣ d + a :=
    hcop.symm.dvd_of_dvd_mul_right (Nat.dvd_of_mod_eq_zero hmod)
  have hle : M ≤ d + a := Nat.le_of_dvd (by positivity) hdiv
  have hsum : d + a < 2 * M := by omega
  have hmodsum : (d + a) % M = 0 := Nat.mod_eq_zero_of_dvd hdiv
  have hsmall : d + a - M < M := by omega
  rw [Nat.mod_eq_sub_mod hle, Nat.mod_eq_of_lt hsmall] at hmodsum
  have heq : d + a = M := by omega
  have hdm : M ≤ 2 * d := by omega
  have hmul := Nat.mul_le_mul_right q hdm
  have hbound : M * q ≤ M * (2 * r) := by nlinarith
  by_contra h
  have hlt : 2 * r < q := by simpa only [r] using Nat.lt_of_not_ge h
  have hbad := Nat.mul_lt_mul_of_pos_left hlt hMpos
  omega

/-- Distinct powers with individually favorable inverse phases give
that many genuine carries, including when the phase changes with e. -/
theorem finite_inverse_phase_carries {M n c p : ℕ}
    (hp : p.Prime) (hM : 2 ≤ M) (hcop : p.Coprime M)
    (S : Finset ℕ)
    (hS : ∀ e ∈ S, 0 < e ∧ ∃ a : ℕ,
      0 < a ∧ 2 * a ≤ M ∧ c % M = (a * p ^ e) % M ∧
      (M * n) % p ^ e = c) :
    S.card ≤ padicValNat p (Nat.centralBinom n) := by
  let : Fact p.Prime := ⟨hp⟩
  let b := S.sup id + Nat.log p (n + n) + 1
  have hb : Nat.log p (n + n) < b := by dsimp [b]; omega
  have hkum := padicValNat_choose' (p := p) (n := n) (k := n) hb
  rw [show n + n = 2 * n by omega, ← Nat.centralBinom_eq_two_mul_choose] at hkum
  rw [hkum]
  apply Finset.card_le_card
  intro e he
  obtain ⟨hepos, a, ha, haM, hphase, hn⟩ := hS e he
  have hesup : e ≤ S.sup id := Finset.le_sup (f := id) he
  have heb : e < b := by dsimp [b]; omega
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_Ico.mpr ⟨hepos, heb⟩, ?_⟩
  simpa only [two_mul] using carry_of_inverse_phase hM (pow_pos hp.pos e)
    (hcop.pow_left e) ha haM hphase hn

/-- A finite family of inverse phases pays the full stated prime power. -/
theorem prime_power_dvd_of_inverse_phase_carries {M n c p h : ℕ}
    (hp : p.Prime) (hM : 2 ≤ M) (hcop : p.Coprime M)
    (S : Finset ℕ) (hcard : h ≤ S.card)
    (hS : ∀ e ∈ S, 0 < e ∧ ∃ a : ℕ,
      0 < a ∧ 2 * a ≤ M ∧ c % M = (a * p ^ e) % M ∧
      (M * n) % p ^ e = c) :
    p ^ h ∣ Nat.centralBinom n := by
  let : Fact p.Prime := ⟨hp⟩
  apply (padicValNat_dvd_iff_le (Nat.centralBinom_ne_zero n)).mpr
  exact hcard.trans (finite_inverse_phase_carries hp hM hcop S hS)

end Erdos396ResiduePhase
