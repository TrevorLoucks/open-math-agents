import Mathlib

namespace Constructive396

/-- A carry for a prime divisor of a polynomial factor must be retested after
multiplying the rational quotient by the square of the complementary factor.
This sufficient criterion states the exact residue and error bounds. -/
theorem cofactor_square_carry {m n a p t q u r : ℕ}
    (hm : 0 < m) (hu : u ≤ m)
    (hquot : a * t^2 = m*q+u)
    (hid : m*n = a*(p*t)^2+r)
    (hhalf : m ≤ 2*u) (hrem : r < (m-u)*p^2) :
    p^2 ≤ 2*(n % p^2) := by
  have huadd : m-u+u=m := Nat.sub_add_cancel hu
  have hrng : u*p^2+r < m*p^2 := by nlinarith
  have heq : m*n = (m*p^2)*q+(u*p^2+r) := by
    calc
      m*n = (a*t^2)*p^2+r := by rw [hid]; ring
      _ = (m*q+u)*p^2+r := by rw [hquot]
      _ = (m*p^2)*q+(u*p^2+r) := by ring
  have hmod := congrArg (fun x => x % (m*p^2)) heq
  rw [Nat.mul_mod_mul_left] at hmod
  simp only [Nat.mul_add_mod, Nat.mod_eq_of_lt hrng] at hmod
  have hb : m*p^2 ≤ 2*u*p^2 := Nat.mul_le_mul_right (p^2) hhalf
  nlinarith

/-- The corresponding criterion when polynomial division has a negative error. -/
theorem cofactor_square_carry_negative {m n a p t q u r : ℕ}
    (hp : 0 < p) (hu : u < m)
    (hquot : a * t^2 = m*q+u)
    (hid : m*n+r = a*(p*t)^2)
    (hhalf : m ≤ 2*u) (hrem : 2*r ≤ (2*u-m)*p^2) :
    p^2 ≤ 2*(n % p^2) := by
  have huadd : 2*u-m+m=2*u := Nat.sub_add_cancel hhalf
  have hbase : 0 < p^2 := pow_pos hp _
  have heq : m*n+r = (m*p^2)*q+u*p^2 := by
    calc
      m*n+r = (a*t^2)*p^2 := by rw [hid]; ring
      _ = (m*q+u)*p^2 := by rw [hquot]
      _ = (m*p^2)*q+u*p^2 := by ring
  have hr : r ≤ u*p^2 := by nlinarith
  have hlo : q*p^2 ≤ n := by nlinarith
  have hhi : n < (q+1)*p^2 := by nlinarith
  have hnadd : q*p^2+(n-q*p^2)=n := Nat.add_sub_of_le hlo
  have hsmall : n-q*p^2 < p^2 := by nlinarith
  have hmod : n % p^2 = n-q*p^2 := by
    nth_rw 1 [← hnadd]
    simp [Nat.add_mod, Nat.mod_eq_of_lt hsmall]
  rw [hmod]
  nlinarith

/-- A composite factor necessarily has a prime divisor whose complementary
factor is at least the square root of the whole factor. -/
theorem composite_large_cofactor {n : ℕ} (hn : 2 ≤ n) (hcomp : ¬n.Prime) :
    ∃ p : ℕ, p.Prime ∧ p ∣ n ∧ n ≤ (n/p)^2 := by
  have hn0 : 0<n := by omega
  have hn1 : n≠1 := by omega
  refine ⟨n.minFac, Nat.minFac_prime hn1, Nat.minFac_dvd n, ?_⟩
  have hle := Nat.minFac_le_div hn0 hcomp
  have heq : n / n.minFac * n.minFac = n := Nat.div_mul_cancel (Nat.minFac_dvd n)
  nlinarith

/-- Thus a complementary-factor bound below sqrt(n), imposed at every prime
factor, already forces primality; it is not a generic almost-prime condition. -/
theorem small_cofactors_force_prime {n b : ℕ} (hn : 2 ≤ n) (hb : b^2<n)
    (h : ∀ p : ℕ, p.Prime → p ∣ n → n/p ≤ b) : n.Prime := by
  by_contra hc
  obtain ⟨p,hp,hpn,hs⟩ := composite_large_cofactor hn hc
  have ht := h p hp hpn
  have hsquare : (n/p)^2 ≤ b^2 := Nat.pow_le_pow_left ht 2
  omega

end Constructive396

#print axioms Constructive396.cofactor_square_carry

#print axioms Constructive396.cofactor_square_carry_negative

#print axioms Constructive396.small_cofactors_force_prime
