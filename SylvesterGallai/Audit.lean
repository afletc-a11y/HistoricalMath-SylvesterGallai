import SylvesterGallai.Octagon
import SylvesterGallai.ColoredPairs
import Lean.Util.CollectAxioms
import Lean.Elab.Command

open Lean Elab Command

#print axioms HistoricalMath.oddBlockExcess
#print axioms HistoricalMath.properBlockDeficit

/-- Print the actual checked constant closure traversed by Lean's axiom collector. -/
elab "#research_deps " n:ident : command => do
  let root := n.getId
  unless (← getEnv).contains root do throwError "unknown declaration {root}"
  let env ← getEnv
  let (_, st) := ((CollectAxioms.collect root).run env).run {}
  let names := (st.visited.toList.map toString).mergeSort
  logInfo m!"DEPENDENCIES {root}\n{String.intercalate "\n" names}"
  for ax in st.axioms do
    unless #[``propext, ``Classical.choice, ``Quot.sound].contains ax do
      throwError "unexpected axiom {ax} in {root}"

#research_deps HistoricalMath.oddBlockExcess
#research_deps HistoricalMath.properBlockDeficit

#print axioms HistoricalMath.saturation
#print axioms HistoricalMath.oddLineObstruction
#print axioms HistoricalMath.evenBlockExcess
#research_deps HistoricalMath.saturation
#research_deps HistoricalMath.oddLineObstruction
#research_deps HistoricalMath.evenBlockExcess

#print axioms HistoricalMath.on_iff_level
#print axioms HistoricalMath.on_through
#print axioms HistoricalMath.level_zero_on_spoke
#print axioms HistoricalMath.ordinarySpoke
#research_deps HistoricalMath.on_iff_level
#research_deps HistoricalMath.on_through
#research_deps HistoricalMath.level_zero_on_spoke
#research_deps HistoricalMath.ordinarySpoke

#print axioms HistoricalMath.hullChordCapacity
#research_deps HistoricalMath.hullChordCapacity

#print axioms HistoricalMath.octagonOthers_avoid
#print axioms HistoricalMath.octagonSingleton
#print axioms HistoricalMath.shortDiagonalBudget
#print axioms HistoricalMath.sixteenCapacityImpossible
#print axioms HistoricalMath.seventeenCapacityEquality
#research_deps HistoricalMath.octagonOthers_avoid
#research_deps HistoricalMath.octagonSingleton
#research_deps HistoricalMath.shortDiagonalBudget
#research_deps HistoricalMath.sixteenCapacityImpossible
#research_deps HistoricalMath.seventeenCapacityEquality

#print axioms HistoricalMath.finiteWitnessWeight
#print axioms HistoricalMath.harmonicDemand
#research_deps HistoricalMath.finiteWitnessWeight
#research_deps HistoricalMath.harmonicDemand

#print axioms HistoricalMath.twoClassOrdinaryIdentity
#research_deps HistoricalMath.twoClassOrdinaryIdentity

#print axioms HistoricalMath.on_line_iff_area
#research_deps HistoricalMath.on_line_iff_area
#print axioms HistoricalMath.pairTrace_eq_base
#research_deps HistoricalMath.pairTrace_eq_base
#print axioms HistoricalMath.pair_has_line
#research_deps HistoricalMath.pair_has_line
#print axioms HistoricalMath.ordinary_of_card_two
#research_deps HistoricalMath.ordinary_of_card_two
#print axioms HistoricalMath.geometricPairCount
#research_deps HistoricalMath.geometricPairCount
#print axioms HistoricalMath.choose_two_not_dvd_three
#research_deps HistoricalMath.choose_two_not_dvd_three
#print axioms HistoricalMath.ordinary_of_mod_three_of_atMostFour
#research_deps HistoricalMath.ordinary_of_mod_three_of_atMostFour

#print axioms HistoricalMath.geometricPairCountOn
#print axioms HistoricalMath.ordinaryCount_twoClasses
#research_deps HistoricalMath.geometricPairCountOn
#research_deps HistoricalMath.ordinaryCount_twoClasses

#print axioms HistoricalMath.missingLevel_unique
#research_deps HistoricalMath.missingLevel_unique
