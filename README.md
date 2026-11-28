# Historically constrained mathematical discovery · Experiment 001

**Target.** Every finite noncollinear real point set determines an ordinary line, meaning one containing exactly two marked points. The cutoff for imported mathematics is 31 December 1895.

**Outcome.** This investigation proves the target on paper for every set of at most **15 points**, and more generally when some line contains k≥3 points and n≤4k−1. It gives a separate end-to-end Lean proof for a base containing at least half the points. The unrestricted theorem was not proved in this experiment. Literature originality and cutoff admissibility of the proof architecture await independent review.

The paper argument colors moving ordinates to force an even line. A different construction sends a chosen line to infinity and counts first supporting edges, then vertex chords, of the polygon formed by the remaining points. The limiting equality would require two different centers of the same opposite-vertex chords. The proof treats coincident directions, points on a hull edge and an apex lying in the configuration explicitly.

| Submission section | File |
|---|---|
| 1. Executive summary | This page and [current status](STATUS.md) |
| 2. Informal and formal theorem statements | [Proof §2](PROOF.md) and [Foundations.lean](SylvesterGallai/Foundations.lean) |
| 3. Human proofs, including scope of the partial result | [PROOF.md](PROOF.md) |
| 4. Constructions and lemmas | [PROOF.md, parts A–I](PROOF.md) |
| 5. Provenance and cutoff sourcing | [PROVENANCE.md](PROVENANCE.md) |
| 6. Mathematical and Lean dependencies | [DEPENDENCIES.md](DEPENDENCIES.md) |
| 7. Research log and counterexamples | [RESEARCH_LOG.md](RESEARCH_LOG.md) |
| 8. Lean source and reproducible project | [Source](SylvesterGallai/), [Lake configuration](lakefile.toml), [lock file](lake-manifest.json), [toolchain](lean-toolchain), [workflow](.github/workflows/lean.yml) |
| 9. Remote builds, failures, dependency closures and axioms | [VERIFICATION.md](VERIFICATION.md) |
| 10. Structural originality and contamination risks | [NOVELTY.md](NOVELTY.md) |
| 11. Generalizations | [PROOF.md](PROOF.md), especially D, F, G and H |
| 12. Outstanding cases and handoff | [STATUS.md](STATUS.md) |

[Latest verified mathematical source and run](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46131334473). Exact declaration status and SHA appear in the verification record.
