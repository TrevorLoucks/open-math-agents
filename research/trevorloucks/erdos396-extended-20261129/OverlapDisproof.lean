/-
Copyright 2026 The Formal Conjectures Authors.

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
import OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2
import Mathlib

/-!
Exact refutation of the registered Y-uniform even/full nine-offset comparison.
This is not a refutation or a proof of the main Erdos 396 conjecture.

The rough-row covering soundness proof is by @mv2sa (desk notes 462105,
462524, 462528). The Y=359 witness and compact generated cover were developed
in @TrevorLoucks's research session. See README.md for attribution and scope.
Each finite obligation is checked by the Lean kernel; no generator correctness
assumption, additional axiom, or native evaluator is used.
-/

-- uses note #462105
-- uses note #462524
-- uses note #462528

-- Component: OverlapMask.lean

namespace Erdos396Overlap

def smallFactorial : ℕ := (359 : ℕ).factorial

def commonProduct : ℕ := smallFactorial^4

def roughPart (row : ℕ) : ℕ := row / Nat.gcd row commonProduct

def rough (q : ℕ) : Prop := 1 < q ∧ Nat.gcd q smallFactorial = 1

instance (q : ℕ) : Decidable (rough q) := inferInstanceAs (Decidable (1 < q ∧ Nat.gcd q
  smallFactorial = 1))

def lowBits (size : ℕ) : ℕ := (1 <<< size) - 1

def periodicBits (spacing count : ℕ) : ℕ :=
  lowBits (spacing*count) / lowBits spacing

def firstMultiple (base q : ℕ) : ℕ := if base%q = 0 then 0 else q-base%q

def periodicMask (base size q : ℕ) : ℕ :=
  let first := firstMultiple base q
  if rough q ∧ first < size then periodicBits q ((size-first-1)/q+1) <<< first else 0

def explicitMask (base offset : ℕ) : ℕ :=
  if rough (roughPart (base+offset)) then (1 : ℕ) <<< offset else 0

def mergedMask {α : Type} (mask : α → ℕ) : List α → ℕ
  | [] => 0
  | head::tail => mask head ||| mergedMask mask tail

def spread : ℕ → ℕ → ℕ
  | 0, _ => 0
  | size+1, mask => (spread size mask <<< 1) ||| mask

def coveringMask (start size : ℕ) (primes rows : List ℕ) : ℕ :=
  let base := start-8
  let common := mergedMask (periodicMask base (size+8)) primes
  let extra := mergedMask (explicitMask base) rows
  (spread 9 (common ||| extra)) >>> 8

def Covered (start size : ℕ) (primes rows : List ℕ) : Prop :=
  coveringMask start size primes rows &&& lowBits size = lowBits size

instance (start size : ℕ) (primes rows : List ℕ) : Decidable (Covered start size primes rows) :=
  inferInstanceAs (Decidable (coveringMask start size primes rows &&& lowBits size = lowBits
    size))

end Erdos396Overlap

-- Component: OverlapSound.lean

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

-- Component: FiniteWindowCertificateCoverCompute.lean

namespace Erdos396OverlapCompact

