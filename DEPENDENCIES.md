# Active dependencies

The initial project import chain is Foundations → Main → SylvesterGallai. The audit imports the project root and Lean's axiom collector. Foundations defines real points, lines, incidence and the target. Main proves coordinate uniqueness and the rich-base ordinary-spoke existence result. Its main counting operation is Finset.card_le_card_of_injective. Classical choice selects witnesses. The audit traverses the checked constants and fails on axioms outside propext, Classical.choice and Quot.sound. A historical review concerns the mathematical content of these uses.
