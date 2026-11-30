# Active proof record

A line is ordinary for a finite set S of distinct real plane points if it contains exactly two members of S.

## R1. Ordinary spokes from a specified point

Let L contain k marks and let P be one of the M marks outside L. The k lines joining P to the marks on L are distinct. A third mark on any such line lies off L and differs from P. Different spokes cannot use the same third mark. At most M−1 spokes have such a witness, so at least max(0,k−M+1) are ordinary. In particular k≥M guarantees an ordinary line through P. The Lean theorem ordinarySpoke proves the existence implication. The lower bound on the number of lines is a paper argument.

## R2. Pairs outside a specified base

Suppose there is no ordinary line and L carries k≥2 marks with M≥1 outsiders. For each base mark, group the M outsiders by the line joining them to that mark. Every group has size a≥2. Its doubled number of pairs is a(a−1)=a+a(a−2), at least a. For M odd at least one group is odd, so has size at least three and contributes at least three additional units. Two base marks cannot use the same outside pair because its joining line intersects L at most once. The doubled supply is M(M−1). Therefore kM≤M(M−1) for even M and k(M+3)≤M(M−1) for odd M. For M=1 the group condition is already impossible. `HistoricalMath.outsidePairBudget` verifies this pre-review paper argument for a finite set of real coordinate points and an arbitrary base line. The theorem also covers empty bases and empty outside sets under its stated hypothesis.

## Discovery branch P1–P3

The [parallel-line proof](discovery/parallel-lines/PROOF.md) gives the three-row count, the exterior-mark corollary, the two-row bound for arbitrary off-row marks, and a configuration on which optimizing that bound gives zero.