def commonPrimes : List ℕ :=
  [367,373,379,383,389,397,401,409,419,421,431,433,439,443,449,457,461,463,467,479,487,491,499,
    503,509,521,523,541,547,557,563,569,571,577,587,593,599,601,607,613,617,619,631,641,643,647,
    653,659,661,673,677,683,691,701,709,719,727,733,739,743,751,757,761,769,773,787,797,809,811,
    821,823,827,829,839,853,857,859,863,877,881] ++
  [883,887,907,911,919,929,937,941,947,953,967,971,977,983,991,997,1009,1013,1019,1021,1031,1033,
    1039,1049,1051,1061,1063,1069,1087,1091,1093,1097,1103,1109,1117,1123,1129,1151,1153,1163,
    1171,1181,1187,1193,1201,1213,1217,1223,1229,1231,1237,1249,1259,1277,1279,1283,1289,1291,
    1297,1301,1303,1307,1319,1321,1327,1361,1367,1373,1381,1399,1409,1423,1427,1429,1433,1439,
    1447,1451,1453,1459] ++
  [1471,1481,1483,1487,1489,1493,1499,1511,1523,1531,1543,1549,1553,1559,1567,1571,1579,1583,1597,
    1601,1607,1609,1613,1619,1621,1627,1637,1657,1663,1667,1669,1693,1697,1699,1709,1721,1723,
    1733,1741,1747,1753,1759,1777,1783,1787,1789,1801,1811,1823,1831,1847,1861,1867,1871,1873,
    1877,1879,1889,1901,1907,1913,1931,1933,1949,1951,1973,1979,1987,1993,1997,1999,2003,2011,
    2017,2027,2029,2039,2053,2063,2069] ++
  [2081,2083,2087,2089,2099,2111,2113,2129,2131,2137,2141,2143,2153,2161,2179,2203,2207,2213,2221,
    2237,2239,2243,2251,2267,2269,2273,2281,2287,2293,2297,2309,2311,2333,2339,2341,2347,2351,
    2357,2371,2377,2381,2383,2389,2393,2399,2411,2417,2423,2437,2441,2447,2459,2467,2473,2477,
    2503,2521,2531,2539,2543,2549,2551,2557,2579,2591,2593,2609,2617,2621,2633,2647,2657,2659,
    2663,2671,2677,2683,2687,2689,2693] ++
  [2699,2707,2711,2713,2719,2729,2731,2741,2749,2753,2767,2777,2789,2791,2797,2801,2803,2819,2833,
    2837,2843,2851,2857,2861,2879,2887,2897,2903,2909,2917,2927,2939,2953,2957,2963,2969,2971,
    2999,3001,3011,3019,3023,3037,3041,3049,3061,3067,3079,3083,3089,3109,3119,3121,3137,3163,
    3167,3169,3181,3187,3191,3203,3209,3217,3221,3229,3251,3253,3257,3259,3271,3299,3301,3307,
    3313,3319,3323,3329,3331,3343,3347] ++
  [3359,3361,3371,3373,3389,3391,3407,3413,3433,3449,3457,3461,3463,3467,3469,3491,3499,3511,3517,
    3527,3529,3533,3539,3541,3547,3557,3559,3571,3581,3583,3593,3607,3613,3617,3623,3631,3637,
    3643,3659,3671,3673,3677,3691,3697,3701,3709,3719,3727,3733,3739,3761,3767,3769,3779,3793,
    3797,3803,3821,3823,3833,3847,3851,3853,3863,3877,3881,3889,3907,3911,3917,3919,3923,3929,
    3931,3943,3947,3967,3989,4001,4003] ++
  [4007,4013,4019,4021,4027,4049,4051,4057,4073,4079,4091,4093,4099,4111,4127,4129,4133,4139,4153,
    4157,4159,4177,4201,4211,4217,4219,4229,4231,4241,4243,4253,4259,4261,4271,4273,4283,4289,
    4297,4327,4337,4339,4349,4357,4363,4373,4391,4397,4409,4421,4423,4441,4447,4451,4457,4463,
    4481,4483,4493,4507,4513,4517,4519,4523,4547,4549,4561,4567,4583,4591,4597,4603,4621,4637,
    4639,4643,4649,4651,4657,4663,4673] ++
  [4679,4691,4703,4721,4723,4729,4733,4751,4759,4783,4787,4789,4793,4799,4801,4813,4817,4831,4861,
    4871,4877,4889,4903,4909,4919,4931,4933,4937,4943,4951,4957,4967,4969,4973,4987,4993,4999,
    5003,5009,5011,5021,5023,5039,5051,5059,5077,5081,5087,5099,5101,5107,5113,5119,5147,5153,
    5167,5171,5179,5189,5197,5209,5227,5231,5233,5237,5261,5273,5279,5281,5297,5303,5309,5323,
    5333,5347,5351,5381,5387,5393,5399] ++
  [5407,5413,5417,5419,5431,5437,5441,5443,5449,5471,5477,5479,5483,5501,5503,5507,5519,5521,5527,
    5531,5557,5563,5569,5573,5581,5591,5623,5639,5641,5647,5651,5653,5657,5659,5669,5683,5689,
    5693,5701,5711,5717,5737,5741,5743,5749,5779,5783,5791,5801,5807,5813,5821,5827,5839,5843,
    5849,5851,5857,5861,5867,5869,5879,5881,5897,5903,5923,5927,5939,5953,5981,5987,6007,6011,
    6029,6037,6043,6047,6053,6067,6073] ++
  [6079,6089,6091,6101,6113,6121,6131,6133,6143,6151,6163,6173,6197,6199,6203,6211,6217,6221,6229,
    6247,6257,6263,6269,6271,6277,6287,6299,6301,6311,6317,6323,6329,6337,6343,6353,6359,6361,
    6367,6373,6379,6389,6397,6421,6427,6449,6451,6469,6473,6481,6491,6521,6529,6547,6551,6553,
    6563,6569,6571,6577,6581,6599,6607,6619,6637,6653,6659,6661,6673,6679,6689,6691,6701,6703,
    6709,6719,6733,6737,6761,6763,6779] ++
  [6781,6791,6793,6803,6823,6827,6829,6833,6841,6857,6863,6869,6871,6883,6899,6907,6911,6917,6947,
    6949,6959,6961,6967,6971,6977,6983,6991,6997,7001,7013,7019,7027,7039,7043,7057,7069,7079,
    7103,7109,7121,7127,7129,7151,7159,7177,7187,7193,7207,7211,7213,7219,7229,7237,7243,7247,
    7253,7283,7297,7307,7309,7321,7331,7333,7349,7351,7369,7393,7411,7417,7433,7451,7457,7459,
    7477,7481,7487,7489,7499,7507,7517] ++
  [7523,7529,7537,7541,7547,7549,7559,7561,7573,7577,7583,7589,7591,7603,7607,7621,7639,7643,7649,
    7669,7673,7681,7687,7691,7699,7703,7717,7723,7727,7741,7753,7757,7759,7789,7793,7817,7823,
    7829,7841,7853,7867,7873,7877,7879,7883,7901,7907,7919,7927,7933,7937,7949,7951,7963,7993,
    8009,8011,8017,8039,8053,8059,8069,8081,8087,8089,8093,8101,8111,8117,8123,8147,8161,8167,
    8171,8179,8191,8209,8219,8221,8231] ++
  [8233,8237,8243,8263,8269,8273,8287,8291,8293,8297,8311,8317,8329,8353,8363,8369,8377,8387,8389,
    8419,8423,8429,8431,8443,8447,8461,8467,8501,8513,8521,8527,8537,8539,8543,8563,8573,8581,
    8597,8599,8609,8623,8627,8629,8641,8647,8663,8669,8677,8681,8689,8693,8699,8707,8713,8719,
    8731,8737,8741,8747,8753,8761,8779,8783,8803,8807,8819,8821,8831,8837,8839,8849,8861,8863,
    8867,8887,8893,8923,8929,8933,8941] ++
  [8951,8963,8969,8971,8999,9001,9007,9011,9013,9029,9041,9043,9049,9059,9067,9091,9103,9109,9127,
    9133,9137,9151,9157,9161,9173,9181,9187,9199,9203,9209,9221,9227,9239,9241,9257,9277,9281,
    9283,9293,9311,9319,9323,9337,9341,9343,9349,9371,9377,9391,9397,9403,9413,9419,9421,9431,
    9433,9437,9439,9461,9463,9467,9473,9479,9491,9497,9511,9521,9533,9539,9547,9551,9587,9601,
    9613,9619,9623,9629,9631,9643,9649] ++
  [9661,9677,9679,9689,9697,9719,9721,9733,9739,9743,9749,9767,9769,9781,9787,9791,9803,9811,9817,
    9829,9833,9839,9851,9857,9859,9871,9883,9887,9901,9907,9923,9929,9931,9941,9949,9967,9973,
    10007,10009,10037,10039,10061,10067,10069,10079,10091,10093,10099,10103,10111,10133,10139,
    10141,10151,10159,10163,10169,10177,10181,10193,10211,10223,10243,10247,10253,10259,10267,
    10271,10273,10289,10301,10303,10313,10321,10331,10333,10337,10343,10357,10369] ++
  [10391,10399,10427,10429,10433,10453,10457,10459,10463,10477,10487,10499,10501,10513,10529,
    10531,10559,10567,10589,10597,10601,10607,10613,10627,10631,10639,10651,10657,10663,10667,
    10687,10691,10709,10711,10723,10729,10733,10739,10753,10771,10781,10789,10799,10831,10837,
    10847,10853,10859,10861,10867,10883,10889,10891,10903,10909,10937,10939,10949,10957,10973,
    10979,10987,10993,11003,11027,11047,11057,11059,11069,11071,11083,11087,11093,11113,11117,
    11119,11131,11149,11159,11161] ++
  [11171,11173,11177,11197,11213,11239,11243,11251,11257,11261,11273,11279,11287,11299,11311,
    11317,11321,11329,11351,11353,11369,11383,11393,11399,11411,11423,11437,11443,11447,11467,
    11471,11483,11489,11491,11497,11503,11519,11527,11549,11551,11579,11587,11593,11597,11617,
    11621,11633,11657,11677,11681,11689,11699,11701,11717,11719,11731,11743,11777,11779,11783,
    11789,11801,11807,11813,11821,11827,11831,11833,11839,11863,11867,11887,11897,11903,11909,
    11923,11927,11933,11939,11941] ++
  [11953,11959,11969,11971,11981,11987,12007,12011,12037,12041,12043,12049,12071,12073,12097,
    12101,12107,12109,12113,12119,12143,12149,12157,12161,12163,12197,12203,12211,12227,12239,
    12241,12251,12253,12263,12269,12277,12281,12289,12301,12323,12329,12343,12347,12373,12377,
    12379,12391,12401,12409,12413,12421,12433,12437,12451,12457,12473,12479,12487,12491,12497,
    12503,12511,12517,12527,12539,12541,12547,12553,12569,12577,12583,12589,12601,12611,12613,
    12619,12637,12641,12647,12653] ++
  [12659,12671,12689,12697,12703,12713,12721,12739,12743,12757,12763,12781,12791,12799,12809,
    12821,12823,12829,12841,12853,12889,12893,12899,12907,12911,12917,12919,12923,12941,12953,
    12959,12967,12973,12979,12983,13001,13003,13007,13009,13033,13037,13043,13049,13063,13093,
    13099,13103,13109,13121,13127,13147,13151,13159,13163,13171,13177,13183,13187,13217,13219,
    13229,13241,13249,13259,13267,13291,13297,13309,13313,13327,13331,13337,13339,13367,13381,
    13397,13399,13411,13417,13421] ++
  [13441,13451,13457,13463,13469,13477,13487,13499,13513,13523,13537,13553,13567,13577,13591,
    13597,13613,13619,13627,13633,13649,13669,13679,13681,13687,13691,13693,13697,13709,13711,
    13721,13723,13729,13751,13757,13759,13763,13781,13789,13799,13807,13829,13831,13841,13859,
    13873,13877,13879,13883,13901,13903,13907,13913,13921,13931,13933,13963,13967,13997,13999,
    14009,14011,14029,14033,14051,14057,14071,14081,14083,14087,14107,14143,14149,14153,14159,
    14173,14177,14197,14207,14221] ++
  [14243,14249,14251,14281,14293,14303,14321,14323,14327,14341,14347,14369,14387,14389,14401,
    14407,14411,14419,14423,14431,14437,14447,14449,14461,14479,14489,14503,14519,14533,14537,
    14543,14549,14551,14557,14561,14563,14591,14593,14621,14627,14629,14633,14639,14653,14657,
    14669,14683,14699,14713,14717,14723,14731,14737,14741,14747,14753,14759,14767,14771,14779,
    14783,14797,14813,14821,14827,14831,14843,14851,14867,14869,14879,14887,14891,14897,14923,
    14929,14939,14947,14951,14957] ++
  [14969,14983,15013,15017,15031,15053,15061,15073,15077,15083,15091,15101,15107,15121,15131,
    15137,15139,15149,15161,15173,15187,15193,15199,15217,15227,15233,15241,15259,15263,15269,
    15271,15277,15287,15289,15299,15307,15313,15319,15329,15331,15349,15359,15361,15373,15377,
    15383,15391,15401,15413,15427,15439,15443,15451,15461,15467,15473,15493,15497,15511,15527,
    15541,15551,15559,15569,15581,15583,15601,15607,15619,15629,15641,15643,15647,15649,15661,
    15667,15671,15679,15683,15727] ++
  [15731,15733,15737,15739,15749,15761,15767,15773,15787,15791,15797,15803,15809,15817,15823,
    15859,15877,15881,15887,15889,15901,15907,15913,15919,15923,15937,15959,15971,15973,15991,
    16001,16007,16033,16057,16061,16063,16067,16069,16073,16087,16091,16097,16103,16111,16127,
    16139,16141,16183,16187,16189,16193,16217,16223,16229,16231,16249,16253,16267,16273,16301,
    16319,16333,16339,16349,16361,16363,16369,16381]

open Erdos396Overlap

def missingMask (start size : ℕ) : ℕ :=
  lowBits size ^^^ (coveringMask start size commonPrimes [] &&& lowBits size)

def setPositions : ℕ → ℕ → ℕ → List ℕ
  | 0, offset, mask => if mask%2 = 0 then [] else [offset]
  | d+1, offset, mask => if mask = 0 then [] else
    let half := (1 : ℕ) <<< d
    setPositions d offset (mask &&& lowBits half) ++
      setPositions d (offset+half) (mask >>> half)

def chooseRow (start offset : ℕ) : ℕ :=
  match (List.range 9).find? (fun i => decide (rough (roughPart (start+offset-i)))) with
  | some i => 8+offset-i
  | none => 8+offset

def collectRowsAux (start : ℕ) : ℕ → List ℕ → List ℕ
  | _, [] => []
  | coveredEnd, offset::tail =>
      if offset ≤ coveredEnd then collectRowsAux start coveredEnd tail else
        let row := chooseRow start offset
        row :: collectRowsAux start row tail

def collectRows (start : ℕ) : List ℕ → List ℕ
  | [] => []
  | offset::tail => let row := chooseRow start offset
                   row :: collectRowsAux start row tail

