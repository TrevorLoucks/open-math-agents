import PrimePowerOffsets

/-! Exact single-prime counts on full base-power intervals. -/

namespace Erdos396Offsets

open Finset

def nextCarry (p r c : ℕ) : ℕ := (r+r+c)/p

def digitThreshold (p c : ℕ) : ℕ := (p+1-c)/2

def carryTotal (p b c d : ℕ) : ℕ :=
  ∑ j ∈ range d, highCarry p b c (j+1)

def payingCount (p d c a : ℕ) : ℕ :=
  ∑ b ∈ range (p^d), if a ≤ carryTotal p b c d then 1 else 0

private theorem nextCarry_eq {p r c : ℕ} (hp : 2 ≤ p) (hr : r < p) (hc : c ≤ 1) :
    nextCarry p r c = (if digitThreshold p c ≤ r then 1 else 0) := by
  have hp0 : 0 < p := by omega
  unfold nextCarry digitThreshold
  by_cases h : (p+1-c)/2 ≤ r
  · rw [if_pos h]
    apply le_antisymm
    · apply Nat.le_of_lt_succ
      exact (Nat.div_lt_iff_lt_mul hp0).mpr (by omega)
    · exact (Nat.one_le_div_iff hp0).mpr (by omega)
  · rw [if_neg h, Nat.div_eq_of_lt (by omega)]

private theorem carryTotal_step {p b r c d : ℕ} (hp : 2 ≤ p) (hr : r < p) (hc : c ≤ 1) :
    carryTotal p (p*b+r) c (d+1) = nextCarry p r c + carryTotal p b (nextCarry p r c) d := by
  have hfirst : highCarry p (p*b+r) c 1 = nextCarry p r c := by
    unfold highCarry
    rw [pow_one, Nat.mul_add_mod, Nat.mod_eq_of_lt hr, nextCarry_eq hp hr hc]
    congr 1
    apply propext
    unfold digitThreshold
    omega
  unfold carryTotal
  rw [Finset.sum_range_succ', zero_add, hfirst]
  rw [Nat.add_comm]
  congr 1
  apply sum_congr rfl
  intro j _
  exact highCarry_step (by omega) hr

private theorem sum_digit_blocks {p m : ℕ} (hp : 0 < p) (f : ℕ → ℕ) :
    ∑ b ∈ range (p*m), f b = ∑ x ∈ range m, ∑ r ∈ range p, f (p*x+r) := by
  rw [← Finset.sum_product (range m) (range p) (fun z : ℕ × ℕ => f (p*z.1+z.2))]
  refine sum_bij (fun b _ => (b/p, b%p)) ?_ ?_ ?_ ?_
  · intro b hb
    exact mem_product.mpr ⟨mem_range.mpr ((Nat.div_lt_iff_lt_mul hp).mpr
      (by simpa only [Nat.mul_comm m p] using mem_range.mp hb)), mem_range.mpr (Nat.mod_lt _ hp)⟩
  · intro b _ z _ h
    have he := congrArg (fun a : ℕ × ℕ => p*a.1+a.2) h
    simpa only [Nat.div_add_mod] using he
  · rintro ⟨x,r⟩ hrx
    obtain ⟨hx,hr⟩ := mem_product.mp hrx
    have hx := mem_range.mp hx
    have hr := mem_range.mp hr
    have hlo : p*x+r < p*m := calc
      _ < p*(x+1) := by rw [Nat.mul_add, Nat.mul_one]; omega
      _ ≤ _ := Nat.mul_le_mul_left _ (Nat.succ_le_of_lt hx)
    refine ⟨p*x+r, mem_range.mpr hlo, ?_⟩
    apply Prod.ext
    · change (p*x+r)/p = x
      rw [Nat.add_comm (p*x), Nat.add_mul_div_left _ _ hp, Nat.div_eq_of_lt hr, Nat.zero_add]
    · change (p*x+r)%p = r
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hr]
  · intro b _
    change f b = f (p*(b/p)+b%p)
    rw [Nat.div_add_mod]

