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

## Continuation verification through the pair congruence

| Revision and remote run | Observed scope |
|---|---|
| d0bd2056329d291fa1b8c1e6c3f128388e783ec0 · [46132689318](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46132689318) | Normalized octagon and deficit declarations passed. |
| b8c7cb84cec8f64bef7dbdc47de45388cd544c86 · [46171926539](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46171926539) | Reciprocal-weight declarations passed. Both eighteen-point traversals reached 1,944 fully covered assignments and zero compatible assignments. |
| afe6dfdec584ae5014be8faf149151c756650911 · [46172192840](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46172192840) | Nineteen-point pair partitions produced 72 abstractly feasible assignments. |
| 9d0738bd1acb59016daaf13dc659a5c431b06739 · [46172454003](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46172454003) | Two-class conditional integer identity passed. |
| d145ae65645c09a6539bf8de5bc25af875e82687 · [46172715926](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46172715926) | Eighteen Lean declarations passed. All 72 nineteen-point candidates failed projection order. Finite searches use separate JavaScript computations. [Artifact](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46172715926/artifacts/15274731258). |
| b6cf0d8d9ce134a74bce93143db70da26d2da1b8 · [46249733070](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46249733070) | Complete project build and audit passed, including the geometric pair partition and mod-three theorem. Both finite searches reproduced their results. |

For each addition below the prefix is HistoricalMath. All eight Octagon declarations were audited at d145ae65645c09a6539bf8de5bc25af875e82687 with [propext, Classical.choice, Quot.sound]. They are octagonOthers_avoid, octagonSingleton (N031), shortDiagonalBudget, sixteenCapacityImpossible, seventeenCapacityEquality (N028–N030), finiteWitnessWeight, harmonicDemand (N036), and twoClassOrdinaryIdentity (N045). The first two concern the normalized coordinates; the corresponding real-plane reductions are on paper.

Run 46249733070, job 141304997986, checked on_line_iff_area, pairTrace_eq_base, pair_has_line, ordinary_of_card_two, geometricPairCount, choose_two_not_dvd_three and ordinary_of_mod_three_of_atMostFour (H001,H003,N050). All except choose_two_not_dvd_three reported [propext, Classical.choice, Quot.sound]; that arithmetic lemma reported [propext, Quot.sound]. The last declaration starts with an actual finite set of real coordinate points, its size residue, and an actual line occupancy bound, and returns a line with the project's Ordinary predicate. No pair-count identity is assumed by its caller. The geometric proof of the four-point cap at twenty remains informal.

The first geometric two-class build at cb5dedae7ad85b504c5fa31e57a99bbb4840a400 failed in [run 46250430765](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46250430765). Two finite-union membership goals remained after simplification. The repair supplies the left and right disjunction injections explicitly. The same revision cycle adds a real-coordinate separation lemma for the boundary-witness argument.

The corrected source d91d9139c3f776e5289dc6ee761d17237b7bd3ad passed [run 46250716508](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46250716508), job 141308093636. The project build, the separate closure and axiom audit, and both finite searches passed. The full closure and axiom output is archived in [verification/d91d913/audit.log](verification/d91d913/audit.log). The [build and search summary](verification/d91d913/build-and-search.log) contains the observed results. This run covers 28 named declarations. The three additions all use `[propext, Classical.choice, Quot.sound]`.

| Lean declaration | Provenance | Checked mathematical scope |
|---|---|---|
| HistoricalMath.geometricPairCountOn | H001,H003,N050,N056 | Counts pairs of a subset by its intersections with the actual line traces of its ambient set. |
| HistoricalMath.ordinaryCount_twoClasses | N044,N045,N056 | Counts the distinct ordinary lines of two disjoint finite coordinate sets with at most two points of each class on every line. No line-pair total is an input. |
| HistoricalMath.missingLevel_unique | N057 | In the closed unit square away from its center, at most one of six specified levels is hit when c>1. The derivation of the octagon and its list of singleton lines remains a paper proof. |

Historical admissibility and originality of the full arguments await independent assessment.

Commit 8b5b1ed446482e5e3f96fd26747d9c60b70e5fa4 passed [run 46251482145](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46251482145), job 141310465809. The build and all 28 axiom and dependency audits passed. The names, axioms, and provenance for the unchanged Lean declarations are recorded above at d91d913. The separate JavaScript searches at 21 points found zero compatible assignments for both e=3 and e=2. The job checked 108,864 and 5,761,112 fully covered assignments respectively; at e=3, 16,688 passed the preliminary projection-level test. [Observed build, axiom and search output](verification/8b5b1ed/build-and-search.log). Geometric reduction and search completeness are paper arguments (N058–N059).
