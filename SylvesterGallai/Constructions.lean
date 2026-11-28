import SylvesterGallai.Foundations
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace HistoricalMath

theorem oddBlockExcess (r : ℤ) : r * (r + 1) - r * r = r := by ring

theorem properBlockDeficit (n r : ℤ) (hr : 0 < r) (h : 2 * r + 1 < n) :
    0 < n * r - r * (2 * r + 1) := by
  calc
    0 < r * (n - (2 * r + 1)) := mul_pos hr (sub_pos.mpr h)
    _ = n * r - r * (2 * r + 1) := by ring

/-- Equality of total pair mass forces equality on every positively weighted line. -/
theorem saturation {ι : Type*} (s : Finset ι) (w k : ι → ℤ) (K : ℤ)
    (hw : ∀ i ∈ s, 0 < w i) (hk : ∀ i ∈ s, k i ≤ K)
    (ht : (∑ i ∈ s, k i * w i) = K * ∑ i ∈ s, w i) :
    ∀ i ∈ s, k i = K := by
  classical
  intro i hi
  by_contra hne
  have hlt : k i < K := lt_of_le_of_ne (hk i hi) hne
  have hsum : (∑ j ∈ s, k j * w j) < ∑ j ∈ s, K * w j :=
    Finset.sum_lt_sum (fun j hj => mul_le_mul_of_nonneg_right (hk j hj)
      (le_of_lt (hw j hj))) ⟨i, hi, mul_lt_mul_of_pos_right hlt (hw i hi)⟩
  rw [← Finset.mul_sum, ← ht] at hsum
  exact (lt_irrefl _ hsum)

/-- No finite family of proper odd lines can carry both required pair totals. -/
theorem oddLineObstruction {ι : Type*} (s : Finset ι) (ne : s.Nonempty)
    (r : ι → ℤ) (n m : ℤ) (hr : ∀ i ∈ s, 0 < r i)
    (proper : ∀ i ∈ s, 2 * r i + 1 < n)
    (excess : (∑ i ∈ s, r i) = m)
    (pairs : (∑ i ∈ s, (2 * r i + 1) * r i) = n * m) : False := by
  rw [← excess] at pairs
  obtain ⟨i, hi⟩ := ne
  have heq := saturation s r (fun j => 2 * r j + 1) n hr
    (fun j hj => (proper j hj).le) pairs i hi
  exact (ne_of_lt (proper i hi)) heq

/-- The pair excess for an equally split block of size 2r. -/
theorem evenBlockExcess (r : ℤ) : r * r - r * (r - 1) = r := by ring

/-- Numerical conclusion of the hull-chord capacity bound. Its hypotheses expose
the geometric steps that are still proved only on paper. -/
theorem hullChordCapacity (k h n : ℤ) (positive : 0 < h) (edges : 2 * k ≤ h)
    (chords : h * (h - 1) ≤ (n - h) * h) : 4 * k ≤ n + 1 := by
  rw [mul_comm (n - h) h] at chords
  have hh : h - 1 ≤ n - h := (mul_le_mul_left positive).mp chords
  linarith

end HistoricalMath
