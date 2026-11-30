import Constructive396CyclotomicDegreeBarrier

/-!
Sign-independent extension of the preceding negative-remainder theorem.

The only new ingredient is to replace R by S = R - C b.  Its constant
term can be absorbed into the target, and one of S and -S has negative
leading coefficient.  This reuses the checked Euler-operator theorem.

Checked by the integrator in the pinned Lean 4.33.1 environment.
Both exports use only propext, Classical.choice, and Quot.sound.
The general-field and monomial-degeneracy arguments remain written mathematics.
-/

namespace Constructive396
open Polynomial

/-- The direct remainder degree barrier is independent of the sign of R.
The only exceptional remainder is the original constant term C b. -/
theorem binomial_remainder_degree_barrier_of_ne_constant
    {F Q R : ℚ[X]} {g j : ℕ} {a b : ℚ}
    (hid : C a * X^g + C b = Q * F^j + R)
    (hdeg : R.natDegree < g) (hne : R ≠ C b) :
    (j - 1) * F.natDegree ≤ R.natDegree := by
  let S : ℚ[X] := R - C b
  have hSne : S ≠ 0 := by
    dsimp [S]
    exact sub_ne_zero.mpr hne
  have hSdeg : S.natDegree ≤ R.natDegree := by
    dsimp [S]
    calc
      (R - C b).natDegree ≤ max R.natDegree (C b).natDegree :=
        natDegree_sub_le _ _
      _ = R.natDegree := by simp
  have hSstrict : S.natDegree < g := hSdeg.trans_lt hdeg
  have hSId : C a * X^g + C (0 : ℚ) = Q * F^j + S := by
    calc
      C a * X^g + C (0 : ℚ) = (C a * X^g + C b) - C b := by simp
      _ = (Q * F^j + R) - C b := by rw [hid]
      _ = Q * F^j + S := by dsimp [S]; ring
  have hSlc : S.leadingCoeff ≠ 0 := by
    exact leadingCoeff_ne_zero.mpr hSne
  rcases lt_or_gt_of_ne hSlc with hSneg | hSpos
  · exact (negative_binomial_remainder_degree_barrier
      (a := a) (b := 0) (F := F) (Q := Q) (R := S)
      (by norm_num) hSId hSstrict hSneg).trans hSdeg
  · have hNegId : C (-a) * X^g + C (0 : ℚ) = (-Q) * F^j + (-S) := by
      have h := congrArg (fun P : ℚ[X] => -P) hSId
      simpa only [map_neg, map_zero, add_zero, neg_add, neg_mul] using h
    have hNegDeg : (-S).natDegree < g := by simpa using hSstrict
    have hNegLead : (-S).leadingCoeff < 0 := by
      rw [leadingCoeff_neg]
      linarith
    have h := negative_binomial_remainder_degree_barrier
      (a := -a) (b := 0) (F := F) (Q := -Q) (R := -S)
      (by norm_num) hNegId hNegDeg hNegLead
    have h' : (j - 1) * F.natDegree ≤ S.natDegree := by simpa using h
    exact h'.trans hSdeg

/-- A nonexceptional positive remainder has the same half-degree barrier
as a negative remainder. Rational quotient phases can affect constants,
but do not change this degree inequality. -/
theorem binomial_remainder_half_degree_barrier_of_ne_constant
    {F Q R : ℚ[X]} {g j : ℕ} {a b : ℚ} (hj : 2 ≤ j)
    (hid : C a * X^g + C b = Q * F^j + R)
    (hdeg : R.natDegree < g) (hne : R ≠ C b) :
    j * F.natDegree ≤ 2 * R.natDegree := by
  have h := binomial_remainder_degree_barrier_of_ne_constant hid hdeg hne
  have hj' : j ≤ 2 * (j - 1) := by omega
  calc
    j * F.natDegree ≤ (2 * (j - 1)) * F.natDegree :=
      Nat.mul_le_mul_right _ hj'
    _ = 2 * ((j - 1) * F.natDegree) := by ring
    _ ≤ 2 * R.natDegree := Nat.mul_le_mul_left 2 h

end Constructive396
