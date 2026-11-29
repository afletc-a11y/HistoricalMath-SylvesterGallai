import SylvesterGallai.Main
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

namespace HistoricalMath

/-- Marks outside the designated base. -/
noncomputable def outsidePoints (s : Finset Point) (l : Line) : Finset Point := by
  classical
  exact s.filter (fun p => ¬ On l p)

private theorem areaCycle (a b c : Point) : area a b c = area b c a := by
  unfold area
  ring

private theorem areaOfOn (l : Line) (b p q : Point)
    (hb : On l b) (hp : On l p) (hq : On l q) : area b p q = 0 := by
  have eb := (on_iff_level l b).mp hb
  have ep := (on_iff_level l p).mp hp
  have eq := (on_iff_level l q).mp hq
  unfold level at eb ep eq
  rcases l.regular with ha | ha
  · apply (mul_eq_zero.mp (show l.a * area b p q = 0 by
        unfold area
        linear_combination (q.2-b.2)*(ep-eb) - (p.2-b.2)*(eq-eb))).resolve_left ha
  · apply (mul_eq_zero.mp (show l.b * area b p q = 0 by
        unfold area
        linear_combination (p.1-b.1)*(eq-eb) - (q.1-b.1)*(ep-eb))).resolve_left ha

private noncomputable def group (o : Finset Point) (b p : Point) : Finset Point := by
  classical
  exact o.filter (fun x => area b p x = 0)

private theorem group_eq (o : Finset Point) {b p q : Point} (bp : b ≠ p)
    (bq : b ≠ q) (col : area b p q = 0) : group o b p = group o b q := by
  classical
  let l := through b p bp
  have hb : On l b := (on_through _ _ _ _).mpr (by simp [area])
  have hq : On l q := (on_through _ _ _ _).mpr col
  ext x
  simp only [group, Finset.mem_filter]
  refine and_congr_right (fun _ => ⟨fun h => areaOfOn l b q x hb hq
    ((on_through _ _ _ _).mpr h), ?_⟩)
  intro h
  apply (on_through _ _ _ _).mp
  exact level_zero_on_spoke l x b q bq.symm hb hq (by rwa [areaCycle x b q])

private theorem partitionCost {ι : Type*} (parts : Finset ι) (a : ι → ℕ)
    (M : ℕ) (total : (∑ i ∈ parts, a i) = M) (two : ∀ i ∈ parts, 2 ≤ a i) :
    M + (if M % 2 = 1 then 3 else 0) ≤ ∑ i ∈ parts, a i * (a i - 1) := by
  classical
  let extra (i : ι) := a i * (a i - 2)
  have split (i : ι) (hi : i ∈ parts) : a i * (a i-1) = a i + extra i := by
    have e : a i-1 = (a i-2)+1 := by have := two i hi; omega
    simp [e,extra,Nat.mul_add,Nat.add_comm]
  rw [Finset.sum_congr rfl split, Finset.sum_add_distrib, total]
  apply Nat.add_le_add_left
  split_ifs with odd
  · obtain ⟨i,hi,large⟩ : ∃ i ∈ parts, 3 ≤ a i := by
      by_contra no
      push_neg at no
      have allTwo (j) (hj : j ∈ parts) : a j = 2 := by
        have := two j hj
        have := no j hj
        omega
      rw [Finset.sum_congr rfl allTwo] at total
      simp at total
      omega
    have lower : 3*1 ≤ a i * (a i-2) := Nat.mul_le_mul large (by omega)
    exact le_trans lower (Finset.single_le_sum (f := extra) (fun _ _ => Nat.zero_le _) hi)
  · exact Nat.zero_le _

