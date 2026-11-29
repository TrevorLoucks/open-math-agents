import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

/-! The exact prime-local threshold on the cofactor when the low base-p block
is fixed. This includes a carry entering the high block. -/

namespace Erdos396Offsets

open Finset

def incoming (q i : ℕ) : ℕ := if q ≤ i+i then 1 else 0

def highCarry (p b c j : ℕ) : ℕ :=
  if p^j ≤ b%p^j + b%p^j + c then 1 else 0

private theorem incoming_le_one (q i : ℕ) : incoming q i ≤ 1 := by
  unfold incoming
  split <;> omega

private theorem low_div {q i : ℕ} (hq : 0 < q) (hi : i < q) :
    (i+i)/q = incoming q i := by
  unfold incoming
  split
  · rename_i h
    apply le_antisymm
    · apply Nat.le_of_lt_succ
      apply (Nat.div_lt_iff_lt_mul hq).mpr
      omega
    · exact (Nat.one_le_div_iff hq).mpr h
  · exact Nat.div_eq_of_lt (by omega)

private theorem double_lt_bound {p e b i B : ℕ} (hp : 0 < p) (hi : i < p^e)
    (hcap : b+b+incoming (p^e) i < p^B) :
    (p^e*b+i)+(p^e*b+i) < p^(e+B) := by
  have hq : 0 < p^e := pow_pos hp e
  have hsplit : (p^e*b+i)+(p^e*b+i) = p^e*(b+b)+(i+i) := by rw [Nat.mul_add]; omega
  rw [hsplit, pow_add, Nat.mul_comm (p^e) (p^B), ← Nat.div_lt_iff_lt_mul hq,
    Nat.add_comm (p^e*(b+b)), Nat.add_mul_div_left _ _ hq, low_div hq hi]
  omega

private theorem log_bound {p n b : ℕ} (hb : 0 < b) (hn : n < p^b) :
    Nat.log p n < b := by
  by_cases h0 : n = 0
  · simpa [h0] using hb
  · exact Nat.log_lt_of_lt_pow h0 hn

private theorem central_cuts {p n B : ℕ} (hp : p.Prime) (hB : Nat.log p (n+n) < B) :
    n.centralBinom.factorization p = ∑ j ∈ Ico 1 B, highCarry p n 0 j := by
  rw [Nat.centralBinom_eq_two_mul_choose, two_mul, Nat.factorization_choose' hp hB]
  exact (Finset.sum_boole (s := Ico 1 B) _).symm

private theorem remainder_block {p e b i j : ℕ} (hp : 0 < p) (hi : i < p^e) :
    (p^e*b+i) % p^(e+j) = p^e*(b%p^j)+i := by
  rw [pow_add]
  have hsmall : p^e*(b%p^j)+i < p^e*p^j := calc
    _ < p^e*(b%p^j)+p^e := Nat.add_lt_add_left hi _
    _ = p^e*(b%p^j+1) := by rw [Nat.mul_add, Nat.mul_one]
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.succ_le_of_lt (Nat.mod_lt _ (pow_pos hp _)))
  have hsplit : p^e*b+i = (p^e*p^j)*(b/p^j)+(p^e*(b%p^j)+i) := calc
    _ = p^e*(p^j*(b/p^j)+b%p^j)+i := by rw [Nat.div_add_mod]
    _ = _ := by simp only [Nat.mul_add, Nat.mul_assoc, Nat.add_assoc]
  rw [hsplit, Nat.mul_add_mod, Nat.mod_eq_of_lt hsmall]

private theorem carry_above {p e b i j : ℕ} (hp : 0 < p) (hi : i < p^e) :
    highCarry p (p^e*b+i) 0 (e+j) = highCarry p b (incoming (p^e) i) j := by
  unfold highCarry
  rw [remainder_block hp hi, pow_add, Nat.add_zero]
  congr 1
  apply propext
  have hq : 0 < p^e := pow_pos hp e
  rw [show (p^e*(b%p^j)+i)+(p^e*(b%p^j)+i) = p^e*(b%p^j+b%p^j)+(i+i) by
    rw [Nat.mul_add]; omega]
  rw [Nat.mul_comm (p^e) (p^j), ← Nat.le_div_iff_mul_le hq, Nat.add_comm (p^e*(b%p^j+b%p^j)),
    Nat.add_mul_div_left _ _ hq, low_div hq hi, Nat.add_comm (incoming (p^e) i)]

