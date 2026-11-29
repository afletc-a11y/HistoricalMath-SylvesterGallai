# Ordinary lines through twenty points and restrictions at twenty-one

The paper arguments cover sizes through seventeen and size twenty. The cases of eighteen and nineteen use the finite calculations in §§5 and 10. Sections 6–7 and 11–13 also give results without a bound on set size.

## 1. A chord can have few companions through the same point

Suppose that a finite noncollinear set of n marked points has no ordinary line. Choose a base line containing k marked points and use the explicit chart in [PROOF.md, parts G–H](PROOF.md). The k base points become marked directions. Let h be the number of vertices of the convex hull of the other points and r=n−k−h the number of finite nonvertices. The collinear-outsider case already has an ordinary line. We know h≥2k, 2h≤n+1, and n≥4k if k≥3. Some determined line has positive even size, necessarily at least four.

Index the hull vertices cyclically. The distance d of a chord is the number of boundary edges on its shorter arc. Call the chords of distance two short diagonals. A finite nonvertex C on the line joining two vertices must lie on their segment. The hull meets that line in exactly the segment between those vertices, by extremality. If its distance is d, at most d vertex chords can pass through C. Each additional chord must meet the first in their relative interiors and must use a different vertex among the d−1 vertices on the shorter open arc. This includes the case of a point on a boundary edge, where d=1. In particular, a finite point on a short diagonal covers at most two chords altogether (N026).

For each marked direction the two supporting lines of the hull are both edges by part G. Any other pair of vertices in that direction has one endpoint on each of the open chains between those edges. Both boundary arcs between its endpoints contain two vertices from a supporting edge. **No marked direction covers a short diagonal** (N037).

When h=2k, the 2k supporting edges account for the whole boundary. Oriented counterclockwise, their directions occur in strictly cyclic order and occur in opposite pairs. The half-turn on the ordered edge directions is a fixed-point-free cyclic shift of order two, hence takes edge i to edge i+k (N034). Intermediate levels of a linear functional perpendicular to a marked direction increase strictly on each open chain from the lower support to the upper support. A pair must match equal levels across the chains. If the direction pairs all vertices, its matching is therefore the order-preserving bijection of the chains. For an edge with ends i,i+1 the resulting partner indices sum to 2i+1 modulo h (N027).

## 2. Sixteen points and the equality at seventeen

In both cases the previous bounds give a four-point base and h=8. At seventeen the additional possibility h=9 fails because eight witnesses covering at most four chords each cannot cover the 36 vertex pairs. The octagon has 28 vertex pairs and eight short diagonals. Give each of the four directions a baseline capacity of four. Give a finite nonvertex a baseline of three, except that a point pairing all eight vertices gets four. Part H proves that at most one such center exists. The deficit of a witness is its baseline minus the number of chords it actually covers. All deficits are nonnegative.

Every short diagonal needs a finite witness. Each finite witness on one has capacity at most two and thus a deficit of at least one. It covers at most twice its deficit in short diagonals. Consequently total deficit is at least four, even allowing duplicated coverage of the same chord. At sixteen, the total baseline is at most 29 and the actual capacity is at least 28. These inequalities contradict each other (N028).

At seventeen there are five finite nonvertices. Total baseline is at most 32. All inequalities are equalities. There is one perfect center, each direction pairs all eight vertices, and four other finite witnesses each cover exactly two short diagonals. Every chord is covered once. Write s_i for the chord v_i v_(i+2), with subscripts modulo eight. Distinct short diagonals meet in their interiors only for indices differing by one modulo eight. Pairing all of them therefore gives one of the two alternating matchings of this cycle. After rotating the vertex labels, the four witnesses are the intersections of (s₀,s₁), (s₂,s₃), (s₄,s₅), (s₆,s₇).

## 3. The forced octagon has a singleton projection

Let the perfect center be the origin. As proved in part H, it pairs opposite vertices in cyclic order. Write v_(i+4)=−λ_i v_i with λ_i>0. The opposite edge is parallel to v_(i+1)−v_i, and consecutive vertex vectors are independent. Comparing their two coefficients gives λ_i=λ_(i+1). Also λ_i λ_(i+4)=1, so every λ_i equals one.

