import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace HistoricalMath.ParallelRows

open Finset

private theorem translateCount (X Y : Finset ℝ) (hX : X.Nonempty) (hY : Y.Nonempty) :
    X.card + Y.card ≤ ((X ×ˢ Y).image (fun p => p.1 + p.2)).card + 1 := by
  classical
  let x := X.max' hX
  let y := Y.min' hY
  let L := X.image (fun a => a + y)
  let R := (Y.erase y).image (fun b => x + b)
  have hx : x ∈ X := X.max'_mem hX
  have hy : y ∈ Y := Y.min'_mem hY
  have hL : L.card = X.card :=
    card_image_of_injective _ (fun _ _ h => add_right_cancel h)
  have hR : R.card = (Y.erase y).card :=
    card_image_of_injective _ (fun _ _ h => add_left_cancel h)
  have hdis : Disjoint L R := by
    refine disjoint_left.mpr ?_
    intro t ht hs
    obtain ⟨a, ha, hat⟩ := mem_image.mp ht
    obtain ⟨b, hb, hbt⟩ := mem_image.mp hs
    obtain ⟨hne, hbin⟩ := mem_erase.mp hb
    have hax : a ≤ x := X.le_max' _ ha
    have hyb : y < b := lt_of_le_of_ne (Y.min'_le _ hbin) (Ne.symm hne)
    change a + y = t at hat
    change x + b = t at hbt
    linarith
  have hinc : L ∪ R ⊆ (X ×ˢ Y).image (fun p => p.1 + p.2) := by
    intro t ht
    rcases mem_union.mp ht with hl | hr
    · obtain ⟨a, ha, hat⟩ := mem_image.mp hl
      exact mem_image.mpr ⟨(a,y), mem_product.mpr ⟨ha,hy⟩, hat⟩
    · obtain ⟨b, hb, hbt⟩ := mem_image.mp hr
      exact mem_image.mpr ⟨(x,b), mem_product.mpr ⟨hx,(mem_erase.mp hb).2⟩, hbt⟩
  have hc := card_le_card hinc
  rw [card_union_of_disjoint hdis, hL, hR] at hc
  have he := card_erase_add_one hy
  omega

/-- Ordered endpoint pairs whose weighted sum misses every blocked value. -/
noncomputable def missedPairs (A B blocked : Finset ℝ) (u v : ℝ) : Finset (ℝ × ℝ) :=
  (A ×ˢ B).filter fun p => u * p.1 + v * p.2 ∉ blocked

private theorem scale_inj {u : ℝ} (hu : u ≠ 0) : Function.Injective (fun x : ℝ => u*x) := by
  intro x y h
  apply sub_eq_zero.mp
  apply (mul_eq_zero.mp (show u*(x-y) = 0 by rw [mul_sub]; exact sub_eq_zero.mpr h)).resolve_left hu

theorem weightedPairBound (A B blocked : Finset ℝ) (u v : ℝ)
    (hA : A.Nonempty) (hB : B.Nonempty) (hu : u ≠ 0) (hv : v ≠ 0) :
    A.card + B.card ≤ blocked.card + (missedPairs A B blocked u v).card + 1 := by
  classical
  let X := A.image (fun a => u*a)
  let Y := B.image (fun b => v*b)
  let skipped := missedPairs A B blocked u v
  let value := fun p : ℝ × ℝ => u*p.1 + v*p.2
  have hx : X.Nonempty := hA.image _
  have hy : Y.Nonempty := hB.image _
  have hcount := translateCount X Y hx hy
  have hXcard : X.card = A.card := card_image_of_injective _ (scale_inj hu)
  have hYcard : Y.card = B.card := card_image_of_injective _ (scale_inj hv)
  rw [hXcard, hYcard] at hcount
  have hcover : (X ×ˢ Y).image (fun p => p.1 + p.2) ⊆ blocked ∪ skipped.image value := by
    intro t ht
    rcases mem_image.mp ht with ⟨⟨x,y⟩, hxy, rfl⟩
    obtain ⟨hx',hy'⟩ := mem_product.mp hxy
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hx'
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hy'
    by_cases h : u*a + v*b ∈ blocked
    · exact mem_union_left _ h
    · apply mem_union_right
      exact mem_image.mpr ⟨(a,b), mem_filter.mpr ⟨mem_product.mpr ⟨ha,hb⟩,h⟩, rfl⟩
  have h1 := card_le_card hcover
  have h2 := card_union_le blocked (skipped.image value)
  have h3 : (skipped.image value).card ≤ skipped.card := card_image_le
  change A.card + B.card ≤ blocked.card + skipped.card + 1
  omega

/-- For endpoints (a,i),(b,j), the transverse line meets row k at z exactly when
    (j-i)z = (j-k)a + (k-i)b. Pairs with no such marked z are ordinary in the three rows. -/
noncomputable def ordinaryPairs (A B C : Finset ℝ) (i j k : ℝ) : Finset (ℝ × ℝ) :=
  missedPairs A B (C.image fun z => (j-i)*z) (j-k) (k-i)

theorem mem_ordinaryPairs (A B C : Finset ℝ) (i j k a b : ℝ) :
    (a,b) ∈ ordinaryPairs A B C i j k ↔
      a ∈ A ∧ b ∈ B ∧ ∀ z ∈ C, (j-i)*z ≠ (j-k)*a + (k-i)*b := by
  classical
  simp [ordinaryPairs, missedPairs, Finset.mem_image, and_assoc]

theorem rowPairBound (A B C : Finset ℝ) (i j k : ℝ)
    (hA : A.Nonempty) (hB : B.Nonempty) (hjk : j ≠ k) (hki : k ≠ i) :
    A.card + B.card ≤ C.card + (ordinaryPairs A B C i j k).card + 1 := by
  have h := weightedPairBound A B (C.image fun z => (j-i)*z) (j-k) (k-i)
    hA hB (sub_ne_zero.mpr hjk) (sub_ne_zero.mpr hki)
  have hc : (C.image fun z => (j-i)*z).card ≤ C.card := card_image_le
  unfold ordinaryPairs
  omega

theorem threeRowOrdinaryBound (A B C : Finset ℝ) (i j k : ℝ)
    (hA : A.Nonempty) (hB : B.Nonempty) (hC : C.Nonempty)
    (hij : i ≠ j) (hjk : j ≠ k) (hki : k ≠ i) :
    A.card + B.card + C.card ≤
      (ordinaryPairs A B C i j k).card + (ordinaryPairs B C A j k i).card +
      (ordinaryPairs C A B k i j).card + 3 := by
  have hab := rowPairBound A B C i j k hA hB hjk hki
  have hbc := rowPairBound B C A j k i hB hC hki hij
  have hca := rowPairBound C A B k i j hC hA hij hjk
  omega

end HistoricalMath.ParallelRows
