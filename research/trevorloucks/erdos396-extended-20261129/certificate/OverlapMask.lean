import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

namespace Erdos396Overlap

def smallFactorial : ℕ := (359 : ℕ).factorial

def commonProduct : ℕ := smallFactorial^4

def roughPart (row : ℕ) : ℕ := row / Nat.gcd row commonProduct

def rough (q : ℕ) : Prop := 1 < q ∧ Nat.gcd q smallFactorial = 1

instance (q : ℕ) : Decidable (rough q) := inferInstanceAs (Decidable (1 < q ∧ Nat.gcd q smallFactorial = 1))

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
  inferInstanceAs (Decidable (coveringMask start size primes rows &&& lowBits size = lowBits size))

end Erdos396Overlap