Take v₀=(1,0), v₁=(0,1) as the coordinate basis, and put v₂=(a,b), v₃=(c,d). The four remaining vertices are their negatives. The cyclic order gives a<0 and b>0. The full pairing in direction v₁−v₀ makes v₂+v₃ parallel to (−1,1), hence a+b+c+d=0. The full pairing in direction v₃−v₂ makes v₃−v₂ parallel to v₄−v₁=(−1,−1), so c−a=d−b. Solving gives v₃=(−b,−a). In direction v₂−v₁, the pair v₀,v₃ then gives b²−a²=1. With t=a+b, we have 0<t<1 since b>|a| and b−a=1/t>1. Thus a=(t−1/t)/2 and b=(t+1/t)/2.

The intersection of s₀ and s₁ is C=(X,Y) with X=b(t−1)/2 and Y=b(t+1)/2. For example, substitute these coordinates into the two determinants for the lines v₀v₂ and v₁v₃ and use b²−a²=1. Their direction determinant is a²−b²−1=−2 up to the ordering of the factors, so the solution is unique. The intersection of s₂ and s₃ is D=(−Y,−X), as substitution into v₂v₄ and v₃v₅ verifies. Central symmetry gives the other two intersections −C and −D.

Scale all finite points by 4t. The scaled C has coordinates ((t²+1)(t−1),(t²+1)(t+1)). The marked direction v₂−v₁ is proportional to (t+1,t−1), because (a,b−1)=(t−1)(t+1,t−1)/(2t). Evaluate the linear form (t+1)y−(t−1)x at each scaled point and subtract its value at scaled C. Direct expansion gives:

| Other scaled finite points (labels before scaling) | Difference |
|---|---|
| v₀, v₃ | −4t²(t+1) |
| v₁, v₂ | 4t²(1−t) |
| v₄, v₇ | −4t(t²−t+2) |
| v₅, v₆ | −4t(t²+t+2) |
| 0, D, −D | −4t(t²+1) |
| −C | −8t(t²+1) |

Every value is nonzero for 0<t<1. The marked-direction line through C therefore meets exactly one finite marked point. Returning to the original chart gives a straight line through exactly C's preimage and the corresponding marked point on the base. This proves the seventeen-point case (N030–N031). Lean checks the singleton incidence for the normalized coordinates in Octagon.lean. The geometric reduction to those coordinates is proved here.

## 4. Eighteen points have just one possible hull size

A four-point base exists and the largest determined line has size four. At eighteen the hull has eight or nine vertices. If h=9 there are nine witnesses for 36 chords. Each must cover four chords. A finite nonvertex covering four cannot cover a short diagonal. The directions cannot cover a short diagonal either, by §1. This eliminates h=9 (N033). For h=8 the other marked points are four directions and six finite nonvertices.

## 5. An exhaustive obstruction for the eighteen-point octagon

Number the vertices 0,…,7 cyclically and the four directions by the indices i=0,…,3 of their first supporting edges. This labeling always exists by N034. For each witness, record exactly the set of hull-vertex pairs whose joining line contains that witness (for a direction, the parallel vertex chords).

* A direction with support edge (i,i+1) also has (i+4,i+5). The two open chains in matching order are (i+2,i+3) and (i+7,i+6), with indices modulo eight. There are exactly six possible partial matchings: the empty one, any one of four pairs, or both order-matched pairs. Add the two supports in each case.
* A finite witness meeting j≥2 chords is in their relative interiors. Viewed from it, the 2j participating vertices occur in their boundary order, and their rays are paired by the half-turn. Thus the matching pairs opposite positions in this subset. A witness meeting one chord is determined as a *mask* by its two endpoints, and one meeting none has the empty mask. Enumerating all even vertex subsets gives 128 masks. This permits more geometric patterns than those actually realizable.
* Every chord needs one or two witnesses. With three witnesses it would contain five marks, already excluded. Two distinct witnesses can share at most one chord. Distinct directions share none. These are necessary tests even when the witnesses are collinear with additional marks.
* At a vertex there are ten witnesses and seven hull chords. At least seven witnesses are used there. Each unused witness determines a line through the vertex containing no further hull vertex. That line needs at least two of the unused witnesses. Thus the unused set is empty or has size two or three, and in the latter cases all its members lie on a single line. It cannot contain two marked directions. These residual lines at different hull vertices are distinct. They are also distinct from all hull chords and from the base line.
* Form blocks of witnesses known to lie on one line: the four directions on the base, the witnesses on each doubly covered chord, and each nonempty residual set. Distinct blocks come from distinct lines. Hence two witness labels cannot occur together in two blocks (N038).

