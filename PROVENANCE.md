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

## Entry 5 · A single exceptional direction
N008. Allow arbitrary multiplicities on vertical lines, require every other determined line to have odd size. In D_i(t) a vertical neighbor contributes a nonzero constant, causing no sign change. At a sufficiently large common t each vertical fiber occupies consecutive positions. Thus each vertical fiber also alternates. Compare the excess on a k-point alternating line (floor(k/2)) to its pair count. Dependencies H001–H003, N004–N006. Status: new extension under examination, priority unknown. This sign argument resembles sweeps, although the proposed certificate consists of explicit polynomials.
N009. If all even lines pass through a common point O outside the configuration, choose a line through O missing S and use it as the line at infinity; the exceptional lines become parallel. If O belongs to S, delete O first. Nontrivial dependencies: incidence preservation under central/projective coordinates, to be derived explicitly. Classification: proposed extension / moderate / unverified on entry.
N010. Explore N007 by summing signed reciprocals over a single occupied line; reversing an ordered pair changes the sign, while multiplication by the abscissa yields a fixed positive contribution per unordered pair. Status: trial; pairwise cancellation independent of line size is an anticipated limitation.

## Entry 6 · Alternating incidence coloring and a possible order obstruction
N011. A two-coloring is alternating when adjacent selected points on every determined line have opposite colors. With balanced global counts, the pair-count equality forces every line to attain the largest feasible pair-count-to-excess ratio. For even n the extremal possibilities include n−1 collinear points plus one outsider; that outsider makes ordinary 2-point lines, whose ratio rules out equality if n≥4. Dependencies H001,H003,N004,N008. Seek an explicit obstruction certificate.
N012. Explore constraints on the signs of local rational interpolation weights by multiplying endpoint weights of neighbors on an occupied line. Antisymmetric denominator cancellations alone are universal. Introduce an unweighted squared imbalance of signs on each line and ask whether general arrangements admit color seams whose pair-count deficits force a line of size two. Classification: exploratory / low / open.

N009 boundary correction: if the center is marked, its deletion can destroy noncollinearity. The three-plus-one example in Entry 7 realizes this exception. In that case every spoke is ordinary; no stronger blanket nonconcurrence assertion is made.

## Entry 8 · A two-direction parity certificate
N013. For a chart with one exempt direction, encode each point by (−1) to the power of the number of points whose moving ordinate is greater at one regular parameter. A crossing of k lines toggles the sign of each participant by (−1)^(k−1). For the general case put one correction factor per incident even line at a finite crossing. Distinct exceptional directions can give incompatible corrections. Dependencies H001,H002,N005,N008. Aim: determine an explicit measure of that defect and whether it can close the target. Newly introduced, overlap with N002 is substantial; no claim of novelty.

## Entry 9 · Count the spokes of a heavily occupied line
N014. For a determined line L with k marked points and a fixed marked P outside L, the k spokes from P through those points are distinct. Every nonordinary spoke needs a further point off L other than P, and no two spokes can use the same extra point. This yields at least k−(n−k−1) ordinary lines through P when the difference is positive. Dependencies H001, H003. Elementary counting construction / high / informal; no priority claimed. Implement the existence threshold as a genuine theorem about coordinate point sets.
N015. Under the hypothesis of no ordinary line, N014 bounds every k by (n−1)/2; N006 forces an even k≥4. The first outstanding small case is n=9. Test the local parity and incidence counts there separately. Dependencies N006,N014,H003. Preliminary, newly introduced in this run, no priority claim.

## Entry 10 · The nine-point test gives a third-stage counting argument
N016. In an ordinary-free configuration of size 9 or 10 all determined lines have size 3 or 4, by N014. Take three nonconcurrent even lines (N009). Their union contains ≥9 marked points, and for n=9 the only possible pattern is their three marked pairwise intersections plus two further points on each side. Use the pointwise equation 2a(P)+3b(P)=n−1 for the numbers of incident triple and quadruple lines. For n=10 it forces b(P) odd. Counting off a fixed four-point line and its perfect or near-perfect spoke matchings may distinguish the remaining configurations. Newly introduced finite case argument, depends on N006,N009,N014,H003; status under investigation, provenance uncertain.

N016 established informally for both sizes; see PROOF.md E. In particular the pencil obstruction is essential to the stated ten-point argument. No classification of small incidence geometries was imported.

## Entry 12 · A general disjoint-pairs bound
N017. Count all pairs of exterior points used together on a spoke of a base line of size k. If M=n−k, each base point partitions the M outsiders into groups on its spokes, each of size ≥2 in an ordinary-free set. Groups based at different base points cannot consume the same pair of outsiders. Now M odd forces a group of at least three in every partition. This is a potential strict improvement on N014 and may also handle n=11. Dependencies H001,H003,N014. Preliminary status on entry, no priority claim.
