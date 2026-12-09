import Target
import Mathlib.Tactic.NormNum

open CiglerConjecture33

private theorem shiftOneConstant : PowerSeries.coeff 0 (normalizedSeries 1 2 1) = 1 := by
  norm_num [normalizedSeries, hankelDet, Matrix.det_fin_zero]

private theorem shiftOneLinear : PowerSeries.coeff 1 (normalizedSeries 1 2 1) = 1 := by
  norm_num [normalizedSeries, hankelDet, Matrix.det_fin_one, trinomialMoment]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨V, hIdentity, _, _, hDegree⟩ := h 1
  have hDegreeOne : V.natDegree = 1 := hDegree (by decide)
  have hLinear : V.coeff 1 = 0 := by
    have hCoeff := congrArg (fun f : PowerSeries ℝ => PowerSeries.coeff 1 f) hIdentity
    change PowerSeries.coeff 1 (V : PowerSeries ℝ) =
      PowerSeries.coeff (0 + 1) ((1 - PowerSeries.X) ^ (1 : ℕ) * normalizedSeries 1 2 1) at hCoeff
    simpa only [Polynomial.coeff_coe, pow_one, sub_mul, one_mul, map_sub,
      PowerSeries.coeff_succ_X_mul, zero_add, shiftOneConstant, shiftOneLinear, sub_self] using hCoeff
  have hNonzero : V ≠ 0 := Polynomial.ne_zero_of_natDegree_gt (n := 0) (by simp [hDegreeOne])
  apply (Polynomial.leadingCoeff_ne_zero.mpr hNonzero)
  rwa [← Polynomial.coeff_natDegree, hDegreeOne]
