import SylvesterGallai.ParallelRows
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

namespace HistoricalMath.ParallelRows

open Finset

/-- A pair (a,b) specifies the line joining (a,0) and (b,1). -/
def passes (p q : ℝ × ℝ) : Prop := (1-q.2)*p.1 + q.2*p.2 = q.1

noncomputable def surviving (A B : Finset ℝ) (Q : Finset (ℝ × ℝ)) : Finset (ℝ × ℝ) := by
  classical
  exact (A ×ˢ B).filter fun p => ∀ q ∈ Q, ¬ passes p q

/-- Membership says precisely that the marked points on this line are its two endpoints. -/
theorem mem_surviving_iff_ordinary (A B : Finset ℝ) (Q : Finset (ℝ × ℝ)) (a b : ℝ)
    (hoff : ∀ q ∈ Q, q.2 ≠ 0 ∧ q.2 ≠ 1) :
    (a,b) ∈ surviving A B Q ↔ a ∈ A ∧ b ∈ B ∧
      ∀ q : ℝ × ℝ, ((q.2 = 0 ∧ q.1 ∈ A) ∨ (q.2 = 1 ∧ q.1 ∈ B) ∨ q ∈ Q) →
        passes (a,b) q → q = (a,0) ∨ q = (b,1) := by
  classical
  constructor
  · intro h
    obtain ⟨hab,hh⟩ := mem_filter.mp h
    obtain ⟨ha,hb⟩ := mem_product.mp hab
    refine ⟨ha,hb,?_⟩
    rintro ⟨z,t⟩ (h0 | h1 | hq) hp
    · obtain ⟨ht,_⟩ := h0
      change t = 0 at ht
      subst t
      have hz : a = z := by simpa [passes] using hp
      exact Or.inl (by rw [hz])
    · obtain ⟨ht,_⟩ := h1
      change t = 1 at ht
      subst t
      have hz : b = z := by simpa [passes] using hp
      exact Or.inr (by rw [hz])
    · exact False.elim (hh _ hq hp)
  · rintro ⟨ha,hb,h⟩
    refine mem_filter.mpr ⟨mem_product.mpr ⟨ha,hb⟩,?_⟩
    intro q hq hp
    obtain ⟨h0,h1⟩ := hoff q hq
    rcases h q (Or.inr (Or.inr hq)) hp with e | e
    · exact h0 (congrArg Prod.snd e)
    · exact h1 (congrArg Prod.snd e)

private noncomputable def hit (F : Finset (ℝ × ℝ)) (q : ℝ × ℝ) : Finset (ℝ × ℝ) := by
  classical
  exact F.filter fun p => passes p q

private def insideStrip (q : ℝ × ℝ) := 0 < q.2 ∧ q.2 < 1
private def outsideStrip (q : ℝ × ℝ) := q.2 < 0 ∨ 1 < q.2

private theorem boundedUnion {α β : Type*} [DecidableEq β] (S : Finset α)
    (f : α → Finset β) (m : ℕ) (h : ∀ s ∈ S, (f s).card ≤ m) :
    (S.biUnion f).card ≤ S.card*m := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert a S ha ih =>
    rw [biUnion_insert, card_insert_of_not_mem ha, Nat.add_mul, one_mul]
    have hS := ih (fun x hx => h x (mem_insert_of_mem hx))
    have ha' := h a (mem_insert_self _ _)
    have hu := card_union_le (f a) (S.biUnion f)
    omega

