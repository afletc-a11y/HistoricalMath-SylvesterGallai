# Active provenance

| ID | Mathematical input or role |
|---|---|
| H001 | Cartesian coordinates, line equations and arithmetic. Descartes, *La Géométrie* (1637), documents the coordinate method. Main.lean proves the specific uniqueness identities. |
| H003 | Elementary finite counting, parity, grouping and finite injection. PROOF.md derives the two counts. Earliest attribution unassigned. |
| R1 | Former N014. Distinct nonordinary spokes from a specified exterior point need distinct extra marks. Documented inputs H001 and H003. |
| R2 | Former N017. For each specified base mark partition outsiders according to their joining line. Each outside pair occurs at most once across the partitions. Documented inputs H001, H003 and the incidence argument of R1. |
| I001 | Pinned Lean and Mathlib, ordinary logic and arithmetic tactics, GitHub Actions and kernel auditing. Modern verification infrastructure. |

R1 and R2 were written before the unrestricted audit. Their inclusion follows inspection of the actual proofs. Earliest occurrence and independent historical certification are open.

R2 Lean translation: the coordinate test for three incident points is a routine expansion of the line equation. The determinant identity for three points on a line reuses elementary algebra from the earlier project. R2 counts ordered pairs, so its two sides are already doubled and need no division. Finite summation by fibers implements grouping.