/-- Removing one digit replaces the incoming carry by the carry out of
that digit, and shifts all higher cuts down by one position. -/
theorem highCarry_step {p b r c j : ℕ} (hp : 0 < p) (hr : r < p) :
    highCarry p (p*b+r) c (j+1) = highCarry p b ((r+r+c)/p) j := by
  have hm : (p*b+r)%p^(j+1) = p*(b%p^j)+r := by
    simpa only [pow_one, Nat.add_comm 1 j] using
      remainder_block (e := 1) (j := j) hp (show r < p^1 by simpa only [pow_one] using hr)
  unfold highCarry
  rw [hm, pow_succ]
  congr 1
  apply propext
  rw [show (p*(b%p^j)+r)+(p*(b%p^j)+r)+c = p*(b%p^j+b%p^j)+(r+r+c) by
      rw [Nat.mul_add]; omega,
    ← Nat.le_div_iff_mul_le hp, Nat.add_comm (p*(b%p^j+b%p^j)),
    Nat.add_mul_div_left _ _ hp, Nat.add_comm ((r+r+c)/p)]

/-- The low block contributes its own valuation. Its final carry changes
exactly the inequality used to count each high block carry. -/
theorem block_carry_sum {p e b i B : ℕ} (hp : p.Prime) (hi : i < p^e) (hB : 0 < B)
    (hcap : b+b+incoming (p^e) i < p^B) :
    (p^e*b+i).centralBinom.factorization p =
      i.centralBinom.factorization p + ∑ j ∈ Ico 1 B, highCarry p b (incoming (p^e) i) j := by
  let n := p^e*b+i
  have hlo : i+i < p^(e+1) := by
    have hmul := Nat.mul_le_mul_left (p^e) hp.two_le
    rw [pow_succ]
    omega
  have hfull := double_lt_bound hp.pos hi hcap
  have hlow : ∑ j ∈ Ico 1 (e+1), highCarry p n 0 j =
      ∑ j ∈ Ico 1 (e+1), highCarry p i 0 j := by
    apply sum_congr rfl
    intro j hj
    have hje : j ≤ e := by have := (mem_Ico.mp hj).2; omega
    have hdiv : p^j ∣ p^e*b := (pow_dvd_pow p hje).trans (dvd_mul_right _ _)
    have hrem : n % p^j = i % p^j := by
      dsimp [n]
      rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hdiv, zero_add, Nat.mod_mod]
    simp only [highCarry, hrem]
  have hhigh : ∑ j ∈ Ico (e+1) (e+B), highCarry p n 0 j =
      ∑ j ∈ Ico 1 B, highCarry p b (incoming (p^e) i) j := calc
    _ = ∑ j ∈ Ico 1 B, highCarry p n 0 (e+j) := by
      symm
      simpa only [Nat.add_comm 1 e, Nat.add_comm B e] using
        Finset.sum_Ico_add (highCarry p n 0) 1 B e
    _ = _ := sum_congr rfl fun _ _ => carry_above hp.pos hi
  change n.centralBinom.factorization p = _
  rw [central_cuts hp (log_bound (by omega) hfull),
    ← Finset.sum_Ico_consecutive _ (by omega : 1 ≤ e+1) (by omega : e+1 ≤ e+B),
    hlow, hhigh, ← central_cuts hp (log_bound (by omega) hlo)]

theorem valuation_split_no_carry {p e b i : ℕ} (hp : p.Prime) (hi : i+i < p^e) :
    (p^e*b+i).centralBinom.factorization p =
      b.centralBinom.factorization p + i.centralBinom.factorization p := by
  let B := Nat.log p (b+b)+1
  have hB : Nat.log p (b+b) < B := Nat.lt_succ_self _
  have hz : incoming (p^e) i = 0 := if_neg (Nat.not_le_of_gt hi)
  have hcap : b+b+incoming (p^e) i < p^B := by
    rw [hz, Nat.add_zero]
    exact Nat.lt_pow_of_log_lt hp.one_lt hB
  rw [block_carry_sum hp (by omega) (Nat.zero_lt_succ _) hcap, hz,
    ← central_cuts hp hB, Nat.add_comm]

