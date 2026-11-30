# Remote verification

The pinned project uses Lean 4.19.0 and Mathlib revision c44e0c8ee63ca166450922a373c7409c5d26b00b. CI runs lake build followed by lake env lean SylvesterGallai/Audit.lean and retains logs. The R1 and R2 project build passed. The records below preserve the order of attempts.

The isolated R1 build at 9af5f942e876903c63b266bea56bcba6ace17cfa passed [run 46318369372](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318369372), job 141520471687. HistoricalMath.on_iff_level, HistoricalMath.on_through, HistoricalMath.level_zero_on_spoke and HistoricalMath.ordinarySpoke all reported [propext, Classical.choice, Quot.sound]. Provenance H001, H003 and R1. The build and separate transitive dependency audits both succeeded. At that checkpoint R2 had only its paper proof.

R2 attempt 04b237fa7279425479f9c77c3dcd4e942a63cd70 failed in [run 46318636854](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318636854), job 141521310916. The build failed before the audit. The repairs specify the private noncomputable definition in Lean's accepted order, normalize a determinant, make two contradiction proofs explicit and instantiate the erased-set cardinality lemma at the displayed fiber.

At bc0d9583c0adc2293eab93b04dad0a9f5cbab8dc [run 46318785262](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318785262), job 141521791482, only two field-notation errors remained. Both local hypotheses have type ¬(x=y). Explicit Ne.symm reverses their point arguments. The audit was skipped after the failed build.

## Verified R1 and R2

[Run 46318921713](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318921713) at [a2854b06ce715e3fbd325c64358d989f4fb870bc](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/commit/a2854b06ce715e3fbd325c64358d989f4fb870bc), job 141522235547, successfully built the complete active Lean project, executed its axiom and dependency audit, and uploaded the logs. All five declarations below have the same observed axiom list: `propext`, `Classical.choice` and `Quot.sound`.

| Lean declaration | Provenance | Names printed in the dependency closure |
|---|---|---:|
| `HistoricalMath.on_iff_level` | H001 | 4,535 |
| `HistoricalMath.on_through` | H001, H003, R1 | 4,802 |
| `HistoricalMath.level_zero_on_spoke` | H001, H003, R1 | 4,989 |
| `HistoricalMath.ordinarySpoke` | H001, H003, R1 | 5,546 |
| `HistoricalMath.outsidePairBudget` | H001, H003, R2 | 6,762 |

The R2 declaration takes a finite set of real plane points, any line, and the assumption that no ordinary line exists. It derives both parity cases. R1 proves existence of an ordinary spoke. Its paper lower bound on the number of such lines has no corresponding quantitative Lean declaration here. These checks establish mathematical correctness within the stated hypotheses. Historical priority and independent admissibility review are open.

[Build output](verification/a2854b0/build.log) · [Full axiom and dependency output](verification/a2854b0/audit.log) · [Original workflow artifact](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318921713/artifacts/15332807464). The repository copies have the GitHub timestamps stripped.
