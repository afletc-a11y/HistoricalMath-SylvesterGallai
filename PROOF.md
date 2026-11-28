# Mathematical results, 28 November 2026

## 1. Executive summary

The unrestricted target remains open in this experiment. The paper proof reaches every set of at most **15 points**, and every set having a k-point line with k≥3 and n≤4k−1. It combines a coloring that forces an even line with a separate bound obtained from the exterior convex hull. Lean verifies a geometric ordinary-spoke theorem for bases containing at least half the points. VERIFICATION.md lists the other formalized components.

## 2. Target and conventions

Let S be a finite subset of the real affine plane, with no straight line containing all of S. A *determined* line contains at least two members of S. An *ordinary* line contains exactly two. The target asks for at least one ordinary line. An *even line* means a determined line containing an even number of points. In particular an empty line never counts.

Lean uses pairs of real numbers and a nonzero normal (a,b) for the line ax+by=c. This covers every straight line, including vertical lines. Finset membership eliminates repeated points. The predicate Ordinary supplies distinct members p,q and tests all of S for membership in the line. Target is a named proposition. No proof of that proposition is asserted.

## 3. Proof of the partial geometric results

### A. Alternation obstruction (N004, N006, N011)
Suppose a finite set of n≥3 points has ± colors, globally balanced (the two populations differ by at most one), and its colors alternate along every determined line in geometric order. Then the set is collinear.

For a collection of k points with balanced colors, let w be the number of unlike unordered pairs minus the number of like unordered pairs. With color counts r and r, or r and r+1, direct counting gives w=r=floor(k/2). For an alternating line, w>0. The quotient of its pair count k(k−1)/2 by w is
- k if k is odd;
- k−1 if k is even.

Write this quotient as R(k), the largest odd integer ≤k. Partitioning all unordered pairs by their unique joining line shows both that Σw_L=floor(n/2) and that ΣR(k_L)w_L=R(n)floor(n/2). Each R(k_L)≤R(n), so each equals R(n). If n is odd, all determined lines would have size n. If n is even and the points are noncollinear, all determined lines would have size n−1. Then n≥4 and one of these lines leaves a single outsider P. Joining P to a point on it gives a two-point line. Since R(2)=1<R(n), this is a contradiction. The argument includes all equalities and allows simultaneous parallel directions.

### B. Even lines cannot all be parallel (N005, N008)
In every finite noncollinear real point set the even lines occur in at least two different directions. Suppose to the contrary that all even lines are vertical, choosing an arbitrary vertical direction if there are none. For p=(x_p,y_p) put f_p(t)=x_p t−y_p and
D_p(t)=∏_{q≠p}(f_p(t)−f_q(t)).
The ordinates from different points are distinct affine functions. A vertical neighbor gives a nonzero constant factor. Each finite real zero of D_p comes from a nonvertical determined line of slope t through p. If that line has k points, the zero has exact order k−1. Different parallel lines do not affect the order at p. By hypothesis every such order is even. Consequently sign(D_p(t)) is constant on its nonzero evaluations, as follows directly from its linear factors. Give p that sign.

At any regular t (none of the finitely many crossing slopes), order the f_p(t) increasingly. The sign of D_p is (−1) raised to the number of ordinates greater than f_p(t); hence this list alternates and the whole population is balanced. For a nonvertical determined line of slope t₀, its points have a common ordinate at t₀. Ordinates of points off this line at t₀ differ from that common value. For t>t₀ sufficiently close, its members form a consecutive block ordered by increasing abscissa: differences inside the block equal (x_p−x_q)(t−t₀). Finiteness handles any other simultaneous crossings. Thus the colors alternate along the line. For a vertical line, choose a sufficiently large regular t. Its members form a consecutive block, since unequal abscissas dominate the bounded intercept differences; within the block they are ordered by decreasing y. Thus all determined lines alternate. Part A contradicts noncollinearity.

### C. The pencil obstruction (N009)
Suppose every even line of S passes through the same finite point O. If O is outside S, take O as the origin and choose linear coordinates u,v with u(p)≠0 for every p∈S. This is possible by avoiding finitely many forbidden lines through O. Map (u,v) to (U,V)=(1/u,v/u). The inverse is u=1/U,v=V/U. The line au+bv=c becomes a+bV=cU. Conversely every determined image line has this form, and its finite inverse on the chart has the same marked points. A line through O containing marked points has b≠0 and c=0, so its image is horizontal. Noncollinearity is preserved. All even image lines are parallel, contradicting B.

If O∈S, remove O, obtaining T. Every determined line of T avoiding O still has odd size. Thus all even lines of T pass through the unmarked O. If T were noncollinear, the preceding argument would contradict B. Hence T is collinear. Since S is noncollinear, there are at least two points in T and its line misses O. Every line joining O to a member of T is ordinary. In particular every noncollinear set with concurrent even lines is a near-pencil, and every noncollinear set without an ordinary line would have at least three even lines whose projective extensions have no common point. In a near-pencil the spokes all have size two. If the base has odd size the even lines are precisely the spokes. If the base has even size it is also an even line and misses their center.

