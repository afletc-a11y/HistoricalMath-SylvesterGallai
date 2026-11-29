import SylvesterGallai.Main
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Basic

namespace HistoricalMath

/-- Every real affine line through two distinct points has the same marked trace. -/
theorem on_line_iff_area (l : Line) (p q r : Point) (hpq : p ≠ q)
    (hp : On l p) (hq : On l q) : On l r ↔ area p q r = 0 := by
  constructor
  · intro hr
    have ep := (on_iff_level l p).mp hp
    have eq := (on_iff_level l q).mp hq
    have er := (on_iff_level l r).mp hr
    unfold level at ep eq er
    rcases l.regular with ha | hb
    · apply (mul_eq_zero.mp (show l.a * area p q r = 0 by
        unfold area
        linear_combination (r.2-p.2)*(eq-ep) - (q.2-p.2)*(er-ep))).resolve_left ha
    · apply (mul_eq_zero.mp (show l.b * area p q r = 0 by
        unfold area
        linear_combination (q.1-p.1)*(er-ep) - (r.1-p.1)*(eq-ep))).resolve_left hb
  · intro h
    apply level_zero_on_spoke l r p q hpq.symm hp hq
    unfold area at h ⊢
    linear_combination h

/-- The intersection with s of all lines through a chosen subset. For a pair
this is the full trace of its unique geometric line, with no choice of normal. -/
noncomputable def pairTrace (s u : Finset Point) : Finset Point := by
  classical
  exact s.filter (fun r => ∀ l : Line, (∀ p ∈ u, On l p) → On l r)

theorem pairTrace_eq_base (s u : Finset Point) (hu : u.card = 2) (l : Line)
    (hon : ∀ p ∈ u, On l p) : pairTrace s u = basePoints s l := by
  classical
  obtain ⟨p,q,hpq,rfl⟩ := Finset.card_eq_two.mp hu
  have hp := hon p (by simp)
  have hq := hon q (by simp)
  ext r
  simp only [pairTrace, basePoints, Finset.mem_filter]
  constructor
  · rintro ⟨hr, hall⟩
    exact ⟨hr, hall l hon⟩
  · rintro ⟨hr, hl⟩
    refine ⟨hr, fun m hm => ?_⟩
    exact (on_line_iff_area m p q r hpq (hm p (by simp)) (hm q (by simp))).mpr
      ((on_line_iff_area l p q r hpq hp hq).mp hl)

theorem pair_has_line (u : Finset Point) (hu : u.card = 2) :
    ∃ l : Line, ∀ p ∈ u, On l p := by
  classical
  obtain ⟨p,q,hpq,rfl⟩ := Finset.card_eq_two.mp hu
  refine ⟨through p q hpq, ?_⟩
  intro r hr
  simp only [Finset.mem_insert, Finset.mem_singleton] at hr
  rcases hr with rfl | rfl
  · exact (on_through _ _ _ _).mpr (by simp [area])
  · exact (on_through _ _ _ _).mpr (by unfold area; ring)

theorem ordinary_of_card_two (s : Finset Point) (l : Line) (h : (basePoints s l).card = 2) :
    Ordinary s l := by
  classical
  obtain ⟨p,q,hpq,he⟩ := Finset.card_eq_two.mp h
  have mem (r : Point) : (r ∈ s ∧ On l r) ↔ r = p ∨ r = q := by
    rw [← Finset.mem_filter]
    change r ∈ s.filter (On l) ↔ _
    rw [show s.filter (On l) = ({p,q} : Finset Point) from he]
    simp
  refine ⟨p, ((mem p).mpr (Or.inl rfl)).1, q, ((mem q).mpr (Or.inr rfl)).1, hpq, ?_⟩
  intro r hr
  exact ⟨fun h => (mem r).mp ⟨hr,h⟩, fun h => ((mem r).mpr h).2⟩

noncomputable def determinedTraces (s : Finset Point) : Finset (Finset Point) := by
  classical
  exact (s.powersetCard 2).image (pairTrace s)

/-- Each unordered marked pair occurs once, on its coordinate line. -/
theorem geometricPairCount (s : Finset Point) :
    (∑ t ∈ determinedTraces s, t.card.choose 2) = s.card.choose 2 := by
  classical
  let pairs := s.powersetCard 2
  have fib (t : Finset Point) (ht : t ∈ determinedTraces s) :
      (pairs.filter (fun u => pairTrace s u = t)) = t.powersetCard 2 := by
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨l,hl⟩ := pair_has_line v (Finset.mem_powersetCard.mp hv).2
    rw [pairTrace_eq_base s v (Finset.mem_powersetCard.mp hv).2 l hl]
    ext u
    simp only [Finset.mem_filter, pairs, Finset.mem_powersetCard]
    constructor
    · rintro ⟨⟨hs,hu⟩,he⟩
      refine ⟨?_,hu⟩
      intro r hr
      rw [← he]
      exact Finset.mem_filter.mpr ⟨hs hr, fun m hm => hm r hr⟩
    · rintro ⟨hsub,hu⟩
      have hm (r : Point) (hr : r ∈ u) := Finset.mem_filter.mp (hsub hr)
      exact ⟨⟨fun r hr => (hm r hr).1,hu⟩,pairTrace_eq_base s u hu l (fun r hr => (hm r hr).2)⟩
  calc
    _ = ∑ t ∈ determinedTraces s, (pairs.filter (fun u => pairTrace s u = t)).card := by
      apply Finset.sum_congr rfl
      intro t ht
      rw [fib t ht, Finset.card_powersetCard]
    _ = pairs.card := by
      rw [Finset.sum_card_fiberwise_eq_card_filter]
      congr 1
      apply Finset.filter_true_of_mem
      intro u hu
      exact Finset.mem_image.mpr ⟨u,hu,rfl⟩
    _ = _ := Finset.card_powersetCard _ _

theorem choose_two_not_dvd_three (n : ℕ) (hn : n % 3 = 2) : ¬ 3 ∣ n.choose 2 := by
  rw [Nat.choose_two_right]
  let q := n / 3
  have h : n = 3*q+2 := by dsimp [q]; omega
  have h' : n-1 = 3*q+1 := by omega
  have hm : n*(n-1) = 3*(3*q*q+3*q)+2 := by rw [h', h]; ring
  rintro ⟨z,hz⟩
  omega

/-- A geometric theorem for arbitrarily large sets, with the actual ordinary-line
predicate. Noncollinearity is unnecessary under this size and occupancy hypothesis. -/
theorem ordinary_of_mod_three_of_atMostFour (s : Finset Point) (hn : s.card % 3 = 2)
    (cap : ∀ l : Line, (basePoints s l).card ≤ 4) : ∃ l : Line, Ordinary s l := by
  classical
  by_contra hno
  apply choose_two_not_dvd_three s.card hn
  rw [← geometricPairCount s]
  apply Finset.dvd_sum
  intro t ht
  obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp ht
  obtain ⟨hs, hc⟩ := Finset.mem_powersetCard.mp hu
  obtain ⟨l,hl⟩ := pair_has_line u hc
  rw [pairTrace_eq_base s u hc l hl]
  have hsub : u ⊆ basePoints s l := fun p hp => Finset.mem_filter.mpr ⟨hs hp,hl p hp⟩
  have hlo := Finset.card_le_card hsub
  have hhi := cap l
  have hne : (basePoints s l).card ≠ 2 := fun he => hno ⟨l,ordinary_of_card_two s l he⟩
  rcases (show (basePoints s l).card = 3 ∨ (basePoints s l).card = 4 by omega) with h | h
  · rw [h]; decide
  · rw [h]; decide

end HistoricalMath
