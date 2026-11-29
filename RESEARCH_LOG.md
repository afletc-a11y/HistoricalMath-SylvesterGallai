# Research log | 28 November 2026

## Entry 1 · Opening register, before any derivation
The target is an ordinary straight line in a finite noncollinear real point set. No target literature will be opened. A bibliographic lookup confined to the imported ingredients is allowed. Names N designate items introduced into this run, with no claim of priority.

| Route registered | Plausibility | Admissibility and distinctness | Possible yield / principal risk |
|---|---|---|---|
| N001. Compare scalar interpolation identities for the restrictions of polynomials to the occupied lines. | Medium | Root identities and ordered real numbers are period-compatible. | Weighted identities on incidences. Local identities may have no useful global sign. |
| N002. Encode the points by moving affine ordinates and track scalar quantities at multiple coincidences. | Medium | Changing coordinates is elementary. A sequence of permutations as a ready-made proof technique would be suspect. | Look for an algebraic obstruction to the absence of double coincidences. Risk of reconstructing a modern sweep. |
| N003. Use classical polar curves or directional derivatives of products of lines, examining multiplicity at a crossing. | Medium | Polynomial differentiation and multiplicity are period-compatible. Any global theorem would need a separate provenance check. | Real-rootedness may give more than a multiplicity count. Risk that the degree count ignores real order. |
| Q001. Minimize positive distance of a point from a determined line. Q002. Count faces of the projective dual line arrangement. | High | I recognize both architectures from later proofs of this theorem. Excluded. | Control routes only. No proof by either route will be submitted. |

## Initial formalization decision
Use an explicit coordinate formulation with nonzero line normal. Test the compiler independently of the mathematical search. An unexecuted source file will never be called verified.

## Entry 2 · A test case from the moving ordinates
An odd-length block reverses positions of the same parity. With alternating initial colors, such a block of length 2r+1 contains r(r+1) unlike pairs and r² like pairs. The excess is r. Compare the sum of these excesses with the excess over the full list. Even blocks of size at least four obstruct the direct induction on alternation. Treat the sweep as suspect until its structural provenance is cleared.

## Entry 3 · Global consequence of the odd-block calculation
At a fixed point, all other points are partitioned by incident lines. If every occupied line has odd size then n is odd. A sign given by the derivative of the product of the moving ordinates supplies a fixed alternating coloring at each coincidence without tracking a permutation history. For n=2m+1 the total excess of unlike over like pairs is m. Counting all pairs gives Σ r(2r+1)=nm, while Σr=m. Every occupied line would therefore have to contain all n points. This proves existence of an even line, including for configurations with arbitrary odd multiplicities. It leaves even sizes four and above.

## Entry 4 · Return to interpolation
Investigate rational functions of the pair slopes weighted by reciprocal abscissa differences, and signed moment relations that might detect double incidences even in the presence of four-point lines. The independent obstruction from Entry 3 is retained. The initial remote build and arithmetic axiom audit succeeded on commit 00edf62d6aeee3edcc48365b0a4476bf97e53fdf, run 46130139129.

## Entry 5 · Lines of mixed multiplicity
Restrict the even lines to a single exceptional direction and permit arbitrary sizes there. Within a vertical column the factors of D_i from its neighbors are constants; large evaluation parameters put each column in one contiguous block. This lets the fixed coloring alternate on the exceptional lines too. More generally a projective change of chart can handle a pencil through a point outside S. Inspect equality for even n carefully: the largest possible coefficient is n−1 for a proper odd block of size n−1, but a proper even block has coefficient at most n−3. Formalize a finite weighted pair-counting obstruction now.

## Entry 6 · Equality cases and the status of the rational weights
For k alternately colored points the pair excess is floor(k/2). Divide the pair count by this: k for odd k and k−1 for even k. Comparing with the ratio for the whole balanced color class shows any even proper line of an even n-set has a strictly smaller ratio, as does every proper line of an odd n-set. Local interpolation identity verified: for a finite abscissa list on a line, sum_i sum_{j≠i} 1/(x_i−x_j)=0, whereas weighting by x_i gives one per unordered pair. Distinct roots suffice, so neither identity detects double lines. Explore gauge dependence for more than one exceptional direction.

## Entry 7 · The center can be a point of S
The universal claim that even lines can never be concurrent is false. For three points on a line and one exterior point, all three even lines pass through the exterior point. After deleting the center the remaining configuration is collinear. The valid exception is a near-pencil, and its spokes give ordinary lines directly. This exception must be included in N009.

