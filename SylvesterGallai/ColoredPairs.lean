import SylvesterGallai.PairCount
import Mathlib.Tactic.IntervalCases

namespace HistoricalMath

/-- Count pairs of a subset using the determined traces of the ambient point set. -/
theorem geometricPairCountOn (s a : Finset Point) (ha : a ⊆ s) :
    (∑ t ∈ determinedTraces s, (t ∩ a).card.choose 2) = a.card.choose 2 := by
  classical
  let pairs := a.powersetCard 2
  have maps (u : Finset Point) (hu : u ∈ pairs) : pairTrace s u ∈ determinedTraces s := by
    obtain ⟨hs,hc⟩ := Finset.mem_powersetCard.mp hu
    exact Finset.mem_image.mpr ⟨u,Finset.mem_powersetCard.mpr ⟨hs.trans ha,hc⟩,rfl⟩
  have fiber (t : Finset Point) (ht : t ∈ determinedTraces s) :
      pairs.filter (fun u => pairTrace s u = t) = (t ∩ a).powersetCard 2 := by
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨l,hl⟩ := pair_has_line v (Finset.mem_powersetCard.mp hv).2
    rw [pairTrace_eq_base s v (Finset.mem_powersetCard.mp hv).2 l hl]
    ext u
    simp only [Finset.mem_filter, pairs, Finset.mem_powersetCard]
    constructor
    · rintro ⟨⟨hs,hu⟩,he⟩
      refine ⟨?_,hu⟩
      intro r hr
      apply Finset.mem_inter.mpr
      refine ⟨?_,hs hr⟩
      rw [← he]
      exact Finset.mem_filter.mpr ⟨ha (hs hr),fun m hm => hm r hr⟩
    · rintro ⟨hsub,hu⟩
      have mem (r : Point) (hr : r ∈ u) := Finset.mem_inter.mp (hsub hr)
      exact ⟨⟨fun r hr => (mem r hr).2,hu⟩,
        pairTrace_eq_base s u hu l (fun r hr => (Finset.mem_filter.mp (mem r hr).1).2)⟩
  calc
    _ = ∑ t ∈ determinedTraces s, (pairs.filter (fun u => pairTrace s u = t)).card := by
      apply Finset.sum_congr rfl
      intro t ht
      rw [fiber t ht, Finset.card_powersetCard]
    _ = pairs.card := by
      rw [Finset.sum_card_fiberwise_eq_card_filter]
      congr 1
      exact Finset.filter_true_of_mem maps
    _ = _ := Finset.card_powersetCard _ _

noncomputable def ordinaryTraces (s : Finset Point) : Finset (Finset Point) := by
  classical
  exact (determinedTraces s).filter (fun t => t.card = 2)

private theorem colorTerm (x y : ℕ) (hx : x ≤ 2) (hy : y ≤ 2) :
    3*(x.choose 2 + y.choose 2) ≤ (x+y).choose 2 + 2 * (if x+y=2 then 1 else 0) := by
  interval_cases x <;> interval_cases y <;> decide

private theorem chooseTwoCast (k : ℕ) : 2*(k.choose 2 : ℤ) = (k : ℤ)*((k : ℤ)-1) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.choose_succ_succ k 1, Nat.choose_one_right]
    push_cast
    nlinarith only [ih]

/-- Geometric quadratic lower bound. The count is of distinct two-point traces,
so each ordinary line is represented exactly once, regardless of its normal. -/
theorem ordinaryCount_twoClasses (a b : Finset Point) (disj : Disjoint a b)
    (acap : ∀ l : Line, (basePoints a l).card ≤ 2)
    (bcap : ∀ l : Line, (basePoints b l).card ≤ 2) :
    (a.card + b.card : ℤ) * ((a.card + b.card : ℤ) - 4) +
      3*((a.card : ℤ)-b.card)^2 ≤ 8*((ordinaryTraces (a ∪ b)).card : ℤ) := by
  classical
  let s := a ∪ b
  let lines := determinedTraces s
  have hcount : (∑ t ∈ lines, if t.card = 2 then (1 : ℕ) else 0) = (ordinaryTraces s).card := by
    change _ = (lines.filter _).card
    rw [← Finset.sum_filter]
    simp
  have split (t : Finset Point) (ht : t ∈ lines) :
      3*((t ∩ a).card.choose 2 + (t ∩ b).card.choose 2) ≤
        t.card.choose 2 + 2 * (if t.card = 2 then 1 else 0) := by
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨l,hl⟩ := pair_has_line u (Finset.mem_powersetCard.mp hu).2
    rw [pairTrace_eq_base s u (Finset.mem_powersetCard.mp hu).2 l hl]
    have ea : basePoints s l ∩ a = basePoints a l := by
      ext p
      simp [basePoints,s,and_assoc,and_left_comm,and_comm]
      exact fun _ h => Or.inl h
    have eb : basePoints s l ∩ b = basePoints b l := by
      ext p
      simp [basePoints,s,and_assoc,and_left_comm,and_comm]
      exact fun _ h => Or.inr h
    have eu : basePoints s l = basePoints a l ∪ basePoints b l := by
      ext p
      simp [basePoints,s,or_and_right]
    have ed : Disjoint (basePoints a l) (basePoints b l) :=
      disj.mono (Finset.filter_subset _ _) (Finset.filter_subset _ _)
    have card := congrArg Finset.card eu
    rw [Finset.card_union_of_disjoint ed] at card
    rw [ea,eb,card]
    exact colorTerm _ _ (acap l) (bcap l)
  have totals := Finset.sum_le_sum split
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum] at totals
  change 3*((∑ t ∈ determinedTraces s, (t ∩ a).card.choose 2) +
    ∑ t ∈ determinedTraces s, (t ∩ b).card.choose 2) ≤
    (∑ t ∈ determinedTraces s, t.card.choose 2) + 2*(∑ t ∈ lines, if t.card=2 then 1 else 0) at totals
  rw [geometricPairCountOn s a Finset.subset_union_left,
      geometricPairCountOn s b Finset.subset_union_right, geometricPairCount, hcount] at totals
  have nc : s.card = a.card+b.card := Finset.card_union_of_disjoint disj
  have hz : 3*((a.card.choose 2 : ℤ)+b.card.choose 2) ≤
      (s.card.choose 2 : ℤ) + 2*((ordinaryTraces s).card : ℤ) := by exact_mod_cast totals
  have hs := chooseTwoCast s.card
  rw [nc, Nat.cast_add] at hs
  rw [nc] at hz
  change _ ≤ 8*((ordinaryTraces s).card : ℤ)
  nlinarith only [hz, hs, chooseTwoCast a.card, chooseTwoCast b.card]

end HistoricalMath
