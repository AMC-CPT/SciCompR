module

public import Series

public section
namespace SciCompR.Chapter10

/- 10.1–10.3 · Inversion, full rank and singularity / 역행렬, 최대 랭크와 특이성 -/
alias inv_two := Series.inv_two
alias inverse_laws := Series.inverse_laws
alias nonsingular_iff := Series.nonsingular_iff
alias singular_defect := Series.singular_defect

/- 10.4–10.7 · Determinant operations, Cramer's rule and diagonal powers / 행렬식 연산, 크라메르 공식과 대각행렬 거듭제곱 -/
alias determinant_columns := Series.determinant_columns
alias determinant_laws := Series.determinant_laws
alias cramer_formula := Series.cramer_formula
alias diagonal_powers := Series.diagonal_powers

/- 10.8–10.10 · Selected spectral identities, triangular matrices and thin QR / 일부 스펙트럼 항등식, 삼각행렬과 축소 QR 분해 -/
alias spectral_invariants := Series.spectral_invariants
alias spectral_powers := Series.spectral_powers
alias triangular_laws := Series.triangular_laws
alias thin_qr := Series.thin_qr

/- 10.8 · Rank, inverse, real powers in a fixed diagonalization and the spectral theorem / 랭크, 역행렬, 주어진 대각화에서의 실수 거듭제곱과 대칭행렬의 대각화 -/
alias spectral_rank := Series.spectral_rank
alias spectral_inverse := Series.spectral_inverse
alias real_spectral_powers := Series.real_spectral_powers
alias symmetric_diagonalization := Series.symmetric_diagonalization

/- 10.11 · Compact SVD for rectangular matrices with ordered positive singular values / 직사각행렬의 축약 특이값 분해와 양의 특이값의 순서 -/
alias compact_svd := Series.compact_svd
alias rectangular_svd := Series.rectangular_svd

example {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (h : A.IsUpperTriangular) :
    A.det = ∏ i, A i i :=
  (triangular_laws A).1 h

end SciCompR.Chapter10
end
