import CarryCounts

/-!
Exact moving-prime counts for the Erdős 396 sieve.
Credit: Trevor Loucks. Uses @mv2sa's notes #445355 and #446398
(PrimePowerOffsets and CarryCounts); this does not solve Erdős 396.
-/

namespace Erdos396Moving

open Finset Erdos396Offsets
open scoped Classical

/-- Positive cofactors whose central binomial valuation pays both a fixed
initial demand and their own, varying, p-adic valuation. -/
noncomputable def movingCount (p D a : ℕ) : ℕ :=
  #{b ∈ range (p^D) | 0 < b ∧ a + b.factorization p ≤ b.centralBinom.factorization p}

private noncomputable def unitCount (p D a : ℕ) : ℕ :=
  #{b ∈ range (p^D) | ¬ p ∣ b ∧ a ≤ b.centralBinom.factorization p}

private theorem central_mul {p b : ℕ} (hp : p.Prime) :
    (p*b).centralBinom.factorization p = b.centralBinom.factorization p := by
  simpa using valuation_low_offset (p := p) (e := 1) (b := b) (i := 0)
    hp (by decide) (by simpa using hp.pos)

private theorem plain_count {p D a : ℕ} (hp : p.Prime) :
    #{b ∈ range (p^D) | a ≤ b.centralBinom.factorization p} = payingCount p D 0 a := by
  have hpos : 0 < p^a := pow_pos hp.pos _
  have hv (b : ℕ) : (p^a*b).centralBinom.factorization p =
      b.centralBinom.factorization p := by
    simpa using valuation_split_no_carry (p := p) (e := a) (b := b) (i := 0) hp
      (by simpa using hpos)
  have hpred (b : ℕ) : p^a ∣ (p^a*b).centralBinom ↔ a ≤ b.centralBinom.factorization p := by
    rw [hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero _), hv]
  simpa [hpred, incoming, Nat.not_le_of_gt hpos] using
    (prime_power_count (p := p) (e := a) (i := 0) (d := D) hp hpos)

private theorem multiples_card {p M : ℕ} (hp : 0 < p) (P : ℕ → Prop) :
    #{b ∈ range (p*M) | p ∣ b ∧ P b} = #{x ∈ range M | P (p*x)} := by
  symm
  apply card_bij (fun x _ => p*x)
  · intro x hx
    obtain ⟨hx, hP⟩ := mem_filter.mp hx
    exact mem_filter.mpr ⟨mem_range.mpr ((Nat.mul_lt_mul_left hp).mpr (mem_range.mp hx)),
      dvd_mul_right _ _, hP⟩
  · intro x _ y _ h
    exact Nat.eq_of_mul_eq_mul_left hp h
  · intro b hb
    obtain ⟨hb, hd, hP⟩ := mem_filter.mp hb
    obtain ⟨x, rfl⟩ := hd
    refine ⟨x, mem_filter.mpr ⟨mem_range.mpr ?_, hP⟩, rfl⟩
    exact (Nat.mul_lt_mul_left hp).mp (mem_range.mp hb)