The finite search in [scripts/eighteen.mjs](scripts/eighteen.mjs) exhausts those necessary conditions. It iterates all four direction assignments. For the remaining six witnesses it branches on an uncovered chord, allowing every eligible mask containing it. Completeness follows by taking the first eligible such mask in any proposed completion. Only earlier candidates covering that same pivot can then be removed. Once coverage is complete, it similarly fills any remaining slots without a pivot. The chosen mask may recur whenever incidence permits, including empty masks and two witnesses on one chord. Pruning uses at most two short diagonals per finite witness and at most three arbitrary chords per finite witness with one possible exception covering four. Both bounds follow from §1 and part H. The pair-of-blocks test is applied after filling all six slots.

Both traversal orders retain 181 direction assignments and reach 1,944 fully chord-covered assignments. None satisfies the residual incidence conditions. The two orders share the same implementation; they check order invariance. The code and recorded output make the finite calculation reproducible. Since every putative configuration gives an enumerated assignment, this proves the eighteen-point case by finite exhaustion (N039). The reduction and completeness argument are human proofs. This calculation runs in JavaScript and is separate from the Lean kernel checks.

## 6. A uniform lower bound from reciprocal chord lengths

Let H_j=1+1/2+⋯+1/j, with H₀=0. For **any** k-point base in an ordinary-free configuration, k≥2, we obtain

**n ≥ 3k + k H_⌊k/2⌋ − 1.**

Give a chord of cyclic distance d≤k the weight 1/d and all longer chords weight zero (N036). For each d≤k there are h such chords, except that when h=2k there are only h/2 chords of distance k. In the latter case the missing weight is (h/2)/k=1. Total demand is therefore at least 2k H_k−1 because h≥2k.

A finite nonvertex on q>0 chords can supply at most one unit of weight. By §1 each of their distances is at least q. For a marked direction list its parallel vertex chords by increasing level of a perpendicular linear functional. For any chord, the boundary arc on its lower side contains the two distinct endpoints of every lower chord, and likewise on its upper side. Assign the chord to the side with shorter arc, breaking ties arbitrarily. If it has rank j among **all** its direction's chords counted from that side, its shorter arc has at least 2(j−1) internal vertices, giving distance at least 2j−1. On each side every rank occurs at most once. Consequently a direction contributes at most twice the sum of 1/i over the odd i≤k. This argument includes the two supporting edges and a possible tie between arc lengths.

Every positive-weight chord needs a witness. With r=n−k−h finite witnesses and k directions, subtracting the directions' upper bound from the total demand gives r≥2k∑_{even i≤k}1/i−1=k H_⌊k/2⌋−1. Now add k+h≥3k. For k=20 the integer lower bound is n≥118. Thus a large collinear subset forces an ordinary line in configurations beyond the earlier linear range. A fixed small k still leaves arbitrarily large n unconstrained. No priority claim is made for the weighting method.

## 7. Three consequences for arbitrarily large point sets

