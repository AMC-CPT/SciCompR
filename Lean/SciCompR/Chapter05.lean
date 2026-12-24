module

public import Series

public section
namespace SciCompR.Chapter05

/- 5.1 · Uniqueness of the Laplace transform at common continuity points / 공통 연속점에서의 라플라스 변환 유일성 -/
alias laplace_positive_ae := Series.laplace_positive_ae
alias lerch_uniqueness := Series.lerch_uniqueness
alias laplace_of_exp_bound := Series.laplace_of_exp_bound
alias lerch_exp_order := Series.lerch_exp_order

/- 5.2–5.4 · Derivative boundary term and convolution for causal signals / 미분의 경계항과 인과적 신호의 합성곱 -/
alias laplace_derivative := Series.laplace_derivative
alias convolution_comm := Series.convolution_comm
alias causal_integral := Series.causal_integral
alias laplace_convolution := Series.laplace_convolution

/- 5.4 · Linear superposition for the first-order response / 일계 선형 반응의 중첩 원리 -/
alias forced_superposition := Series.forced_superposition

end SciCompR.Chapter05
end