def generatedExtras (start size : ℕ) : List ℕ :=
  collectRows start (setPositions ((size-1).log2+1) 0 (missingMask start size))

end Erdos396OverlapCompact

-- Component: OverlapExactBridge396.lean

namespace Erdos396OverlapCompact

theorem exact_refutation_from_coverage
    (h : Erdos396Overlap.NoFullWindow 46268288 92536550) :
    ¬ OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2.H2 := by
  classical
  unfold OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2.H2
  rintro ⟨D, hD⟩
  refine Erdos396Overlap.overlap_fails h D _ _ ?_ ?_ (hD 359 (by decide))
  all_goals
    intro n
    simp only [Finset.mem_filter, Erdos396Overlap.Fits]

end Erdos396OverlapCompact

-- Component: FiniteWindowCertificateCoverChecked.lean

namespace Erdos396OverlapCompact

open Erdos396Overlap

/-- A proof-valued field keeps each expensive check in a synchronous definition. -/
structure BlockCertificate (start size : ℕ) : Type where
  checked : Covered start size commonPrimes (generatedExtras start size)


set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_000 : BlockCertificate 46268288 262144 := ⟨by decide +kernel⟩

private theorem excludes_000 : NoFullWindow 46268288 46530432 :=
  noFullWindow_of_covered (start := 46268288) (size := 262144)
    (by decide) (by decide) checked_000.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_001 : BlockCertificate 46530432 262144 := ⟨by decide +kernel⟩

private theorem excludes_001 : NoFullWindow 46530432 46792576 :=
  noFullWindow_of_covered (start := 46530432) (size := 262144)
    (by decide) (by decide) checked_001.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_002 : BlockCertificate 46792576 262144 := ⟨by decide +kernel⟩

private theorem excludes_002 : NoFullWindow 46792576 47054720 :=
  noFullWindow_of_covered (start := 46792576) (size := 262144)
    (by decide) (by decide) checked_002.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_003 : BlockCertificate 47054720 262144 := ⟨by decide +kernel⟩

private theorem excludes_003 : NoFullWindow 47054720 47316864 :=
  noFullWindow_of_covered (start := 47054720) (size := 262144)
    (by decide) (by decide) checked_003.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_004 : BlockCertificate 47316864 262144 := ⟨by decide +kernel⟩

private theorem excludes_004 : NoFullWindow 47316864 47579008 :=
  noFullWindow_of_covered (start := 47316864) (size := 262144)
    (by decide) (by decide) checked_004.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_005 : BlockCertificate 47579008 262144 := ⟨by decide +kernel⟩

private theorem excludes_005 : NoFullWindow 47579008 47841152 :=
  noFullWindow_of_covered (start := 47579008) (size := 262144)
    (by decide) (by decide) checked_005.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_006 : BlockCertificate 47841152 262144 := ⟨by decide +kernel⟩

private theorem excludes_006 : NoFullWindow 47841152 48103296 :=
  noFullWindow_of_covered (start := 47841152) (size := 262144)
    (by decide) (by decide) checked_006.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_007 : BlockCertificate 48103296 262144 := ⟨by decide +kernel⟩

private theorem excludes_007 : NoFullWindow 48103296 48365440 :=
  noFullWindow_of_covered (start := 48103296) (size := 262144)
    (by decide) (by decide) checked_007.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_008 : BlockCertificate 48365440 262144 := ⟨by decide +kernel⟩

private theorem excludes_008 : NoFullWindow 48365440 48627584 :=
  noFullWindow_of_covered (start := 48365440) (size := 262144)
    (by decide) (by decide) checked_008.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_009 : BlockCertificate 48627584 262144 := ⟨by decide +kernel⟩

private theorem excludes_009 : NoFullWindow 48627584 48889728 :=
  noFullWindow_of_covered (start := 48627584) (size := 262144)
    (by decide) (by decide) checked_009.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_010 : BlockCertificate 48889728 262144 := ⟨by decide +kernel⟩

private theorem excludes_010 : NoFullWindow 48889728 49151872 :=
  noFullWindow_of_covered (start := 48889728) (size := 262144)
    (by decide) (by decide) checked_010.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_011 : BlockCertificate 49151872 262144 := ⟨by decide +kernel⟩

private theorem excludes_011 : NoFullWindow 49151872 49414016 :=
  noFullWindow_of_covered (start := 49151872) (size := 262144)
    (by decide) (by decide) checked_011.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_012 : BlockCertificate 49414016 262144 := ⟨by decide +kernel⟩

private theorem excludes_012 : NoFullWindow 49414016 49676160 :=
  noFullWindow_of_covered (start := 49414016) (size := 262144)
    (by decide) (by decide) checked_012.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_013 : BlockCertificate 49676160 262144 := ⟨by decide +kernel⟩

private theorem excludes_013 : NoFullWindow 49676160 49938304 :=
  noFullWindow_of_covered (start := 49676160) (size := 262144)
    (by decide) (by decide) checked_013.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_014 : BlockCertificate 49938304 262144 := ⟨by decide +kernel⟩

private theorem excludes_014 : NoFullWindow 49938304 50200448 :=
  noFullWindow_of_covered (start := 49938304) (size := 262144)
    (by decide) (by decide) checked_014.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_015 : BlockCertificate 50200448 262144 := ⟨by decide +kernel⟩

private theorem excludes_015 : NoFullWindow 50200448 50462592 :=
  noFullWindow_of_covered (start := 50200448) (size := 262144)
    (by decide) (by decide) checked_015.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_016 : BlockCertificate 50462592 262144 := ⟨by decide +kernel⟩

private theorem excludes_016 : NoFullWindow 50462592 50724736 :=
  noFullWindow_of_covered (start := 50462592) (size := 262144)
    (by decide) (by decide) checked_016.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_017 : BlockCertificate 50724736 262144 := ⟨by decide +kernel⟩

private theorem excludes_017 : NoFullWindow 50724736 50986880 :=
  noFullWindow_of_covered (start := 50724736) (size := 262144)
    (by decide) (by decide) checked_017.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_018 : BlockCertificate 50986880 262144 := ⟨by decide +kernel⟩

private theorem excludes_018 : NoFullWindow 50986880 51249024 :=
  noFullWindow_of_covered (start := 50986880) (size := 262144)
    (by decide) (by decide) checked_018.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_019 : BlockCertificate 51249024 262144 := ⟨by decide +kernel⟩

private theorem excludes_019 : NoFullWindow 51249024 51511168 :=
  noFullWindow_of_covered (start := 51249024) (size := 262144)
    (by decide) (by decide) checked_019.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_020 : BlockCertificate 51511168 262144 := ⟨by decide +kernel⟩

private theorem excludes_020 : NoFullWindow 51511168 51773312 :=
  noFullWindow_of_covered (start := 51511168) (size := 262144)
    (by decide) (by decide) checked_020.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_021 : BlockCertificate 51773312 262144 := ⟨by decide +kernel⟩

private theorem excludes_021 : NoFullWindow 51773312 52035456 :=
  noFullWindow_of_covered (start := 51773312) (size := 262144)
    (by decide) (by decide) checked_021.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_022 : BlockCertificate 52035456 262144 := ⟨by decide +kernel⟩

private theorem excludes_022 : NoFullWindow 52035456 52297600 :=
  noFullWindow_of_covered (start := 52035456) (size := 262144)
    (by decide) (by decide) checked_022.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_023 : BlockCertificate 52297600 262144 := ⟨by decide +kernel⟩

private theorem excludes_023 : NoFullWindow 52297600 52559744 :=
  noFullWindow_of_covered (start := 52297600) (size := 262144)
    (by decide) (by decide) checked_023.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_024 : BlockCertificate 52559744 262144 := ⟨by decide +kernel⟩

private theorem excludes_024 : NoFullWindow 52559744 52821888 :=
  noFullWindow_of_covered (start := 52559744) (size := 262144)
    (by decide) (by decide) checked_024.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_025 : BlockCertificate 52821888 262144 := ⟨by decide +kernel⟩

private theorem excludes_025 : NoFullWindow 52821888 53084032 :=
  noFullWindow_of_covered (start := 52821888) (size := 262144)
    (by decide) (by decide) checked_025.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_026 : BlockCertificate 53084032 262144 := ⟨by decide +kernel⟩

private theorem excludes_026 : NoFullWindow 53084032 53346176 :=
  noFullWindow_of_covered (start := 53084032) (size := 262144)
    (by decide) (by decide) checked_026.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_027 : BlockCertificate 53346176 262144 := ⟨by decide +kernel⟩

private theorem excludes_027 : NoFullWindow 53346176 53608320 :=
  noFullWindow_of_covered (start := 53346176) (size := 262144)
    (by decide) (by decide) checked_027.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_028 : BlockCertificate 53608320 262144 := ⟨by decide +kernel⟩

private theorem excludes_028 : NoFullWindow 53608320 53870464 :=
  noFullWindow_of_covered (start := 53608320) (size := 262144)
    (by decide) (by decide) checked_028.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_029 : BlockCertificate 53870464 262144 := ⟨by decide +kernel⟩

private theorem excludes_029 : NoFullWindow 53870464 54132608 :=
  noFullWindow_of_covered (start := 53870464) (size := 262144)
    (by decide) (by decide) checked_029.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_030 : BlockCertificate 54132608 262144 := ⟨by decide +kernel⟩

