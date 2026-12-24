module

public import Series

public section
namespace SciCompR.Chapter04

/- 4.1–4.3 · Fundamental theorem, polynomial remainder and change of variables / 미적분학의 기본정리, 다항식 나머지와 변수 변환 -/
alias ftc_eval := Series.ftc_eval
alias ftc_derivative := Series.ftc_derivative
alias polynomial_remainder := Series.polynomial_remainder
alias change_of_variables := Series.change_of_variables

/- 4.1 (equation) · Trapezoidal integration for linear interpolation / 선형 보간의 사다리꼴 적분 -/
alias linear_trapezoid := Series.linear_trapezoid
alias trapezoid_weights := Series.trapezoid_weights

end SciCompR.Chapter04
end