def oddLeast (p e i : ℕ) : ℕ :=
  let demand := e - i.centralBinom.factorization p
  if demand = 0 then 0 else (p^demand+1)/2 - incoming (p^e) i

private theorem odd_two_cycles {p d c b : ℕ} (hp : p.Prime) (hodd : p ≠ 2) (hd : 0 < d)
    (hc : c ≤ 1) (hb : b = (p^d+1)/2-c) :
    b+b+c = p^d+(1-c) := by
  obtain ⟨k, hk⟩ := (hp.odd_of_ne_two hodd).pow (n := d)
  have hpw := Nat.le_self_pow hd.ne' p
  have hp2 := hp.two_le
  omega

private theorem high_at_minimum {p d c b j : ℕ} (hp : p.Prime) (hc : c ≤ 1)
    (hb : b+b+c = p^d+(1-c)) (hj : 1 ≤ j) (hjd : j ≤ d) :
    highCarry p b c j = 1 := by
  have hpj : p ≤ p^j := Nat.le_self_pow (by omega) p
  have hmod : (b+b+c) % p^j = 1-c := by
    rw [hb, Nat.add_mod, Nat.mod_eq_zero_of_dvd (pow_dvd_pow p hjd), zero_add, Nat.mod_mod,
      Nat.mod_eq_of_lt (by have := hp.two_le; omega)]
  have same := ((Nat.mod_modEq b (p^j)).add (Nat.mod_modEq b (p^j))).add_right c
  change (b%p^j+b%p^j+c)%p^j = (b+b+c)%p^j at same
  rw [hmod] at same
  unfold highCarry
  apply if_pos
  by_contra! smaller
  rw [Nat.mod_eq_of_lt smaller] at same
  omega

/-- For an odd prime the displayed cofactor is the least one paying the
entire requested p-power. The low block is arbitrary below the p-power. -/
theorem least_odd_cofactor {p e i : ℕ} (hp : p.Prime) (hodd : p ≠ 2) (hi : i < p^e) :
    IsLeast {b : ℕ | p^e ∣ (p^e*b+i).centralBinom} (oddLeast p e i) := by
  let d := e-i.centralBinom.factorization p
  let c := incoming (p^e) i
  have hc : c ≤ 1 := incoming_le_one _ _
  by_cases hd : d = 0
  · have hpay : e ≤ i.centralBinom.factorization p := by dsimp [d] at hd; omega
    have hb : oddLeast p e i = 0 := if_pos hd
    rw [hb]
    refine ⟨?_, fun _ _ => Nat.zero_le _⟩
    change p^e ∣ (p^e*0+i).centralBinom
    simpa only [Nat.mul_zero, Nat.zero_add] using
      (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero i)).mpr hpay
  · have hdpos : 0 < d := Nat.pos_of_ne_zero hd
    have hb : oddLeast p e i = (p^d+1)/2-c := if_neg hd
    let b := (p^d+1)/2-c
    have htwo : b+b+c = p^d+(1-c) := odd_two_cycles hp hodd hdpos hc rfl
    have hp3 : 3 ≤ p := by have := hp.two_le; omega
    have hpw : p ≤ p^d := Nat.le_self_pow hd p
    have hcap : b+b+c < p^(d+1) := by
      rw [pow_succ]
      have hmul := Nat.mul_le_mul_left (p^d) hp3
      omega
    rw [hb]
    change IsLeast {x : ℕ | p^e ∣ (p^e*x+i).centralBinom} b
    constructor
    · apply (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero _)).mpr
      rw [block_carry_sum hp hi (Nat.zero_lt_succ d) hcap]
      have hall : ∑ j ∈ Ico 1 (d+1), highCarry p b c j = d := calc
        _ = ∑ j ∈ Ico 1 (d+1), (1 : ℕ) := by
          apply sum_congr rfl
          intro j hj
          obtain ⟨hlo, hhi⟩ := mem_Ico.mp hj
          exact high_at_minimum hp hc htwo hlo (by omega)
        _ = _ := by simp [Nat.card_Ico]
      change e ≤ i.centralBinom.factorization p + ∑ j ∈ Ico 1 (d+1), highCarry p b c j
      rw [hall]
      dsimp [d]
      omega
    · intro x hx
      change p^e ∣ (p^e*x+i).centralBinom at hx
      by_contra! hlt
      have hsmall : x+x+c < p^d := by omega
      have hval := (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero _)).mp hx
      rw [block_carry_sum hp hi hdpos hsmall] at hval
      have hcount : ∑ j ∈ Ico 1 d, highCarry p x c j ≤ d-1 := calc
        _ ≤ ∑ j ∈ Ico 1 d, (1 : ℕ) := by
          apply sum_le_sum
          intro j _
          unfold highCarry
          split <;> omega
        _ = _ := by simp [Nat.card_Ico]
      change e ≤ i.centralBinom.factorization p + ∑ j ∈ Ico 1 d, highCarry p x c j at hval
      have hde : d = e-i.centralBinom.factorization p := rfl
      omega