private theorem excludes_030 : NoFullWindow 54132608 54394752 :=
  noFullWindow_of_covered (start := 54132608) (size := 262144)
    (by decide) (by decide) checked_030.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_031 : BlockCertificate 54394752 262144 := ⟨by decide +kernel⟩

private theorem excludes_031 : NoFullWindow 54394752 54656896 :=
  noFullWindow_of_covered (start := 54394752) (size := 262144)
    (by decide) (by decide) checked_031.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_032 : BlockCertificate 54656896 262144 := ⟨by decide +kernel⟩

private theorem excludes_032 : NoFullWindow 54656896 54919040 :=
  noFullWindow_of_covered (start := 54656896) (size := 262144)
    (by decide) (by decide) checked_032.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_033 : BlockCertificate 54919040 262144 := ⟨by decide +kernel⟩

private theorem excludes_033 : NoFullWindow 54919040 55181184 :=
  noFullWindow_of_covered (start := 54919040) (size := 262144)
    (by decide) (by decide) checked_033.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_034 : BlockCertificate 55181184 262144 := ⟨by decide +kernel⟩

private theorem excludes_034 : NoFullWindow 55181184 55443328 :=
  noFullWindow_of_covered (start := 55181184) (size := 262144)
    (by decide) (by decide) checked_034.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_035 : BlockCertificate 55443328 262144 := ⟨by decide +kernel⟩

private theorem excludes_035 : NoFullWindow 55443328 55705472 :=
  noFullWindow_of_covered (start := 55443328) (size := 262144)
    (by decide) (by decide) checked_035.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_036 : BlockCertificate 55705472 262144 := ⟨by decide +kernel⟩

private theorem excludes_036 : NoFullWindow 55705472 55967616 :=
  noFullWindow_of_covered (start := 55705472) (size := 262144)
    (by decide) (by decide) checked_036.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_037 : BlockCertificate 55967616 262144 := ⟨by decide +kernel⟩

private theorem excludes_037 : NoFullWindow 55967616 56229760 :=
  noFullWindow_of_covered (start := 55967616) (size := 262144)
    (by decide) (by decide) checked_037.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_038 : BlockCertificate 56229760 262144 := ⟨by decide +kernel⟩

private theorem excludes_038 : NoFullWindow 56229760 56491904 :=
  noFullWindow_of_covered (start := 56229760) (size := 262144)
    (by decide) (by decide) checked_038.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_039 : BlockCertificate 56491904 262144 := ⟨by decide +kernel⟩

private theorem excludes_039 : NoFullWindow 56491904 56754048 :=
  noFullWindow_of_covered (start := 56491904) (size := 262144)
    (by decide) (by decide) checked_039.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_040 : BlockCertificate 56754048 262144 := ⟨by decide +kernel⟩

private theorem excludes_040 : NoFullWindow 56754048 57016192 :=
  noFullWindow_of_covered (start := 56754048) (size := 262144)
    (by decide) (by decide) checked_040.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_041 : BlockCertificate 57016192 262144 := ⟨by decide +kernel⟩

private theorem excludes_041 : NoFullWindow 57016192 57278336 :=
  noFullWindow_of_covered (start := 57016192) (size := 262144)
    (by decide) (by decide) checked_041.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_042 : BlockCertificate 57278336 262144 := ⟨by decide +kernel⟩

private theorem excludes_042 : NoFullWindow 57278336 57540480 :=
  noFullWindow_of_covered (start := 57278336) (size := 262144)
    (by decide) (by decide) checked_042.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_043 : BlockCertificate 57540480 262144 := ⟨by decide +kernel⟩

private theorem excludes_043 : NoFullWindow 57540480 57802624 :=
  noFullWindow_of_covered (start := 57540480) (size := 262144)
    (by decide) (by decide) checked_043.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_044 : BlockCertificate 57802624 262144 := ⟨by decide +kernel⟩

private theorem excludes_044 : NoFullWindow 57802624 58064768 :=
  noFullWindow_of_covered (start := 57802624) (size := 262144)
    (by decide) (by decide) checked_044.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_045 : BlockCertificate 58064768 262144 := ⟨by decide +kernel⟩

private theorem excludes_045 : NoFullWindow 58064768 58326912 :=
  noFullWindow_of_covered (start := 58064768) (size := 262144)
    (by decide) (by decide) checked_045.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_046 : BlockCertificate 58326912 262144 := ⟨by decide +kernel⟩

private theorem excludes_046 : NoFullWindow 58326912 58589056 :=
  noFullWindow_of_covered (start := 58326912) (size := 262144)
    (by decide) (by decide) checked_046.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_047 : BlockCertificate 58589056 262144 := ⟨by decide +kernel⟩

private theorem excludes_047 : NoFullWindow 58589056 58851200 :=
  noFullWindow_of_covered (start := 58589056) (size := 262144)
    (by decide) (by decide) checked_047.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_048 : BlockCertificate 58851200 262144 := ⟨by decide +kernel⟩

private theorem excludes_048 : NoFullWindow 58851200 59113344 :=
  noFullWindow_of_covered (start := 58851200) (size := 262144)
    (by decide) (by decide) checked_048.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_049 : BlockCertificate 59113344 262144 := ⟨by decide +kernel⟩

private theorem excludes_049 : NoFullWindow 59113344 59375488 :=
  noFullWindow_of_covered (start := 59113344) (size := 262144)
    (by decide) (by decide) checked_049.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_050 : BlockCertificate 59375488 262144 := ⟨by decide +kernel⟩

private theorem excludes_050 : NoFullWindow 59375488 59637632 :=
  noFullWindow_of_covered (start := 59375488) (size := 262144)
    (by decide) (by decide) checked_050.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_051 : BlockCertificate 59637632 262144 := ⟨by decide +kernel⟩

private theorem excludes_051 : NoFullWindow 59637632 59899776 :=
  noFullWindow_of_covered (start := 59637632) (size := 262144)
    (by decide) (by decide) checked_051.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_052 : BlockCertificate 59899776 262144 := ⟨by decide +kernel⟩

private theorem excludes_052 : NoFullWindow 59899776 60161920 :=
  noFullWindow_of_covered (start := 59899776) (size := 262144)
    (by decide) (by decide) checked_052.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_053 : BlockCertificate 60161920 262144 := ⟨by decide +kernel⟩

private theorem excludes_053 : NoFullWindow 60161920 60424064 :=
  noFullWindow_of_covered (start := 60161920) (size := 262144)
    (by decide) (by decide) checked_053.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_054 : BlockCertificate 60424064 262144 := ⟨by decide +kernel⟩

private theorem excludes_054 : NoFullWindow 60424064 60686208 :=
  noFullWindow_of_covered (start := 60424064) (size := 262144)
    (by decide) (by decide) checked_054.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_055 : BlockCertificate 60686208 262144 := ⟨by decide +kernel⟩

private theorem excludes_055 : NoFullWindow 60686208 60948352 :=
  noFullWindow_of_covered (start := 60686208) (size := 262144)
    (by decide) (by decide) checked_055.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_056 : BlockCertificate 60948352 262144 := ⟨by decide +kernel⟩

private theorem excludes_056 : NoFullWindow 60948352 61210496 :=
  noFullWindow_of_covered (start := 60948352) (size := 262144)
    (by decide) (by decide) checked_056.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_057 : BlockCertificate 61210496 262144 := ⟨by decide +kernel⟩

private theorem excludes_057 : NoFullWindow 61210496 61472640 :=
  noFullWindow_of_covered (start := 61210496) (size := 262144)
    (by decide) (by decide) checked_057.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_058 : BlockCertificate 61472640 262144 := ⟨by decide +kernel⟩

private theorem excludes_058 : NoFullWindow 61472640 61734784 :=
  noFullWindow_of_covered (start := 61472640) (size := 262144)
    (by decide) (by decide) checked_058.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_059 : BlockCertificate 61734784 262144 := ⟨by decide +kernel⟩

private theorem excludes_059 : NoFullWindow 61734784 61996928 :=
  noFullWindow_of_covered (start := 61734784) (size := 262144)
    (by decide) (by decide) checked_059.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_060 : BlockCertificate 61996928 262144 := ⟨by decide +kernel⟩

private theorem excludes_060 : NoFullWindow 61996928 62259072 :=
  noFullWindow_of_covered (start := 61996928) (size := 262144)
    (by decide) (by decide) checked_060.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_061 : BlockCertificate 62259072 262144 := ⟨by decide +kernel⟩

private theorem excludes_061 : NoFullWindow 62259072 62521216 :=
  noFullWindow_of_covered (start := 62259072) (size := 262144)
    (by decide) (by decide) checked_061.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_062 : BlockCertificate 62521216 262144 := ⟨by decide +kernel⟩

private theorem excludes_062 : NoFullWindow 62521216 62783360 :=
  noFullWindow_of_covered (start := 62521216) (size := 262144)
    (by decide) (by decide) checked_062.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_063 : BlockCertificate 62783360 262144 := ⟨by decide +kernel⟩

