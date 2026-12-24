module

public import Series

public section
namespace SciCompR.Chapter02

/- 2.5 · Pascal's identity including the endpoints / 경계를 포함한 파스칼 항등식 -/
alias pascal_textbook := Series.pascal_textbook

example : Nat.choose 10 4 = Nat.choose 9 3 + Nat.choose 9 4 :=
  pascal_textbook (by decide) (by decide)

end SciCompR.Chapter02
end
