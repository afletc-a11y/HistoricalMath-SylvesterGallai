import SylvesterGallai.Foundations
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.LinearCombination

namespace HistoricalMath

def area (p q r : Point) : ℝ :=
  (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

def level (l : Line) (p : Point) : ℝ := l.a * p.1 + l.b * p.2 - l.c

theorem on_iff_level (l : Line) (p : Point) : On l p ↔ level l p = 0 :=
  sub_eq_zero.symm

noncomputable def through (p q : Point) (h : p ≠ q) : Line where
  a := p.2 - q.2
  b := q.1 - p.1
  c := (p.2 - q.2) * p.1 + (q.1 - p.1) * p.2
  regular := by
    by_contra hn
    push_neg at hn
    exact h (Prod.ext (sub_eq_zero.mp hn.2).symm (sub_eq_zero.mp hn.1))

theorem on_through (p q r : Point) (h : p ≠ q) :
    On (through p q h) r ↔ area p q r = 0 := by
  change (p.2 - q.2) * r.1 + (q.1 - p.1) * r.2 =
    (p.2 - q.2) * p.1 + (q.1 - p.1) * p.2 ↔ _
  unfold area
  constructor <;> intro e <;> linear_combination e

/-- Two distinct zeros of an affine form on a straight line force a third zero. -/
theorem level_zero_on_spoke (l : Line) (p q r : Point) (hrq : r ≠ q)
    (hq : On l q) (hr : On l r) (hc : area p q r = 0) : On l p := by
  have eqx : (r.1 - q.1) * level l p = 0 := by
    have a := (on_iff_level l q).mp hq
    have b := (on_iff_level l r).mp hr
    unfold area at hc
    unfold level at a b ⊢
    linear_combination (r.1 - p.1) * a - (q.1 - p.1) * b + l.b * hc
  have eqy : (r.2 - q.2) * level l p = 0 := by
    have a := (on_iff_level l q).mp hq
    have b := (on_iff_level l r).mp hr
    unfold area at hc
    unfold level at a b ⊢
    linear_combination (r.2 - p.2) * a - (q.2 - p.2) * b - l.a * hc
  apply (on_iff_level l p).mpr
  rcases mul_eq_zero.mp eqx with hx | h
  · rcases mul_eq_zero.mp eqy with hy | h
    · exact (hrq (Prod.ext (sub_eq_zero.mp hx) (sub_eq_zero.mp hy))).elim
    · exact h
  · exact h

noncomputable def basePoints (s : Finset Point) (l : Line) : Finset Point := by
  classical
  exact s.filter (On l)

noncomputable def otherPoints (s : Finset Point) (l : Line) (p : Point) : Finset Point := by
  classical
  exact s.filter (fun r => ¬On l r ∧ r ≠ p)

/-- If the base outnumbers the remaining possible witnesses, the apex has an ordinary spoke. -/
theorem ordinarySpoke (s : Finset Point) (l : Line) (p : Point) (hp : p ∈ s)
    (hoff : ¬ On l p) (rich : (otherPoints s l p).card < (basePoints s l).card) :
    ∃ line : Line, On line p ∧ Ordinary s line := by
  classical
  by_contra hn
  have witness (q : ↥(basePoints s l)) :
      ∃ r : ↥(otherPoints s l p), area p q.val r.val = 0 := by
    have hq := Finset.mem_filter.mp q.property
    have hpq : p ≠ q.val := fun h => hoff (h.symm ▸ hq.2)
    by_contra hw
    have onlyEnds (r : Point) (hr : r ∈ s) (hc : area p q.val r = 0) :
        r = p ∨ r = q.val := by
      by_contra he
      push_neg at he
      have hro : ¬ On l r := fun h => hoff (level_zero_on_spoke l p q.val r he.2 hq.2 h hc)
      exact hw ⟨⟨r, Finset.mem_filter.mpr ⟨hr, hro, he.1⟩⟩, hc⟩
    apply hn
    refine ⟨through p q.val hpq, (on_through _ _ _ _).mpr (by simp [area]), ?_⟩
    refine ⟨p, hp, q.val, hq.1, hpq, ?_⟩
    intro r hr
    rw [on_through]
    constructor
    · exact onlyEnds r hr
    · rintro (rfl | h)
      · simp [area]
      · rw [h]
        unfold area
        ring
  let f : ↥(basePoints s l) → ↥(otherPoints s l p) := fun q => Classical.choose (witness q)
  have lies (q : ↥(basePoints s l)) : area p q.val (f q).val = 0 :=
    Classical.choose_spec (witness q)
  have inj : Function.Injective f := by
    intro q z he
    apply Subtype.ext
    by_contra hqz
    let r := (f z).val
    have hrp : r ≠ p := (Finset.mem_filter.mp (f z).property).2.2
    have e₁ : area p q.val r = 0 := by simpa only [he, r] using lies q
    have e₂ : area p z.val r = 0 := lies z
    have hqp := Finset.mem_filter.mp q.property
    have hzp := Finset.mem_filter.mp z.property
    have same : area p q.val z.val = 0 := by
      have bx : (r.1 - p.1) * area p q.val z.val = 0 := by
        unfold area at e₁ e₂ ⊢
        linear_combination (z.val.1 - p.1) * e₁ - (q.val.1 - p.1) * e₂
      have by' : (r.2 - p.2) * area p q.val z.val = 0 := by
        unfold area at e₁ e₂ ⊢
        linear_combination (z.val.2 - p.2) * e₁ - (q.val.2 - p.2) * e₂
      by_contra h
      exact hrp (Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp bx).resolve_right h))
        (sub_eq_zero.mp ((mul_eq_zero.mp by').resolve_right h)))
    exact hoff (level_zero_on_spoke l p q.val z.val (Ne.symm hqz) hqp.2 hzp.2 same)
  exact (not_le.mpr rich) (Finset.card_le_card_of_injective inj)

end HistoricalMath
