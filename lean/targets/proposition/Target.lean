import Mathlib

def wishpool_target_prop : Prop :=
  let harmonic : ℕ → ℝ := fun m =>
    (Finset.range m).sum (fun k => (1 : ℝ) / ((k : ℝ) + 1))
  let rectanglePartitions : ℕ → ℕ → ℕ := fun m n =>
    let Types := Fin (m + 1) × Fin (n + 1)
    Nat.card { multiplicity : Types → Fin (m * n + 1) //
      let Pieces := Σ t : Types, Fin (multiplicity t).val
      (∀ t : Types, 0 < (multiplicity t).val →
        0 < t.1.val ∧ t.1.val ≤ t.2.val) ∧
      ∃ (left bottom : Pieces → ℝ) (rotated : Pieces → Bool),
        let width : Pieces → ℝ := fun piece =>
          if rotated piece = true then (piece.1.2.val : ℝ) else (piece.1.1.val : ℝ)
        let height : Pieces → ℝ := fun piece =>
          if rotated piece = true then (piece.1.1.val : ℝ) else (piece.1.2.val : ℝ)
        (∀ piece : Pieces,
          0 ≤ left piece ∧ 0 ≤ bottom piece ∧
          left piece + width piece ≤ (m : ℝ) ∧
          bottom piece + height piece ≤ (n : ℝ)) ∧
        (∀ i j : Pieces, i ≠ j →
          left i + width i ≤ left j ∨ left j + width j ≤ left i ∨
          bottom i + height i ≤ bottom j ∨ bottom j + height j ≤ bottom i) ∧
        (∀ x y : ℝ, 0 ≤ x → x ≤ (m : ℝ) → 0 ≤ y → y ≤ (n : ℝ) →
          ∃ piece : Pieces,
            left piece ≤ x ∧ x ≤ left piece + width piece ∧
            bottom piece ≤ y ∧ y ≤ bottom piece + height piece) }
  let leading : ℕ → ℕ → ℝ := fun m n =>
    let area : ℝ := (m : ℝ) * (n : ℝ)
    let h := harmonic m
    (Real.rpow (Nat.factorial m : ℝ) ((m : ℝ) - 1 / 2) *
      Real.pi ^ (Nat.choose m 2)) /
      (2 * Real.sqrt ((2 : ℝ) ^ m * area)) *
      Real.rpow (h / (6 * area)) (((m : ℝ) ^ 2 + 1) / 4) *
      Real.exp (Real.pi * Real.sqrt ((2 / 3) * area * h))
  ∀ widths : ℕ → ℕ,
    (∀ n : ℕ, 0 < n → 1 ≤ widths n ∧ widths n ≤ n) →
    (Filter.Tendsto
        (fun n : ℕ => (rectanglePartitions (widths n) n : ℝ) / leading (widths n) n)
        Filter.atTop (nhds (1 : ℝ)) ↔
      Filter.Tendsto
        (fun n : ℕ => (widths n : ℝ) ^ 7 * harmonic (widths n) / (n : ℝ))
        Filter.atTop (nhds (0 : ℝ)))
