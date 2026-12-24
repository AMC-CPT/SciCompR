module

public import Series

public section
namespace SciCompR.Chapter12

/- 12.1 · Error ratios near a multiple root for a converging sequence / 수렴하는 수열에서 중근 부근의 오차비 -/
alias multiple_derivative := Series.multiple_derivative
alias newton_ratios := Series.newton_ratios
alias newton_limits := Series.newton_limits

/- 12.1 (equation) · Exact bisection width and log base two bound on the iteration count / 이분법에서 구간 폭의 정확한 식과 밑이 2인 로그를 이용한 반복 횟수 조건 -/
alias bisection_width := Series.bisection_width
alias bisection_tolerance := Series.bisection_tolerance

/- 12.3, 13.1 · Local Newton convergence with Lipschitz derivative bounded away from zero / 도함수가 국소적으로 립시츠 연속이고 절댓값에 양의 하한이 있을 때 뉴턴법의 오차와 수렴 -/
alias newton_error_bound := Series.newton_error_bound
alias quadratic_iteration := Series.quadratic_iteration
alias newton_converges := Series.newton_converges

open Filter
open scoped Topology

/-- Newton's method for the positive square root on a half-root neighborhood. -/
theorem sqrt_iteration {r : ℝ} (hr : 0 < r) {x : ℕ → ℝ}
    (init : |x 0-r| ≤ r/2) (step : ∀ i, x (i+1) = (x i + r^2/x i)/2) :
    Tendsto x atTop (𝓝 r) := by
  refine (Series.quadratic_iteration (C := 1/r) (by positivity) (by positivity)
    (by field_simp; norm_num) init ?_).2
  intro i hi
  have h := (abs_le.mp hi).1
  have hx : 0 < x i := by linarith
  rw [step,show (x i+r^2/x i)/2-r = (x i-r)^2/(2*x i) by field_simp; ring,
    abs_of_nonneg (by positivity),sq_abs,div_mul_eq_mul_div,one_mul]
  exact div_le_div_of_nonneg_left (sq_nonneg _) hr (by linarith)

end SciCompR.Chapter12
end
