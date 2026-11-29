import Mathlib

/-!
A composite-base carry does not certify the carries at its prime factors.
This isolates why the prime-value assumption in an Aurifeuillian construction
cannot simply be replaced by a generic almost-prime assertion.
-/

namespace Erdos396CompositeCarry

/-- In base p, p*(5*p+1) has digits 5,1,0.  If p>10, doubling has no carries. -/
theorem prime_factorization_zero {p : ℕ} (hp : p.Prime) (hlarge : 10 < p) :
    (p * (5*p+1)).centralBinom.factorization p = 0 := by
  have hsmall : 2 * (5*p+1) < p^2 := by nlinarith
  have hbound : p*(5*p+1) + p*(5*p+1) < p^3 := by
    calc
      _ = p * (2*(5*p+1)) := by ring
      _ < p*p^2 := Nat.mul_lt_mul_of_pos_left hsmall hp.pos
      _ = p^3 := by ring
  have hlog : Nat.log p (p*(5*p+1)+p*(5*p+1)) < 3 :=
    Nat.log_lt_of_lt_pow (by positivity) hbound
  have hmod1 : p*(5*p+1) % p = 0 := by simp
  have hplt : p < p^2 := by nlinarith
  have hmod2 : p*(5*p+1) % p^2 = p := by
    rw [show p*(5*p+1) = 5*p^2+p by ring]
    simp [Nat.add_mod, Nat.mod_eq_of_lt hplt]
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' hp hlog]
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro j hj
  obtain ⟨hj, hc⟩ := Finset.mem_filter.mp hj
  have hj' : j = 1 ∨ j = 2 := by
    have := Finset.mem_Ico.mp hj
    omega
  rcases hj' with rfl | rfl
  · simp only [pow_one, hmod1] at hc
    omega
  · rw [hmod2] at hc
    nlinarith

/-- Nevertheless the composite base q=3p sees a carry at its second cut. -/
theorem composite_carry_family {p : ℕ} (hp : p.Prime) (hlarge : 10 < p)
    (hres : p % 3 = 1) :
    let n := p * (5*p+1)
    let q := 3*p
    q ∣ n ∧ q^2 ≤ 2 * (n % q^2) ∧ ¬ p ∣ n.centralBinom := by
  dsimp
  have hd : 3 ∣ 5*p+1 := Nat.dvd_of_mod_eq_zero (by omega)
  have hdn : 3*p ∣ p*(5*p+1) := by
    obtain ⟨b, hb⟩ := hd
    refine ⟨b, ?_⟩
    nlinarith [hb]
  have hlt : p*(5*p+1) < (3*p)^2 := by nlinarith
  refine ⟨hdn, ?_, ?_⟩
  · rw [Nat.mod_eq_of_lt hlt]
    nlinarith
  · intro hc
    have hv := hp.factorization_pos_of_dvd (Nat.centralBinom_ne_zero _) hc
    rw [prime_factorization_zero hp hlarge] at hv
    omega

/-- A concrete squarefree witness: 858=2*3*11*13 and q=39=3*13. -/
theorem concrete_counterexample :
    39 ∣ 858 ∧ 39^2 ≤ 2*(858 % 39^2) ∧
      Squarefree 858 ∧ Squarefree 39 ∧ ¬ 13 ∣ Nat.centralBinom 858 := by
  have h := composite_carry_family (p := 13) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact ⟨by decide +kernel, by decide +kernel, h⟩

end Erdos396CompositeCarry

#print axioms Erdos396CompositeCarry.prime_factorization_zero
#print axioms Erdos396CompositeCarry.composite_carry_family
#print axioms Erdos396CompositeCarry.concrete_counterexample
