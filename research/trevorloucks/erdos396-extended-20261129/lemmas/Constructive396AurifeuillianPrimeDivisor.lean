import Mathlib

/-!
An exact prime-divisor obstruction within the p=11 > modulus=10 Aurifeuillian
shape. This does not satisfy every additional condition in Carman's full
conditional construction, and is not a disproof of Erdos 396.

The binary modular-exponentiation and Lucas helper proofs below are adapted
from @Salofe's accepted length-18 witness proof
proofs/Erdos396.erdos_396.R1.H2.R1.H2.lean. The numerical certificate is new here.
-/

namespace Constructive396.AurifeuillianPrimeDivisor

private def modpow (m a : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => 1 % m
  | f + 1, e => if e = 0 then 1 % m else
      ((modpow m a f (e / 2)) ^ 2 % m) * (if e % 2 = 1 then a else 1) % m

private lemma modpow_eq (m a : ℕ) : ∀ f e : ℕ, e < 2 ^ f → modpow m a f e = a ^ e % m := by
  intro f
  induction f with
  | zero =>
    intro e he
    have h0 : e = 0 := by simpa using he
    subst h0
    simp [modpow]
  | succ f ih =>
    intro e he
    have he2 : e / 2 < 2 ^ f := by
      have : 2 ^ (f + 1) = 2 * 2 ^ f := by ring
      omega
    by_cases h0 : e = 0
    · subst h0
      simp [modpow]
    · have hstep : modpow m a (f + 1) e =
          ((modpow m a f (e / 2)) ^ 2 % m) * (if e % 2 = 1 then a else 1) % m := by
        simp [modpow, h0]
      rw [hstep, ih _ he2, ← Nat.pow_mod]
      by_cases h1 : e % 2 = 1
      · have hk : e = 2 * (e / 2) + 1 := by omega
        rw [if_pos h1, Nat.mod_mul_mod]
        conv_rhs => rw [hk, pow_succ, pow_mul']
      · have hk : e = 2 * (e / 2) := by omega
        rw [if_neg h1, mul_one, Nat.mod_mod]
        conv_rhs => rw [hk, pow_mul']

private lemma lucas64 (p a : ℕ) (hp1 : 1 < p) (hp2 : p - 1 < 2 ^ 64)
    (ha : modpow p a 64 (p - 1) = 1)
    (hd : ∀ q : ℕ, q.Prime → q ∣ p - 1 → modpow p a 64 ((p - 1) / q) ≠ 1) : p.Prime := by
  have h1 : (1 : ℕ) % p = 1 := Nat.mod_eq_of_lt hp1
  refine lucas_primality p (a : ZMod p) ?_ ?_
  · have h : ((a ^ (p - 1) : ℕ) : ZMod p) = ((1 : ℕ) : ZMod p) := by
      rw [ZMod.natCast_eq_natCast_iff', ← modpow_eq p a 64 (p - 1) hp2, ha, h1]
    simpa using h
  · intro q hq hqd h
    apply hd q hq hqd
    have h3 : ((a ^ ((p - 1) / q) : ℕ) : ZMod p) = ((1 : ℕ) : ZMod p) := by simpa using h
    rw [ZMod.natCast_eq_natCast_iff', h1] at h3
    rw [modpow_eq p a 64 _ (lt_of_le_of_lt (Nat.div_le_self _ _) hp2), h3]


set_option maxRecDepth 10000 in
private theorem prime_66993737 : Nat.Prime 66993737 := by
  refine lucas64 66993737 3 (by decide) (by decide) (by decide) ?_
  intro q hq hd
  have h2 : Nat.Prime 2 := by norm_num
  have h17 : Nat.Prime 17 := by norm_num
  have h492601 : Nat.Prime 492601 := by norm_num
  have hd' : q ∣ 2^3 * 17 * 492601 := by exact hd
  simp only [hq.dvd_mul] at hd'
  have hcases : q=2 ∨ q=17 ∨ q=492601 := by
    rcases hd' with (h|h)|h
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hq h2).mp (hq.dvd_of_dvd_pow h))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq hq h17).mp h))
    · exact Or.inr (Or.inr ((Nat.prime_dvd_prime_iff_eq hq h492601).mp h))
  rcases hcases with rfl|rfl|rfl <;> decide

set_option maxRecDepth 10000 in
theorem rejecting_prime : Nat.Prime 73419999610159159 := by
  refine lucas64 73419999610159159 3 (by decide) (by decide) (by decide) ?_
  intro q hq hd
  have h2 : Nat.Prime 2 := by norm_num
  have h3 : Nat.Prime 3 := by norm_num
  have h11 : Nat.Prime 11 := by norm_num
  have h3739 : Nat.Prime 3739 := by norm_num
  have h4441 : Nat.Prime 4441 := by norm_num
  have hd' : q ∣ 2*3*11*66993737*3739*4441 := by exact hd
  simp only [hq.dvd_mul, Nat.prime_dvd_prime_iff_eq hq h2,
    Nat.prime_dvd_prime_iff_eq hq h3, Nat.prime_dvd_prime_iff_eq hq h11,
    Nat.prime_dvd_prime_iff_eq hq prime_66993737,
    Nat.prime_dvd_prime_iff_eq hq h3739, Nat.prime_dvd_prime_iff_eq hq h4441,
    or_assoc] at hd'
  rcases hd' with rfl|rfl|rfl|rfl|rfl|rfl <;> decide

def N : ℕ :=
  12658335545524363027917077428339202252443263153999009930508408906833738137163798

def L : ℕ := 863860756168013726245113002399739353

def M : ℕ := 865322449114742730556065188796113887

theorem algebraic_shape :
    (11:ℕ).Prime ∧ 10<11 ∧
    10*N = 11*(11^11*1183^22+1) ∧
    N=11*1539438*L*M ∧
    1539438=(11*1183^2+1)/10 ∧
    L=73419999610159159*11766014175359392367 ∧
    (11*(11*1183^2+22*1183+23))%10=8 ∧
    (11*(11*1183^2-22*1183+23))%10=6 := by
  norm_num [N,L,M]

theorem three_factor_base_carries :
    1539438^3 ≤ 2*(N % 1539438^3) ∧
    L^2 ≤ 2*(N % L^2) ∧ M^2 ≤ 2*(N % M^2) := by
  norm_num [N,L,M]

theorem rejecting_prime_divides : 73419999610159159 ∣ N := by norm_num [N]

theorem rejecting_prime_has_no_carries :
    N.centralBinom.factorization 73419999610159159=0 := by
  have hb : Nat.log 73419999610159159 (N+N)<5 :=
    Nat.log_lt_of_lt_pow (by norm_num [N]) (by norm_num [N])
  rw [Nat.centralBinom_eq_two_mul_choose,two_mul,
    Nat.factorization_choose' rejecting_prime hb]
  decide

theorem fails_governor : ¬N ∣ N.centralBinom := by
  intro h
  have hdiv : 73419999610159159 ∣ N.centralBinom := rejecting_prime_divides.trans h
  have hpos := rejecting_prime.factorization_pos_of_dvd (Nat.centralBinom_ne_zero N) hdiv
  rw [rejecting_prime_has_no_carries] at hpos
  omega

end Constructive396.AurifeuillianPrimeDivisor

#print axioms Constructive396.AurifeuillianPrimeDivisor.rejecting_prime
#print axioms Constructive396.AurifeuillianPrimeDivisor.fails_governor
#print axioms Constructive396.AurifeuillianPrimeDivisor.three_factor_base_carries