**A real plane cubic.** Every finite noncollinear set on the zero locus of a nonzero real polynomial of total degree at most three has an ordinary line. Suppose otherwise. Its even line L has k≥4 marked points. In coordinates in which L is y=0, the polynomial F(x,0) has at least four distinct roots and degree at most three. Thus it vanishes identically and F=yQ with Q nonzero of degree at most two. All M=n−k off-base points lie on Q=0. If Q has a real linear factor, at most three lines cover the entire set. Taking the richest line gives n≤3k_max, contradicting the earlier bound n≥4k_max. A nonzero constant Q cannot contain any off-base point. If Q has no real line factor then no three off-base points are collinear, by the same restriction argument with degree two. For M≥2, each pair of these points must have a third mark on L. At a fixed off-base point, the M−1 joining lines to the other off-base points are distinct and hit different marks on L. Hence M−1≤k and n≤2k+1<4k, again impossible. M=1 gives ordinary spokes directly. This uses only polynomial division and an elementary bound on the number of roots. If deleting one marked point leaves a subset of a cubic with no line component, the remaining points have no four collinear. All even lines in a putative ordinary-free set then pass through the deleted point, contradicting the marked-center result in part C (N042).

**A cover by q straight lines.** Write k for the maximum line size. An ordinary-free set covered by q lines would satisfy n≤qk. Section 6 gives H_⌊k/2⌋≤q−3+1/k. This bounds k for fixed q, since the harmonic series diverges (group terms between consecutive powers of two to obtain a lower bound of one half per group). Therefore only bounded cardinalities remain for each fixed q. For q=4 the even-line result gives k≥4. If k≥5, then H_⌊k/2⌋≥3/2>1+1/k. If k=4, then n≤16, already settled. Thus every finite noncollinear set covered by four straight lines has an ordinary line (N043).

**Two classes with no collinear triples.** Suppose S is split into classes A and B with a and b points, respectively, with no three collinear within either class. Let U and V be the numbers of monochromatic and mixed ordinary lines. Put n=a+b. Then

**8(U+V)=n(n−4)+3(a−b)²+12V.**

On each determined line count twice its number of same-color pairs minus its number of mixed pairs. A monochromatic ordinary line contributes 2, a mixed ordinary line contributes −1. A triple must have color counts (2,1) in some order, so its contribution is zero. A quadruple must have counts (2,2) and also contributes zero. No line has more than four points. Summing over lines partitions all pairs exactly once. Consequently 2U−V=a(a−1)+b(b−1)−ab. Multiplying by four and rearranging proves the displayed identity. There are at least [n(n−4)+3(a−b)²]/8 ordinary lines. This is positive for n≥5. For noncollinear n=3 or 4 either every pair gives an ordinary line, or there is a triple with an exterior point giving ordinary spokes. This proof works in any incidence system with a unique line per pair, subject to the stated color restriction. As one geometric instance, S may lie on the union of two conics with no real line components. Assign their common points to either class. Each line meets each conic in at most two points by polynomial restriction. Neither the projection coloring nor the change of chart enters this argument (N044–N045).

## 8. The next boundary

For nineteen points a four-point base exists and no determined line has more than four points. The hull has 8, 9 or 10 vertices. At h=10, the nine witnesses must all cover five of the 45 chords, contradicting the uniqueness of a perfect finite center. At h=9 the ten witnesses have combined capacity at most 40 and must cover 36 chords. All nine short diagonals must be covered by finite witnesses, each of which can cover at most two of them and incurs a deficit of at least two from capacity four. The required deficit is at least ten. This leaves an octagon with four marked directions and seven finite nonvertices.

At an octagon vertex, eleven witnesses occupy its seven hull chords, so up to four witnesses can remain. If four remain, exactly two residual lines containing two witnesses each must pass through the vertex. A single line containing the vertex and all four would exceed the four-point limit. The three pair partitions must all be tried. After placing the base, the hull lines and the residual lines, each unused pair of witnesses still needs its own determined line. Such a line contains only witnesses and has size three or four. Its pairs must partition the unused pairs. The extended checker uses this final necessary condition (N040–N041).

## 9. A bound for a specified base in an actual configuration

The reciprocal argument also counts ordinary lines when some chords have no witness (N046). Choose a k-point base and suppose the outsiders have a nondegenerate hull with h vertices and r=n−k−h nonvertices in its chart. For any integer 1≤s≤⌊h/2⌋, write O_s for the sum of 1/i over the odd i≤s and [x]₊ for max(x,0). The number of ordinary lines in the full configuration is at least

