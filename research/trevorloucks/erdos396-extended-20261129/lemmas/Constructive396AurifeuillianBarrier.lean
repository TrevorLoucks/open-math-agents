import Mathlib

/-!
A finite obstruction to dropping the prime-value assumption in an Aurifeuillian
construction. Composite-base carries in all three polynomial factors do not
imply carries at their prime divisors. This is not a disproof of Erdos 396.
-/

namespace Constructive396.AurifeuillianBarrier

def N : ℕ := 123268432318777083

theorem factorization_identity :
    N = 3 * ((3 * 591^2 + 1) / 28) *
      (3 * 591^2 - 3 * 591 + 1) * (3 * 591^2 + 3 * 591 + 1) ∧
    28 * N = 3 * (27 * 591^6 + 1) ∧
    1046071 = 13 * 67 * 1201 ∧ 1049617 = 19 * 55243 := by
  norm_num [N]

theorem three_composite_base_carries :
    37423^3 ≤ 2 * (N % 37423^3) ∧
    1046071^2 ≤ 2 * (N % 1046071^2) ∧
    1049617^2 ≤ 2 * (N % 1049617^2) := by
  norm_num [N]

theorem rejecting_prime : Nat.Prime 55243 := by norm_num

theorem rejecting_prime_divides : 55243 ∣ N := by norm_num [N]

theorem rejecting_prime_has_no_carries :
    N.centralBinom.factorization 55243 = 0 := by
  have hb : Nat.log 55243 (N+N) < 4 :=
    Nat.log_lt_of_lt_pow (by norm_num [N]) (by norm_num [N])
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul,
    Nat.factorization_choose' rejecting_prime hb]
  decide

theorem fails_governor : ¬ N ∣ N.centralBinom := by
  intro h
  have hdiv : 55243 ∣ N.centralBinom := rejecting_prime_divides.trans h
  have hpos := rejecting_prime.factorization_pos_of_dvd
    (Nat.centralBinom_ne_zero N) hdiv
  rw [rejecting_prime_has_no_carries] at hpos
  omega

end Constructive396.AurifeuillianBarrier

#print axioms Constructive396.AurifeuillianBarrier.fails_governor
#print axioms Constructive396.AurifeuillianBarrier.three_composite_base_carries
