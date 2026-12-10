import Mathlib

open scoped BigOperators

noncomputable def MpembaTriplet.generator {N : ℕ} (a : Fin N → Fin N → ℝ) :
    Matrix (Fin N) (Fin N) ℝ :=
  fun i j => if i = j then -(∑ k, if k = j then 0 else a k j) else a i j

def MpembaTriplet.DetailedBalance {N : ℕ} (E : Fin N → ℝ) (βb : ℝ)
    (a : Fin N → Fin N → ℝ) : Prop :=
  ∀ j k, j ≠ k → a j k = a k j * Real.exp (-(βb * (E j - E k)))

def MpembaTriplet.TripletCondition {N : ℕ} (E : Fin N → ℝ) (βb : ℝ)
    (a : Fin N → Fin N → ℝ) (i j k : Fin N) : Prop :=
  let x := Real.exp (-(βb * (E j - E i)))
  let y := Real.exp (-(βb * (E k - E j)))
  let κ := (a i k + a j k) / (a i j * (1 + x))
  (1 ≤ κ ∧ a i k * (1 + x * y / 2) - a j k * (1 + y / 2) >
    a i j * (1 - x)) ∨ (κ ≤ 1 ∧ a i k * x > a j k)

def MpembaTriplet.IsSlowMode {N : ℕ} (M : Matrix (Fin N) (Fin N) ℝ)
    (lam : ℝ) (ℓ : Fin N → ℝ) : Prop :=
  lam < 0 ∧ ℓ ≠ 0 ∧ Matrix.vecMul ℓ M = lam • ℓ ∧
  (∀ (μ : ℝ) (v : Fin N → ℝ), v ≠ 0 → Matrix.mulVec M v = μ • v →
    μ = 0 ∨ μ ≤ lam) ∧
  (∀ v, Matrix.vecMul v M = lam • v → ∃ r : ℝ, v = r • ℓ)

noncomputable def MpembaTriplet.gibbs {N : ℕ} (E : Fin N → ℝ)
    (β : ℝ) : Fin N → ℝ :=
  fun i => Real.exp (-β * E i) / ∑ j, Real.exp (-β * E j)

def MpembaTriplet.MpembaEffect {N : ℕ} (E : Fin N → ℝ) (βb : ℝ)
    (ℓ : Fin N → ℝ) : Prop :=
  ∃ β₁ β₂ : ℝ, ((0 < β₁ ∧ β₁ < β₂ ∧ β₂ < βb) ∨ (βb < β₂ ∧ β₂ < β₁)) ∧
    |dotProduct ℓ (MpembaTriplet.gibbs E β₁)| <
      |dotProduct ℓ (MpembaTriplet.gibbs E β₂)|

def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (E : Fin N → ℝ) (βb : ℝ) (a : Fin N → Fin N → ℝ),
    3 ≤ N → StrictMono E → 0 < βb → (∀ i j, i ≠ j → 0 < a i j) →
    MpembaTriplet.DetailedBalance E βb a →
    (∀ i j k : Fin N, i < j → j < k → ¬ MpembaTriplet.TripletCondition E βb a i j k) →
    ∀ lam ℓ, MpembaTriplet.IsSlowMode (MpembaTriplet.generator a) lam ℓ →
      ¬ MpembaTriplet.MpembaEffect E βb ℓ