/-- In an ordinary-free real configuration every specified base obeys the
outside-pair bound, with the extra three units per base mark when M is odd. -/
theorem outsidePairBudget (s : Finset Point) (l : Line) (no : ¬ ∃ m, Ordinary s m) :
    (basePoints s l).card * ((outsidePoints s l).card +
      (if (outsidePoints s l).card % 2 = 1 then 3 else 0)) ≤
    (outsidePoints s l).card * ((outsidePoints s l).card - 1) := by
  classical
  let o := outsidePoints s l
  let B := basePoints s l
  have out (p) (hp : p ∈ o) : p ∈ s ∧ ¬ On l p := Finset.mem_filter.mp hp
  have base (b) (hb : b ∈ B) : b ∈ s ∧ On l b := Finset.mem_filter.mp hb
  have diff (b) (hb : b ∈ B) (p) (hp : p ∈ o) : b ≠ p :=
    fun e => (out p hp).2 (e ▸ (base b hb).2)
  have own (b p) (hp : p ∈ o) : p ∈ group o b p :=
    Finset.mem_filter.mpr ⟨hp,by simp [area,mul_comm]⟩
  have thick (b) (hb : b ∈ B) (p) (hp : p ∈ o) : 2 ≤ (group o b p).card := by
    apply Classical.byContradiction
    intro small
    let m := through b p (diff b hb p hp)
    apply no
    refine ⟨m,b,(base b hb).1,p,(out p hp).1,diff b hb p hp,?_⟩
    intro r hr
    rw [on_through]
    constructor
    · intro h
      by_cases e : r = b
      · exact Or.inl e
      · have off : ¬On l r := fun hrl => (out p hp).2
          (level_zero_on_spoke l p r b (Ne.symm e) hrl (base b hb).2 (by rwa [← areaCycle b p r]))
        have mem : r ∈ group o b p := Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨hr,off⟩,h⟩
        exact Or.inr (Finset.card_le_one.mp (by omega : (group o b p).card ≤ 1) r mem p (own b p hp))
    · rintro (rfl | rfl) <;> simp [area,mul_comm]
  let countAt (b p : Point) := ((o.erase p).filter (fun q => area b p q = 0)).card
  have localCost (b) (hb : b ∈ B) :
      o.card + (if o.card%2=1 then 3 else 0) ≤ ∑ p ∈ o, countAt b p := by
    let f := group o b
    let parts := o.image f
    have fiber (p) (hp : p ∈ o) : o.filter (fun q => f q = f p) = f p := by
      ext q
      constructor
      · intro h
        obtain ⟨hq,he⟩ := Finset.mem_filter.mp h
        rw [← he]
        exact own b q hq
      · intro h
        obtain ⟨hq,col⟩ := Finset.mem_filter.mp h
        exact Finset.mem_filter.mpr ⟨hq,(group_eq o (diff b hb p hp) (diff b hb q hq) col).symm⟩
    have fiber' (t) (ht : t ∈ parts) : o.filter (fun q => f q = t) = t := by
      obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp ht
      exact fiber p hp
    have total : (∑ t ∈ parts, t.card) = o.card := by
      conv_rhs => rw [Finset.card_eq_sum_card_image f o]
      exact Finset.sum_congr rfl (fun t ht => congrArg Finset.card (fiber' t ht).symm)
    have lower (t) (ht : t ∈ parts) : 2 ≤ t.card := by
      obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp ht
      exact thick b hb p hp
    apply le_trans (partitionCost parts Finset.card o.card total lower)
    apply le_of_eq
    have maps (p) (hp : p ∈ o) : f p ∈ parts := Finset.mem_image.mpr ⟨p,hp,rfl⟩
    calc
      _ = ∑ t ∈ parts, ∑ _p ∈ o.filter (fun q => f q = t), (t.card-1) := by
        apply Finset.sum_congr rfl
        intro t ht
        simp [fiber' t ht]
      _ = ∑ p ∈ o, ((f p).card-1) := Finset.sum_fiberwise_of_maps_to' maps _
      _ = _ := by
        apply Finset.sum_congr rfl
        intro p hp
        have eq : (o.erase p).filter (fun q => area b p q = 0) = (f p).erase p := by
          ext q
          simp [f,group,and_assoc]
        change (f p).card-1 = ((o.erase p).filter _).card
        rw [eq, Finset.card_erase_of_mem (show p ∈ f p from own b p hp)]
  have single (p) (hp : p ∈ o) (q) (hq : q ∈ o.erase p) :
      (B.filter (fun b => area b p q = 0)).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro b hb c hc
    apply Classical.byContradiction
    intro hbc
    obtain ⟨hb,eb⟩ := Finset.mem_filter.mp hb
    obtain ⟨hc,ec⟩ := Finset.mem_filter.mp hc
    let m := through p q (Finset.ne_of_mem_erase hq).symm
    have mb : On m b := (on_through _ _ _ _).mpr (by rwa [← areaCycle b p q])
    have mc : On m c := (on_through _ _ _ _).mpr (by rwa [← areaCycle c p q])
    have mp : On m p := (on_through _ _ _ _).mpr (by simp [area])
    exact (out p hp).2 (level_zero_on_spoke l p b c (Ne.symm hbc)
      (base b hb).2 (base c hc).2 (areaOfOn m p b c mp mb mc))
  have supply (p) (hp : p ∈ o) : (∑ b ∈ B, countAt b p) ≤ o.card-1 := by
    calc
      _ = ∑ b ∈ B, ∑ q ∈ o.erase p, if area b p q = 0 then 1 else 0 := by simp [countAt]
      _ = ∑ q ∈ o.erase p, (B.filter (fun b => area b p q = 0)).card := by rw [Finset.sum_comm]; simp
      _ ≤ ∑ _q ∈ o.erase p, 1 := Finset.sum_le_sum (single p hp)
      _ = _ := by simp [Finset.card_erase_of_mem hp]
  calc
    _ = ∑ _b ∈ B, (o.card + (if o.card%2=1 then 3 else 0)) := by simp [B,o]
    _ ≤ ∑ b ∈ B, ∑ p ∈ o, countAt b p := Finset.sum_le_sum localCost
    _ = ∑ p ∈ o, ∑ b ∈ B, countAt b p := Finset.sum_comm
    _ ≤ ∑ _p ∈ o, (o.card-1) := Finset.sum_le_sum supply
    _ = _ := by simp [o]

end HistoricalMath
