/-
Copyright 2026 Trevor Loucks.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

import Mathlib

/-!
A checked obstruction to the proposed induction m ↦ m(m+1) for
m ∣ centralBinom m. All large central-binomial claims are reduced to
Kummer counts over at most ten base-power cuts; no large binomial is
evaluated. Credit: Trevor Loucks.
-/

namespace Erdos396SuccessorProduct

private theorem valuation_988_two :
    (988 : ℕ).centralBinom.factorization 2 = 7 := by
  have hb : Nat.log 2 (988 + 988) < 11 :=
    Nat.log_lt_of_lt_pow (by norm_num) (by norm_num)
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' Nat.prime_two hb]
  decide +kernel

private theorem valuation_988_thirteen :
    (988 : ℕ).centralBinom.factorization 13 = 1 := by
  have hb : Nat.log 13 (988 + 988) < 3 :=
    Nat.log_lt_of_lt_pow (by norm_num) (by norm_num)
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (by norm_num : Nat.Prime 13) hb]
  decide +kernel

private theorem valuation_988_nineteen :
    (988 : ℕ).centralBinom.factorization 19 = 1 := by
  have hb : Nat.log 19 (988 + 988) < 3 :=
    Nat.log_lt_of_lt_pow (by norm_num) (by norm_num)
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (by norm_num : Nat.Prime 19) hb]
  decide +kernel

/-- The starting value satisfies the width-one divisibility condition. -/
theorem starting_value_good : 988 ∣ (988 : ℕ).centralBinom := by
  have h4 : 4 ∣ (988 : ℕ).centralBinom := by
    change 2 ^ 2 ∣ _
    apply (Nat.prime_two.pow_dvd_iff_le_factorization
      (Nat.centralBinom_ne_zero 988)).mpr
    rw [valuation_988_two]
    norm_num
  have h13 : 13 ∣ (988 : ℕ).centralBinom := by
    have hp : Nat.Prime 13 := by norm_num
    have h := (hp.pow_dvd_iff_le_factorization
      (Nat.centralBinom_ne_zero 988) (k := 1)).mpr
      (by rw [valuation_988_thirteen])
    simpa using h
  have h19 : 19 ∣ (988 : ℕ).centralBinom := by
    have hp : Nat.Prime 19 := by norm_num
    have h := (hp.pow_dvd_iff_le_factorization
      (Nat.centralBinom_ne_zero 988) (k := 1)).mpr
      (by rw [valuation_988_nineteen])
    simpa using h
  have h52 : 52 ∣ (988 : ℕ).centralBinom := by
    exact (show Nat.Coprime 4 13 by decide).mul_dvd_of_dvd_of_dvd h4 h13
  exact (show Nat.Coprime 52 19 by decide).mul_dvd_of_dvd_of_dvd h52 h19

/-- 977132 has base-23 digits 3,11,7,3,0. No digit causes a carry. -/
theorem rejecting_valuation_23 :
    (977132 : ℕ).centralBinom.factorization 23 = 0 := by
  have hb : Nat.log 23 (977132 + 977132) < 5 :=
    Nat.log_lt_of_lt_pow (by norm_num) (by norm_num)
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (by norm_num : Nat.Prime 23) hb]
  decide +kernel

/-- The second new prime, 43, also rejects the transformed value. -/
theorem rejecting_valuation_43 :
    (977132 : ℕ).centralBinom.factorization 43 = 0 := by
  have hb : Nat.log 43 (977132 + 977132) < 4 :=
    Nat.log_lt_of_lt_pow (by norm_num) (by norm_num)
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' (by norm_num : Nat.Prime 43) hb]
  decide +kernel

theorem transformed_value_bad : ¬ 977132 ∣ (977132 : ℕ).centralBinom := by
  intro h
  have hp : Nat.Prime 23 := by norm_num
  have hd : 23 ∣ (977132 : ℕ).centralBinom :=
    dvd_trans (by norm_num : 23 ∣ 977132) h
  have hv := hp.factorization_pos_of_dvd (Nat.centralBinom_ne_zero 977132) hd
  rw [rejecting_valuation_23] at hv
  omega

/-- A single explicit counterexample rules out the unrestricted recurrence. -/
theorem recurrence_counterexample :
    988 ∣ (988 : ℕ).centralBinom ∧
      ¬ 988 * (988 + 1) ∣ (988 * (988 + 1) : ℕ).centralBinom :=
  ⟨starting_value_good, transformed_value_bad⟩

theorem recurrence_not_preserving :
    ¬ ∀ m : ℕ, m ∣ m.centralBinom →
      m * (m + 1) ∣ (m * (m + 1)).centralBinom := by
  intro h
  exact transformed_value_bad (h 988 starting_value_good)

end Erdos396SuccessorProduct
