# Mathematical provenance register
Opened before derivations on 28 November 2026. Historical entries date a sufficient available source where possible, not necessarily the first discovery. N labels describe this run, not literature priority.

| ID | Initial content and purpose | Dependencies | Class / initial confidence / initial status | Originality and historical question |
|---|---|---|---|---|
| H001 | Ordered real arithmetic, Cartesian coordinates, the determinant test for alignment. Translate the question into algebra. | Elementary logic and arithmetic | Historical / high / standard | Classical analytic geometry. Verify a period source. |
| H002 | Polynomial arithmetic, factorization over listed roots, formal derivatives and local orders. Probe coincidences. | H001 | Historical / high / standard | Classical algebra. Verify a period source. |
| H003 | Finite counting, summation and elementary order. Aggregate local identities. | Elementary arithmetic | Historical / high / standard | Elementary; no priority claimed. |
| N001 | Explore polynomial interpolation on occupied lines. | H001–H003 | Exploratory / low / unverified | Possible overlap with classical interpolation methods. |
| N002 | Explore scalar identities about coinciding moving ordinates. | H001–H003 | Exploratory / low / unverified | Permutation-sweep proofs are a contamination risk. |
| N003 | Explore polars of a product of linear forms at multiple intersections. | H001–H003 | Exploratory / low / unverified | Differentiation itself is historical; a global obstruction needs proof. |
| Q001, Q002 | Distance descent; projective arrangement face counting. Recognized proof architectures excluded at the outset. | — | Prohibited here / high / excluded | No unrestricted literature lookup. |
| I001 | Lean kernel and compiler, source-control/build tools, plain arithmetic computation. Verification infrastructure. | None as mathematical assumptions | Modern infrastructure / high / availability under test | Automation limited to routine algebra and logic. |

## Entry 2 · A parity obstruction to test

N004. Color the initial ordered list of moving ordinates alternately, keeping labels fixed. Reversal of an odd consecutive block preserves the alternation. Count pairs of unlike and like colors within each crossing block. Purpose: test the omission of all even multiplicities, then investigate what information is lost at an even block of size at least four. Dependencies H001, H003 and N002. Classification: experiment construction, provisional; close to allowable-sequence arguments, merits independent review. Confidence moderate; no historical priority claim.