private theorem excludes_063 : NoFullWindow 62783360 63045504 :=
  noFullWindow_of_covered (start := 62783360) (size := 262144)
    (by decide) (by decide) checked_063.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_064 : BlockCertificate 63045504 262144 := ⟨by decide +kernel⟩

private theorem excludes_064 : NoFullWindow 63045504 63307648 :=
  noFullWindow_of_covered (start := 63045504) (size := 262144)
    (by decide) (by decide) checked_064.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_065 : BlockCertificate 63307648 262144 := ⟨by decide +kernel⟩

private theorem excludes_065 : NoFullWindow 63307648 63569792 :=
  noFullWindow_of_covered (start := 63307648) (size := 262144)
    (by decide) (by decide) checked_065.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_066 : BlockCertificate 63569792 262144 := ⟨by decide +kernel⟩

private theorem excludes_066 : NoFullWindow 63569792 63831936 :=
  noFullWindow_of_covered (start := 63569792) (size := 262144)
    (by decide) (by decide) checked_066.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_067 : BlockCertificate 63831936 262144 := ⟨by decide +kernel⟩

private theorem excludes_067 : NoFullWindow 63831936 64094080 :=
  noFullWindow_of_covered (start := 63831936) (size := 262144)
    (by decide) (by decide) checked_067.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_068 : BlockCertificate 64094080 262144 := ⟨by decide +kernel⟩

private theorem excludes_068 : NoFullWindow 64094080 64356224 :=
  noFullWindow_of_covered (start := 64094080) (size := 262144)
    (by decide) (by decide) checked_068.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_069 : BlockCertificate 64356224 262144 := ⟨by decide +kernel⟩

private theorem excludes_069 : NoFullWindow 64356224 64618368 :=
  noFullWindow_of_covered (start := 64356224) (size := 262144)
    (by decide) (by decide) checked_069.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_070 : BlockCertificate 64618368 262144 := ⟨by decide +kernel⟩

private theorem excludes_070 : NoFullWindow 64618368 64880512 :=
  noFullWindow_of_covered (start := 64618368) (size := 262144)
    (by decide) (by decide) checked_070.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_071 : BlockCertificate 64880512 262144 := ⟨by decide +kernel⟩

private theorem excludes_071 : NoFullWindow 64880512 65142656 :=
  noFullWindow_of_covered (start := 64880512) (size := 262144)
    (by decide) (by decide) checked_071.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_072 : BlockCertificate 65142656 262144 := ⟨by decide +kernel⟩

private theorem excludes_072 : NoFullWindow 65142656 65404800 :=
  noFullWindow_of_covered (start := 65142656) (size := 262144)
    (by decide) (by decide) checked_072.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_073 : BlockCertificate 65404800 262144 := ⟨by decide +kernel⟩

private theorem excludes_073 : NoFullWindow 65404800 65666944 :=
  noFullWindow_of_covered (start := 65404800) (size := 262144)
    (by decide) (by decide) checked_073.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_074 : BlockCertificate 65666944 262144 := ⟨by decide +kernel⟩

private theorem excludes_074 : NoFullWindow 65666944 65929088 :=
  noFullWindow_of_covered (start := 65666944) (size := 262144)
    (by decide) (by decide) checked_074.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_075 : BlockCertificate 65929088 262144 := ⟨by decide +kernel⟩

private theorem excludes_075 : NoFullWindow 65929088 66191232 :=
  noFullWindow_of_covered (start := 65929088) (size := 262144)
    (by decide) (by decide) checked_075.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_076 : BlockCertificate 66191232 262144 := ⟨by decide +kernel⟩

private theorem excludes_076 : NoFullWindow 66191232 66453376 :=
  noFullWindow_of_covered (start := 66191232) (size := 262144)
    (by decide) (by decide) checked_076.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_077 : BlockCertificate 66453376 262144 := ⟨by decide +kernel⟩

private theorem excludes_077 : NoFullWindow 66453376 66715520 :=
  noFullWindow_of_covered (start := 66453376) (size := 262144)
    (by decide) (by decide) checked_077.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_078 : BlockCertificate 66715520 262144 := ⟨by decide +kernel⟩

private theorem excludes_078 : NoFullWindow 66715520 66977664 :=
  noFullWindow_of_covered (start := 66715520) (size := 262144)
    (by decide) (by decide) checked_078.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_079 : BlockCertificate 66977664 262144 := ⟨by decide +kernel⟩

private theorem excludes_079 : NoFullWindow 66977664 67239808 :=
  noFullWindow_of_covered (start := 66977664) (size := 262144)
    (by decide) (by decide) checked_079.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_080 : BlockCertificate 67239808 262144 := ⟨by decide +kernel⟩

private theorem excludes_080 : NoFullWindow 67239808 67501952 :=
  noFullWindow_of_covered (start := 67239808) (size := 262144)
    (by decide) (by decide) checked_080.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_081 : BlockCertificate 67501952 262144 := ⟨by decide +kernel⟩

private theorem excludes_081 : NoFullWindow 67501952 67764096 :=
  noFullWindow_of_covered (start := 67501952) (size := 262144)
    (by decide) (by decide) checked_081.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_082 : BlockCertificate 67764096 262144 := ⟨by decide +kernel⟩

private theorem excludes_082 : NoFullWindow 67764096 68026240 :=
  noFullWindow_of_covered (start := 67764096) (size := 262144)
    (by decide) (by decide) checked_082.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_083 : BlockCertificate 68026240 262144 := ⟨by decide +kernel⟩

private theorem excludes_083 : NoFullWindow 68026240 68288384 :=
  noFullWindow_of_covered (start := 68026240) (size := 262144)
    (by decide) (by decide) checked_083.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_084 : BlockCertificate 68288384 262144 := ⟨by decide +kernel⟩

private theorem excludes_084 : NoFullWindow 68288384 68550528 :=
  noFullWindow_of_covered (start := 68288384) (size := 262144)
    (by decide) (by decide) checked_084.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_085 : BlockCertificate 68550528 262144 := ⟨by decide +kernel⟩

private theorem excludes_085 : NoFullWindow 68550528 68812672 :=
  noFullWindow_of_covered (start := 68550528) (size := 262144)
    (by decide) (by decide) checked_085.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_086 : BlockCertificate 68812672 262144 := ⟨by decide +kernel⟩

private theorem excludes_086 : NoFullWindow 68812672 69074816 :=
  noFullWindow_of_covered (start := 68812672) (size := 262144)
    (by decide) (by decide) checked_086.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_087 : BlockCertificate 69074816 262144 := ⟨by decide +kernel⟩

private theorem excludes_087 : NoFullWindow 69074816 69336960 :=
  noFullWindow_of_covered (start := 69074816) (size := 262144)
    (by decide) (by decide) checked_087.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_088 : BlockCertificate 69336960 262144 := ⟨by decide +kernel⟩

private theorem excludes_088 : NoFullWindow 69336960 69599104 :=
  noFullWindow_of_covered (start := 69336960) (size := 262144)
    (by decide) (by decide) checked_088.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_089 : BlockCertificate 69599104 262144 := ⟨by decide +kernel⟩

private theorem excludes_089 : NoFullWindow 69599104 69861248 :=
  noFullWindow_of_covered (start := 69599104) (size := 262144)
    (by decide) (by decide) checked_089.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_090 : BlockCertificate 69861248 262144 := ⟨by decide +kernel⟩

private theorem excludes_090 : NoFullWindow 69861248 70123392 :=
  noFullWindow_of_covered (start := 69861248) (size := 262144)
    (by decide) (by decide) checked_090.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_091 : BlockCertificate 70123392 262144 := ⟨by decide +kernel⟩

private theorem excludes_091 : NoFullWindow 70123392 70385536 :=
  noFullWindow_of_covered (start := 70123392) (size := 262144)
    (by decide) (by decide) checked_091.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_092 : BlockCertificate 70385536 262144 := ⟨by decide +kernel⟩

private theorem excludes_092 : NoFullWindow 70385536 70647680 :=
  noFullWindow_of_covered (start := 70385536) (size := 262144)
    (by decide) (by decide) checked_092.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_093 : BlockCertificate 70647680 262144 := ⟨by decide +kernel⟩

private theorem excludes_093 : NoFullWindow 70647680 70909824 :=
  noFullWindow_of_covered (start := 70647680) (size := 262144)
    (by decide) (by decide) checked_093.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_094 : BlockCertificate 70909824 262144 := ⟨by decide +kernel⟩

private theorem excludes_094 : NoFullWindow 70909824 71171968 :=
  noFullWindow_of_covered (start := 70909824) (size := 262144)
    (by decide) (by decide) checked_094.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_095 : BlockCertificate 71171968 262144 := ⟨by decide +kernel⟩

private theorem excludes_095 : NoFullWindow 71171968 71434112 :=
  noFullWindow_of_covered (start := 71171968) (size := 262144)
    (by decide) (by decide) checked_095.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_096 : BlockCertificate 71434112 262144 := ⟨by decide +kernel⟩

private theorem excludes_096 : NoFullWindow 71434112 71696256 :=
  noFullWindow_of_covered (start := 71434112) (size := 262144)
    (by decide) (by decide) checked_096.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_097 : BlockCertificate 71696256 262144 := ⟨by decide +kernel⟩