private theorem digits_two_step (n : ℕ) : (Nat.digits 2 n).sum =
    n%2 + (Nat.digits 2 (n/2)).sum := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · rw [Nat.digits_def' (by decide) hn, List.sum_cons]

private theorem central_two_digits (n : ℕ) :
    n.centralBinom.factorization 2 = (Nat.digits 2 n).sum := by
  have hf := Nat.factorial_ne_zero n
  have hc := Nat.centralBinom_ne_zero n
  have hprod := Nat.choose_mul_factorial_mul_factorial (n := 2*n) (k := n) (by omega)
  rw [show 2*n-n = n by omega, ← Nat.centralBinom_eq_two_mul_choose] at hprod
  have hv := congrArg (fun x : ℕ => x.factorization 2) hprod
  rw [Nat.factorization_mul (Nat.mul_ne_zero hc hf) hf, Finsupp.add_apply,
    Nat.factorization_mul hc hf, Finsupp.add_apply,
    Nat.factorization_factorial_mul Nat.prime_two] at hv
  have hd := Nat.sub_one_mul_factorization_factorial (n := n) Nat.prime_two
  change 1 * n.factorial.factorization 2 = n - (Nat.digits 2 n).sum at hd
  rw [one_mul] at hd
  have hs := Nat.digit_sum_le 2 n
  omega

private theorem binary_tail_supply (d : ℕ) :
    (2^d-1).centralBinom.factorization 2 = d := by
  rw [central_two_digits]
  induction d with
  | zero => decide
  | succ d ih =>
    have hpow : 0 < (2 : ℕ)^d := pow_pos (by decide) _
    have eq : (2 : ℕ)^(d+1)-1 = 2*(2^d-1)+1 := by rw [pow_succ]; omega
    rw [eq, digits_two_step, show (2*(2^d-1)+1)%2=1 by omega,
      show (2*(2^d-1)+1)/2=2^d-1 by omega, ih]
    omega

private theorem popcount_bound (n : ℕ) : 2 ^ (Nat.digits 2 n).sum ≤ n+1 := by
  induction n using Nat.binaryRec with
  | zero => decide
  | bit b n ih =>
    cases b
    · rw [Nat.bit_false, digits_two_step, show 2*n%2=0 by omega, show 2*n/2=n by omega, zero_add]
      change 2 ^ (Nat.digits 2 n).sum ≤ 2*n+1
      omega
    · rw [Nat.bit_true, digits_two_step, show (2*n+1)%2=1 by omega, show (2*n+1)/2=n by omega,
        pow_add, pow_one]
      have hh := Nat.mul_le_mul_left 2 ih
      omega

theorem binary_valuation_split {e b i : ℕ} (hi : i < 2^e) :
    (2^e*b+i).centralBinom.factorization 2 =
      i.centralBinom.factorization 2 + b.centralBinom.factorization 2 := by
  let B := Nat.log 2 (b+b+1)+1
  have hB : Nat.log 2 (b+b+1) < B := Nat.lt_succ_self _
  have hb : b+b+1 < 2^B := Nat.lt_pow_of_log_lt (by decide) hB
  have hc := incoming_le_one (2^e) i
  have hbc : b+b+incoming (2^e) i < 2^B := by omega
  rw [block_carry_sum Nat.prime_two hi (Nat.zero_lt_succ _) hbc,
    central_cuts Nat.prime_two (log_bound (Nat.zero_lt_succ _) (show b+b<2^B by omega))]
  congr 1
  apply sum_congr rfl
  intro j hj
  have two : 2 ∣ (2 : ℕ)^j := dvd_pow_self _ (by have := (mem_Ico.mp hj).1; omega)
  obtain ⟨u, hu⟩ := two
  unfold highCarry
  rw [Nat.add_zero]
  congr 1
  apply propext
  rw [hu]
  omega

/-- At the binary prime each high carry depends on its own binary digit.
The smallest cofactor has the required number of ones in its lowest bits. -/
theorem least_binary_cofactor {e i : ℕ} (hi : i < 2^e) :
    IsLeast {b : ℕ | (2 : ℕ)^e ∣ (2^e*b+i).centralBinom}
      (2^(e-i.centralBinom.factorization 2)-1) := by
  let d := e-i.centralBinom.factorization 2
  constructor
  · apply (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero _)).mpr
    rw [binary_valuation_split hi, binary_tail_supply]
    omega
  · intro b hb
    change (2 : ℕ)^e ∣ (2^e*b+i).centralBinom at hb
    have hval := (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero _)).mp hb
    rw [binary_valuation_split hi, central_two_digits b] at hval
    have hneeded : d ≤ (Nat.digits 2 b).sum := by dsimp [d]; omega
    have hh := (Nat.pow_le_pow_right (by decide : 0 < (2 : ℕ)) hneeded).trans (popcount_bound b)
    change 2^d-1 ≤ b
    omega

