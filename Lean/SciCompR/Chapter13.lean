module

public import Series

public section
namespace SciCompR.Chapter13

/- 13.1–13.3 · Sherman–Morrison and secant updates with a curvature condition / 셔먼–모리슨 공식과 곡률 조건에서의 할선 갱신 -/
alias sherman_morrison := Series.sherman_morrison
alias secant_property := Series.secant_property
alias step_symmetric := Series.step_symmetric
alias step_energy := Series.step_energy
alias secant_positive := Series.secant_positive

/- 13.2–13.3 · Rank-one Broyden correction, preservation on orthogonal directions and uniqueness within the row constraint / 브로이든 갱신의 할선 조건, 직교 방향 보존과 각 행이 스텝의 배수일 때의 유일성 -/
alias outer_action_pair := Series.outer_action_pair
alias broyden_secant := Series.broyden_secant
alias broyden_orthogonal := Series.broyden_orthogonal
alias broyden_unique := Series.broyden_unique

/- 13.4–13.5 · The expanded inverse BFGS formula inverts the direct update under the curvature and denominator conditions / 곡률과 분모 조건에서 BFGS 역행렬 갱신식과 직접 갱신의 곱이 단위행렬임을 증명 -/
alias step_times_inverse := Series.step_times_inverse
alias bfgs_inverse := Series.bfgs_inverse

/-- The inverse BFGS update satisfies the inverse secant equation. -/
theorem inverse_secant {n : Type*} [Fintype n] (H : Matrix n n ℝ)
    (s y : n → ℝ) (hc : 0 < dotProduct s y) :
    (Series.inverseBFGS H s y).mulVec y = s := by
  rw [Series.inverseBFGS,Matrix.add_mulVec,Matrix.smul_mulVec,
    Matrix.sub_mulVec,Matrix.sub_mulVec,Matrix.smul_mulVec,
    Series.outer_action_pair, Series.outer_action_pair,Series.outer_action_pair,
    dotProduct_comm (H.mulVec y)]
  ext i
  simp only [Pi.add_apply,Pi.sub_apply,Pi.smul_apply,smul_eq_mul]
  field_simp
  ring

end SciCompR.Chapter13
end
