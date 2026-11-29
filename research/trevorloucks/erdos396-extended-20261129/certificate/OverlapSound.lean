import OverlapMask

namespace Erdos396Overlap

open Finset

private theorem periodicBits_succ {spacing count : ℕ} (hspacing : 0 < spacing) :
    periodicBits spacing (count+1) = 2^spacing * periodicBits spacing count + 1 := by
  have hbase : 2 ≤ (2 : ℕ)^spacing := Nat.one_lt_two_pow hspacing.ne'
  have hsum (k : ℕ) : periodicBits spacing k = ∑ i ∈ range k, (2^spacing)^i := by
    simp only [periodicBits, lowBits, Nat.shiftLeft_eq, Nat.one_mul, pow_mul]
    exact (Nat.geomSum_eq hbase k).symm
  rw [hsum, hsum, sum_range_succ']
  simp only [pow_zero, pow_succ', mul_sum, add_comm]

private theorem periodicBits_sound {spacing count index : ℕ} (hspacing : 0 < spacing)
    (h : (periodicBits spacing count).testBit index = true) : spacing ∣ index := by
  induction count generalizing index with
  | zero => simp [periodicBits, lowBits] at h
  | succ count ih =>
    rw [periodicBits_succ hspacing, Nat.testBit_two_pow_mul_add _
      (Nat.one_lt_two_pow hspacing.ne')] at h
    split at h
    · have hz := Nat.testBit_one_eq_true_iff_self_eq_zero.mp h
      simp [hz]
    · rename_i hge
      have hd := Nat.dvd_add (dvd_refl spacing) (ih h)
      rwa [Nat.add_sub_cancel' (by omega : spacing ≤ index)] at hd

private theorem firstMultiple_sound (base q : ℕ) (hq : 0 < q) :
    q ∣ base + firstMultiple base q := by
  unfold firstMultiple
  split
  · rename_i hr
    rw [Nat.add_zero]
    exact Nat.dvd_of_mod_eq_zero hr
  · have hremainder := Nat.mod_lt base hq
    have hsum := Nat.div_add_mod base q
    refine ⟨base/q+1, ?_⟩
    rw [Nat.mul_succ]
    omega

private theorem periodicMask_sound {base size q index : ℕ}
    (h : (periodicMask base size q).testBit index = true) :
    rough q ∧ q ∣ base+index := by
  dsimp only [periodicMask] at h
  split at h
  · rename_i hok
    have hr : rough q := hok.1
    have hq : 0 < q := by have := hr.1; omega
    simp only [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq, ge_iff_le] at h
    have hdiv := Nat.dvd_add (firstMultiple_sound base q hq) (periodicBits_sound hq h.2)
    have hadd : base+firstMultiple base q+(index-firstMultiple base q) = base+index := by omega
    rw [hadd] at hdiv
    exact ⟨hr, hdiv⟩
  · simp at h

private theorem explicitMask_sound {base offset index : ℕ}
    (h : (explicitMask base offset).testBit index = true) :
    ∃ q : ℕ, rough q ∧ q ∣ base+index := by
  unfold explicitMask at h
  split at h
  · rename_i hr
    simp only [Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow, decide_eq_true_eq] at h
    subst index
    exact ⟨_, hr, Nat.div_dvd_of_dvd (Nat.gcd_dvd_left _ _)⟩
  · simp at h

private theorem mergedMask_sound {α : Type} (mask : α → ℕ) (cert : List α) {index : ℕ}
    (h : (mergedMask mask cert).testBit index = true) :
    ∃ x ∈ cert, (mask x).testBit index = true := by
  induction cert with
  | nil => simp [mergedMask] at h
  | cons x tail ih =>
    simp only [mergedMask, Nat.testBit_or, Bool.or_eq_true] at h
    obtain h | h := h
    · exact ⟨x, List.mem_cons_self, h⟩
    · obtain ⟨y, hy, hbit⟩ := ih h
      exact ⟨y, List.mem_cons_of_mem _ hy, hbit⟩

private theorem spread_sound {mask count index : ℕ}
    (h : (spread count mask).testBit index = true) :
    ∃ i : ℕ, i < count ∧ i ≤ index ∧ mask.testBit (index-i) = true := by
  induction count generalizing index with
  | zero => simp [spread] at h
  | succ count ih =>
    simp only [spread, Nat.testBit_or, Nat.testBit_shiftLeft, Bool.and_eq_true,
      Bool.or_eq_true, decide_eq_true_eq, ge_iff_le] at h
    obtain ⟨hpos, h⟩ | h := h
    · obtain ⟨i, hi, hindex, hbit⟩ := ih h
      exact ⟨i+1, by omega, by omega, by simpa only [show index-(i+1) = index-1-i by omega]⟩
    · exact ⟨0, Nat.succ_pos _, Nat.zero_le _, by simpa only [Nat.sub_zero]⟩

/-- Every covered endpoint has a row with a nontrivial divisor coprime to 359!. -/
theorem covered_obstruction {start size n : ℕ} {primes rows : List ℕ}
    (hstart : 8 ≤ start) (hcover : Covered start size primes rows)
    (hnlo : start ≤ n) (hnhi : n < start+size) :
    ∃ i : ℕ, i < 9 ∧ ∃ q : ℕ, rough q ∧ q ∣ n-i := by
  let j := n-start
  have hj : j < size := by omega
  have hmask := congrArg (fun x : ℕ => x.testBit j) hcover
  change ((coveringMask start size primes rows) &&& lowBits size).testBit j =
    (lowBits size).testBit j at hmask
  have hlow : (lowBits size).testBit j = true := by
    simp [lowBits, Nat.shiftLeft_eq, hj]
  rw [Nat.testBit_and, hlow, Bool.and_true] at hmask
  rw [coveringMask, Nat.testBit_shiftRight] at hmask
  obtain ⟨i, hi, _, hrow⟩ := spread_sound hmask
  rw [Nat.testBit_or, Bool.or_eq_true] at hrow
  have hreindex : start-8+(8+j-i) = n-i := by omega
  refine ⟨i, hi, ?_⟩
  rcases hrow with h | h
  · obtain ⟨q, _, hq⟩ := mergedMask_sound _ _ h
    obtain ⟨hrough, hdiv⟩ := periodicMask_sound hq
    exact ⟨q, hrough, hreindex ▸ hdiv⟩
  · obtain ⟨r, _, hbit⟩ := mergedMask_sound _ _ h
    obtain ⟨q, hrough, hdiv⟩ := explicitMask_sound hbit
    exact ⟨q, hrough, hreindex ▸ hdiv⟩

def Fits (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a ≤ 359 ∧ b ≤ 359 ∧ c ≤ 359 ∧ 2*359^2 ≤ a*b*c ∧ a*b*c ∣ n

private theorem fits_dvd {n : ℕ} (hn : 0 < n) (hcap : n ≤ 2*359^3) (h : Fits n) :
    n ∣ commonProduct := by
  obtain ⟨a,b,c,ha,hb,hc,hprod,d,he⟩ := h
  have hbnd := (Nat.mul_le_mul_right d hprod).trans (he ▸ hcap)
  have hd : d ≤ 359 := by norm_num at hbnd; omega
  have haPos : 0 < a := by
    by_contra! h
    have haz : a = 0 := by omega
    simp [haz] at hprod
  have hbPos : 0 < b := by
    by_contra! h
    have hbz : b = 0 := by omega
    simp [hbz] at hprod
  have hcPos : 0 < c := by
    by_contra! h
    have hcz : c = 0 := by omega
    simp [hcz] at hprod
  have hdPos : 0 < d := by
    by_contra! h
    have hdz : d = 0 := by omega
    simp [hdz] at he
    omega
  have hab := Nat.mul_dvd_mul (Nat.dvd_factorial haPos ha) (Nat.dvd_factorial hbPos hb)
  have habc := Nat.mul_dvd_mul hab (Nat.dvd_factorial hcPos hc)
  have habcd := Nat.mul_dvd_mul habc (Nat.dvd_factorial hdPos hd)
  have hpow (x : ℕ) : x*x*x*x = x^4 := by simp [pow_succ]
  rw [he, commonProduct, ← hpow, smallFactorial]
  exact habcd

private theorem rough_blocks {q n : ℕ} (hn : 0 < n) (hcap : n ≤ 2*359^3)
    (hq : rough q) (hd : q ∣ n) : ¬ Fits n := by
  intro hfit
  have hdiv := hd.trans (fits_dvd hn hcap hfit)
  have hcop : q.Coprime smallFactorial := hq.2
  have hpow : q.Coprime commonProduct := hcop.pow_right 4
  have hone : q ∣ 1 := hpow.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl _) hdiv
  have hgt := hq.1
  have he := Nat.dvd_one.mp hone
  omega

def NoFullWindow (start stop : ℕ) : Prop :=
  ∀ n : ℕ, start ≤ n → n < stop → ¬ ∀ i < 9, Fits (n-i)

theorem noFullWindow_of_covered {start size : ℕ} {primes rows : List ℕ}
    (hstart : 9 ≤ start) (hstop : start+size ≤ 2*359^3+1)
    (h : Covered start size primes rows) : NoFullWindow start (start+size) := by
  intro n hnlo hnhi hfit
  obtain ⟨i, hi, q, hrough, hd⟩ := covered_obstruction (by omega) h hnlo hnhi
  have hpos : 0 < n-i := by omega
  have hcap : n-i ≤ 2*359^3 := by omega
  exact rough_blocks hpos hcap hrough hd (hfit i hi)

theorem join_noFullWindow {a b c : ℕ} (left : NoFullWindow a b)
    (right : NoFullWindow b c) : NoFullWindow a c := by
  intro n hlo hhi
  by_cases h : n < b
  · exact left n hlo h
  · exact right n (by omega) hhi

-- The five triples were found and checked by TrevorLoucks, desk note #453833.
theorem even_offsets : ∀ i : ℕ, i < 9 → i % 2 = 0 → Fits (47334876-i) := by
  intro i hi he
  have hcases : i = 0 ∨ i = 2 ∨ i = 4 ∨ i = 6 ∨ i = 8 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl
  · refine ⟨3, 302, 302, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨23, 59, 214, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨4, 223, 314, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨3, 274, 349, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · refine ⟨4, 277, 359, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

theorem overlap_fails (h : NoFullWindow (359^3+9) (2*359^3-8)) (D : ℕ)
    (even all : Finset ℕ)
    (heven : ∀ n, n ∈ even ↔ n ∈ Icc (359^3+9) (2*359^3-9) ∧
      ∀ i < 9, i % 2 = 0 → Fits (n-i))
    (hall : ∀ n, n ∈ all ↔ n ∈ Icc (359^3+9) (2*359^3-9) ∧
      ∀ i < 9, Fits (n-i)) : ¬ even.card ≤ D * all.card := by
  have hpos : 0 < even.card :=
    card_pos.mpr ⟨47334876, (heven _).mpr ⟨by norm_num, even_offsets⟩⟩
  have hempty : all = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro n hn
    obtain ⟨hwindow, hfit⟩ := (hall n).mp hn
    obtain ⟨hlo, hhi⟩ := mem_Icc.mp hwindow
    exact h n hlo (by omega) hfit
  rw [hempty, card_empty, Nat.mul_zero]
  omega

end Erdos396Overlap
