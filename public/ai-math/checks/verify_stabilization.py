"""Unbounded Stabilization Gains and the Distribution of Addition Chain Lengths. Python 3.9+.
Polynomials map masks to coefficients scaled by 16.
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, permutations
from math import prod

BITS = (1, 2, 4, 8)  # p,q,r,t
POINTS = (0, *BITS, 3, 6, 9)


def check(condition, data):
    if not condition:
        raise ValueError(data)


def supports():
    diff = Counter(tuple(int(bool(a & b)) - int(bool(c & b)) for b in BITS)
                   for a, c in permutations(POINTS, 2))
    check(max(diff.values()) == 3, diff)
    table = defaultdict(list)
    allowed = [r for r in range(1, 16) if all(r & x != x for x in POINTS[5:])]
    for rows in permutations(allowed, 4):
        det = sum(prod(-1 if a > b else 1 for i, a in enumerate(p) for b in p[i+1:])
                  for p in permutations(BITS) if all(r & b for r, b in zip(rows, p)))
        if det:
            image = tuple(sum(b for b, row in zip(BITS, rows) if row & x)
                          for x in POINTS)
            table[frozenset(image)].append((rows, image))
    return table


def generate(current, remote, levels, sources):
    # Positive i denotes an addition at occupied level i, negative -i
    # the base on the run leading to occupied level i.
    j = len(sources)
    if j == 4:
        yield current[-1], levels, sources, 0
    else:
        for f in current:
            for h, origin in remote:
                new = f | {mask | BITS[j]: v for mask, v in h.items()}
                yield from generate(current + [new], remote,
                                    levels[:-1] + (levels[-1]+1,), sources + (origin,))
    if levels[-1] == 0:
        return
    i = len(levels)
    saved = remote + [(f, i) for f in current[1:]]
    for f, g in combinations_with_replacement(current, 2):
        sums = {x: f.get(x, 0) + g.get(x, 0) for x in f.keys() | g.keys()}
        check(all(v % 2 == 0 for v in sums.values()), sums)
        base = {x: v // 2 for x, v in sums.items()}
        if j == 4:
            yield base, levels, sources, 1
        else:
            yield from generate([base], saved + [(base, -i-1)], levels + (0,), sources)


def verify():
    table = supports()
    terminals = matches = 0
    records = set()
    for poly, levels, sources, transition in generate([{0: 16}], [({0: 16}, -1)], (0,), ()):
        terminals += 1
        for rows, image in table.get(frozenset(poly), ()):
            if any(v & (v-1) for v in poly.values()):
                continue
            zero, p, q, r, t, pq, qr, pt = (poly[x].bit_length()-5 for x in image)
            check(zero == 0, poly)
            if (pq-p-q, qr-q-r, pt-p-t) != (1, 1, 1):
                continue
            matches += 1
            record = (rows, levels, sources, (p, q, r, t), transition)
            records.add(record)
            check(rows[:2] in ((1, 4), (2, 8)) and set(rows) == set(BITS), record)
            check(levels in ((2, 1, 1), (2, 2)) and sources == (-1, -1, 1, 1), record)
            check({p, q, r, t} <= {-1, 0}, record)
            if levels == (2, 1, 1) and rows[2] < rows[3]:
                check(r + t + transition >= -1, record)
    counts = Counter((rows, levels) for rows, levels, *_ in records)
    expected = {(rows, levels): n
                for rows in ((1,4,2,8), (1,4,8,2), (2,8,1,4), (2,8,4,1))
                for levels, n in (((2,1,1), 6), ((2,2), 4))}
    check(counts == expected, counts)
    check((terminals, matches, len(records)) == (41640, 44, 40), (terminals, matches))
    print(f"Verified {terminals} terminals, {matches} matches, {len(records)} records.")


if __name__ == "__main__":
    verify()
