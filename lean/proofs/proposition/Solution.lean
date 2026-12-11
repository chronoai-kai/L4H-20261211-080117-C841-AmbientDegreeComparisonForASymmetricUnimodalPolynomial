import Target

open Polynomial

/-- Ma and Zhang's ambient-degree comparison (version 3, Lemma `ambient`). -/
theorem wishpool_solution : wishpool_target_prop := by
  intro f D hNonneg hSymm hUnimodal hDegree r hr
  by_cases hIndex : D - r ≤ f.natDegree
  · rw [hSymm (D - r) hIndex]
    apply hUnimodal <;> omega
  · rw [coeff_eq_zero_of_natDegree_lt (by omega)]
    exact hNonneg r
