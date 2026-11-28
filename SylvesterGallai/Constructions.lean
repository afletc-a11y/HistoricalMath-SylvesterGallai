import SylvesterGallai.Foundations
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace HistoricalMath

/-- Pair counts with a factor of two removed by using the excess directly. -/
theorem oddBlockExcess (r : ℤ) : r * (r + 1) - r * r = r := by ring

/-- Positive deficit of a proper odd block in a larger configuration. -/
theorem properBlockDeficit (n r : ℤ) (hr : 0 < r) (h : 2 * r + 1 < n) :
    0 < n * r - r * (2 * r + 1) := by
  calc
    0 < r * (n - (2 * r + 1)) := mul_pos hr (sub_pos.mpr h)
    _ = n * r - r * (2 * r + 1) := by ring

end HistoricalMath
