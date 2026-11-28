# Remote verification record

The assistant did not execute Lean locally. Lean 4.19.0 is pinned by lean-toolchain; Mathlib v4.19.0 is pinned to c44e0c8ee63ca166450922a373c7409c5d26b00b. The manifest includes the upstream transitive revisions. GitHub Actions builds the package and invokes the audit command on the checked constants.

| Commit | Run | Result | Coverage |
|---|---|---|---|
| 00edf62d6aeee3edcc48365b0a4476bf97e53fdf | [46130139129](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130139129) | Build and audit succeeded | HistoricalMath.oddBlockExcess (N004) and HistoricalMath.properBlockDeficit (N006), both using propext and Quot.sound. Target was a definition. |
| a3ff333b5371dc18e8f7178932937159347f1d5d | [46130559158](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130559158) | Build failed, audit skipped | Finset.mul_sum was outside the imported modules. Add the pinned Mathlib finite-sum distributivity module. |
| 392139d705909fc80d4ceedd4233c78895323174 | [46130675415](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130675415) | Build and audit succeeded | The five arithmetic and finite-sum results in Constructions.lean, including saturation and oddLineObstruction. |
| 07fc293bcdac79cada8c783944b9a0c17059c8d7 | [46130929776](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130929776) | Build failed, audit skipped | Two determinant signs in level_zero_on_spoke were reversed. A local contradiction tactic also failed to retain its named assumption. The repair uses explicit zero-product cases. |
| 482d6feb7d2262c1dccad25c3e9b9d297ecfd327 | [46131085699](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46131085699) | Build and audit succeeded | All previous results and end-to-end ordinarySpoke geometry. [Run artifact](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46131085699/artifacts/15257830975). |
| 566d415275248b80052a784a88f13eb89108d95e | [46131334473](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46131334473) | Build and audit succeeded | All ten declarations below, including the new numerical hullChordCapacity result. [Run artifact](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46131334473/artifacts/15257561876). |

## Final run, by declaration

Every row below refers to commit 566d415275248b80052a784a88f13eb89108d95e, workflow run 46131334473, job 140936915261. Each declaration built successfully and received both the closure traversal and the axiom audit. A denotes propext and Quot.sound. B denotes propext, Classical.choice and Quot.sound. The counts are the names printed under each declaration by the closure command in this job.

| Fully qualified Lean declaration | Provenance | Axioms | Closure names | Mathematical coverage |
|---|---|---|---:|---|
| HistoricalMath.oddBlockExcess | N004 | A | 1,102 | Odd-size scalar pair difference. |
| HistoricalMath.properBlockDeficit | N006 | A | 1,374 | Strict deficit of a proper odd block. |
| HistoricalMath.saturation | H003,N011 | B | 1,507 | Equality case of a finite positive-weight sum. |
| HistoricalMath.oddLineObstruction | N006 | B | 1,509 | Contradiction given the two geometric pair totals as hypotheses. |
| HistoricalMath.evenBlockExcess | N004,N011 | A | 1,102 | Even-size scalar pair difference. |
| HistoricalMath.on_iff_level | H001 | B | 4,535 | Affine level-set equation. |
| HistoricalMath.on_through | H001,N014 | B | 4,802 | Coordinate determinant describes the joining line. |
| HistoricalMath.level_zero_on_spoke | H001,N014 | B | 4,989 | An affine form vanishing at two distinct points on a spoke also vanishes at its apex. |
| HistoricalMath.ordinarySpoke | H001,H003,N014 | B | 5,546 | Geometric existence and exact incidences for an arbitrary rich line and exterior point. |
| HistoricalMath.hullChordCapacity | H003,N023 | B | 1,612 | Algebraic implication from two hull counting inequalities to 4k≤n+1. |

### Observed output

```text
Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release)
Build completed successfully.
'HistoricalMath.ordinarySpoke' depends on axioms: [propext, Classical.choice, Quot.sound]
'HistoricalMath.hullChordCapacity' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Both the build and the separate audit command exited successfully. The run artifact contains toolchain.log, build.log and audit.log. The command logs were also inspected for the actual axiom lines and declaration lists. For each closure, the audit would fail on an unexpected axiom. An axiom report is not an audit of originality. The fixed-sign construction, the hull/chord geometric inequalities, the perfect-center argument and the size-15 corollary have human proofs only. There is no outstanding compiler error at the verified source revision. No admitted declarations or custom axioms were added.

### Reproducibility

Use the pinned files in the repository. The maintained workflow sets up Lean using the pinned official lean-action, obtains Mathlib's compiled cache, runs `lake build`, and then runs `lake env lean SylvesterGallai/Audit.lean`. The explicit lock file pins Mathlib and its transitive packages. Verification runs trigger on Lean and configuration changes; documentation-only commits preserve the verified code without consuming another CI run.

Timestamp-stripped copies of the final job’s build output and full declaration/axiom output are also retained under [verification/566d415](verification/566d415/) for durable review after the Actions artifact expires.
