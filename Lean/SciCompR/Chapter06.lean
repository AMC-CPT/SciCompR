module

public import Series

public section
namespace SciCompR.Chapter06

/- 6.2 · Geometric convergence and divergence / 기하급수의 수렴과 발산 -/
alias geometric_series := Series.geometric_series

/- 6.3–6.4 · Smooth counterexample and complex analytic expansion / 매끄러운 함수의 반례와 복소해석적 전개 -/
alias flat_coefficients := Series.flat_coefficients
alias smooth_counterexample := Series.smooth_counterexample
alias taylor_on_disk := Series.taylor_on_disk
alias maclaurin_on_disk := Series.maclaurin_on_disk

/- 6.5–6.7 · Remainder criterion, integral remainder and sine / 나머지 수렴 조건, 적분형 나머지와 사인 급수 -/
alias remainder_criterion := Series.remainder_criterion
alias integral_remainder := Series.integral_remainder
alias maclaurin_sine := Series.maclaurin_sine

/-- Sum of the geometric progression with first term 1 and ratio 1/2. -/
theorem geometric_halves : HasSum (fun n : ℕ => (1/2 : ℝ)^n) 2 := by
  have h := (geometric_series (a := 1) (x := 1/2) (c := 0) (by norm_num)).2 (by norm_num)
  norm_num at h
  exact h

end SciCompR.Chapter06
end
