import Mathlib

/-!
Local evidence for the even-offset overlap hypothesis in the Erdos396 reduction
R1.H2.R1.H2.R2.H2.R1.H2.R2.H1.R2.H2.  The predicate below reproduces its
natural-number factor bounds and divisibility test exactly.  These lemmas certify
one passing even-offset window and a failing odd offset in that same window.
Completeness of the numerical window enumeration is a separate obligation.
-/

namespace OMA.EvenWindowCounterexample

def P (Y n : ℕ) : Prop :=
  ∃ a b c : ℕ, a ≤ Y ∧ b ≤ Y ∧ c ≤ Y ∧ 2 * Y ^ 2 ≤ a * b * c ∧ a * b * c ∣ n

lemma no_certificate_of_large_prime {Y n p t : ℕ}
    (hp : p.Prime) (hYp : Y < p) (ht0 : 0 < t)
    (ht : t < 2 * Y ^ 2) (hn : n = p * t) : ¬ P Y n := by
  rintro ⟨a, b, c, ha, hb, hc, hlarge, hdiv⟩
  have hpos : 0 < a * b * c := lt_of_lt_of_le (ht0.trans ht) hlarge
  have ha0 : a ≠ 0 := by
    intro h
    simp [h] at hpos
  have hb0 : b ≠ 0 := by
    intro h
    simp [h] at hpos
  have hc0 : c ≠ 0 := by
    intro h
    simp [h] at hpos
  have hcop : (a * b * c).Coprime p := by
    rw [Nat.coprime_mul_iff_left, Nat.coprime_mul_iff_left]
    exact ⟨⟨(Nat.coprime_of_lt_prime ha0 (ha.trans_lt hYp) hp).symm,
      (Nat.coprime_of_lt_prime hb0 (hb.trans_lt hYp) hp).symm⟩,
      (Nat.coprime_of_lt_prime hc0 (hc.trans_lt hYp) hp).symm⟩
  have hdt : a * b * c ∣ t := hcop.dvd_of_dvd_mul_left (by simpa [hn] using hdiv)
  have hle : a * b * c ≤ t := Nat.le_of_dvd ht0 hdt
  omega

lemma even_offsets : ∀ i : ℕ, i < 9 → i % 2 = 0 → P 359 (47334876 - i) := by
  intro i hi he
  have hcases : i = 0 ∨ i = 2 ∨ i = 4 ∨ i = 6 ∨ i = 8 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl
  · refine ⟨3, 302, 302, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨23, 59, 214, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨4, 223, 314, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨3, 274, 349, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨4, 277, 359, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

lemma odd_offset_failure : ¬ P 359 (47334876 - 1) := by
  exact no_certificate_of_large_prime
    (p := 1151) (t := 41125) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)

lemma witness_in_interval :
    47334876 ∈ Finset.Icc (359 ^ 3 + 9) (2 * 359 ^ 3 - 9) := by
  norm_num

theorem local_obstruction :
    (∀ i : ℕ, i < 9 → i % 2 = 0 → P 359 (47334876 - i)) ∧
      ¬ P 359 (47334876 - 1) :=
  ⟨even_offsets, odd_offset_failure⟩

end OMA.EvenWindowCounterexample

#print axioms OMA.EvenWindowCounterexample.local_obstruction
#print axioms OMA.EvenWindowCounterexample.witness_in_interval