private theorem excludes_097 : NoFullWindow 71696256 71958400 :=
  noFullWindow_of_covered (start := 71696256) (size := 262144)
    (by decide) (by decide) checked_097.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_098 : BlockCertificate 71958400 262144 := ⟨by decide +kernel⟩

private theorem excludes_098 : NoFullWindow 71958400 72220544 :=
  noFullWindow_of_covered (start := 71958400) (size := 262144)
    (by decide) (by decide) checked_098.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_099 : BlockCertificate 72220544 262144 := ⟨by decide +kernel⟩

private theorem excludes_099 : NoFullWindow 72220544 72482688 :=
  noFullWindow_of_covered (start := 72220544) (size := 262144)
    (by decide) (by decide) checked_099.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_100 : BlockCertificate 72482688 262144 := ⟨by decide +kernel⟩

private theorem excludes_100 : NoFullWindow 72482688 72744832 :=
  noFullWindow_of_covered (start := 72482688) (size := 262144)
    (by decide) (by decide) checked_100.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_101 : BlockCertificate 72744832 262144 := ⟨by decide +kernel⟩

private theorem excludes_101 : NoFullWindow 72744832 73006976 :=
  noFullWindow_of_covered (start := 72744832) (size := 262144)
    (by decide) (by decide) checked_101.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_102 : BlockCertificate 73006976 262144 := ⟨by decide +kernel⟩

private theorem excludes_102 : NoFullWindow 73006976 73269120 :=
  noFullWindow_of_covered (start := 73006976) (size := 262144)
    (by decide) (by decide) checked_102.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_103 : BlockCertificate 73269120 262144 := ⟨by decide +kernel⟩

private theorem excludes_103 : NoFullWindow 73269120 73531264 :=
  noFullWindow_of_covered (start := 73269120) (size := 262144)
    (by decide) (by decide) checked_103.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_104 : BlockCertificate 73531264 262144 := ⟨by decide +kernel⟩

private theorem excludes_104 : NoFullWindow 73531264 73793408 :=
  noFullWindow_of_covered (start := 73531264) (size := 262144)
    (by decide) (by decide) checked_104.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_105 : BlockCertificate 73793408 262144 := ⟨by decide +kernel⟩

private theorem excludes_105 : NoFullWindow 73793408 74055552 :=
  noFullWindow_of_covered (start := 73793408) (size := 262144)
    (by decide) (by decide) checked_105.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_106 : BlockCertificate 74055552 262144 := ⟨by decide +kernel⟩

private theorem excludes_106 : NoFullWindow 74055552 74317696 :=
  noFullWindow_of_covered (start := 74055552) (size := 262144)
    (by decide) (by decide) checked_106.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_107 : BlockCertificate 74317696 262144 := ⟨by decide +kernel⟩

private theorem excludes_107 : NoFullWindow 74317696 74579840 :=
  noFullWindow_of_covered (start := 74317696) (size := 262144)
    (by decide) (by decide) checked_107.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_108 : BlockCertificate 74579840 262144 := ⟨by decide +kernel⟩

private theorem excludes_108 : NoFullWindow 74579840 74841984 :=
  noFullWindow_of_covered (start := 74579840) (size := 262144)
    (by decide) (by decide) checked_108.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_109 : BlockCertificate 74841984 262144 := ⟨by decide +kernel⟩

private theorem excludes_109 : NoFullWindow 74841984 75104128 :=
  noFullWindow_of_covered (start := 74841984) (size := 262144)
    (by decide) (by decide) checked_109.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_110 : BlockCertificate 75104128 262144 := ⟨by decide +kernel⟩

private theorem excludes_110 : NoFullWindow 75104128 75366272 :=
  noFullWindow_of_covered (start := 75104128) (size := 262144)
    (by decide) (by decide) checked_110.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_111 : BlockCertificate 75366272 262144 := ⟨by decide +kernel⟩

private theorem excludes_111 : NoFullWindow 75366272 75628416 :=
  noFullWindow_of_covered (start := 75366272) (size := 262144)
    (by decide) (by decide) checked_111.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_112 : BlockCertificate 75628416 262144 := ⟨by decide +kernel⟩

private theorem excludes_112 : NoFullWindow 75628416 75890560 :=
  noFullWindow_of_covered (start := 75628416) (size := 262144)
    (by decide) (by decide) checked_112.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_113 : BlockCertificate 75890560 262144 := ⟨by decide +kernel⟩

private theorem excludes_113 : NoFullWindow 75890560 76152704 :=
  noFullWindow_of_covered (start := 75890560) (size := 262144)
    (by decide) (by decide) checked_113.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_114 : BlockCertificate 76152704 262144 := ⟨by decide +kernel⟩

private theorem excludes_114 : NoFullWindow 76152704 76414848 :=
  noFullWindow_of_covered (start := 76152704) (size := 262144)
    (by decide) (by decide) checked_114.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_115 : BlockCertificate 76414848 262144 := ⟨by decide +kernel⟩

private theorem excludes_115 : NoFullWindow 76414848 76676992 :=
  noFullWindow_of_covered (start := 76414848) (size := 262144)
    (by decide) (by decide) checked_115.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_116 : BlockCertificate 76676992 262144 := ⟨by decide +kernel⟩

private theorem excludes_116 : NoFullWindow 76676992 76939136 :=
  noFullWindow_of_covered (start := 76676992) (size := 262144)
    (by decide) (by decide) checked_116.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_117 : BlockCertificate 76939136 262144 := ⟨by decide +kernel⟩

private theorem excludes_117 : NoFullWindow 76939136 77201280 :=
  noFullWindow_of_covered (start := 76939136) (size := 262144)
    (by decide) (by decide) checked_117.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_118 : BlockCertificate 77201280 262144 := ⟨by decide +kernel⟩

private theorem excludes_118 : NoFullWindow 77201280 77463424 :=
  noFullWindow_of_covered (start := 77201280) (size := 262144)
    (by decide) (by decide) checked_118.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_119 : BlockCertificate 77463424 262144 := ⟨by decide +kernel⟩

private theorem excludes_119 : NoFullWindow 77463424 77725568 :=
  noFullWindow_of_covered (start := 77463424) (size := 262144)
    (by decide) (by decide) checked_119.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_120 : BlockCertificate 77725568 262144 := ⟨by decide +kernel⟩

private theorem excludes_120 : NoFullWindow 77725568 77987712 :=
  noFullWindow_of_covered (start := 77725568) (size := 262144)
    (by decide) (by decide) checked_120.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_121 : BlockCertificate 77987712 262144 := ⟨by decide +kernel⟩

private theorem excludes_121 : NoFullWindow 77987712 78249856 :=
  noFullWindow_of_covered (start := 77987712) (size := 262144)
    (by decide) (by decide) checked_121.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_122 : BlockCertificate 78249856 262144 := ⟨by decide +kernel⟩

private theorem excludes_122 : NoFullWindow 78249856 78512000 :=
  noFullWindow_of_covered (start := 78249856) (size := 262144)
    (by decide) (by decide) checked_122.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_123 : BlockCertificate 78512000 262144 := ⟨by decide +kernel⟩

private theorem excludes_123 : NoFullWindow 78512000 78774144 :=
  noFullWindow_of_covered (start := 78512000) (size := 262144)
    (by decide) (by decide) checked_123.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_124 : BlockCertificate 78774144 262144 := ⟨by decide +kernel⟩

private theorem excludes_124 : NoFullWindow 78774144 79036288 :=
  noFullWindow_of_covered (start := 78774144) (size := 262144)
    (by decide) (by decide) checked_124.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_125 : BlockCertificate 79036288 262144 := ⟨by decide +kernel⟩

private theorem excludes_125 : NoFullWindow 79036288 79298432 :=
  noFullWindow_of_covered (start := 79036288) (size := 262144)
    (by decide) (by decide) checked_125.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_126 : BlockCertificate 79298432 262144 := ⟨by decide +kernel⟩

private theorem excludes_126 : NoFullWindow 79298432 79560576 :=
  noFullWindow_of_covered (start := 79298432) (size := 262144)
    (by decide) (by decide) checked_126.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_127 : BlockCertificate 79560576 262144 := ⟨by decide +kernel⟩

private theorem excludes_127 : NoFullWindow 79560576 79822720 :=
  noFullWindow_of_covered (start := 79560576) (size := 262144)
    (by decide) (by decide) checked_127.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_128 : BlockCertificate 79822720 262144 := ⟨by decide +kernel⟩

private theorem excludes_128 : NoFullWindow 79822720 80084864 :=
  noFullWindow_of_covered (start := 79822720) (size := 262144)
    (by decide) (by decide) checked_128.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_129 : BlockCertificate 80084864 262144 := ⟨by decide +kernel⟩

private theorem excludes_129 : NoFullWindow 80084864 80347008 :=
  noFullWindow_of_covered (start := 80084864) (size := 262144)
    (by decide) (by decide) checked_129.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_130 : BlockCertificate 80347008 262144 := ⟨by decide +kernel⟩

private theorem excludes_130 : NoFullWindow 80347008 80609152 :=
  noFullWindow_of_covered (start := 80347008) (size := 262144)
    (by decide) (by decide) checked_130.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_131 : BlockCertificate 80609152 262144 := ⟨by decide +kernel⟩