### D. A rich line gives ordinary spokes (N014)
Let a determined base L contain k points of an n-point set. Fix a marked apex P outside L. The k lines from P to the k base points are distinct. A spoke containing a third marked point contains a further point of S outside L and distinct from P. Two spokes share no such point. At most n−k−1 spokes can have a third point. Thus there are at least max(0,2k−n+1) ordinary spokes from P. In particular k≥ceil(n/2) suffices. The formal theorem ordinarySpoke tests exactly the positive-bound condition by comparing the cardinality of the base with that of the off-base witnesses other than P. Its conclusion also specifies that the ordinary line passes through P. The counting bound is proved here; the formal conclusion is existence.

### What these constructions establish

The fixed derivative signs of B give an alternating coloring under a one-direction hypothesis. The coloring obstruction A is a weighted equality criterion for any system where each pair belongs to a unique block; geometric order only supplies balanced color counts in each block. The exact sharp conclusion of the abstract count is R(k_L)=R(n) on every block. The two-point-exterior-line argument above explains the last geometric step. The determinant identity underlying the Lean witness injection is a coordinate proof of uniqueness of a line through two different points.

### E. At most ten points (N015–N016)
A hypothetical ordinary-free noncollinear set has at least three even lines by B–C, each of size at least four. Three distinct lines together contain at least 4+4+4−3=9 marked points because each pair can overlap in at most one point. This rules out n≤8.

For n=9 or 10, D bounds every determined line by floor((n−1)/2)=4, so every determined line has size 3 or 4. At any point P let a(P), b(P) count its incident 3- and 4-point lines. Partitioning the other points about P gives 2a(P)+3b(P)=n−1.

For n=9 the three chosen four-point lines exhaust S. A fourth line meets their union in at most three points, so these are all the four-point lines. Any one of them contains a point P on neither of the others. Then b(P)=1, contradicting 2a(P)+3b(P)=8.

For n=10, b(P) is 1 or 3. If b(P)=3, partition the other nine points into three groups of three on the three four-point lines through P. Any other four-point line would miss P and could contain at most one point from each group. There is no such line. All even lines would then pass through P, contradicting C under the ordinary-free hypothesis. Hence b(P)=1 for every P. Counting incidences with the four-point lines gives 10=4 times their number, impossible.

These are complete proofs of the target for n≤10. They do not assume a classification of small configurations.

### F. Counting pairs outside a base (N017)
Suppose the set is ordinary-free. Let M=n−k≥1 be the number of points off a k-point base. At each base point, partition the outsiders by their joining spokes. Every group has at least two members. A group of size a uses a(a−1)/2 unordered outside pairs, which is a/2+a(a−2)/2. For M even the total cost at that base point is at least M/2. For M odd, some group is odd and at least three; the cost is therefore at least (M+3)/2. The same outside pair cannot be counted at two base points. Consequently kM≤M(M−1) for even M, and k(M+3)≤M(M−1) for odd M. The case M=1 is immediately incompatible with the group condition. This bound uses only incidence and works over any field.

### G. Exterior supporting lines (N018–N019)
If the outsiders of a k-point base are noncollinear, there are at least max(0,2k−h) ordinary lines joining a base point to an outsider. Here h is the number of edges of the outsiders' convex hull **in the chart in which the base is at infinity**. In particular h≤n−k.

Take affine coordinates with the base y=0. On outsiders use (u,v)=(x/y,1/y). This is an injective change with inverse (x,y)=(u/v,1/v). A base point (b,0) corresponds to the direction of (b,1): a spoke through it becomes u−bv=d, where d is constant. More explicitly the original line is x−dy=b. The excluded original base has no outsider, and every transformed outsider has v≠0. The two directions associated to different base points are distinct. The inverse of any line through two transformed outsiders is a genuine line through the two original outsiders, by substituting into its linear equation and clearing the nonzero denominators. This also proves noncollinearity is preserved.

Fix b. Take the least and greatest values of u−bv on the transformed outsiders. They are distinct because the outsiders are noncollinear. Each of the two supporting lines at these levels either carries one outsider, yielding an ordinary spoke, or supports an edge of the convex hull. In the latter case the edge is the segment between the extreme marked points along that supporting line. To see the face description, any convex combination attaining an extreme level uses only points at that level. The convex hull of finitely many noncollinear points is a polygon with vertices among them: one may start with a triangle and add the points one at a time, leaving an interior point alone and replacing the visible boundary chain from an outside point by its two tangent segments; merge consecutive collinear sides. Its number of sides equals its number of vertices, at most n−k. A hull edge pays for only one support line because it determines both its direction and position. Thus among the 2k supports at least 2k−h are singleton supports. The resulting ordinary lines are distinct, including between different b, since each meets the base at its own marked point.

If there is only one outsider, every spoke from it to a base point is ordinary. If at least two outsiders lie on a common line T, select a base point off T (there is one since k≥2). Each of its spokes to an outsider is ordinary. These cases avoid a degenerate hull.