## Entry 8 · Correcting the derivative sign
For arbitrary multiplicities, divide the derivative polynomial at vertex i by one factor (t−t_L) at every incident finite even crossing. The quotient has only even-order real zeros, but the removed factor signs may vary along an occupied line. Compute the precise correction before attempting any global inequality.

## Entry 9 · A separate geometric result suitable for end-to-end checking
Fix an occupied base line and an exterior marked point. If every cross-line contains a third marked point, these witnesses are distinct and lie off the base. Record the quantitative inequality, and formalize its strict pigeonhole consequence for actual real coordinate points. This route gives a concrete infinite family of cases covering even configurations with many even directions.

## Entry 10 · Small-cardinality consequence
If an ordinary-free n≤10 set existed, it would have at least three nonconcurrent even lines of size ≥4. Their union has at least 9 marked points. At n=9 every marked point belongs to 0 or 2 four-point lines by the pointwise count. The three-line union at equality has six points currently incident with only one four-point line. Analyze whether extra four-point lines can cover those points without violating the pair partition.

## Entry 11 · Nine and ten settled
At nine, three four-point lines exhaust the set. Any other line has at most one point per side, so a fourth four-point line is impossible. A side point away from its two intersections must then lie on just one four-point line, in conflict with its local parity. At ten, a point on three four-point lines exhausts the set by its spokes and forces a concurrent pencil of even lines. Otherwise all points are on exactly one four-point line, incompatible with divisibility by four. Both arguments are detailed in PROOF.md.

## Entry 12 · Pair capacity outside a base
Each outside pair determines at most one base point. The sum of pair counts within the spoke groups at a base point is at least M/2 when M is even and (M+3)/2 when M is odd. Compare with the capacity M(M−1)/2; investigate a near-extremal base in an eleven-point set.

## Entry 13 · Excluding the equality case geometrically
At k=M−1 every direction is a perfect matching of the outsiders. In a chart where the k base points represent directions at infinity, the top and bottom supporting lines in each direction must each contain a matched pair. This needs 2k hull edges. A finite convex polygon on at most M outsiders has at most M edges. Treat an all-collinear outsider set separately: all outsider pairs then determine at most one base point. Completes the exclusion for k≥3. Now test 11-point sets whose remaining base size is at most four.

## Entry 14 · Remove the perfect-matching hypothesis
The two supporting pairs used in the equality case of the exterior-pair bound only require that each parallel fiber have size at least two. Hence in an ordinary-free configuration k marked points on a base force at least 2k outsiders. In particular k≤n/3. This strictly improves the rich-base threshold and closes n=11 using the existence of an even line. A sharper bound uses the number h of vertices of the transformed outsider hull. Examine how to verify the counting part and document projective invariance at infinity.

## Entry 15 · Outcomes and a regression example
N019 gives the uniform threshold 3k>n, since a finite outsider hull has at most n−k edges. This settles eleven points without a classification. A square supplies an explicit failure of the fixed coloring beyond the single-exceptional-direction case (PROOF.md). N013 records the exact sign correction but gives no inequality controlling it in general. N003 was explored concretely via ∂/∂z of F(t,z)=∏(z−f_i(t)); at z=f_i(t) it equals D_i by the product rule. This identifies the chosen branch derivative and its limitations. No multiplicity theorem for polar curves was invoked.

## Entry 16 · Adversarial checks before submission
Checked empty, singleton and collinear sets against the formulation; noncollinearity excludes all of them. Tested simultaneous crossings, vertical columns, marked pencil centers, degenerate outsider hulls, equality 3k=n, and edge counting with multiple marked points on one supporting segment. The rich-line threshold is strict in the hull argument. A positive formal witness cardinality bound and a formal proof of the full target are distinct goals. Read every reported remote failure, and log actual builds in VERIFICATION.md.

## Entry 18 · Convexity at equality
For n=12 with a four-point base, 2k=M=8. In an ordinary-free configuration every support in the new chart is a hull edge and all eight outsiders are vertices. A line between two outsider vertices contains no third outsider. Therefore every one of the 28 vertex pairs must have its direction among the four marked directions at infinity. Each direction accounts for at most four disjoint pairs, i.e. at most sixteen pairs altogether. This directly contradicts 28; the cyclic pairing N021 proposed in the ledger is unnecessary. The same argument excludes 3k=n for every k≥2: M=2k and k·M/2 < M(M−1)/2 for k>1. N021's proposed general pairing assumes every vertex really is paired; a polygon with collinear additional marks or unequal fibers cannot be substituted without checking. N020 is superseded before any classification is used.

