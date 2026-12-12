import Mathlib

open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    let Vec := Fin d → ℂ
    let Mat := Matrix (Fin d) (Fin d) ℂ
    let inner : Vec → Vec → ℂ := fun x y => ∑ i, star (x i) * y i
    let projector : Vec → Mat := fun x i j => x i * star (x j)
    let density : Mat → Prop := fun A => A.PosSemidef ∧ Matrix.trace A = 1
    let spectralPower : Mat → ℝ → Mat → Prop := fun A q B =>
      ∃ (basis : Fin d → Vec) (eigenvalues : Fin d → ℝ),
        (∀ i j, inner (basis i) (basis j) = (if i = j then 1 else 0)) ∧
        (∀ i, 0 ≤ eigenvalues i) ∧
        A = (∑ i, (eigenvalues i : ℂ) • projector (basis i)) ∧
        B = (∑ i, (Real.rpow (eigenvalues i) q : ℂ) • projector (basis i))
    let scaledBregman : Mat → Mat → ℝ → ℝ → Prop := fun A B q value =>
      ∃ (Aq Bq Bqm : Mat),
        spectralPower A q Aq ∧ spectralPower B q Bq ∧
        spectralPower B (q - 1) Bqm ∧
        value = (Matrix.trace Aq).re / q + (q - 1) / q * (Matrix.trace Bq).re -
          (Matrix.trace (A * Bqm)).re
    let overlapCosts : Mat → Mat → Set ℝ := fun A B =>
      { cost | ∃ (n : ℕ) (weights : Fin n → ℝ) (left right : Fin n → Vec),
        (∀ k, 0 ≤ weights k) ∧
        (∑ k, weights k) = 1 ∧
        (∀ k, inner (left k) (left k) = 1) ∧
        (∀ k, inner (right k) (right k) = 1) ∧
        (∑ k, (weights k : ℂ) • projector (left k)) = A ∧
        (∑ k, (weights k : ℂ) • projector (right k)) = B ∧
        cost = ∑ k, weights k * (1 - Complex.normSq (inner (left k) (right k))) }
    ∀ A B : Mat, density A → density B →
      ((∃ bound : ℝ, IsLeast (overlapCosts A B) bound ∧
          IsGreatest {value : ℝ | ∃ q : ℝ, 1 < q ∧ q ≤ 2 ∧ scaledBregman A B q value} bound) ↔
        (A = B ∨
          (Matrix.trace (A * A)).re = (Matrix.trace (B * B)).re ∧
          ∃ x y : Vec, inner x x = 1 ∧ inner y y = 1 ∧ inner x y = 0 ∧
            let P := projector x + projector y
            P * A * P = A ∧ P * B * P = B))
