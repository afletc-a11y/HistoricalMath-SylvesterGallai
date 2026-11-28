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

## Entry 3 · Replace the sweep with a scalar polynomial
N005. With distinct real abscissas x_i, form f_i(t)=x_i t−y_i and D_i(t)=∏_{j≠i}(f_i(t)−f_j(t)). At the crossing of a k-point line D_i has multiplicity k−1. If all k are odd, the sign of D_i away from roots is fixed and equals sign ∏_{j≠i}(x_i−x_j). On a single occupied line these signs alternate in abscissa order because the factors from outside the line have identical signs sufficiently near its crossing. Dependencies H001–H003, N002. Class: construction in this run / high on derivation / informal. Polynomial discriminant and partial-derivative structure are classical. Structural relationship to the parity sweep N004 is explicit.
N006. Weight an odd line of size 2r+1 by r. Comparing like/unlike pairs gives Σr=(n−1)/2 for odd n. Total pair counting gives Σr(2r+1)=n(n−1)/2. Positivity forces k=n for every line. Dependencies N004, N005, H003. Informally established; priority and similarity to existing arguments unverified.

## Entry 4 · Signed slopes at a point, before evaluation
N007. Introduce the slope s_ij=(y_i−y_j)/(x_i−x_j) after making the abscissas distinct, and attach a scalar to a direction class at point i by summing a_ij=1/(x_i−x_j). Dependencies H001, H002 and N001. Motivation: under the hypothesis that each local slope occurs at least twice, combine local relations by summing over endpoints. Signed denominators may cancel or create a strict quadratic inequality. Experimental direction, low confidence, no priority claim.