## Entry 19 · The contribution of nonvertices
Equality in the edge budget was too restrictive. The pair capacity from the previous case survives when a chord runs through a nonvertex. A charger is a base direction or a finite nonvertex; its chords constitute a matching. Examine equality at n=4k−1 by looking at the cyclic order of vertex pairs through an interior charger. This could close sizes thirteen through fifteen without finite enumeration.

## Entry 20 · Equality: all interior witnesses would have to be the same center
The h(h−1)/2 chord bound forces h=2k at n=4k−1. All k−1 finite nonvertices must pair every vertex. A boundary nonvertex cannot do so; the only possible pair through it is on its boundary edge. For an interior nonvertex the pairs are opposite in cyclic boundary order because the half-turn on the rays has to be the shift by h/2. There cannot be two such centers. This settles n≤15 and gives a strict quantitative threshold for k≥3. The earlier equality line in PROOF.md G describes what that argument alone supplied. Part H strengthens it.

## Entry 21 · A limit on near-perfect finite matchings
In the eight-vertex case there are four directions and four finite nonvertices. With a unique possible perfect center, the capacity is 4·4+4+3·3=29, against 28 pairs. Thus there is at most one wasted incidence if a perfect center exists; without a center the capacity is exactly 28. This does not by itself produce an ordinary line. Hold this boundary as the first unresolved cardinality and retain the exact budget for a future audit.

## Entry 22 · Why swapping points and determined lines fails
Dualizing the points produces n lines, but dualizing all determined lines produces many additional marked points. The property “each pair of marked points has a third on its line” changes into a condition only on intersections of original lines. Applying the same rich-base bound to all dual vertices would require an ordinary-free hypothesis for every pair of these new vertices, which has not been shown. No dual-degree bound is used. Stop this route; it also approaches the excluded arrangement family.

## Continuation, entry 23 · Audit and the first new invariant
Re-read the checked-in handoff and the complete hull/chord proof at main 1da603f. The earlier capacity ignores how close the endpoints of a chord are around the hull. A chord skipping a single vertex can share an interior crossing with at most one other chord through the same marked point. Record N026 before counting these short chords. In parallel, inspect the equality cases for a direction pairing every hull vertex (N027), including the actual cyclic pairing.

## Continuation, entry 24 · Sixteen closes and seventeen has a rigid residue
At sixteen, the maximum capacity exceeds the 28 required pairs by at most one. A short-diagonal witness has reduced capacity, so all eight short diagonals would have to be carried by a single deficient witness. A finite one carries at most two; a direction carries at most three. Impossible. For seventeen, a nine-vertex hull is ruled out by the integral bound 36>8·4. The eight-vertex hull has at most four units of spare capacity. Each of the eight short diagonals costs at least half a unit; equality forces four finite witnesses each covering two crossing short diagonals, one perfect finite center and four perfect direction pairings. Examine these forced points on their own joining lines.

## Continuation, entry 25 · Coordinate check
All opposite edges are parallel and their endpoints lie on opposite rays about the same center. The ratios on consecutive rays must coincide. Following the cycle makes the ratio equal to its reciprocal, hence it is one. The polygon is centrally symmetric. Normalize two adjacent vertices to a coordinate basis and solve the remaining pairwise parallelism equations, retaining convexity and orientation conditions.

## Continuation, entry 26 · Coordinate obstruction at seventeen
Solving the parallelism identities gives b²−a²=1, with t=a+b∈(0,1). Direct substitution shows that the line through the short-diagonal intersection C in direction v₂−v₁ misses all eight vertices, the center and the other three short-diagonal intersections. The vertex determinants reduce to four nonzero expressions, with denominators 2t: (1−t²)/2, −(1−t)²/2, (1−t)(t²−t+2)/(2t), and (1−t)(t²+t+2)/(2t). This gives an ordinary line through the corresponding base point. Prepare a polynomial-coordinate version for Lean, retaining the projective and convex reduction as an explicit paper dependency.

## Continuation, entry 27 · Eighteen-point residual
At n=18 the earlier 4k bound forces maximal line size four, and the even-line lemma supplies a four-point base. The hull has 8 or 9 vertices. The nine-vertex case has 36 chords and nine witnesses, each carrying at most four. Equality would force every selected direction to pair eight of the nine vertices. The unpaired vertex still needs a finite marked partner along that direction, so the missing hull incidence is a new constraint beyond the chord total. The eight-vertex case has six finite nonvertices; its capacity is at most 35 versus 28 pairs and the short-diagonal bound leaves slack. Neither case is settled by the certificates currently proved.

