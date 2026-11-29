# Remote verification

The pinned project uses Lean 4.19.0 and Mathlib revision c44e0c8ee63ca166450922a373c7409c5d26b00b. CI runs lake build followed by lake env lean SylvesterGallai/Audit.lean and retains logs. The restart import graph awaits its first observed remote build. R2 currently has a paper proof.

The isolated R1 build at 9af5f942e876903c63b266bea56bcba6ace17cfa passed [run 46318369372](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318369372), job 141520471687. HistoricalMath.on_iff_level, HistoricalMath.on_through, HistoricalMath.level_zero_on_spoke and HistoricalMath.ordinarySpoke all reported [propext, Classical.choice, Quot.sound]. Provenance H001, H003 and R1. The build and separate transitive dependency audits both succeeded. R2 source now awaits remote verification.

R2 attempt 04b237fa7279425479f9c77c3dcd4e942a63cd70 failed in [run 46318636854](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318636854), job 141521310916. The build failed before the audit. The repairs specify the private noncomputable definition in Lean's accepted order, normalize a determinant, make two contradiction proofs explicit and instantiate the erased-set cardinality lemma at the displayed fiber.

At bc0d9583c0adc2293eab93b04dad0a9f5cbab8dc [run 46318785262](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318785262), job 141521791482, only two field-notation errors remained. Both local hypotheses have type ¬(x=y). Explicit Ne.symm reverses their point arguments. The audit was skipped after the failed build.
