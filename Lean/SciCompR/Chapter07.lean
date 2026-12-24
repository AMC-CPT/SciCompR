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

/- 7.5–7.6 · Sample mean and the central limit theorem for positive variance / 표본평균과 양의 분산에서의 중심극한정리 -/
alias avg_moments := Series.avg_moments
alias iid_avg := Series.iid_avg
alias gaussian_avg := Series.gaussian_avg
alias standardized_clt := Series.standardized_clt

/- 7.7–7.9 · Independence and conditional pivot calculations / 독립성과 피벗 가정하의 계산 -/
alias mean_residual_indep := Series.mean_residual_indep
alias mean_variance_indep := Series.mean_variance_indep
alias student_pivot := Series.student_pivot
alias f_pivot := Series.f_pivot

end SciCompR.Chapter07
end
