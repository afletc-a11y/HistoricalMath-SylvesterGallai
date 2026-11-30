# Active research handoff

The unrestricted ordinary-line target remains open. The restart has two verified results for a specified base line. Both use elementary coordinate incidence and finite counting. The first guarantees an ordinary line through an exterior point when the base is sufficiently large. The second bounds the number of pairs outside the base if the configuration has no ordinary line.

| ID | Lean result | Scope |
|---|---|---|
| R1 | `HistoricalMath.ordinarySpoke` | Ordinary-line existence through a specified exterior point. The numerical lower bound on the number of ordinary spokes remains a paper result. |
| R2 | `HistoricalMath.outsidePairBudget` | For k marks on the base and M outside it, kM≤M(M−1) when M is even, and k(M+3)≤M(M−1) when M is odd, assuming no ordinary line. Lean derives group sizes and pair uniqueness from the geometric input. |

**Latest verified source.** [a2854b06ce715e3fbd325c64358d989f4fb870bc](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/commit/a2854b06ce715e3fbd325c64358d989f4fb870bc) passed [run 46318921713](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318921713). The build and dependency and axiom audits succeeded for five named declarations. No compiler error remains at this source. Two failed R2 translations and their repairs are recorded in [VERIFICATION.md](VERIFICATION.md).

**Discovery handoff.** The highest-priority next step is an independent construction in a fresh discovery context. Use only the active snapshot and its rules. Register the construction and its mathematical inputs before developing it; retain failures and counterexamples in the research log. Leave the earlier investigation and unrestricted comparison materials with the auditor. R1 and R2 have documented inputs. Independent historical review and originality assessment remain open.