## Continuation, entry 28 · Resolve one eighteen-point branch
The nine-vertex case has no capacity slack. Its five finite witnesses cover four chords each and hence no short diagonal. Each direction spends two of its four chords on boundary edges, leaving at most two short diagonals. Four directions cover at most eight of the nine short diagonals. This excludes the branch without a global theorem about the directions of short diagonals. The only remaining eighteen-point hull has eight vertices and six finite nonvertices.

## Continuation, entry 29 · Check complete parallelism and local degree constraints

The previous remote Lean build succeeded on d0bd205. Its octagon singleton theorem checks all thirteen finite points in the normalized chart. For eighteen points, record the opposite-edge pairing independently of whether each direction matches every vertex. The pointwise incidence equation is 2a+3b=17 for the numbers of three- and four-point lines through each point. Examine how these incidence conditions interact with missing projection levels in the octagon.

## Continuation, entry 30 · A uniform bound

The marked directions cover no short diagonal even when their pairings are incomplete. More generally the nesting order of their parallel chords bounds the sum of reciprocal boundary lengths. This suggests charging all short lengths at once, with a weight that a finite witness can supply only once. Develop the resulting bound for arbitrary k alongside the octagon proof.

## Continuation, entry 31 · Incidences omitted by the chord count

At eighteen points there are just three witnesses more than the seven required at each hull vertex. The ones unused by hull chords must either be absent or meet at that vertex on a single line. This condition links different witnesses and all four projections. Check combinatorial feasibility before claiming another cardinality.

## Continuation, entry 32 · An empty discrete relaxation at eighteen

An initial implementation eliminated every incidence pattern using only hull-chord coverage, finite concurrent chord order, parallel matchings, line multiplicity at most four and uniqueness of the line through two witnesses. No completion of the residual block system was necessary. Recheck against an implementation that changes pivot and candidate order; publish inclusion of true configurations in the search space as part of the proof.

## Continuation, entry 33 · The obstruction that changes at nineteen

The nine- and ten-vertex hulls fail by the short-diagonal and perfect-center counts. For an octagon the residual witnesses may split into two pairs at a vertex. The earlier rule placing all residual witnesses on one line cannot be carried forward. Test the possibility of pair disjointness while allowing all three partitions, and distinguish combinatorial completions from realizable point sets.

## Continuation, entry 34 · Seek applications independent of the size cutoff

A fixed-degree curve and a bounded cover by lines give separate ways to force a rich line or to bound the number of other points. Apply univariate division on a line to handle an arbitrary plane cubic, and use the pencil obstruction to handle an extra point off a cubic with no real line component. Compare the number of lines in a cover with the harmonic inequality.

## Continuation, entry 35 · A separate unbounded class without the sweep

On two sets with no collinear triples the formerly troublesome four-point case becomes rigid: a four-point line must split two/two. The ratio of cross-color to same-color pairs is exactly two on every possible ordinary-free line. Summation gives n(n−4)=−3(a−b)² for class sizes a,b. Handle n≤4 directly from noncollinearity. This obtains an ordinary line for any number of points satisfying the two-class assumption.

## Continuation, entry 36 · Quantitative two-color identity

Keeping the exceptional two-point lines in the color count gives an exact identity and a lower bound of [n(n−4)+3(a−b)²]/8 ordinary lines. This counts an unbounded family with a method independent of the sign coloring and convex chart. The grouping by actual geometric lines is a paper proof; the finite-sum algebra can be checked in Lean.

## Continuation, entry 37 · Count ordinary lines for a chosen base

The support deficit measures ordinary spokes; the weighted uncovered chords measure different ordinary lines. Their sum yields the explicit lower bound in §9. The degenerate outsider hull remains covered separately by Part G. A base with small k compared with n can have both deficits zero, so this method still lacks a contradiction for sparse configurations of unbounded size.

## Continuation, entry 38 · Seventy-two surviving nineteen-point assignments

On commit afe6dfd the exhaustive search visited 44,961,585 nodes, retained 882,032 completely chord-covered assignments, and found 72 assignments with a partition of all remaining witness pairs. These counts use labeled directions and the checker's canonical witness ordering. The 72 are not counts of real configurations or isomorphism classes. Next test the projection levels forced by the strict interior position of a finite witness on each of its recorded chords.

## Continuation, entry 39 · Stability of the two-color count

An occasional collinear triple in a color class can be charged explicitly. The factor six is attained by a monochromatic line of three points. Check whether random balanced coloring automatically attains the resulting criterion. In an abstract system with exactly three points on every determined line it gives equality, so a general proof by this route needs information beyond constant pair multiplicity.

## 29 November · Recover the nineteen-point outcome, then test arithmetic at twenty

