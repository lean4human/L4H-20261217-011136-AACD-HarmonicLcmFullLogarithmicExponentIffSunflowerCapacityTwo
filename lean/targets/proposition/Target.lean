import Mathlib

open Filter
open scoped BigOperators

/-- The members of a subfamily of size k have one common pairwise LCM. -/
def e856HasEqualLcmTuple (k : ℕ) (A : Finset ℕ) : Prop :=
  ∃ S : Finset ℕ, S ⊆ A ∧ S.card = k ∧
    ∃ L : ℕ, ∀ a ∈ S, ∀ b ∈ S, a ≠ b → Nat.lcm a b = L

/-- Maximum reciprocal sum of a subset of the positive integers through N
  with no k distinct members sharing their pairwise LCM. -/
noncomputable def e856MaxReciprocalSum (k N : ℕ) : ℝ :=
  sSup {s : ℝ | ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 N ∧ ¬ e856HasEqualLcmTuple k A ∧
    s = ∑ a ∈ A, (a : ℝ)⁻¹}

/-- The members of a subfamily of size k have one common pairwise intersection. -/
def e856HasSunflower (k : ℕ) (F : Finset (Finset ℕ)) : Prop :=
  ∃ S : Finset (Finset ℕ), S ⊆ F ∧ S.card = k ∧
    ∃ core : Finset ℕ, ∀ A ∈ S, ∀ B ∈ S, A ≠ B → A ∩ B = core

/-- Maximum size of a sunflower-free family of subsets of the first n positive integers. -/
noncomputable def e856MaxSunflowerFreeFamilySize (k n : ℕ) : ℝ :=
  sSup {s : ℝ | ∃ F : Finset (Finset ℕ), F ⊆ (Finset.Icc 1 n).powerset ∧
    ¬ e856HasSunflower k F ∧ s = (F.card : ℝ)}

/-- Erdős–Szemerédi capacity for families avoiding sunflowers of size k. -/
noncomputable def e856SunflowerFreeCapacity (k : ℕ) : ℝ :=
  Filter.limsup
    (fun n : ℕ => e856MaxSunflowerFreeFamilySize k n ^ (1 / (n : ℝ)))
    atTop

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k →
    (e856SunflowerFreeCapacity k = 2 ↔
      Tendsto
        (fun N : ℕ => Real.log (e856MaxReciprocalSum k N) / Real.log (Real.log N))
        atTop (nhds (1 : ℝ)))
