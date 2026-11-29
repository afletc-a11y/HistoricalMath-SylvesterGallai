import SylvesterGallai.Main

namespace HistoricalMath

/-- Scaled short-diagonal intersection in the seventeen-point residue. -/
def octagonCrossing (t : ℝ) : Point :=
  ((t ^ 2 + 1) * (t - 1), (t ^ 2 + 1) * (t + 1))

/-- The other twelve finite marked points, with the four directions kept external. -/
def octagonOthers (t : ℝ) : List Point :=
  [(4*t, 0), (0, 4*t), (2*(t^2-1), 2*(t^2+1)),
   (-2*(t^2+1), 2*(1-t^2)), (-4*t, 0), (0, -4*t),
   (-2*(t^2-1), -2*(t^2+1)), (2*(t^2+1), -2*(1-t^2)),
   (0, 0),
   (-(t^2+1)*(t+1), -(t^2+1)*(t-1)),
   (-(t^2+1)*(t-1), -(t^2+1)*(t+1)),
   ((t^2+1)*(t+1), (t^2+1)*(t-1))]

def octagonLine (t : ℝ) (ht : 0 < t) : Line where
  a := 1 - t
  b := t + 1
  c := (1-t) * (octagonCrossing t).1 + (t+1) * (octagonCrossing t).2
  regular := Or.inr (ne_of_gt (by linarith))

theorem octagonOthers_avoid (t : ℝ) (ht : 0 < t) (hlt : t < 1)
    (p : Point) (hp : p ∈ octagonOthers t) : ¬ On (octagonLine t ht) p := by
  have pt : 0 < t ^ 2 := sq_pos_of_pos ht
  have pa : 0 < 4*t^2*(t+1) := mul_pos (mul_pos (by norm_num) pt) (by linarith)
  have pb : 0 < 4*t^2*(1-t) := mul_pos (mul_pos (by norm_num) pt) (by linarith)
  have pc : 0 < 4*t*(t^2-t+2) :=
    mul_pos (mul_pos (by norm_num) ht) (by nlinarith [sq_nonneg t])
  have pd : 0 < 4*t*(t^2+t+2) :=
    mul_pos (mul_pos (by norm_num) ht) (by nlinarith [sq_nonneg t])
  have pe : 0 < 4*t*(t^2+1) :=
    mul_pos (mul_pos (by norm_num) ht) (by nlinarith [sq_nonneg t])
  have pf : 0 < 8*t*(t^2+1) :=
    mul_pos (mul_pos (by norm_num) ht) (by nlinarith [sq_nonneg t])
  simp only [octagonOthers, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    intro h
    have hz := (on_iff_level _ _).mp h
    dsimp [level, octagonLine, octagonCrossing] at hz
    nlinarith only [hz, pa, pb, pc, pd, pe, pf]

/-- Exact singleton incidence in the entire thirteen-point finite residue.
The four missing base points are projective directions in the paper reduction. -/
theorem octagonSingleton (t : ℝ) (ht : 0 < t) (hlt : t < 1)
    (p : Point) (hp : p ∈ octagonCrossing t :: octagonOthers t) :
    On (octagonLine t ht) p ↔ p = octagonCrossing t := by
  constructor
  · intro h
    rcases List.mem_cons.mp hp with he | ho
    · exact he
    · exact (octagonOthers_avoid t ht hlt p ho h).elim
  · rintro rfl
    rfl

/-- The total loss in capacity pays for every short diagonal. -/
theorem shortDiagonalBudget {ι : Type*} (s : Finset ι)
    (baseline capacity short : ι → ℤ)
    (localBound : ∀ i ∈ s, short i ≤ 2 * (baseline i - capacity i)) :
    (∑ i ∈ s, short i) ≤
      2 * ((∑ i ∈ s, baseline i) - ∑ i ∈ s, capacity i) := by
  calc
    (∑ i ∈ s, short i) ≤ ∑ i ∈ s, 2 * (baseline i - capacity i) :=
      Finset.sum_le_sum localBound
    _ = 2 * ((∑ i ∈ s, baseline i) - ∑ i ∈ s, capacity i) := by
      rw [← Finset.mul_sum, Finset.sum_sub_distrib]

/-- Arithmetic obstruction for the sixteen-point reduction. -/
theorem sixteenCapacityImpossible (baseline capacity short : ℤ)
    (hbase : baseline ≤ 29) (hcap : 28 ≤ capacity)
    (hshort : 8 ≤ short) (hlocal : short ≤ 2 * (baseline - capacity)) : False := by
  linarith

/-- Equality forced at seventeen when the center indicator is at most one. -/
theorem seventeenCapacityEquality (e capacity short : ℤ) (he : e ≤ 1)
    (hcap : 28 ≤ capacity) (hshort : 8 ≤ short)
    (hlocal : short ≤ 2 * (31 + e - capacity)) :
    e = 1 ∧ capacity = 28 ∧ short = 8 := by
  constructor
  · linarith
  constructor <;> linarith

/-- If a point lies on q chords, and each has distance at least q,
their total reciprocal weight is at most one. -/
theorem finiteWitnessWeight {ι : Type*} (s : Finset ι) (distance : ι → ℝ)
    (bound : ∀ i ∈ s, (s.card : ℝ) ≤ distance i) :
    (∑ i ∈ s, 1 / distance i) ≤ 1 := by
  classical
  by_cases he : s = ∅
  · simp [he]
  have hc : 0 < s.card := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr he)
  have hp : 0 < (s.card : ℝ) := by exact_mod_cast hc
  calc
    (∑ i ∈ s, 1 / distance i) ≤ ∑ _i ∈ s, 1 / (s.card : ℝ) :=
      Finset.sum_le_sum (fun i hi => one_div_le_one_div_of_le hp (bound i hi))
    _ = 1 := by simp [nsmul_eq_mul, ne_of_gt hp, one_div]

