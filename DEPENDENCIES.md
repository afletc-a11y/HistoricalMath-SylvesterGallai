# Active dependencies

The initial project import chain is Foundations → Main → SylvesterGallai. The audit imports the project root and Lean's axiom collector. Foundations defines real points, lines, incidence and the target. Main proves coordinate uniqueness and the rich-base ordinary-spoke existence result. Its main counting operation is Finset.card_le_card_of_injective. Classical choice selects witnesses. The audit traverses the checked constants and fails on axioms outside propext, Classical.choice and Quot.sound. A historical review concerns the mathematical content of these uses.

OutsidePairs imports Main and the arithmetic and finite-sum modules it uses. The root imports both Main and OutsidePairs. For R2, a private helper counts ordered pairs in finite partitions. The proof builds these partitions from collinearity with each base mark. A second coordinate argument shows that two different base marks cannot use the same outside pair. The audit includes the helper proofs in the closure of `outsidePairBudget`. See [VERIFICATION.md](VERIFICATION.md) for the observed output.

## Parallel-line branch

P1 and P3 depend on coordinate incidence, real order, and finite counting. P2 uses P1 and invokes R1 for its small-case corollary. Neither Lean module imports an ordinary-line theorem. `ParallelRows.lean` proves the increasing-list count using extrema and two disjoint images. `TwoRows.lean` bounds the number of selected joins meeting each off-row point and sums finite unions. The two-row theorem uses the normalized rows at heights 0 and 1. The dependency and axiom reports are linked from VERIFICATION.md.
