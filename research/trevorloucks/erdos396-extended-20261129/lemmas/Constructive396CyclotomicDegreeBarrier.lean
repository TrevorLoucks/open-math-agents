import Mathlib

/-!
A degree barrier for the direct negative-remainder carry method.

If a*X^g + b = Q F^j + R, b >= 0, deg R < g, and R has negative
leading coefficient, then (j-1) deg F <= deg R. This is a statement about the
polynomial remainder method, not an obstruction to other carry arguments.
The proof applies the Euler operator g - X*d/dX; no analytic estimate,
primality assumption, or unproved hypothesis is used.
-/

namespace Constructive396
open Polynomial

private theorem euler_residual_coeff (R : ℚ[X]) (g k : ℕ) (b : ℚ) :
    (C (g : ℚ) * (C b - R) + X * R.derivative).coeff k =
      (g : ℚ) * b * (if k = 0 then 1 else 0) +
        ((k : ℚ) - (g : ℚ)) * R.coeff k := by
  cases k with
  | zero => simp; ring
  | succ k => simp [coeff_X_mul, coeff_derivative]; ring

private theorem euler_residual_ne_zero {R : ℚ[X]} {g : ℕ} {b : ℚ}
    (hb : 0 ≤ b) (hdeg : R.natDegree < g) (hneg : R.leadingCoeff < 0) :
    C (g : ℚ) * (C b - R) + X * R.derivative ≠ 0 := by
  intro h
  have hc := congrArg (fun P : ℚ[X] => P.coeff R.natDegree) h
  rw [euler_residual_coeff, coeff_zero, coeff_natDegree] at hc
  have hg : (0 : ℚ) < (g : ℚ) := by exact_mod_cast (Nat.zero_le R.natDegree).trans_lt hdeg
  have hd : (R.natDegree : ℚ) < (g : ℚ) := by exact_mod_cast hdeg
  by_cases hz : R.natDegree = 0
  · simp only [hz, if_pos, Nat.cast_zero, zero_sub] at hc
    nlinarith
  · simp only [if_neg hz, mul_zero, zero_add] at hc
    nlinarith

private theorem euler_residual_degree_le (R : ℚ[X]) (g : ℕ) (b : ℚ) :
    (C (g : ℚ) * (C b - R) + X * R.derivative).natDegree ≤ R.natDegree := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro k hk
  have hk0 : k ≠ 0 := by omega
  rw [euler_residual_coeff, if_neg hk0, coeff_eq_zero_of_natDegree_lt hk]
  ring

/-- Every negative polynomial remainder of a*X^g+b, b>=0, modulo a power F^j
has degree at least (j-1) deg F. The quotient need not be monic, and F
need not be cyclotomic. The strict degree assumption holds for a nonzero
ordinary quotient in division by F^j. -/
theorem negative_binomial_remainder_degree_barrier {F Q R : ℚ[X]} {g j : ℕ}
    {a b : ℚ} (hb : 0 ≤ b) (hid : C a * X^g + C b = Q * F^j + R)
    (hdeg : R.natDegree < g) (hneg : R.leadingCoeff < 0) :
    (j - 1) * F.natDegree ≤ R.natDegree := by
  let T : ℚ[X] := C a * X^g + C b - R
  have hdiv : F^j ∣ T := by
    refine ⟨Q, ?_⟩
    dsimp [T]
    rw [hid]
    ring
  have hdiv0 : F^(j-1) ∣ T :=
    (pow_dvd_pow F (Nat.sub_le j 1)).trans hdiv
  have hdiv1 : F^(j-1) ∣ T.derivative :=
    pow_sub_one_dvd_derivative_of_pow_dvd hdiv
  have hEuler : F^(j-1) ∣ C (g : ℚ) * T - X * T.derivative :=
    (hdiv0.mul_left (C (g : ℚ))).sub (hdiv1.mul_left X)
  have hx : (X : ℚ[X]) * (X^g).derivative = C (g : ℚ) * X^g := by
    cases g with
    | zero => simp
    | succ k =>
      rw [derivative_X_pow, Nat.add_sub_cancel, pow_succ]
      ring
  have hax : (X : ℚ[X]) * (C a * X^g).derivative =
      C (g : ℚ) * (C a * X^g) := by
    rw [derivative_C_mul]
    calc
      X * (C a * (X^g).derivative) = C a * (X * (X^g).derivative) := by ring
      _ = C (g : ℚ) * (C a * X^g) := by rw [hx]; ring
  have heq : C (g : ℚ) * T - X * T.derivative =
      C (g : ℚ) * (C b - R) + X * R.derivative := by
    dsimp [T]
    simp only [derivative_sub, derivative_add, derivative_C, add_zero]
    simp only [mul_sub, mul_add, hax]
    ring
  rw [heq] at hEuler
  calc
    (j - 1) * F.natDegree = (F^(j-1)).natDegree := by rw [natDegree_pow]
    _ ≤ (C (g : ℚ) * (C b - R) + X * R.derivative).natDegree :=
      natDegree_le_of_dvd hEuler (euler_residual_ne_zero hb hdeg hneg)
    _ ≤ R.natDegree := euler_residual_degree_le R g b

/-- Consequently, raising the tested factor to a higher power cannot make
the negative-remainder prime threshold smaller in exponent than sqrt(F).
This cross-multiplied statement avoids any division convention. -/
theorem negative_binomial_remainder_half_degree_barrier {F Q R : ℚ[X]} {g j : ℕ}
    {a b : ℚ} (hb : 0 ≤ b) (hj : 2 ≤ j)
    (hid : C a * X^g + C b = Q * F^j + R)
    (hdeg : R.natDegree < g) (hneg : R.leadingCoeff < 0) :
    j * F.natDegree ≤ 2 * R.natDegree := by
  have h := negative_binomial_remainder_degree_barrier hb hid hdeg hneg
  have hj' : j ≤ 2 * (j-1) := by omega
  calc
    j * F.natDegree ≤ (2 * (j-1)) * F.natDegree := Nat.mul_le_mul_right _ hj'
    _ = 2 * ((j-1) * F.natDegree) := by ring
    _ ≤ 2 * R.natDegree := Nat.mul_le_mul_left 2 h

/-- The plus-cyclotomic special case. -/
theorem negative_remainder_degree_barrier {F Q R : ℚ[X]} {g j : ℕ}
    (hid : X^g + 1 = Q * F^j + R)
    (hdeg : R.natDegree < g) (hneg : R.leadingCoeff < 0) :
    (j - 1) * F.natDegree ≤ R.natDegree :=
  negative_binomial_remainder_degree_barrier (a := 1) (b := 1) (by norm_num)
    (by simpa using hid) hdeg hneg

/-- The plus-cyclotomic half-degree special case. -/
theorem negative_remainder_half_degree_barrier {F Q R : ℚ[X]} {g j : ℕ}
    (hj : 2 ≤ j) (hid : X^g + 1 = Q * F^j + R)
    (hdeg : R.natDegree < g) (hneg : R.leadingCoeff < 0) :
    j * F.natDegree ≤ 2 * R.natDegree :=
  negative_binomial_remainder_half_degree_barrier (a := 1) (b := 1) (by norm_num)
    hj (by simpa using hid) hdeg hneg

#print axioms negative_binomial_remainder_degree_barrier
#print axioms negative_binomial_remainder_half_degree_barrier
#print axioms negative_remainder_degree_barrier
#print axioms negative_remainder_half_degree_barrier

end Constructive396