private theorem single_digit_valuation {p i : ℕ} (hp : p.Prime) (hi : i < p) :
    i.centralBinom.factorization p = (if p ≤ i+i then 1 else 0) := by
  have hcap : i+i < p^2 := by
    have hmul := Nat.mul_le_mul_left p hp.two_le
    rw [pow_two]
    omega
  rw [central_cuts hp (log_bound (by decide : 0 < 2) hcap),
    show Ico 1 2 = {1} by decide, Finset.sum_singleton, highCarry, pow_one,
    Nat.mod_eq_of_lt hi, Nat.add_zero]

private theorem first_carry {p n : ℕ} (hp : p.Prime) (h : p ≤ n%p+n%p) :
    1 ≤ n.centralBinom.factorization p := by
  let B := max 2 (Nat.log p (n+n)+1)
  have hB : Nat.log p (n+n) < B := (Nat.lt_succ_self _).trans_le (le_max_right _ _)
  rw [central_cuts hp hB]
  have hmem : 1 ∈ Ico 1 B := mem_Ico.mpr ⟨le_rfl, (by decide : 1 < 2).trans_le (le_max_left _ _)⟩
  have hh : highCarry p n 0 1 = 1 := by simp only [highCarry, pow_one, Nat.add_zero, if_pos h]
  calc
    1 = highCarry p n 0 1 := hh.symm
    _ ≤ _ := single_le_sum (fun _ _ => Nat.zero_le _) hmem

/-- Exact row test when the offset is below p. Higher carries can propagate
from the offset only at exponent one, where the first carry already pays. -/
theorem row_offset_paid_iff {p e b i : ℕ} (hp : p.Prime) (he : 0 < e) (hi : i < p) :
    p^e ∣ (p^e*b+i).centralBinom ↔
      e ≤ b.centralBinom.factorization p + (if p ≤ i+i then 1 else 0) := by
  rw [hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero _)]
  by_cases hlo : i+i < p^e
  · rw [valuation_split_no_carry hp hlo, single_digit_valuation hp hi]
  · have he1 : e = 1 := by
      by_contra! he1
      have hlarge := Nat.pow_le_pow_right hp.pos (show 2 ≤ e by omega)
      rw [pow_two] at hlarge
      have hmul := Nat.mul_le_mul_left p hp.two_le
      omega
    subst e
    have h : p ≤ i+i := by simpa only [pow_one] using Nat.le_of_not_gt hlo
    rw [if_pos h, pow_one]
    apply iff_of_true _ (by omega)
    apply first_carry hp
    rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hi]
    exact h

