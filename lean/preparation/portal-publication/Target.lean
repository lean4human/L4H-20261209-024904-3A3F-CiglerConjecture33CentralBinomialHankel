import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.PowerSeries.Basic

open scoped BigOperators

/-- Equation (3.11) counts all returning paths, with weights `1`, `t`, `s`
for up, horizontal, and down steps. No height restriction is imposed. -/
noncomputable def CiglerConjecture33.trinomialMoment (n : ℕ) (t s : ℝ) : ℝ :=
  ∑ j ∈ Finset.range (n / 2 + 1),
    (n.choose (2 * j) : ℝ) * ((2 * j).choose j : ℝ) * t ^ (n - 2 * j) * s ^ j

/-- The shifted Hankel determinant with the exceptional unshifted size-zero value. -/
noncomputable def CiglerConjecture33.hankelDet (m n : ℕ) (t s : ℝ) : ℝ :=
  if m = 0 ∧ n = 0 then 1 / 2 else
    (Matrix.of fun i j : Fin n => trinomialMoment (m + i + j) t s).det

/-- Equation (3.13), used in the conjecture at `t = 2` and `s = 1`. -/
noncomputable def CiglerConjecture33.normalizedSeries (m : ℕ) (t s : ℝ) : PowerSeries ℝ :=
  PowerSeries.mk fun n => hankelDet m n t s / (2 ^ n * s ^ n.choose 2)

/-- The fraction identity of Conjecture 3.3 and its printed conditions on the numerator.
The denominator is `1` at `x = 0`, so the identity is written after multiplication. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, ∃ V : Polynomial ℝ,
    (V : PowerSeries ℝ) = (1 - PowerSeries.X) ^ (m.choose 2 + 1) *
      CiglerConjecture33.normalizedSeries m 2 1 ∧
    (∀ i ≤ V.natDegree, V.coeff i = V.coeff (V.natDegree - i)) ∧
    (∀ i ≤ V.natDegree, 0 < V.coeff i) ∧
    (0 < m → V.natDegree = (m - 1).choose 2 + 1)