**[2k−h]₊ + [h H_s − 1_{h=2s} − r − 2k O_s]₊.**

The first term counts singleton supporting lines as in part G. Give hull chords of distance at most s their reciprocal weights. Their exact total weight is h H_s minus one if h=2s. The direction and nonvertex bounds from §6 hold for any occupied pairs, whether or not all pairs have a witness. The excess weight must come from uncovered chords, each of weight at most one. Each such line contains exactly its two hull vertices. The first term counts ordinary lines meeting the base in a marked point, whereas an uncovered chord meets it in an unmarked point. Their counts therefore add. A direction with only one or no chord cannot affect the rank argument for §6. This proves the bound without assuming any line-multiplicity cap.

## 10. Projection orders for discrete completions

The nineteen-point incidence search retained 72 hull assignments admitting at least one abstract partition, from 882,032 assignments with full chord coverage. For each partition, each marked direction determines a partition of all fifteen finite points into its parallel levels: take the determined lines through that direction, excluding the base. Choose the sign of the perpendicular linear form so the edge indexed by this direction is its lower support. Its opposite edge is the upper support. Enumerate all permutations of the remaining levels. The two open hull chains must increase strictly in the order used in §5. If a finite witness lies on the chord joining i and j, its level must be strictly between the levels of i and j when those differ; when they agree it must be on that same level. These are necessary consequences of a strictly positive convex combination of the two endpoints (N047).

The checker iterates the pair partitions and residual-line groupings until finding one passing all four direction tests or exhausting them. Different directions may choose their level orders independently, an additional relaxation. The script also constructs a convex octagon and marked finite points with integer coordinates, derives all four level systems from the coordinates and checks that the order procedure accepts them. At each of eighteen and nineteen the positive control uses the appropriate number of finite marks. See the verification record for observed search counts.

A size-independent coarse check follows from the short diagonals (N048). If h≥5, put m=⌊h/2⌋. At least ⌈h/2⌉ finite witnesses must cover short diagonals, since every short diagonal requires one, and any such witness covers at most two chords in total. All other witnesses can cover at most m. Hence C(h,2)≤m(n−h)−(m−2)⌈h/2⌉ in an ordinary-free configuration. At n=20 the harmonic bound rules out k≥5. Use a four-point base. For h=9 the supply is at most 4·11−2·5=34<36. For h=10 it is at most 5·10−3·5=35<45. Along with 8≤h≤10 this leaves exactly an octagon with eight finite nonvertices. At each hull vertex as many as five unused witnesses can now split into blocks of sizes two and three.

## 11. Allowing monochromatic triples

For an arbitrary coloring let T count unordered monochromatic collinear triples. With n,a,b,U,V as in §7,

**8(U+V) ≥ n(n−4)+3(a−b)²+12V−24T.**

Indeed let u,v be the color populations of a nonordinary determined line. For a color occurring w≥3 times, its same-color contribution w(w−1) is at most 6 C(w,3). A color occurring twice contributes two. If only one color occurs twice, the other color occurs at least once and the cross subtraction uv pays these two units. If both occur twice, uv=4 pays both contributions. All other small populations contribute zero. Thus the line contributes at most 6[C(u,3)+C(v,3)] to twice the number of like pairs minus the number of mixed pairs. Every monochromatic collinear triple belongs to exactly one determined line. Summing the bound and retaining the exact ordinary-line contributions proves the claim (N049). The coefficient six in the line estimate is attained on a monochromatic three-point line.

In particular, even an imperfect two-coloring forces an ordinary line whenever 24T<n(n−4)+3(a−b)². For a set all of whose determined lines contain exactly three points, each line's estimate is an equality for either color pattern. Such abstract incidence data therefore give no strict improvement by recoloring alone. The real-order ingredient in the even-line argument of Part B is doing essential work in that regime.

