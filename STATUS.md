# Experiment status · 29 November 2026

The experiment reaches **20 points**. The unrestricted theorem remains open here. The latest successful source recorded in this handoff is [b6cf0d8d9ce134a74bce93143db70da26d2da1b8](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/commit/b6cf0d8d9ce134a74bce93143db70da26d2da1b8), [run 46249733070](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46249733070).

| Result | Scope |
|---|---|
| Through 17 | Paper proofs. Lean checks the normalized singleton for seventeen; §12 also gives a shorter congruence argument. |
| 18 and 19 | Paper reductions and exhaustive JavaScript checks. At nineteen, 72 abstract assignments survived pair partitioning and zero survived the necessary projection orders. |
| 20 | Paper rich-line bound reduces to at most four points per line. Lean verifies the full geometric mod-three theorem used after that reduction. There are 190 pairs at twenty. |
| Arbitrary sizes | A putative ordinary-free set with a k-point line must satisfy n≥3k+k H_⌊k/2⌋−1. The result covers arbitrary noncollinear subsets of a cubic or a union of five lines. The two-class pair count gives a quadratic lower bound when each class has no collinear triple. |

**First open size.** At 21, only a four-point base with an octagonal outsider hull remains, with nine finite nonvertices and four marked directions. An unsupported ninth edge excludes a nonagon. The earlier finite enumerations do not handle the possible six residual witnesses at a vertex. The general difficulty remains unbounded sets having only small lines. See [continuation §§12–14](CONTINUATION.md) for proofs.

The full finite search and the geometric reductions motivating it have no Lean certificate. Formal proofs of the pair partition and the actual mod-three line-existence result are in [PairCount.lean](SylvesterGallai/PairCount.lean). A stronger formal two-class result is under remote verification. All formal runs use the pinned remote workflow. Historical provenance of the overall architectures and independent review of the research arguments remain outstanding. Earlier attempts, failures and originality risks remain in the chronological research log and provenance ledger.
