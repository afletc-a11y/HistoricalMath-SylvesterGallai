# Remote verification record

The assistant did not execute Lean locally. Lean 4.19.0 is pinned by lean-toolchain; Mathlib v4.19.0 is pinned to c44e0c8ee63ca166450922a373c7409c5d26b00b. The manifest includes the upstream transitive revisions. GitHub Actions builds the package and invokes the audit command on the checked constants.

| Commit | Run | Result | Coverage |
|---|---|---|---|
| 00edf62d6aeee3edcc48365b0a4476bf97e53fdf | [46130139129](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130139129) | Build and audit succeeded | HistoricalMath.oddBlockExcess (N004) and HistoricalMath.properBlockDeficit (N006), both using propext and Quot.sound. Target was a definition. |
| a3ff333b5371dc18e8f7178932937159347f1d5d | [46130559158](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130559158) | Build failed, audit skipped | Finset.mul_sum was outside the imported modules. Add the pinned Mathlib finite-sum distributivity module. |
| 392139d705909fc80d4ceedd4233c78895323174 | [46130675415](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130675415) | Build and audit succeeded | The five arithmetic and finite-sum results in Constructions.lean, including saturation and oddLineObstruction. |
| 07fc293bcdac79cada8c783944b9a0c17059c8d7 | [46130929776](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46130929776) | Build failed, audit skipped | Two determinant signs in level_zero_on_spoke were reversed. A local contradiction tactic also failed to retain its named assumption. The repair uses explicit zero-product cases. |