**Completed nineteen-point calculation.** [Run 46172715926](https://github.com/afletc-a11y/HistoricalMath-SylvesterGallai/actions/runs/46172715926) at d145ae65645c09a6539bf8de5bc25af875e82687 visited 44,961,585 nodes, with 882,032 hull assignments covering every chord, 203,056 passing the residual block incidence tests, and 72 admitting abstract line partitions. None admitted all four real projection orders. The positive coordinate control passed. This completes the computer-assisted proof through nineteen. The general proof at twenty uses a different argument below.

## 12. A congruence settles twenty and an unbounded class

Partition all unordered pairs of marked points by their unique joining line. A j-point line accounts for C(j,2) pairs. Modulo three this quantity is one if j≡2 (mod 3) and zero otherwise: multiply by two and use j(j−1), then invert two modulo three. Thus the number of determined lines of size 2 modulo 3 is congruent to C(n,2) modulo 3 (N050). In particular, if n≡2 (mod 3) and all lines contain at most four points, there is an ordinary line. This includes arbitrarily large n under the stated line-size hypothesis. More generally the same conclusion holds if no line has size 5,8,11,… .

At n=20 suppose there is no ordinary line. The even-line result supplies a line containing at least four points. If the maximum line size k is at least five, §6 gives n≥3k+k H_⌊k/2⌋−1≥15+15/2−1=21.5. Thus the maximum is four. Every determined line contributes either three or six pairs, but C(20,2)=190 is not divisible by three. This settles twenty without another incidence search. The same congruence gives a shorter end to the earlier seventeen-point proof once its four-point cap is known: C(17,2)=136. The octagon argument remains a separately recorded proof, with a checked normalized singleton.

## 13. A cover by five lines

Suppose q distinct lines cover an ordinary-free noncollinear S, with q≥2. A covering line L carrying k≥2 marks leaves its outsiders on at most q−1 other lines. If the outsiders are collinear, part G gives an ordinary spoke. Otherwise send L to infinity as in part G. The other covering lines are still lines on the outsider chart. No one of them contains more than two extreme vertices, hence 2k≤h≤2(q−1). Covering lines with zero or one mark already satisfy k≤q−1. Summing this bound over the cover gives **n≤q(q−1)**, even with overlaps. For q≤5 this is at most twenty, which §12 and the preceding results exclude. Consequently every finite noncollinear subset of a union of **five straight lines** has an ordinary line, without any bound on its total number of points (N052).

## 14. The twenty-one-point boundary and the cost of an unsupported edge

For a k-point base in a putative ordinary-free set, let h≥5 be the number of exterior hull vertices and m=⌊h/2⌋. The 2k distinct supporting edges of marked directions account for every hull edge of those directions. Each of the remaining h−2k edges needs a finite mark in its relative interior. Such a mark belongs to no other hull chord: a second line through this boundary point cannot contain two extreme vertices on the same inward ray. Distinct edges need distinct marks. Moreover none of these marks can cover a short diagonal. At least ⌈h/2⌉ other finite marks are needed to cover the h short diagonals, each covering at most two chords. The other witnesses each cover at most m. Thus

**C(h,2) ≤ m(n−h) − (m−1)(h−2k) − (m−2)⌈h/2⌉.**

At twenty-one, the harmonic bound still excludes k≥5. An even line of four points exists. The earlier coarse bound excludes h=10 (supply 40<45) and h=11 (supply 32<55), and h≤11 by part H. For h=9 the new estimate gives 4·12−3·1−2·5=35<36. Only h=8 survives, with four base directions and nine finite nonvertices. At a vertex up to six witnesses may remain after placing the seven hull chords. Six can split as 3+3 or 2+2+2. The nineteen-point checker does not cover these patterns. The unrestricted proof and the octagonal twenty-one-point branch remain unresolved here.

## 15. Six ordinary lines in the extremal octagon

Let e count the nine finite nonvertices lying on the boundary in §14. Each belongs to just one hull chord, an edge already covered by its marked direction. Removing all e leaves every hull chord covered. If e≥4, at most five finite witnesses remain. With four directions and at most four finite witnesses, §2's deficit argument gives capacity at most 16+13−4=25<28. With five finite witnesses its equality argument forces all four full direction matchings, a perfect center and four short-diagonal crossings. The coordinate argument in §3 only used these chord incidences. In particular it still applies when the other pairs of the reduced set need not be covered.

In §3's original, unscaled coordinates put X=x+y and Y=t(x−y), an invertible linear map since 0<t<1. The first four vertices become (1,t), (1,−t), (t,−1), (−t,−1); the other four are their negatives. The four marked directions are horizontal, vertical and the two slopes ±1. The center is (0,0). The crossings C,D,−C,−D become the four points (±s,±s), where s=bt=(1+t²)/2. The entire hull lies in the closed square |X|,|Y|≤1.

Write c=2s=1+t². Each of the six lines
`X=0, Y=0, X+Y=c, X+Y=−c, X−Y=c, X−Y=−c`
contains exactly one finite core point. The axes contain only the center. Each diagonal level contains one crossing. At the vertices the possible absolute sums or differences are 1−t and 1+t, strictly below and above c respectively. Each line also contains its marked direction, so each is ordinary in the projective core.

A point of the square distinct from the center can hit at most one of these six lines. A diagonal meets either axis at a coordinate of absolute value c>1. Two of the same diagonal direction are parallel. Where diagonals of opposite directions meet, one coordinate has absolute value c. The only intersection left is that of the axes at the center, which is already marked. Each additional finite mark therefore eliminates at most one of the six ordinary lines. In particular the four removed marks cannot eliminate them all. This proves **e≤3** at twenty-one. It also shows that adjoining j≤5 further finite marks within this hull leaves at least 6−j ordinary lines of the core, with the four base marks fixed. The coordinate separation step is the Lean declaration `missingLevel_unique` (N057).

## 16. Testing two and three boundary marks

For e=2,3 fill the 28 hull chords with the four directions and 9−e strictly interior marks, using the exact mask list and branching justification of §5. No interior mask can contain an edge. Add the e boundary marks on a subset of e distinct edges. Two extra marks on the same edge would give a five-point line including its marked direction. In the e=2 search retain a lexicographically least representative of the four direction masks under rotations and reflections of the octagon, relabeling each direction by its support edges. This reduces the direction tuples alone; the reported counts refer to the resulting labelings.

At a given vertex, collect the witnesses on none of its seven vertex chords. Each line joining such a witness to this vertex needs a group of exactly two or three residual witnesses, since its size is three or four. Enumerate all unordered partitions into those group sizes by first placing the smallest remaining witness. For six there are ten partitions of type 3+3 and fifteen of type 2+2+2. Distinct lines cannot share a pair. The base, each hull chord, and all these residual lines are distinct.

Order the seven vertex rays from vertex v as v+1,…,v+7 cyclically. A residual finite mark lying on a chord with endpoint ray indices a<b lies strictly inside the angle between those rays. A residual line goes through no further hull vertex, so its ray can occupy one of the six *open* sectors. Intersect the sets of allowed sectors from all known chords of all finite marks in the group. An empty intersection excludes the group. An unmarked restriction on a direction is harmless: its omission admits additional candidates. Only if every vertex admits mutually consistent groups do we try the witness-only line partitions and the four projection orders of §10 (N059).

For e=3 an additional preliminary check (N058) independently orders levels in each marked direction. There are seventeen finite points, two or three per occupied level, so six, seven, or eight levels. The two interior chains have increasing vertex ranks and equal ranks on the two supporting edges. Enumerate those ranks preserving exactly the specified parallel hull chords. A finite mark on a chord must be at its level when the endpoints have equal rank, or strictly between their ranks otherwise. If two hull vertices share a level, any mark on that level must cover that chord. Assign all nine marks with final occupancy two or three at every level. This relaxed test leaves candidates. The subsequent residual grouping is essential. The e=2 search goes directly to the residual grouping. The checker also tests a coordinate example with seventeen finite points and horizontal level occupancies 3,3,3,3,3,2.
