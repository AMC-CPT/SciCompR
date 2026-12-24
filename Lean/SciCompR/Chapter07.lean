module

public import Series

public section
namespace SciCompR.Chapter07

/- 7.1–7.2 · Normal and gamma moments and generating functions / 정규분포와 감마분포의 적률 및 적률생성함수 -/
alias gaussian_moments := Series.gaussian_moments
alias gaussian_interval_mgf := Series.gaussian_interval_mgf
alias gamma_recurrence := Series.gamma_recurrence
alias gamma_density := Series.gamma_density
alias gamma_scale_moments := Series.gamma_scale_moments
alias gamma_scale_mgf := Series.gamma_scale_mgf

/- 7.3–7.4 · Chi-square moments and sum MGF, beta moments and density update / 카이제곱 적률과 합의 적률생성함수, 베타 적률과 밀도 갱신 -/
alias chi_square_moments := Series.chi_square_moments
alias chi_square_sum_mgf := Series.chi_square_sum_mgf
alias beta_moments := Series.beta_moments
alias beta_update := Series.beta_update

/- 7.3 · MGF uniqueness and the law of independent chi-square sums / 적률생성함수 유일성과 독립 카이제곱 합의 분포 -/
alias law_of_mgf_left := Series.law_of_mgf_left
alias chi_of_mgf := Series.chi_of_mgf
alias chi_square_sum_law := Series.chi_square_sum_law

/- 7.4 · Beta CDF for positive shapes and its binomial tail for integer shapes / 양의 모수에서 베타 누적분포와 정수 모수에서 이항 꼬리합 -/
alias beta_cdf_integral := Series.beta_cdf_integral
alias binom_tail_derivative := Series.binom_tail_derivative
alias beta_integer_factor := Series.beta_integer_factor
alias beta_binomial_tail := Series.beta_binomial_tail

/- 7.5–7.6 · Sample mean and the central limit theorem for positive variance / 표본평균과 양의 분산에서의 중심극한정리 -/
alias avg_moments := Series.avg_moments
alias iid_avg := Series.iid_avg
alias gaussian_avg := Series.gaussian_avg
alias standardized_clt := Series.standardized_clt

/- 7.5–7.7 · Standardizing Gaussian samples and deriving both sums of squares / 정규표본의 표준화와 두 제곱합의 분포 유도 -/
alias gaussian_standardize := Series.gaussian_standardize
alias mean_standard_law := Series.mean_standard_law
alias standard_square_law := Series.standard_square_law
alias normal_total_law := Series.normal_total_law
alias sample_residual_law := Series.sample_residual_law

/- 7.7–7.9 · Independence and conditional pivot calculations / 독립성과 피벗 가정하의 계산 -/
alias mean_residual_indep := Series.mean_residual_indep
alias mean_variance_indep := Series.mean_variance_indep
alias student_pivot := Series.student_pivot
alias f_pivot := Series.f_pivot

/- 7.8–7.9 · Student and F laws from independent normal samples / 독립 정규표본 가정에서 유도한 t 분포와 F 분포 -/
alias gaussian_student_law := Series.gaussian_student_law
alias gaussian_f_law := Series.gaussian_f_law

/-- The Beta(2,2) CDF as the upper tail for two or three successes. -/
theorem beta_two_two {y : ℝ} (hy : 0 ≤ y) (hu : y ≤ 1) :
    ProbabilityTheory.cdf (ProbabilityTheory.betaMeasure 2 2) y = 3*y^2-2*y^3 := by
  have h := beta_binomial_tail 1 1 hy hu
  norm_num [Series.binomTail,Finset.sum_range_succ,Nat.choose] at h
  rw [h]
  ring

end SciCompR.Chapter07
end