private theorem pencilBudget (A B : Finset ℝ) (x y : ℝ) (hx : x ∈ A) (hy : y ∈ B)
    (hmax : ∀ a ∈ A, a ≤ x)
    (good rest : Finset (ℝ × ℝ))
    (hoff : ∀ q ∈ good ∪ rest, q.2 ≠ 0 ∧ q.2 ≠ 1)
    (hside : ∀ q ∈ good,
      (insideStrip q ∧ ∀ b ∈ B, y ≤ b) ∨ (outsideStrip q ∧ ∀ b ∈ B, b ≤ y)) :
    A.card + B.card ≤ (surviving A B (good ∪ rest)).card + good.card + 2*rest.card + 1 := by
  classical
  let L := A.image (fun a => (a,y))
  let R := (B.erase y).image (fun b => (x,b))
  let F := L ∪ R
  have hdis : Disjoint L R := by
    refine disjoint_left.mpr ?_
    intro p hp hr
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hp
    obtain ⟨b, hb, he⟩ := mem_image.mp hr
    exact (mem_erase.mp hb).1 (congrArg Prod.snd he)
  have hLc : L.card = A.card :=
    card_image_of_injective _ (fun _ _ h => congrArg Prod.fst h)
  have hRc : R.card = (B.erase y).card :=
    card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h)
  have fc : F.card + 1 = A.card + B.card := by
    have h1 : F.card = L.card + R.card := card_union_of_disjoint hdis
    have h2 := card_erase_add_one hy
    omega
  have hits (q : ℝ × ℝ) : hit F q = hit L q ∪ hit R q := by
    ext p
    simp [hit, F, or_and_right]
  have individual (q : ℝ × ℝ) (hq : q ∈ good ∪ rest) :
      (hit L q).card ≤ 1 ∧ (hit R q).card ≤ 1 := by
    obtain ⟨ht0,ht1⟩ := hoff q hq
    have hu : 1-q.2 ≠ 0 := sub_ne_zero.mpr (Ne.symm ht1)
    constructor
    · apply card_le_one.mpr
      intro p hp r hr
      obtain ⟨hp,ep⟩ := mem_filter.mp hp
      obtain ⟨hr,er⟩ := mem_filter.mp hr
      obtain ⟨a,ha,rfl⟩ := mem_image.mp hp
      obtain ⟨b,hb,rfl⟩ := mem_image.mp hr
      change (1-q.2)*a + q.2*y = q.1 at ep
      change (1-q.2)*b + q.2*y = q.1 at er
      have he : (1-q.2)*(a-b) = 0 := by rw [mul_sub]; linarith
      have hab := sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left hu)
      rw [hab]
    · apply card_le_one.mpr
      intro p hp r hr
      obtain ⟨hp,ep⟩ := mem_filter.mp hp
      obtain ⟨hr,er⟩ := mem_filter.mp hr
      obtain ⟨a,ha,rfl⟩ := mem_image.mp hp
      obtain ⟨b,hb,rfl⟩ := mem_image.mp hr
      change (1-q.2)*x + q.2*a = q.1 at ep
      change (1-q.2)*x + q.2*b = q.1 at er
      have he : q.2*(a-b) = 0 := by rw [mul_sub]; linarith
      have hab := sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left ht0)
      rw [hab]
  have restCount (q) (hq : q ∈ rest) : (hit F q).card ≤ 2 := by
    obtain ⟨hl,hr⟩ := individual q (mem_union_right _ hq)
    rw [hits]
    have h := card_union_le (hit L q) (hit R q)
    omega
  have goodCount (q) (hq : q ∈ good) : (hit F q).card ≤ 1 := by
    obtain ⟨hl,hr⟩ := individual q (mem_union_left _ hq)
    rw [hits]
    by_cases emptyL : hit L q = ∅
    · simpa [emptyL] using hr
    have emptyR : hit R q = ∅ := by
      apply Finset.eq_empty_iff_forall_not_mem.mpr
      intro p hp
      obtain ⟨r,hr'⟩ := Finset.nonempty_iff_ne_empty.mpr emptyL
      obtain ⟨hr',er⟩ := mem_filter.mp hr'
      obtain ⟨hp,ep⟩ := mem_filter.mp hp
      obtain ⟨a,ha,rfl⟩ := mem_image.mp hr'
      obtain ⟨b,hb,rfl⟩ := mem_image.mp hp
      obtain ⟨hbne,hbin⟩ := mem_erase.mp hb
      change (1-q.2)*a + q.2*y = q.1 at er
      change (1-q.2)*x + q.2*b = q.1 at ep
      have ha' := hmax a ha
      have balance : (1-q.2)*(a-x) = q.2*(b-y) := by
        rw [mul_sub, mul_sub]; linarith
      rcases hside q hq with ⟨⟨ht,ht'⟩,hmin⟩ | ⟨hout,hmax'⟩
      · have h1 := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr ht'.le) (sub_nonpos.mpr ha')
        have h2 := mul_pos ht (sub_pos.mpr (lt_of_le_of_ne (hmin b hbin) hbne.symm))
        linarith
      · have hb' := sub_neg.mpr (lt_of_le_of_ne (hmax' b hbin) hbne)
        rcases hout with ht | ht
        · have h1 := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 1-q.2 by linarith) (sub_nonpos.mpr ha')
          have h2 := mul_pos_of_neg_of_neg ht hb'
          linarith
        · have h1 := mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr ht.le) (sub_nonpos.mpr ha')
          have h2 := mul_neg_of_pos_of_neg (show 0 < q.2 by linarith) hb'
          linarith
    simpa [emptyR] using hl
  let G := good.biUnion (hit F)
  let T := rest.biUnion (hit F)
  let U := surviving A B (good ∪ rest)
  have hG : G.card ≤ good.card*1 := boundedUnion _ _ _ goodCount
  have hT : T.card ≤ rest.card*2 := boundedUnion _ _ _ restCount
  have hsub : F ⊆ U ∪ (G ∪ T) := by
    intro p hp
    by_cases hs : ∀ q ∈ good ∪ rest, ¬ passes p q
    · apply mem_union_left
      refine mem_filter.mpr ⟨?_,hs⟩
      rcases mem_union.mp hp with hl | hr
      · obtain ⟨a,ha,rfl⟩ := mem_image.mp hl
        exact mem_product.mpr ⟨ha,hy⟩
      · obtain ⟨b,hb,rfl⟩ := mem_image.mp hr
        exact mem_product.mpr ⟨hx,(mem_erase.mp hb).2⟩
    · push_neg at hs
      obtain ⟨q,hq,hp'⟩ := hs
      have hhit : p ∈ hit F q := mem_filter.mpr ⟨hp,hp'⟩
      rcases mem_union.mp hq with h | h
      · exact mem_union_right _ (mem_union_left _ (mem_biUnion.mpr ⟨q,h,hhit⟩))
      · exact mem_union_right _ (mem_union_right _ (mem_biUnion.mpr ⟨q,h,hhit⟩))
  have h1 := card_le_card hsub
  have h2 := card_union_le U (G ∪ T)
  have h3 := card_union_le G T
  change A.card + B.card ≤ U.card + good.card + 2*rest.card + 1
  omega

/-- Rows at heights 0 and 1. I contains the other marks strictly inside the strip and
    E contains the marks strictly outside it. All pairs counted here determine distinct lines. -/
theorem twoRowOrdinaryBound (A B : Finset ℝ) (I E : Finset (ℝ × ℝ))
    (ha : A.Nonempty) (hb : B.Nonempty)
    (hi : ∀ q ∈ I, 0 < q.2 ∧ q.2 < 1)
    (he : ∀ q ∈ E, q.2 < 0 ∨ 1 < q.2) :
    A.card + B.card ≤ (surviving A B (I ∪ E)).card + I.card + E.card + min I.card E.card + 1 := by
  classical
  have hoff : ∀ q ∈ I ∪ E, q.2 ≠ 0 ∧ q.2 ≠ 1 := by
    intro q hq
    rcases mem_union.mp hq with h | h
    · obtain ⟨h1,h2⟩ := hi q h
      exact ⟨ne_of_gt h1, ne_of_lt h2⟩
    · rcases he q h with h1 | h2
      · exact ⟨ne_of_lt h1, ne_of_lt (by linarith)⟩
      · exact ⟨ne_of_gt (by linarith), ne_of_gt h2⟩
  by_cases h : I.card ≤ E.card
  · have h' := pencilBudget A B (A.max' ha) (B.max' hb) (A.max'_mem ha) (B.max'_mem hb)
      (A.le_max') E I (by simpa [union_comm] using hoff)
      (fun q hq => Or.inr ⟨he q hq,B.le_max'⟩)
    rw [union_comm E I] at h'
    rw [min_eq_left h]
    omega
  · have h' := pencilBudget A B (A.max' ha) (B.min' hb) (A.max'_mem ha) (B.min'_mem hb)
      (A.le_max') I E hoff (fun q hq => Or.inl ⟨hi q hq,B.min'_le⟩)
    rw [min_eq_right (by omega : E.card ≤ I.card)]
    omega

end HistoricalMath.ParallelRows