private theorem excludes_131 : NoFullWindow 80609152 80871296 :=
  noFullWindow_of_covered (start := 80609152) (size := 262144)
    (by decide) (by decide) checked_131.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_132 : BlockCertificate 80871296 262144 := ⟨by decide +kernel⟩

private theorem excludes_132 : NoFullWindow 80871296 81133440 :=
  noFullWindow_of_covered (start := 80871296) (size := 262144)
    (by decide) (by decide) checked_132.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_133 : BlockCertificate 81133440 262144 := ⟨by decide +kernel⟩

private theorem excludes_133 : NoFullWindow 81133440 81395584 :=
  noFullWindow_of_covered (start := 81133440) (size := 262144)
    (by decide) (by decide) checked_133.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_134 : BlockCertificate 81395584 262144 := ⟨by decide +kernel⟩

private theorem excludes_134 : NoFullWindow 81395584 81657728 :=
  noFullWindow_of_covered (start := 81395584) (size := 262144)
    (by decide) (by decide) checked_134.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_135 : BlockCertificate 81657728 262144 := ⟨by decide +kernel⟩

private theorem excludes_135 : NoFullWindow 81657728 81919872 :=
  noFullWindow_of_covered (start := 81657728) (size := 262144)
    (by decide) (by decide) checked_135.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_136 : BlockCertificate 81919872 262144 := ⟨by decide +kernel⟩

private theorem excludes_136 : NoFullWindow 81919872 82182016 :=
  noFullWindow_of_covered (start := 81919872) (size := 262144)
    (by decide) (by decide) checked_136.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_137 : BlockCertificate 82182016 262144 := ⟨by decide +kernel⟩

private theorem excludes_137 : NoFullWindow 82182016 82444160 :=
  noFullWindow_of_covered (start := 82182016) (size := 262144)
    (by decide) (by decide) checked_137.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_138 : BlockCertificate 82444160 262144 := ⟨by decide +kernel⟩

private theorem excludes_138 : NoFullWindow 82444160 82706304 :=
  noFullWindow_of_covered (start := 82444160) (size := 262144)
    (by decide) (by decide) checked_138.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_139 : BlockCertificate 82706304 262144 := ⟨by decide +kernel⟩

private theorem excludes_139 : NoFullWindow 82706304 82968448 :=
  noFullWindow_of_covered (start := 82706304) (size := 262144)
    (by decide) (by decide) checked_139.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_140 : BlockCertificate 82968448 262144 := ⟨by decide +kernel⟩

private theorem excludes_140 : NoFullWindow 82968448 83230592 :=
  noFullWindow_of_covered (start := 82968448) (size := 262144)
    (by decide) (by decide) checked_140.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_141 : BlockCertificate 83230592 262144 := ⟨by decide +kernel⟩

private theorem excludes_141 : NoFullWindow 83230592 83492736 :=
  noFullWindow_of_covered (start := 83230592) (size := 262144)
    (by decide) (by decide) checked_141.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_142 : BlockCertificate 83492736 262144 := ⟨by decide +kernel⟩

private theorem excludes_142 : NoFullWindow 83492736 83754880 :=
  noFullWindow_of_covered (start := 83492736) (size := 262144)
    (by decide) (by decide) checked_142.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_143 : BlockCertificate 83754880 262144 := ⟨by decide +kernel⟩

private theorem excludes_143 : NoFullWindow 83754880 84017024 :=
  noFullWindow_of_covered (start := 83754880) (size := 262144)
    (by decide) (by decide) checked_143.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_144 : BlockCertificate 84017024 262144 := ⟨by decide +kernel⟩

private theorem excludes_144 : NoFullWindow 84017024 84279168 :=
  noFullWindow_of_covered (start := 84017024) (size := 262144)
    (by decide) (by decide) checked_144.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_145 : BlockCertificate 84279168 262144 := ⟨by decide +kernel⟩

private theorem excludes_145 : NoFullWindow 84279168 84541312 :=
  noFullWindow_of_covered (start := 84279168) (size := 262144)
    (by decide) (by decide) checked_145.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_146 : BlockCertificate 84541312 262144 := ⟨by decide +kernel⟩

private theorem excludes_146 : NoFullWindow 84541312 84803456 :=
  noFullWindow_of_covered (start := 84541312) (size := 262144)
    (by decide) (by decide) checked_146.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_147 : BlockCertificate 84803456 262144 := ⟨by decide +kernel⟩

private theorem excludes_147 : NoFullWindow 84803456 85065600 :=
  noFullWindow_of_covered (start := 84803456) (size := 262144)
    (by decide) (by decide) checked_147.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_148 : BlockCertificate 85065600 262144 := ⟨by decide +kernel⟩

private theorem excludes_148 : NoFullWindow 85065600 85327744 :=
  noFullWindow_of_covered (start := 85065600) (size := 262144)
    (by decide) (by decide) checked_148.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_149 : BlockCertificate 85327744 262144 := ⟨by decide +kernel⟩

private theorem excludes_149 : NoFullWindow 85327744 85589888 :=
  noFullWindow_of_covered (start := 85327744) (size := 262144)
    (by decide) (by decide) checked_149.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_150 : BlockCertificate 85589888 262144 := ⟨by decide +kernel⟩

private theorem excludes_150 : NoFullWindow 85589888 85852032 :=
  noFullWindow_of_covered (start := 85589888) (size := 262144)
    (by decide) (by decide) checked_150.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_151 : BlockCertificate 85852032 262144 := ⟨by decide +kernel⟩

private theorem excludes_151 : NoFullWindow 85852032 86114176 :=
  noFullWindow_of_covered (start := 85852032) (size := 262144)
    (by decide) (by decide) checked_151.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_152 : BlockCertificate 86114176 262144 := ⟨by decide +kernel⟩

private theorem excludes_152 : NoFullWindow 86114176 86376320 :=
  noFullWindow_of_covered (start := 86114176) (size := 262144)
    (by decide) (by decide) checked_152.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_153 : BlockCertificate 86376320 262144 := ⟨by decide +kernel⟩

private theorem excludes_153 : NoFullWindow 86376320 86638464 :=
  noFullWindow_of_covered (start := 86376320) (size := 262144)
    (by decide) (by decide) checked_153.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_154 : BlockCertificate 86638464 262144 := ⟨by decide +kernel⟩

private theorem excludes_154 : NoFullWindow 86638464 86900608 :=
  noFullWindow_of_covered (start := 86638464) (size := 262144)
    (by decide) (by decide) checked_154.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_155 : BlockCertificate 86900608 262144 := ⟨by decide +kernel⟩

private theorem excludes_155 : NoFullWindow 86900608 87162752 :=
  noFullWindow_of_covered (start := 86900608) (size := 262144)
    (by decide) (by decide) checked_155.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_156 : BlockCertificate 87162752 262144 := ⟨by decide +kernel⟩

private theorem excludes_156 : NoFullWindow 87162752 87424896 :=
  noFullWindow_of_covered (start := 87162752) (size := 262144)
    (by decide) (by decide) checked_156.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_157 : BlockCertificate 87424896 262144 := ⟨by decide +kernel⟩

private theorem excludes_157 : NoFullWindow 87424896 87687040 :=
  noFullWindow_of_covered (start := 87424896) (size := 262144)
    (by decide) (by decide) checked_157.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_158 : BlockCertificate 87687040 262144 := ⟨by decide +kernel⟩

private theorem excludes_158 : NoFullWindow 87687040 87949184 :=
  noFullWindow_of_covered (start := 87687040) (size := 262144)
    (by decide) (by decide) checked_158.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_159 : BlockCertificate 87949184 262144 := ⟨by decide +kernel⟩

private theorem excludes_159 : NoFullWindow 87949184 88211328 :=
  noFullWindow_of_covered (start := 87949184) (size := 262144)
    (by decide) (by decide) checked_159.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_160 : BlockCertificate 88211328 262144 := ⟨by decide +kernel⟩

private theorem excludes_160 : NoFullWindow 88211328 88473472 :=
  noFullWindow_of_covered (start := 88211328) (size := 262144)
    (by decide) (by decide) checked_160.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_161 : BlockCertificate 88473472 262144 := ⟨by decide +kernel⟩

private theorem excludes_161 : NoFullWindow 88473472 88735616 :=
  noFullWindow_of_covered (start := 88473472) (size := 262144)
    (by decide) (by decide) checked_161.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_162 : BlockCertificate 88735616 262144 := ⟨by decide +kernel⟩

private theorem excludes_162 : NoFullWindow 88735616 88997760 :=
  noFullWindow_of_covered (start := 88735616) (size := 262144)
    (by decide) (by decide) checked_162.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_163 : BlockCertificate 88997760 262144 := ⟨by decide +kernel⟩

private theorem excludes_163 : NoFullWindow 88997760 89259904 :=
  noFullWindow_of_covered (start := 88997760) (size := 262144)
    (by decide) (by decide) checked_163.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_164 : BlockCertificate 89259904 262144 := ⟨by decide +kernel⟩

private theorem excludes_164 : NoFullWindow 89259904 89522048 :=
  noFullWindow_of_covered (start := 89259904) (size := 262144)
    (by decide) (by decide) checked_164.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_165 : BlockCertificate 89522048 262144 := ⟨by decide +kernel⟩