private theorem plain_partition {p D a : ℕ} (hp : p.Prime) :
    payingCount p D 0 a + unitCount p (D+1) a = payingCount p (D+1) 0 a := by
  let s := (range (p^(D+1))).filter (fun b => a ≤ b.centralBinom.factorization p)
  have hm : #(s.filter (fun b => p ∣ b)) = payingCount p D 0 a := by
    have h := multiples_card (M := p^D) hp.pos (fun b => a ≤ b.centralBinom.factorization p)
    have h' : #(s.filter (fun b => p ∣ b)) =
        #{x ∈ range (p^D) | a ≤ x.centralBinom.factorization p} := by
      simp_rw [central_mul hp] at h
      convert h using 1
      congr 1
      ext b
      simp [s, and_comm, and_left_comm, pow_succ']
    exact h'.trans (plain_count hp)
  have hu : #(s.filter (fun b => ¬ p ∣ b)) = unitCount p (D+1) a := by
    simp [s, unitCount, filter_filter, and_comm]
  have h := card_filter_add_card_filter_not (s := s) (fun b => p ∣ b)
  rw [hm, hu] at h
  exact h.trans (plain_count hp)

private theorem moving_partition {p D a : ℕ} (hp : p.Prime) :
    movingCount p (D+1) a = movingCount p D (a+1) + unitCount p (D+1) a := by
  let s := (range (p^(D+1))).filter
    (fun b => 0 < b ∧ a+b.factorization p ≤ b.centralBinom.factorization p)
  have hpred (x : ℕ) :
      (0 < p*x ∧ a+(p*x).factorization p ≤ (p*x).centralBinom.factorization p) ↔
      (0 < x ∧ a+1+x.factorization p ≤ x.centralBinom.factorization p) := by
    by_cases hx : x = 0
    · simp [hx]
    · have hxpos : 0 < x := Nat.pos_of_ne_zero hx
      simp [Nat.mul_pos hp.pos hxpos, hxpos, Nat.factorization_mul hp.ne_zero hx,
        hp.factorization_self, central_mul hp, Nat.add_assoc]
  have hm : #(s.filter (fun b => p ∣ b)) = movingCount p D (a+1) := by
    have h := multiples_card (M := p^D) hp.pos
      (fun b => 0 < b ∧ a+b.factorization p ≤ b.centralBinom.factorization p)
    simp_rw [hpred] at h
    unfold movingCount
    convert h using 1
    congr 1
    ext b
    simp [s, and_comm, and_left_comm, pow_succ']
  have hu : #(s.filter (fun b => ¬ p ∣ b)) = unitCount p (D+1) a := by
    unfold unitCount
    congr 1
    ext b
    by_cases hd : p ∣ b
    · simp [s, hd]
    · have hb : 0 < b := Nat.pos_of_ne_zero (by intro h; simp [h] at hd)
      simp [s, hd, hb, Nat.factorization_eq_zero_of_not_dvd hd]
  have h := card_filter_add_card_filter_not (s := s) (fun b => p ∣ b)
  rw [hm, hu] at h
  exact h.symm

/-- Exact recurrence with all p-adic exponents included, rather than a fixed power. -/
theorem movingCount_succ {p D a : ℕ} (hp : p.Prime) :
    movingCount p (D+1) a =
      payingCount p (D+1) 0 a - payingCount p D 0 a + movingCount p D (a+1) := by
  have hplain := plain_partition (D := D) (a := a) hp
  have hmove := moving_partition (D := D) (a := a) hp
  omega

theorem movingCount_zero (p a : ℕ) : movingCount p 0 a = 0 := by
  simp [movingCount]

/-- An executable recurrence expressed using the lead's exact carry counts. -/
def movingTable (p : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => 0
  | D+1, a => payingCount p (D+1) 0 a - payingCount p D 0 a + movingTable p D (a+1)

/-- The table counts precisely the positive cofactors satisfying the varying demand. -/
theorem movingTable_correct {p : ℕ} (hp : p.Prime) (D a : ℕ) :
    movingTable p D a = movingCount p D a := by
  induction D generalizing a with
  | zero => simp [movingTable, movingCount_zero]
  | succ D ih => rw [movingTable, ih, movingCount_succ hp]

/-- For a low residue, the entire prime demand of a width-w window is
one plus the cofactor valuation. -/
theorem moving_row_iff {p w r b : ℕ} (hp : p.Prime) (hw : 2*w < p)
    (hr : r < w) (hb : 0 < b) :
    ((p*b+r).descFactorial w).factorization p ≤ (p*b+r).centralBinom.factorization p ↔
      1+b.factorization p ≤ b.centralBinom.factorization p := by
  have hpn : p ≤ p*b := Nat.le_mul_of_pos_right p hb
  have hn : w ≤ p*b+r := by omega
  have hd : p ∣ p*b+r-r := by simp
  rw [single_prime_row (by omega : w ≤ p) hn hr hd, Nat.add_sub_cancel,
    Nat.factorization_mul hp.ne_zero hb.ne', Finsupp.add_apply, hp.factorization_self]
  have hv := valuation_low_offset (p := p) (e := 1) (b := b) (i := r)
    hp (by decide) (by omega)
  have hv' : (p*b+r).centralBinom.factorization p = b.centralBinom.factorization p := by
    simpa using hv
  rw [hv']

/-- An offset beyond the window contributes no factor of this prime. -/
private theorem outside_row {p w r b : ℕ} (hr : r < p) (hw : w ≤ r) :
    ((p*b+r).descFactorial w).factorization p = 0 := by
  have hzero (j : ℕ) (hj : j < w) : (p*b+r-j).factorization p = 0 := by
    apply Nat.factorization_eq_zero_of_not_dvd
    intro hd
    have hn : j ≤ p*b+r := by omega
    have hmod : (p*b+r)%p = j := calc
      _ = ((p*b+r-j)+j)%p := by rw [Nat.sub_add_cancel hn]
      _ = j := by
        rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hd, zero_add,
          Nat.mod_mod, Nat.mod_eq_of_lt (by omega : j < p)]
    have hh : (p*b+r)%p = r := by simp [Nat.mod_eq_of_lt hr]
    omega
  rw [Nat.descFactorial_eq_prod_range, Nat.factorization_prod_apply]
  · exact sum_eq_zero (fun j hj => hzero j (mem_range.mp hj))
  · intro j hj
    have := mem_range.mp hj
    omega

/-- Each residue below the width has precisely the same moving-demand count. -/
theorem moving_row_count {p D w r : ℕ} (hp : p.Prime) (hw : 2*w < p) (hr : r < w) :
    #{b ∈ range (p^D) | w ≤ p*b+r ∧
      ((p*b+r).descFactorial w).factorization p ≤ (p*b+r).centralBinom.factorization p} =
      movingCount p D 1 := by
  unfold movingCount
  congr 1
  apply filter_congr
  intro b _
  by_cases hb : b = 0
  · simp [hb, Nat.not_le_of_gt hr]
  · have hbpos : 0 < b := Nat.pos_of_ne_zero hb
    have hpn : p ≤ p*b := Nat.le_mul_of_pos_right p hbpos
    have hn : w ≤ p*b+r := by omega
    simp [hbpos, hn, moving_row_iff hp hw hr hbpos]

/-- Summing the p residue classes gives the exact count in a full base-power interval.
All prime powers in each row are included in the condition. -/
theorem window_count_by_residues {p D w : ℕ} (hp : p.Prime) (hw : 2*w < p) :
    (∑ r ∈ range p, #{b ∈ range (p^D) | w ≤ p*b+r ∧
      ((p*b+r).descFactorial w).factorization p ≤ (p*b+r).centralBinom.factorization p}) =
      (p-w)*p^D + w*movingCount p D 1 := by
  let f := fun r => #{b ∈ range (p^D) | w ≤ p*b+r ∧
    ((p*b+r).descFactorial w).factorization p ≤ (p*b+r).centralBinom.factorization p}
  have hsmall : ∑ r ∈ Ico 0 w, f r = w*movingCount p D 1 := by
    have heq : ∀ r ∈ Ico 0 w, f r = movingCount p D 1 := by
      intro r hr
      exact moving_row_count hp hw (mem_Ico.mp hr).2
    simp only [sum_congr rfl heq, sum_const, Nat.card_Ico, Nat.sub_zero, nsmul_eq_mul, Nat.cast_id]
  have hlarge : ∑ r ∈ Ico w p, f r = (p-w)*p^D := by
    have heq : ∀ r ∈ Ico w p, f r = p^D := by
      intro r hr
      obtain ⟨hwr, hrp⟩ := mem_Ico.mp hr
      have hn (b : ℕ) : w ≤ p*b+r := by omega
      simp [f, hn, outside_row hrp hwr]
    simp only [sum_congr rfl heq, sum_const, Nat.card_Ico, nsmul_eq_mul, Nat.cast_id]
  change ∑ r ∈ range p, f r = _
  rw [← Nat.Ico_zero_eq_range, ← sum_Ico_consecutive _ (Nat.zero_le w) (by omega : w ≤ p),
    hsmall, hlarge]
  omega

#print axioms movingCount_succ
#print axioms movingTable_correct
#print axioms moving_row_count
#print axioms window_count_by_residues

end Erdos396Moving
