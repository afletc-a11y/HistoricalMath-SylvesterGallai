"""Check the three-row and two-row bounds by exact integer collinearity."""
from itertools import combinations

def check():
    points = [(x, y) for y in range(5) for x in range(3)]
    rows = [sum(1 << i for i, p in enumerate(points) if p[1] == y) for y in range(5)]
    crosses = {}
    for lo, hi in combinations(range(5), 2):
        joins = []
        for i, (a, ai) in enumerate(points):
            if ai != lo:
                continue
            for j, (b, bj) in enumerate(points):
                if bj != hi:
                    continue
                ends = (1 << i) | (1 << j)
                other = sum(1 << k for k, (z,t) in enumerate(points) if k not in (i,j)
                            and (bj-ai)*(z-a) == (t-ai)*(b-a))
                joins.append((ends, other))
        crosses[lo,hi] = joins

    two = three = external = two_positive = three_tight = 0
    for mask in range(1 << len(points)):
        counts = [(row & mask).bit_count() for row in rows]
        occupied = [i for i, n in enumerate(counts) if n]
        n = mask.bit_count()
        ordinary = {}
        for lo, hi in combinations(occupied, 2):
            actual = sum(mask & ends == ends and not mask & other for ends, other in crosses[lo,hi])
            ordinary[lo,hi] = actual
            a, b = counts[lo], counts[hi]
            inside = sum(counts[lo+1:hi])
            outside = n-a-b-inside
            bound = max(0, a+b-1-inside-outside-min(inside,outside))
            assert actual >= bound, (mask, lo, hi, actual, bound)
            two += 1
            two_positive += bound > 0
        if len(occupied) == 3:
            bound = sum(max(0,n-2*counts[k]-1) for k in occupied)
            assert sum(ordinary.values()) >= bound >= n-3
            three += 1
            three_tight += sum(ordinary.values()) == n-3
        for core in combinations(occupied, 3):
            size = sum(counts[k] for k in core)
            extra = n-size
            if not extra:
                continue
            base_bound = sum(max(0,size-2*counts[k]-1) for k in core)
            actual = sum(ordinary[pair] for pair in combinations(core, 2))
            assert actual >= base_bound - extra*(size//2)
            external += 1
    return two, two_positive, three, three_tight, external

if __name__ == '__main__':
    print(check())