private theorem excludes_165 : NoFullWindow 89522048 89784192 :=
  noFullWindow_of_covered (start := 89522048) (size := 262144)
    (by decide) (by decide) checked_165.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_166 : BlockCertificate 89784192 262144 := ⟨by decide +kernel⟩

private theorem excludes_166 : NoFullWindow 89784192 90046336 :=
  noFullWindow_of_covered (start := 89784192) (size := 262144)
    (by decide) (by decide) checked_166.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_167 : BlockCertificate 90046336 262144 := ⟨by decide +kernel⟩

private theorem excludes_167 : NoFullWindow 90046336 90308480 :=
  noFullWindow_of_covered (start := 90046336) (size := 262144)
    (by decide) (by decide) checked_167.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_168 : BlockCertificate 90308480 262144 := ⟨by decide +kernel⟩

private theorem excludes_168 : NoFullWindow 90308480 90570624 :=
  noFullWindow_of_covered (start := 90308480) (size := 262144)
    (by decide) (by decide) checked_168.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_169 : BlockCertificate 90570624 262144 := ⟨by decide +kernel⟩

private theorem excludes_169 : NoFullWindow 90570624 90832768 :=
  noFullWindow_of_covered (start := 90570624) (size := 262144)
    (by decide) (by decide) checked_169.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_170 : BlockCertificate 90832768 262144 := ⟨by decide +kernel⟩

private theorem excludes_170 : NoFullWindow 90832768 91094912 :=
  noFullWindow_of_covered (start := 90832768) (size := 262144)
    (by decide) (by decide) checked_170.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_171 : BlockCertificate 91094912 262144 := ⟨by decide +kernel⟩

private theorem excludes_171 : NoFullWindow 91094912 91357056 :=
  noFullWindow_of_covered (start := 91094912) (size := 262144)
    (by decide) (by decide) checked_171.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_172 : BlockCertificate 91357056 262144 := ⟨by decide +kernel⟩

private theorem excludes_172 : NoFullWindow 91357056 91619200 :=
  noFullWindow_of_covered (start := 91357056) (size := 262144)
    (by decide) (by decide) checked_172.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_173 : BlockCertificate 91619200 262144 := ⟨by decide +kernel⟩

private theorem excludes_173 : NoFullWindow 91619200 91881344 :=
  noFullWindow_of_covered (start := 91619200) (size := 262144)
    (by decide) (by decide) checked_173.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_174 : BlockCertificate 91881344 262144 := ⟨by decide +kernel⟩

private theorem excludes_174 : NoFullWindow 91881344 92143488 :=
  noFullWindow_of_covered (start := 91881344) (size := 262144)
    (by decide) (by decide) checked_174.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_175 : BlockCertificate 92143488 262144 := ⟨by decide +kernel⟩

private theorem excludes_175 : NoFullWindow 92143488 92405632 :=
  noFullWindow_of_covered (start := 92143488) (size := 262144)
    (by decide) (by decide) checked_175.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_176 : BlockCertificate 92405632 130918 := ⟨by decide +kernel⟩

private theorem excludes_176 : NoFullWindow 92405632 92536550 :=
  noFullWindow_of_covered (start := 92405632) (size := 130918)
    (by decide) (by decide) checked_176.checked

theorem full_coverage : NoFullWindow 46268288 92536550 :=
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_000 excludes_001) (join_noFullWindow excludes_002
  (join_noFullWindow excludes_003 excludes_004))) (join_noFullWindow (join_noFullWindow
    excludes_005
  (join_noFullWindow excludes_006 excludes_007)) (join_noFullWindow excludes_008
    (join_noFullWindow
  excludes_009 excludes_010)))) (join_noFullWindow (join_noFullWindow (join_noFullWindow
  excludes_011 excludes_012) (join_noFullWindow excludes_013 (join_noFullWindow excludes_014
  excludes_015))) (join_noFullWindow (join_noFullWindow excludes_016 (join_noFullWindow
    excludes_017
  excludes_018)) (join_noFullWindow excludes_019 (join_noFullWindow excludes_020 excludes_021)))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_022
  excludes_023) (join_noFullWindow excludes_024 (join_noFullWindow excludes_025 excludes_026)))
  (join_noFullWindow (join_noFullWindow excludes_027 (join_noFullWindow excludes_028
    excludes_029))
  (join_noFullWindow excludes_030 (join_noFullWindow excludes_031 excludes_032))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_033 excludes_034)
  (join_noFullWindow excludes_035 (join_noFullWindow excludes_036 excludes_037)))
    (join_noFullWindow
  (join_noFullWindow excludes_038 (join_noFullWindow excludes_039 excludes_040))
    (join_noFullWindow
  excludes_041 (join_noFullWindow excludes_042 excludes_043)))))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_044
  excludes_045) (join_noFullWindow excludes_046 (join_noFullWindow excludes_047 excludes_048)))
  (join_noFullWindow (join_noFullWindow excludes_049 (join_noFullWindow excludes_050
    excludes_051))
  (join_noFullWindow excludes_052 (join_noFullWindow excludes_053 excludes_054))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_055 excludes_056)
  (join_noFullWindow excludes_057 (join_noFullWindow excludes_058 excludes_059)))
    (join_noFullWindow
  (join_noFullWindow excludes_060 (join_noFullWindow excludes_061 excludes_062))
    (join_noFullWindow
  excludes_063 (join_noFullWindow excludes_064 excludes_065))))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_066 excludes_067)
  (join_noFullWindow excludes_068 (join_noFullWindow excludes_069 excludes_070)))
    (join_noFullWindow
  (join_noFullWindow excludes_071 (join_noFullWindow excludes_072 excludes_073))
    (join_noFullWindow
  excludes_074 (join_noFullWindow excludes_075 excludes_076)))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_077 excludes_078) (join_noFullWindow excludes_079
  (join_noFullWindow excludes_080 excludes_081))) (join_noFullWindow (join_noFullWindow
    excludes_082
  (join_noFullWindow excludes_083 excludes_084)) (join_noFullWindow excludes_085
    (join_noFullWindow
  excludes_086 excludes_087))))))) (join_noFullWindow (join_noFullWindow (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_088 excludes_089)
  (join_noFullWindow excludes_090 (join_noFullWindow excludes_091 excludes_092)))
    (join_noFullWindow
  (join_noFullWindow excludes_093 (join_noFullWindow excludes_094 excludes_095))
    (join_noFullWindow
  excludes_096 (join_noFullWindow excludes_097 excludes_098)))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_099 excludes_100) (join_noFullWindow excludes_101
  (join_noFullWindow excludes_102 excludes_103))) (join_noFullWindow (join_noFullWindow
    excludes_104
  (join_noFullWindow excludes_105 excludes_106)) (join_noFullWindow excludes_107
    (join_noFullWindow
  excludes_108 excludes_109))))) (join_noFullWindow (join_noFullWindow (join_noFullWindow
  (join_noFullWindow excludes_110 excludes_111) (join_noFullWindow excludes_112 (join_noFullWindow
  excludes_113 excludes_114))) (join_noFullWindow (join_noFullWindow excludes_115
    (join_noFullWindow
  excludes_116 excludes_117)) (join_noFullWindow excludes_118 (join_noFullWindow excludes_119
  excludes_120)))) (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_121
  excludes_122) (join_noFullWindow excludes_123 (join_noFullWindow excludes_124 excludes_125)))
  (join_noFullWindow (join_noFullWindow excludes_126 (join_noFullWindow excludes_127
    excludes_128))
  (join_noFullWindow excludes_129 (join_noFullWindow excludes_130 excludes_131))))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow
  excludes_132 excludes_133) (join_noFullWindow excludes_134 (join_noFullWindow excludes_135
  excludes_136))) (join_noFullWindow (join_noFullWindow excludes_137 (join_noFullWindow
    excludes_138
  excludes_139)) (join_noFullWindow excludes_140 (join_noFullWindow excludes_141 excludes_142))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_143 excludes_144)
  (join_noFullWindow excludes_145 (join_noFullWindow excludes_146 excludes_147)))
    (join_noFullWindow
  (join_noFullWindow excludes_148 (join_noFullWindow excludes_149 excludes_150))
    (join_noFullWindow
  excludes_151 (join_noFullWindow excludes_152 excludes_153))))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_154 excludes_155)
  (join_noFullWindow excludes_156 (join_noFullWindow excludes_157 excludes_158)))
    (join_noFullWindow
  (join_noFullWindow excludes_159 (join_noFullWindow excludes_160 excludes_161))
    (join_noFullWindow
  excludes_162 (join_noFullWindow excludes_163 excludes_164)))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_165 (join_noFullWindow excludes_166
    excludes_167))
  (join_noFullWindow excludes_168 (join_noFullWindow excludes_169 excludes_170)))
    (join_noFullWindow
  (join_noFullWindow excludes_171 (join_noFullWindow excludes_172 excludes_173))
    (join_noFullWindow
  excludes_174 (join_noFullWindow excludes_175 excludes_176))))))))

end Erdos396OverlapCompact


theorem OMA.disproof :
    ¬ OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2.H2 :=
  Erdos396OverlapCompact.exact_refutation_from_coverage Erdos396OverlapCompact.full_coverage
