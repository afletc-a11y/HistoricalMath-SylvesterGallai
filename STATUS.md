# Parallel-line discovery branch

The unrestricted ordinary-line problem remains open in this experiment. At [source `52b73317`](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/commit/52b733175533b25eb3ee363727ad71e603cf13bf), [run 46380115728](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46380115728) verified two bounds. N marks on three occupied parallel rows give at least N−3 ordinary transverse lines. For two specified rows with a and b marks, I strictly between and E strictly outside, at least max(0,a+b−1−I−E−min(I,E)) ordinary lines join the two rows. The second bound allows every other mark to lie anywhere off the two rows. A paper corollary covers three occupied parallel rows with one additional mark. See the [parallel-line proof](discovery/parallel-lines/PROOF.md).

The six-point example in the proof gives zero from every choice of parallel rows even though all fifteen chords are ordinary. A step that forces a positive count under the no-ordinary-line hypothesis is open. The discovery context received earlier proof summaries. Registrations and exposure are recorded in [the initial entry](discovery/parallel-lines/REGISTER.md). Independent historical and originality review remain open.

---

# Active research handoff

The unrestricted ordinary-line target remains open. The restart has two verified results for a specified base line. Both use elementary coordinate incidence and finite counting. The first guarantees an ordinary line through an exterior point when the base is sufficiently large. The second bounds the number of pairs outside the base if the configuration has no ordinary line.

| ID | Lean result | Scope |
|---|---|---|
| R1 | `HistoricalMath.ordinarySpoke` | Ordinary-line existence through a specified exterior point. The numerical lower bound on the number of ordinary spokes remains a paper result. |
| R2 | `HistoricalMath.outsidePairBudget` | For k marks on the base and M outside it, kM≤M(M−1) when M is even, and k(M+3)≤M(M−1) when M is odd, assuming no ordinary line. Lean derives group sizes and pair uniqueness from the geometric input. |

**Restart verification.** [a2854b06ce715e3fbd325c64358d989f4fb870bc](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/commit/a2854b06ce715e3fbd325c64358d989f4fb870bc) passed [run 46318921713](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46318921713). The build and dependency and axiom audits succeeded for five named declarations. No compiler error remains at this source. Two failed R2 translations and their repairs are recorded in [VERIFICATION.md](VERIFICATION.md).

**Original restart handoff.** The highest-priority next step is an independent construction in a fresh discovery context. Use only the active snapshot and its rules. Register the construction and its mathematical inputs before developing it; retain failures and counterexamples in the research log. Leave the earlier investigation and unrestricted comparison materials with the auditor. R1 and R2 have documented inputs. Independent historical review and originality assessment remain open.
