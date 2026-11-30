import SylvesterGallai
import Lean.Util.CollectAxioms
import Lean.Elab.Command

open Lean Elab Command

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

#print axioms HistoricalMath.on_iff_level
#research_deps HistoricalMath.on_iff_level
#print axioms HistoricalMath.on_through
#research_deps HistoricalMath.on_through
#print axioms HistoricalMath.level_zero_on_spoke
#research_deps HistoricalMath.level_zero_on_spoke
#print axioms HistoricalMath.ordinarySpoke
#research_deps HistoricalMath.ordinarySpoke

#print axioms HistoricalMath.outsidePairBudget
#research_deps HistoricalMath.outsidePairBudget

#print axioms HistoricalMath.ParallelRows.mem_ordinaryPairs
#research_deps HistoricalMath.ParallelRows.mem_ordinaryPairs
#print axioms HistoricalMath.ParallelRows.rowPairBound
#research_deps HistoricalMath.ParallelRows.rowPairBound
#print axioms HistoricalMath.ParallelRows.threeRowOrdinaryBound
#research_deps HistoricalMath.ParallelRows.threeRowOrdinaryBound

#print axioms HistoricalMath.ParallelRows.mem_surviving_iff_ordinary
#research_deps HistoricalMath.ParallelRows.mem_surviving_iff_ordinary
#print axioms HistoricalMath.ParallelRows.twoRowOrdinaryBound
#research_deps HistoricalMath.ParallelRows.twoRowOrdinaryBound