It follows that every k-point base with **3k>n** guarantees an ordinary line. Equality 3k=n yields no positive lower bound from 2k−h alone. In an ordinary-free set B forces an even line of size at least four; hence n≥12. This establishes the full target for n≤11. Part E gives a separate finite proof through ten.

### H. Counting the chords of the outside hull (N022–N023)
Continue in the chart of part G and assume that S has no ordinary line. The collinear outsider cases were already excluded. Write h for the number of hull vertices. Part G gives h≥2k. No three hull vertices are collinear, because the middle of three collinear points cannot be an extreme point. Each of the h(h−1)/2 vertex pairs must therefore have a further marked point on its joining line. That point is either one of the k marked directions or one of the n−k−h finite outsiders which are not hull vertices. A fixed direction can account for at most floor(h/2) pairs, since no vertex can be paired twice in that direction. The same holds for a fixed nonvertex: two different lines from it to the same vertex are impossible. There are n−h available choices in total. Even allowing repeated coverage, h(h−1)≤(n−h)h, so 2h≤n+1. As h≥2k, we obtain
**4k≤n+1**.
This improves part G. For a four-point base it rules out n≤14. At the earlier boundary n=3k, the same proof has h=2k, and the k directions alone cannot cover the h(h−1)/2 pairs. The equality 3k=n is thereby ruled out for k≥2.

Suppose now that n=4k−1 and k≥3. Equality holds throughout, h=2k, there are k−1≥2 finite nonvertices, and every possible witness must cover h/2 disjoint vertex pairs. Every hull edge is already a supporting edge parallel to a marked direction, because all 2k support lines spent different edges and h=2k.

Take a finite nonvertex C which pairs all h vertices. It lies inside the closed hull. If it lies on a boundary edge, its line along that edge can pair the two edge endpoints. Any other line through C meets the supporting edge line only at C, so two other hull vertices on that line would have to lie on the same ray from C. The nearer one would lie in the segment between C and the farther one, contradicting extremality. Thus C is interior.

At an interior C, any two hull vertices collinear with C must be on opposite rays by the same extremality argument. All h rays are distinct. Their cyclic order around C agrees with the cyclic boundary order, since each ray meets the boundary in one point. A perfect pairing makes this finite set of rays invariant under a half-turn. A half-turn preserves cyclic order and has no fixed ray. On 2k cyclically ordered rays its induced shift therefore has size k: if the shift is d then 2d is divisible by 2k and 0<d<2k. Thus **every** finite nonvertex pairs exactly the combinatorially opposite vertices. Two different finite nonvertices cannot do this. The distinct lines joining two different pairs of opposite vertices would both have to pass through both finite points, which is impossible. This excludes equality for k≥3.

Consequently a finite noncollinear real set with a k-point line, k≥3, has an ordinary line whenever **n≤4k−1**. Part B ensures that any hypothetical ordinary-free set has an even line of size k≥4. The full ordinary-line conclusion follows for **all n≤15**. The conditional result remains meaningful for arbitrarily large sets.

### I. First unresolved boundary (N024)
In any polygon with h even and h≥4, the argument about rays in H shows at most one finite nonvertex covers h/2 distinct vertex pairs. All others cover at most h/2−1 each. At n=16 a hypothetical ordinary-free set has a four-point line by B and H (a larger one would already force an ordinary line). Choosing it as base gives 8≤h≤8, four marked directions and four finite nonvertices. There are 28 vertex pairs. The available capacity is at most 29 if a perfect finite center exists, or 28 otherwise. This local budget leaves a gap. No realization of this hypothetical incidence pattern is claimed.

## An explicit limit of the coloring certificate (N012–N013)

At a point i, passing a finite crossing direction s changes the derivative sign by (−1)^(k−1) for the line of multiplicity k through i. Start from a regular common t larger than all finite crossing slopes. At another regular t a point's sign has been toggled once for each incident finite even line with slope greater than t. This follows by crossing the finitely many roots of D_i, including simultaneous roots on different lines. To transfer alternating signs back to the initial coloring on a given block, the correction signs must be constant across that block for literal alternation. With two different correction signs on adjacent points, the recovered colors repeat there. Example: the square with vertices (0,0),(1,0),(0,1),(1,1) has vertical fibers of size two. For t>1 the ordinate order is (0,1),(0,0),(1,1),(1,0). The line through (0,0),(1,0) joins the second and fourth positions, which initially have the same color. Thus a universal fixed alternation assumption fails. The example already has ordinary lines; it tests the coloring inference only.


## 11. Extensions and limits

Parts D and F extend to incidence systems in which each pair determines one line and two different lines meet in at most one point. Parts B, C and G work over ordered subfields of the reals with the same finite order comparisons; for G the finite polygon boundary can equivalently be checked after embedding into the reals. G measures a direction-by-direction witness deficit and gives a constructive procedure using the minimum and maximum of each of k linear functions. Neither G nor the coloring proof excludes arbitrary low-multiplicity configurations of unbounded size.

