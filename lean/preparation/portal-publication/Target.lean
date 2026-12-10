import Mathlib

open Matrix
open scoped Matrix Matrix.Norms.Operator

/-- Real time modulo the minimum vertex period, rescaled to the unit circle. -/
abbrev SongRegularMixedTimeCircle := AddCircle (1 : ℝ)

/-- The finite-input and rational cosine conditions of Song's Theorem 1.1(iv). -/
def songRegularMixedAdmissible (Λ : Set SongRegularMixedTimeCircle) : Prop :=
  Λ.Finite ∧ 0 ∈ Λ ∧
    ∀ x y : ℝ, (x : SongRegularMixedTimeCircle) ∈ Λ →
      (y : SongRegularMixedTimeCircle) ∈ Λ →
      ∃ q : ℚ, Real.cos (2 * Real.pi * (x - y)) = (q : ℝ)

/-- The allowed Hermitian adjacency matrices of finite simple unweighted mixed graphs. -/
def songRegularMixedAdjacency {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  Hᴴ = H ∧ (∀ a, H a a = 0) ∧
    ∀ a b, H a b = 0 ∨ H a b = 1 ∨ H a b = Complex.I ∨ H a b = -Complex.I

/-- Modulus-one transition entries are perfect state transfers, allowing any phase. -/
noncomputable def songRegularMixedTransfer {n : ℕ}
    (H : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (t : ℝ) : Prop :=
  let U : Matrix (Fin n) (Fin n) ℂ :=
    NormedSpace.exp ((-(t : ℂ) * Complex.I) • H)
  ‖U b a‖ = 1

/-- Realizability of the entire normalized set in a connected regular mixed graph.
A least positive coordinate-line return implies that the source is nonstationary. -/
noncomputable def songRegularMixedRealizable (Λ : Set SongRegularMixedTimeCircle) : Prop := by
  classical
  exact ∃ (n : ℕ) (G : SimpleGraph (Fin n)) (H : Matrix (Fin n) (Fin n) ℂ)
      (a : Fin n) (d : ℕ) (T : ℝ),
    songRegularMixedAdjacency H ∧
    (∀ x y : Fin n, G.Adj x y ↔ H x y ≠ 0) ∧
    G.Connected ∧ G.IsRegularOfDegree d ∧
    IsLeast {t : ℝ | 0 < t ∧ songRegularMixedTransfer H a a t} T ∧
    Λ = {r | ∃ t : ℝ, (∃ b : Fin n, songRegularMixedTransfer H a b t) ∧
      ((t / T : ℝ) : SongRegularMixedTimeCircle) = r}

/-- Song's Question 4, first branch: classify connected regular mixed realizations. -/
def wishpool_target_prop : Prop :=
  ∀ Λ : Set SongRegularMixedTimeCircle,
    songRegularMixedAdmissible Λ ↔ songRegularMixedRealizable Λ