/-- The even terms in the total demand remain after the directions are paid for.
evenSum denotes twice the sum of reciprocals of even integers up to k. -/
theorem harmonicDemand (n h k remaining total oddSum evenSum : ℝ)
    (size : n = k + h + remaining) (edges : 2*k ≤ h)
    (demand : 2*k*oddSum + k*evenSum - 1 ≤ total)
    (supply : total ≤ 2*k*oddSum + remaining) :
    3*k + k*evenSum - 1 ≤ n := by
  linarith

/-- Integer pair accounting for two classes with no monochromatic collinear triple.
The two hypotheses tally actual same-color and mixed pairs by line population. -/
theorem twoClassOrdinaryIdentity (a b monoOrd mixedOrd triples quads : ℤ)
    (samePairs : a*(a-1) + b*(b-1) = 2*monoOrd + 2*triples + 4*quads)
    (crossPairs : a*b = mixedOrd + 2*triples + 4*quads) :
    8*(monoOrd+mixedOrd) = (a+b)*(a+b-4) + 3*(a-b)^2 + 12*mixedOrd := by
  nlinarith only [samePairs, crossPairs]

/-- The six singleton levels in the normalized seventeen-point core. -/
inductive MissingLevel where
  | vertical | horizontal | sumPos | sumNeg | diffPos | diffNeg

def MissingLevel.hits (i : MissingLevel) (x y c : ℝ) : Prop :=
  match i with
  | .vertical => x = 0
  | .horizontal => y = 0
  | .sumPos => x + y = c
  | .sumNeg => x + y = -c
  | .diffPos => x - y = c
  | .diffNeg => x - y = -c

/-- In the closed bounding square, only the core center can hit two of
these levels. A new finite point therefore repairs at most one singleton. -/
theorem missingLevel_unique (x y c : ℝ) (hc : 1 < c)
    (xl : -1 ≤ x) (xu : x ≤ 1) (yl : -1 ≤ y) (yu : y ≤ 1)
    (away : ¬ (x = 0 ∧ y = 0)) (i j : MissingLevel)
    (hi : i.hits x y c) (hj : j.hits x y c) : i = j := by
  cases i <;> cases j <;> try rfl
  all_goals exfalso
  all_goals dsimp [MissingLevel.hits] at hi hj
  all_goals first
    | exact away ⟨hi,hj⟩
    | exact away ⟨hj,hi⟩
    | linarith only [hi,hj,hc,xl,xu,yl,yu]

end HistoricalMath