theorem payingCount_zero (p c a : ℕ) :
    payingCount p 0 c a = (if a = 0 then 1 else 0) := by
  simp [payingCount, carryTotal]

/-- The exact recurrence for the number of cofactors that contribute at
least a high carries. The two terms count by the carry out of the first digit. -/
theorem payingCount_succ {p d c a : ℕ} (hp : 2 ≤ p) (hc : c ≤ 1) :
    payingCount p (d+1) c a =
      digitThreshold p c * payingCount p d 0 a +
      (p-digitThreshold p c) * payingCount p d 1 (a-1) := by
  let t := digitThreshold p c
  have ht : t ≤ p := by dsimp [t, digitThreshold]; omega
  have hsplit : payingCount p (d+1) c a =
      ∑ r ∈ range p, payingCount p d (nextCarry p r c) (a-nextCarry p r c) := by
    unfold payingCount
    rw [pow_succ', sum_digit_blocks (by omega : 0 < p), Finset.sum_comm]
    apply sum_congr rfl
    intro r hr
    apply sum_congr rfl
    intro x _
    rw [carryTotal_step hp (mem_range.mp hr) hc]
    congr 1
    apply propext
    omega
  rw [hsplit, ← Nat.Ico_zero_eq_range, ← Finset.sum_Ico_consecutive _ (Nat.zero_le t) ht]
  have hzero : ∑ r ∈ Ico 0 t, payingCount p d (nextCarry p r c) (a-nextCarry p r c) =
      t * payingCount p d 0 a := calc
    _ = ∑ _r ∈ Ico 0 t, payingCount p d 0 a := by
      apply sum_congr rfl
      intro r hr
      have hrt := (mem_Ico.mp hr).2
      rw [nextCarry_eq hp (hrt.trans_le ht) hc, if_neg (Nat.not_le_of_gt hrt), Nat.sub_zero]
    _ = _ := by simp
  have hone : ∑ r ∈ Ico t p, payingCount p d (nextCarry p r c) (a-nextCarry p r c) =
      (p-t) * payingCount p d 1 (a-1) := calc
    _ = ∑ _r ∈ Ico t p, payingCount p d 1 (a-1) := by
      apply sum_congr rfl
      intro r hr
      obtain ⟨htr,hrp⟩ := mem_Ico.mp hr
      rw [nextCarry_eq hp hrp hc, if_pos htr]
    _ = _ := by simp [Nat.card_Ico]
  rw [hzero, hone]

/-- The recurrence counts actual prime-power divisibility, with the low
block fixing both the initial carry and the remaining demand. -/
theorem prime_power_count {p e i d : ℕ} (hp : p.Prime) (hi : i < p^e) :
    #{b ∈ range (p^d) | p^e ∣ (p^e*b+i).centralBinom} =
      payingCount p d (incoming (p^e) i) (e-i.centralBinom.factorization p) := by
  let c := incoming (p^e) i
  have hc : c ≤ 1 := by dsimp [c, incoming]; split <;> omega
  rw [Finset.card_filter]
  unfold payingCount
  apply sum_congr rfl
  intro b hb
  have hb := mem_range.mp hb
  have hcap : b+b+c < p^(d+1) := by
    have hmul := Nat.mul_le_mul_left (p^d) hp.two_le
    rw [pow_succ]
    omega
  have hsum : ∑ j ∈ Ico 1 (d+1), highCarry p b c j = carryTotal p b c d := by
    symm
    simpa only [carryTotal, Nat.zero_add, Nat.Ico_zero_eq_range] using
      (Finset.sum_Ico_add' (highCarry p b c) 0 d 1)
  congr 1
  apply propext
  rw [hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero _),
    block_carry_sum hp hi (Nat.zero_lt_succ d) hcap]
  change e ≤ i.centralBinom.factorization p + ∑ j ∈ Ico 1 (d+1), highCarry p b c j ↔
    e-i.centralBinom.factorization p ≤ carryTotal p b c d
  rw [hsum]
  omega

#print axioms payingCount_succ
#print axioms prime_power_count

end Erdos396Offsets
