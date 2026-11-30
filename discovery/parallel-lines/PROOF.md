# Ordinary lines joining two parallel rows

An ordinary line contains exactly two of the marked points. A row is one of the specified parallel lines. A transverse join goes through one marked point on each of two distinct rows. Its intersections with those rows recover its endpoints, so different endpoint pairs give different lines.

## P1. Three occupied rows

Let all marks lie on three distinct parallel rows of sizes a, b and c, each positive. At least max(0, a+b−c−1) ordinary lines join the first two. Write N = a+b+c. Over all three choices of the endpoint rows, the number of ordinary transverse joins is at least

$$
\sum_{r\in(a,b,c)} \max(0,N-2r-1)\ \geq\ N-3,
$$

where repeated row sizes are counted separately. Ordinary rows of size two can be added to this total.

**Proof.** Choose coordinates in which the first two rows have heights 0 and 1. At height t on the third row, the line joining (x,0) to (y,1) has horizontal coordinate (1−t)x+ty. Both coefficients are nonzero. Write the a values (1−t)x in increasing order as u₁,…,uₐ, and the b values ty as v₁,…,vᵦ. The list

$$
u_1+v_1 < \cdots < u_a+v_1 < u_a+v_2 < \cdots < u_a+v_b
$$

has a+b−1 entries, including for singleton rows when the corresponding repetitions are omitted. Each of the c third-row marks meets at most one listed line. Each remaining line is ordinary. Sum the three nonnegative bounds. The three families cannot share an ordinary line, since a common line would contain marks from all three rows. The three untruncated expressions sum to N−3.

**Checks.** With two marks per row, take horizontal coordinates {0,2}, {0,1}, {0,2} at heights 0,1,2 respectively. Exactly three cross-row joins are ordinary, attaining N−3. Three collinear singletons give zero. Three noncollinear singletons give three ordinary joins even though the bound gives zero.

## P2. Adding exterior marks

Let the three-row core have N marks and the first P1 sum above be L. After adding q distinct marks off the three rows, at least max(0, L−q⌊N/2⌋) of its ordinary transverse lines survive. Through each new mark the spoiled old lines have disjoint pairs of old endpoints. Two such lines sharing an old endpoint would agree at two points and be the same line. Summing the loss over the new marks bounds the total even when a line is spoiled twice.

In particular, three occupied parallel rows and one additional point always yield an ordinary line if the whole set is noncollinear. For N≥7, N−3−⌊N/2⌋≥1. For N≤6 a row of size two is already ordinary. The remaining row sizes, up to permutation, are (1,1,r) with 1≤r≤4. For r≥3 the r-point row has three outsiders and retained R1 applies. For r=1 there are four points in total. Either three are collinear and R1 applies, or any pair determines an ordinary line. This corollary and the deletion count are paper results.

## P3. Two occupied rows, all other marks arbitrary

Let distinct parallel rows contain a and b marks, respectively, with a,b≥1. Let I other marks lie strictly between them, and E strictly outside the closed strip. The number of ordinary lines joining a mark on each row is at least

$$
\max(0,\ a+b-1-I-E-\min(I,E)).
$$

For example, with four marks on each endpoint row, two strictly inside, and two strictly outside, at least one of the sixteen endpoint pairs determines an ordinary line, regardless of the horizontal positions of the twelve points.

**Proof.** Normalize the rows to heights 0 and 1. Choose the largest first-row coordinate x₀, and an endpoint y₀ of the second row. Select all joins (x,y₀) together with all joins (x₀,y) with y≠y₀. These are a+b−1 distinct lines. At any other height t, each of the two families meets a given point at most once, since 1−t and t are nonzero.

Compare each intersection with the common reference line (x₀,y₀) at height t. The differences in horizontal coordinate are (1−t)(x−x₀) and t(y−y₀). Use the least second-row coordinate for y₀ when protecting the interior. For 0<t<1 the first difference is nonpositive and the second is strictly positive. Hence each interior mark spoils at most one selected line. Each exterior mark spoils at most two. This gives at most I+2E spoiled lines.

Use the greatest second-row coordinate for y₀ when protecting the exterior. At t<0 the first difference is nonpositive and the second strictly positive. At t>1 the first is nonnegative and the second strictly negative. Hence each exterior mark spoils at most one selected line, and each interior mark at most two. This gives at most 2I+E spoiled lines. Choose the smaller loss. Every surviving join contains exactly its two original endpoints.

**Where the argument stops.** Take the six points (s,s²) for s=1,2,4,8,16,32. The slope of a chord is the sum of its two distinct parameters, and the binary expansion determines that pair uniquely. Thus no three marks are collinear and no two distinct chords are parallel. For any pair of parallel rows at most one row can contain two marks, so a+b≤3, and I+E≥3. P3 gives zero for every choice. In fact all fifteen chords are ordinary. This refutes the possible reduction that some single pair of rows always makes the numerical P3 bound positive. A prospective no-ordinary-line argument could still use additional consequences of that hypothesis.
