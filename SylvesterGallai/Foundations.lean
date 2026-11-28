import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Basic

namespace HistoricalMath

abbrev Point := ℝ × ℝ

structure Line where
  a : ℝ
  b : ℝ
  c : ℝ
  regular : a ≠ 0 ∨ b ≠ 0

def On (l : Line) (p : Point) : Prop :=
  l.a * p.1 + l.b * p.2 = l.c

def Noncollinear (s : Finset Point) : Prop :=
  ¬ ∃ l : Line, ∀ p ∈ s, On l p

def Ordinary (s : Finset Point) (l : Line) : Prop :=
  ∃ p ∈ s, ∃ q ∈ s, p ≠ q ∧
    ∀ r ∈ s, (On l r ↔ r = p ∨ r = q)

/-- A statement to be proved. This definition asserts no theorem. -/
def Target : Prop :=
  ∀ s : Finset Point, Noncollinear s → ∃ l : Line, Ordinary s l

end HistoricalMath
