# Mathematical results, 28 November 2026

## 1. Executive summary

The full ordinary-line theorem is open in this experiment. A fixed coloring proves a restriction on the even lines of any noncollinear finite point set. A separate injection gives an ordinary line for configurations having a sufficiently rich base line. Formal coverage is listed per declaration in VERIFICATION.md.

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

If O∈S, remove O, obtaining T. Every determined line of T avoiding O still has odd size. Thus all even lines of T pass through the unmarked O. If T were noncollinear, the preceding argument would contradict B. Hence T is collinear. Since S is noncollinear, there are at least two points in T and its line misses O. Every line joining O to a member of T is ordinary. In particular every noncollinear set with concurrent even lines is a near-pencil, and every noncollinear set without an ordinary line would have at least three even lines whose projective extensions have no common point. The converse characterization is only implicit if the base itself is even: the even lines need not be concurrent for every near-pencil.

### D. A rich line gives ordinary spokes (N014)
Let a determined base L contain k points of an n-point set. Fix a marked apex P outside L. The k lines from P to the k base points are distinct. A spoke containing a third marked point contains a further point of S outside L and distinct from P. Two spokes share no such point. At most n−k−1 spokes can have a third point. Thus there are at least max(0,2k−n+1) ordinary spokes from P. In particular k≥ceil(n/2) suffices. The formal theorem ordinarySpoke tests exactly the positive-bound condition by comparing the cardinality of the base with that of the off-base witnesses other than P. Its conclusion also specifies that the ordinary line passes through P. The counting bound is proved here; the formal conclusion is existence.

## 4. Constructions for independent use

The fixed derivative signs of B give an alternating coloring under a one-direction hypothesis. The coloring obstruction A is a weighted equality criterion for any system where each pair belongs to a unique block; geometric order only supplies balanced color counts in each block. The exact sharp conclusion of the abstract count is R(k_L)=R(n) on every block. The two-point-exterior-line argument above explains the last geometric step. The determinant identity underlying the Lean witness injection is a coordinate proof of uniqueness of a line through two different points.

### E. At most ten points (N015–N016)
A hypothetical ordinary-free noncollinear set has at least three even lines by B–C, each of size at least four. Three distinct lines together contain at least 4+4+4−3=9 marked points because each pair can overlap in at most one point. This rules out n≤8.

For n=9 or 10, D bounds every determined line by floor((n−1)/2)=4, so every determined line has size 3 or 4. At any point P let a(P), b(P) count its incident 3- and 4-point lines. Partitioning the other points about P gives 2a(P)+3b(P)=n−1.

For n=9 the three chosen four-point lines exhaust S. A fourth line meets their union in at most three points, so these are all the four-point lines. Any one of them contains a point P on neither of the others. Then b(P)=1, contradicting 2a(P)+3b(P)=8.

For n=10, b(P) is 1 or 3. If b(P)=3, partition the other nine points into three groups of three on the three four-point lines through P. Any other four-point line would miss P and could contain at most one point from each group. There is no such line. All even lines would then pass through P, contradicting C under the ordinary-free hypothesis. Hence b(P)=1 for every P. Counting incidences with the four-point lines gives 10=4 times their number, impossible.

These are complete proofs of the target for n≤10. They do not assume a classification of small configurations.
