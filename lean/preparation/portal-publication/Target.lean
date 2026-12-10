import Mathlib

open scoped BigOperators

/-- The standard realization of a finite abstract simplicial complex in barycentric coordinates. -/
abbrev LutzTorus.Realization (n : ℕ) (faces : Set (Finset (Fin n))) : Type :=
  { x : Fin n → ℝ //
    (∀ i, 0 ≤ x i) ∧
    (∑ i : Fin n, x i) = 1 ∧
    (∃ face ∈ faces, ∀ i : Fin n, i ∉ face → x i = 0) }

/-- The product of d copies of the unit circle in the complex plane. -/
abbrev LutzTorus.Torus (d : ℕ) : Type :=
  Fin d → ↥(Metric.sphere (0 : ℂ) 1)

/-- Lutz's Conjecture 21 in dimensions at least five. -/
def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ) (faces : Set (Finset (Fin n))),
    5 ≤ d →
    (∀ face ∈ faces, ∀ subface : Finset (Fin n), subface ⊆ face → subface ∈ faces) →
    (∀ i : Fin n, ({i} : Finset (Fin n)) ∈ faces) →
    Nonempty (Homeomorph (LutzTorus.Realization n faces) (LutzTorus.Torus d)) →
    2 ^ (d + 1) - 1 ≤ n
