module

public import Series

public section
namespace SciCompR.Chapter09

/- 9.1–9.5 · Matrix arithmetic, symmetry and a noncommuting pair / 행렬 연산, 대칭성과 비가환 반례 -/
alias add_sub_entries := Series.add_sub_entries
alias scalar_entry := Series.scalar_entry
alias transpose_laws := Series.transpose_laws
alias transpose_products := Series.transpose_products
alias gram_symmetric := Series.gram_symmetric
alias symmetric_laws := Series.symmetric_laws
alias symmetric_noncommuting := Series.symmetric_noncommuting
alias product_entry := Series.product_entry

/- 9.6–9.8 · Trace, rank and nullity / 대각합, 랭크와 영공간의 차원 -/
alias trace_laws := Series.trace_laws
alias trace_cycle_two := Series.trace_cycle_two
alias trace_cycle_three := Series.trace_cycle_three
alias trace_not_arbitrary := Series.trace_not_arbitrary
alias rank_bounds := Series.rank_bounds
alias rank_nullity := Series.rank_nullity

/-- The two Gram matrices have the same trace, even for a rectangular matrix. -/
theorem gram_trace {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    (A.transpose * A).trace = (A * A.transpose).trace :=
  trace_cycle_two A.transpose A

end SciCompR.Chapter09
end
