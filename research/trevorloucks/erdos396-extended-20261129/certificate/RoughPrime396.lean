import OverlapSound
import Mathlib.Data.Nat.Prime.Basic

/-! Extract an ordinary large prime divisor from each certified rough row. -/

namespace Erdos396OverlapCompact

open Erdos396Overlap

theorem rough_has_large_prime {q : ℕ} (hq : rough q) :
    ∃ p : ℕ, p.Prime ∧ 359 < p ∧ p ∣ q := by
  have hp : q.minFac.Prime := Nat.minFac_prime (by have := hq.1; omega)
  have hlarge : 359 < q.minFac := by
    by_contra h
    have hsmall : q.minFac ∣ smallFactorial :=
      Nat.dvd_factorial hp.pos (by omega)
    have hd := Nat.dvd_gcd (Nat.minFac_dvd q) hsmall
    rw [hq.2] at hd
    have hone := Nat.dvd_one.mp hd
    have hp2 := hp.two_le
    omega
  exact ⟨q.minFac, hp, hlarge, Nat.minFac_dvd q⟩

def LargePrimeWindow (start stop : ℕ) : Prop :=
  ∀ n : ℕ, start ≤ n → n < stop →
    ∃ i : ℕ, i < 9 ∧ ∃ p : ℕ, p.Prime ∧ 359 < p ∧ p ∣ n-i

theorem largePrimeWindow_of_covered {start size : ℕ} {primes rows : List ℕ}
    (hstart : 8 ≤ start) (h : Covered start size primes rows) :
    LargePrimeWindow start (start + size) := by
  intro n hnlo hnhi
  obtain ⟨i, hi, q, hq, hdiv⟩ := covered_obstruction hstart h hnlo hnhi
  obtain ⟨p, hp, hlarge, hpq⟩ := rough_has_large_prime hq
  exact ⟨i, hi, p, hp, hlarge, hpq.trans hdiv⟩

theorem join_largePrimeWindow {a b c : ℕ} (left : LargePrimeWindow a b)
    (right : LargePrimeWindow b c) : LargePrimeWindow a c := by
  intro n hlo hhi
  by_cases h : n < b
  · exact left n hlo h
  · exact right n (by omega) hhi

end Erdos396OverlapCompact

#print axioms Erdos396OverlapCompact.rough_has_large_prime
#print axioms Erdos396OverlapCompact.largePrimeWindow_of_covered
