# 12. Experiment status and handoff

**Partial outcome, 28 November 2026.** The general ordinary-line theorem remains open in this experiment. The strongest human argument proves it for every noncollinear set of at most fifteen points and for arbitrary n with a k-point base, k≥3 and n≤4k−1. The geometry giving that bound has not been verified in Lean.

**Latest verified source:** [566d415275248b80052a784a88f13eb89108d95e](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/commit/566d415275248b80052a784a88f13eb89108d95e). [GitHub Actions run 46131334473](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46131334473) completed successfully. The record following this source revision changes research documentation only.

## Established results

- **Human proof.** An even determined line exists. The even lines cannot all be parallel. If all pass through one marked point in a noncollinear configuration, all the remaining points are collinear. An unmarked common center is impossible.
- **Human proof.** For each base, count its exterior hull's supporting edges and vertex chords. In an ordinary-free configuration a k-point base with k≥3 would require n≥4k. A perfect interior center for an even convex polygon is unique if it exists. Full proof and degeneracies are in PROOF.md A–I.
- **Lean.** The unrestricted point set and ordinary-line predicate are defined. An end-to-end geometric theorem gives an ordinary line through every exterior point of a base when its population exceeds the number of other off-base witnesses (equivalently k≥ceil(n/2)). Nine other results cover coordinates, arithmetic, saturation and the numerical hull inequality. No compiler errors remain in these ten declarations.

## First unresolved case and priorities

1. At sixteen points a hypothetical ordinary-free set must have a four-point base and an eight-vertex exterior hull. The four base directions and four finite nonvertices must cover all 28 vertex pairs. Capacity is at most 29 with a perfect center and 28 without one. The budget alone does not yet contradict either case. Study constraints on which pairs can be covered simultaneously; do not treat a locally consistent count as a realization.
2. For unbounded n, a small, fixed k permits many finite blockers. A remedy must control how the same blockers participate when the base changes, or develop a different historically admissible invariant. A proof for sixteen alone would leave this issue.
3. For Lean, the next geometric milestone is deriving the pair totals of oddLineObstruction from the point set and derivative coloring. The separate polygon route needs formal supporting-edge and chord counting, with its incidence correspondence.
4. Independent auditors should compare the polynomial sign method with sweep/parity proofs and the hull method with earlier tangent, chord and direction arguments. Exact priority for these architectures is unknown. Independent human review of the paper results is outstanding.

## Superseded or failed routes

The reciprocal weights collapse to universal pair counts. Extending a fixed alternating coloring fails even on a square. A dual-degree argument changed the hypothesis. Formal build failures and the corrections remain in VERIFICATION.md and Git history. The two recognized conventional proof routes remained excluded. No modern solutions of the target were consulted.
