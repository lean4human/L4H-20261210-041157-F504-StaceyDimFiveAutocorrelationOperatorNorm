import Mathlib

open scoped BigOperators ComplexConjugate Matrix.Norms.L2Operator
open Matrix

noncomputable def staceyOmega : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / ((5 : ℕ) : ℂ))

noncomputable def staceyTau : ℂ :=
  -Complex.exp ((Real.pi : ℂ) * Complex.I / ((5 : ℕ) : ℂ))

def staceyShift : Matrix (ZMod 5) (ZMod 5) ℂ :=
  Matrix.circulant (fun i => if i = 1 then 1 else 0)

noncomputable def staceyClock : Matrix (ZMod 5) (ZMod 5) ℂ :=
  Matrix.diagonal (fun i => staceyOmega ^ i.val)

noncomputable def staceyDisplacement (p q : ZMod 5) : Matrix (ZMod 5) (ZMod 5) ℂ :=
  staceyTau ^ (p.val * q.val) • (staceyShift ^ p.val * staceyClock ^ q.val)

/-- The spectral labels of the Weyl–Heisenberg bases, with none denoting infinity. -/
noncomputable def staceyProjector (m : Option (Fin 5)) (j : Fin 5) :
    Matrix (Fin 5) (Fin 5) ℂ :=
  (1 / 5 : ℂ) • ∑ r : Fin 5, staceyOmega ^ ((-j * r : Fin 5).val) •
    (match m with
    | none => staceyDisplacement r 0
    | some m => staceyDisplacement (m * r) r)

noncomputable def staceyProbability (ψ : Fin 5 → ℂ) (m : Option (Fin 5)) (j : Fin 5) : ℝ :=
  (star ψ ⬝ᵥ (staceyProjector m j *ᵥ ψ)).re

noncomputable def staceyAutocorr (ψ : Fin 5 → ℂ) : Matrix (Option (Fin 5)) (Fin 5) ℝ :=
  fun m k => ∑ j, staceyProbability ψ m j * staceyProbability ψ m (j + k)

def staceyIsClifford (U : Matrix (Fin 5) (Fin 5) ℂ) : Prop :=
  Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧
  (∃ (p q : Fin 5) (c : ℂ), ‖c‖ = 1 ∧ U * staceyShift * Uᴴ = c • staceyDisplacement p q) ∧
  (∃ (p q : Fin 5) (c : ℂ), ‖c‖ = 1 ∧ U * staceyClock * Uᴴ = c • staceyDisplacement p q)

/-- Stacey's Eq. (15) with dimension five and the Euclidean operator norm. -/
def wishpool_target_prop : Prop :=
  ∀ (ψ : Fin 5 → ℂ), (∑ i, Complex.normSq (ψ i)) = 1 →
    ∀ U, staceyIsClifford U → ‖staceyAutocorr (U *ᵥ ψ)‖ = ‖staceyAutocorr ψ‖
