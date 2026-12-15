import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators

abbrev Family (n : ℕ) := Finset (Finset (Fin n))

def degree {n : ℕ} (F : Family n) (x : Fin n) : ℕ :=
  (F.filter fun A => x ∈ A).card

def covering {n : ℕ} (F : Family n) : Prop :=
  ∀ x : Fin n, ∃ A ∈ F, x ∈ A

def downset {n : ℕ} (F : Family n) : Prop :=
  ∀ A ∈ F, ∀ B ⊆ A, B ∈ F

def unionDeficitAtLeast {n : ℕ} (F : Family n) (r d : ℕ) : Prop :=
  ∀ A : Fin r → Finset (Fin n), (∀ i, A i ∈ F) →
    ((Finset.univ.biUnion A).card : ℕ) + d ≤ n

def braceDaykin {n : ℕ} (Z : Finset (Fin n)) : Family n :=
  (Finset.univ.powerset.filter fun A => (A ∩ Z).card ≤ 1)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ F : Family n, covering F → downset F → unionDeficitAtLeast F 4 1 →
    (∃ H : Finset (Fin n), H.card = 3 ∧ ∀ A ∈ F, (A ∩ H).card ≤ 1) →
    (∃ x : Fin n, 32 * degree F x ≤ 2 ^ n) ∧
    (((∃ x : Fin n, 32 * degree F x = 2 ^ n) ∧
        (∀ x : Fin n, 2 ^ n ≤ 32 * degree F x)) ↔
      ∃ Z : Finset (Fin n), Z.card = 5 ∧ F = braceDaykin Z)
