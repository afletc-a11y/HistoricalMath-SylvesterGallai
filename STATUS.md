# Experiment status · 29 November 2026

The experiment reaches **20 points**. The unrestricted theorem remains open here. The latest successful source recorded in this handoff is [8b5b1ed446482e5e3f96fd26747d9c60b70e5fa4](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/commit/8b5b1ed446482e5e3f96fd26747d9c60b70e5fa4), [run 46251482145](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46251482145).

| Result | Scope |
|---|---|
| Through 17 | Paper proofs. Lean checks the normalized singleton for seventeen; §12 also gives a shorter congruence argument. |
| 18 and 19 | Paper reductions and exhaustive JavaScript checks. At nineteen, 72 abstract assignments survived pair partitioning and zero survived the necessary projection orders. |
| 20 | Paper rich-line bound reduces to at most four points per line. Lean verifies the full geometric mod-three theorem used after that reduction. There are 190 pairs at twenty. |
| Arbitrary sizes | A putative ordinary-free set with a k-point line must satisfy n≥3k+k H_⌊k/2⌋−1. The result covers arbitrary noncollinear subsets of a cubic or a union of five lines. The two-class pair count gives a quadratic lower bound when each class has no collinear triple. |

**First open size.** At 21, only a four-point base with an octagonal outsider hull remains, with nine finite nonvertices and four marked directions. An unsupported ninth edge excludes a nonagon. At most one of the nine nonvertices can be on an edge, for every choice of four-point base. The zero- and one-boundary cases remain. No marked point can belong to more than four four-point lines. Two fully paired hull directions force central symmetry. The priority is to apply these simultaneous restrictions to the remaining cases. The general difficulty remains unbounded sets having only small lines. See [continuation §§12–17](CONTINUATION.md) for proofs.

The full finite search and the geometric reductions motivating it have no Lean certificate. Formal proofs of the pair partition and the actual mod-three line-existence result are in [PairCount.lean](SylvesterGallai/PairCount.lean). The end-to-end geometric two-class bound and the six-level separation lemma passed along with the other 25 audited declarations. There are no open Lean errors at the verified source. All formal runs use the pinned remote workflow. Historical provenance of the overall architectures and independent review of the research arguments remain outstanding. Earlier attempts, failures and originality risks remain in the chronological research log and provenance ledger.