theorem valuation_low_offset {p e b i : ℕ} (hp : p.Prime) (he : 0 < e)
    (hi : i+i < p) :
    (p^e*b+i).centralBinom.factorization p = b.centralBinom.factorization p := by
  have hpow : p ≤ p^e := Nat.le_self_pow he.ne' _
  rw [valuation_split_no_carry hp (hi.trans_le hpow), single_digit_valuation hp (i := i) (by omega),
    if_neg (Nat.not_le_of_gt hi), Nat.add_zero]

/-- A factor deficit in the cofactor rejects every window containing the
row at an offset below p/2. -/
theorem rejects_window {p e b i w : ℕ} (hp : p.Prime) (he : 0 < e)
    (hi : i+i < p) (hiw : i < w) (hbad : b.centralBinom.factorization p < e) :
    ¬ (p^e*b+i).descFactorial w ∣ (p^e*b+i).centralBinom := by
  intro h
  let n := p^e*b+i
  have hr : n-i ∣ n.descFactorial w := by
    rw [Nat.descFactorial_eq_prod_range]
    exact dvd_prod_of_mem _ (mem_range.mpr hiw)
  have hpow : p^e ∣ n-i := by
    dsimp only [n]
    rw [Nat.add_sub_cancel]
    exact dvd_mul_right _ _
  have hneed := (hp.pow_dvd_iff_le_factorization (Nat.centralBinom_ne_zero n)).mp
    (hpow.trans (hr.trans h))
  change e ≤ (p^e*b+i).centralBinom.factorization p at hneed
  rw [valuation_low_offset hp he hi] at hneed
  omega

/-- A prime at least the width can occur in only one row. Its demand
for the full window is the valuation of that row. -/
theorem single_prime_row {p i n w : ℕ} (hw : w ≤ p) (hn : w ≤ n)
    (hi : i < w) (hd : p ∣ n-i) :
    (n.descFactorial w).factorization p = (n-i).factorization p := by
  have residue (j : ℕ) (hj : j < w) (hdj : p ∣ n-j) : n%p = j := calc
    _ = (n-j+j)%p := by rw [Nat.sub_add_cancel (by omega)]
    _ = j := by
      rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hdj, zero_add, Nat.mod_mod,
        Nat.mod_eq_of_lt (by omega : j < p)]
  have other (j : ℕ) (hj : j ∈ range w) (hne : j ≠ i) :
      (n-j).factorization p = 0 := by
    apply Nat.factorization_eq_zero_of_not_dvd
    intro hdj
    exact hne ((residue j (mem_range.mp hj) hdj).symm.trans (residue i hi hd))
  rw [Nat.descFactorial_eq_prod_range, Nat.factorization_prod_apply]
  · exact sum_eq_single i other (fun h => (h (mem_range.mpr hi)).elim)
  · intro j hj
    have := mem_range.mp hj
    omega

/-- Completing trial division through the segment's square root makes a
remaining factor above one prime. -/
theorem residual_prime {r upper : ℕ} (hr : 1 < r) (hu : r ≤ upper)
    (hremoved : ∀ p : ℕ, p.Prime → p*p ≤ upper → ¬ p ∣ r) : r.Prime := by
  by_contra h
  have hm := Nat.minFac_prime (show r ≠ 1 by omega)
  have hsq := (Nat.minFac_sq_le_self (by omega : 0 < r) h).trans hu
  rw [pow_two] at hsq
  exact hremoved r.minFac hm hsq (Nat.minFac_dvd _)

#print axioms block_carry_sum
#print axioms least_odd_cofactor
#print axioms least_binary_cofactor
#print axioms row_offset_paid_iff
#print axioms rejects_window
#print axioms single_prime_row
#print axioms residual_prime

end Erdos396Offsets