Re-read the source and job 141064495023. The nineteen-point run on d145ae65645c09a6539bf8de5bc25af875e82687 left 72 assignments admitting abstract line partitions and zero admitting all four projection orders. The handoff still displayed the earlier fifteen-point result when this turn began. Register a pair-count congruence to check whether twenty requires a larger search at all.

## 29 November · From a cardinality to an unbounded line-cover class

The twenty-point pair congruence eliminates even the abstract three/four line populations. Now consider an arbitrary cover by five lines. Each base in that cover has at most eight outsider hull vertices, regardless of the total number of marks. This offers a separate route to a uniform bound in terms of the number of covering lines.

## 29 November · A less expensive branch at twenty-one

A four-point base is forced: k≥5 contradicts the harmonic inequality already at k=5. The short-diagonal bound leaves h=8 or 9. At h=9 at least five of eight finite witnesses must cover short diagonals, and can cover at most two chords each. This leaves at most two spare incidences above total demand. Test this branch separately. Do not apply the nine-vertex test to the eight-vertex case.

## 29 November · The ninth edge removes the last slack

The earlier short-diagonal budget allowed every finite nonshort witness four chords at h=9. One must be on the unsupported ninth hull edge. It supplies only one chord, and it cannot help with a short diagonal. This costs three units against only two spare. Thus h=9 fails universally in the twenty-one-point branch, with no enumeration. The strengthened inequality also applies to other h and k.

## 29 November · Move the color-class proof inside the Lean boundary

Run 46249733070 verified geometricPairCount and the actual ordinary-line conclusion for n≡2 mod 3 under the at-most-four cap. Reuse the pair map on subsets to derive the color totals of the two-class argument from coordinate incidences, rather than assuming them. This formal step applies at arbitrary sizes.

## 29 November · Boundary witnesses cannot cheaply repair the normalized octagon

For an octagon with four marked directions there is a difference between boundary and interior nonvertices: a boundary nonvertex yields zero new hull chords. At twenty-one, removing four of them would reproduce all the vertex-chord equalities from seventeen. Examine the forced core independently of whether its other pairs are covered by the added boundary points. The singleton lines through the center and the four short-diagonal crossings give a possible obstruction.

## 29 November · Per-direction level occupancy in the e=3 branch

For exactly three boundary marks, first cover the hull chords with the four directions and six interior marks. Insert boundary marks on three distinct edges. A projection can now be tested on its own by ordering the paired/unpaired hull levels and placing the nine finite witnesses on or between them. Full pairwise line grouping is unnecessary as a first test. Check correctness and actual survivor counts before extending the range of a theorem.

The separate-direction test allows assignments in the three-boundary-point case. A ray from a hull vertex supplies a second order check within each residual group: intersect the intervals allowed by the group's known chord segments. Apply it during the full pair partition, including the two possible size patterns for six residual labels.

The first complete three- and two-boundary searches found no residual grouping. Record a cross-base question: the boundary count e(L) is expressed by cyclic neighbors in the pencils through the four points on L. The resulting restriction should apply to every four-point base simultaneously. Verify both searches in CI before using the constraint as a certified computational outcome.

The direction tuples in the octagon search only use parallel matchings individually. Couple them before assigning the interior marks: form the four opposite-vertex midpoints and trace what a full direction does to consecutive differences. This can force central symmetry even when the center is unmarked.

Inspected job 141310465809. The two- and three-boundary branches have zero compatible residual groups. Applying their common e≤1 conclusion to every four-point base excludes a point incident to six four-point lines. The midpoint argument separately forces central symmetry whenever two different marked directions both pair all eight vertices.

For e=0 and e=1, a chord-only branch leaves many filled assignments that cannot supply even one companion for a residual direction. Use the level order to find where each such direction can enter a vertex's cone, then branch on the tighter of an unmet chord and a missing possible companion. Preserve the earlier checker as the final residual group test.

While the last octagon branches run, investigate the first five-point base independently. At n=22,h=10 equality in the coarse short-diagonal budget would require two distinct perfect finite witnesses. At n=23 seek a sharper demand using chord distances separately.

## Historical review checkpoint

N062–N063 were registered before the user supplied the external audit. Work on those branches was exploratory and no new remote verification result is claimed for them. The session then switched to an unrestricted literature assessment and read post-cutoff target proofs. Treat this context as exposed for future discovery. The new handoff records the method identifiers and affected results. The detailed comparisons belong to the auditor record.

At restart the previous results, including the late incomplete computational work, are preserved on the archive branch with an auditor-facing inventory. Only N014 and the previously written N017 are selected for the first active proof file. Their recorded mathematical dependencies are H001 and H003, with N014 also listed for N017.
