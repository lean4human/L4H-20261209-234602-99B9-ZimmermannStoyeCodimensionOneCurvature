import Mathlib.Analysis.Matrix.Normed

/- Copyright (c) 2026 Sirui Lu and TNLean contributors.
   SPDX-License-Identifier: Apache-2.0
   Definitions adapted from TrureTuring commit b253d330cf4d798996da941c53ba792e34f46e40. -/

open Matrix
open scoped Matrix.Norms.Frobenius

/-- Skew upper blocks and the Frobenius orthonormality equations of §3.3. -/
def ZimmermannStoyeStiefel.orthonormalTangentBlocks {p q : ℕ}
    (A₁ A₂ : Matrix (Fin p) (Fin p) ℝ)
    (B₁ B₂ : Matrix (Fin q) (Fin p) ℝ) : Prop :=
  A₁ᵀ = -A₁ ∧ A₂ᵀ = -A₂ ∧
    ‖A₁‖ ^ 2 + ‖B₁‖ ^ 2 = 1 ∧
    ‖A₂‖ ^ 2 + ‖B₂‖ ^ 2 = 1 ∧
    Matrix.trace (A₁ᵀ * A₂) + Matrix.trace (B₁ᵀ * B₂) = 0

/-- Euclidean sectional curvature in the tangent-block coordinates of equation (26). -/
noncomputable def ZimmermannStoyeStiefel.euclideanSectionalCurvature {p q : ℕ}
    (A₁ A₂ : Matrix (Fin p) (Fin p) ℝ)
    (B₁ B₂ : Matrix (Fin q) (Fin p) ℝ) : ℝ :=
  ‖B₁ * A₂ - B₂ * A₁‖ ^ 2 +
    (1 / 2 : ℝ) * ‖B₁ * B₂ᵀ - B₂ * B₁ᵀ‖ ^ 2 -
    (1 / 2 : ℝ) * ‖B₁ᵀ * B₂ - B₂ᵀ * B₁‖ ^ 2 +
    (1 / 4 : ℝ) * ‖(A₁ * A₂ - A₂ * A₁) - (B₂ᵀ * B₁ - B₁ᵀ * B₂)‖ ^ 2

open ZimmermannStoyeStiefel

/-- Conjecture 1 of arXiv:2403.01879v3, including attainment in every dimension. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 4 ≤ n →
    (∀ (A₁ A₂ : Matrix (Fin (n - 1)) (Fin (n - 1)) ℝ)
        (B₁ B₂ : Matrix (Fin 1) (Fin (n - 1)) ℝ),
      orthonormalTangentBlocks A₁ A₂ B₁ B₂ →
        (- (1 / 2 : ℝ) ≤ euclideanSectionalCurvature A₁ A₂ B₁ B₂ ∧
          euclideanSectionalCurvature A₁ A₂ B₁ B₂ ≤ (1 / 2 : ℝ))) ∧
    (∃ (A₁ A₂ : Matrix (Fin (n - 1)) (Fin (n - 1)) ℝ)
        (B₁ B₂ : Matrix (Fin 1) (Fin (n - 1)) ℝ),
      orthonormalTangentBlocks A₁ A₂ B₁ B₂ ∧
        euclideanSectionalCurvature A₁ A₂ B₁ B₂ = - (1 / 2 : ℝ)) ∧
    (∃ (A₁ A₂ : Matrix (Fin (n - 1)) (Fin (n - 1)) ℝ)
        (B₁ B₂ : Matrix (Fin 1) (Fin (n - 1)) ℝ),
      orthonormalTangentBlocks A₁ A₂ B₁ B₂ ∧
        euclideanSectionalCurvature A₁ A₂ B₁ B₂ = (1 / 2 : ℝ))
