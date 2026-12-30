"""Independent check of the upper bound by an exact inner product."""

from itertools import permutations, combinations
from functools import cache
from collections import Counter
from pathlib import Path


def parity(p):
    return (-1) ** sum(a > b for a, b in combinations(p, 2))


@cache
def orient(w):
    # The signs of all triples determine the oriented cyclic order.
    return tuple(parity(t) for t in combinations(w, 3))


@cache
def t(rows):
    return sum(
        parity(p)
        * parity(tuple(w[i] for i in p[:3]))
        * parity(tuple(v[i] for i in p[2:5]))
        * parity(tuple(u[i] for i in p[4:]))
        for w, v, u in [rows]
        for p in permutations(range(7))
    )


def face(row, j):
    w, tree, law = row
    f = w[:j] + w[j + 1 :]
    # Encode a split by the smaller of two complementary position masks.
    clusters = []
    for a in tree.split(","):
        A = sum(1 << i for i, x in enumerate(f) if str(x) in a)
        clusters.append(min(A, 63 - A) if 2 <= A.bit_count() <= 4 else 0)
    d = Counter()
    for c, p in zip(law, permutations(clusters)):
        k = tuple(dict.fromkeys(i for i in p if i))
        assert len(k) == 3
        d[k] += int(c)
    assert sum(d.values()) == 6
    return f, tuple((a, c) for a, c in d.items() if c)


F = []
mass = pair = 0
tops = set()
for l in Path(__file__).with_name("cycle.tsv").read_text().splitlines():
    a, *fields = l.split()
    a = int(a)
    rows = list(zip(fields[::3], fields[1::3], fields[2::3]))
    w = tuple(x[0] for x in rows)
    tops.add(w)
    mass += abs(a)
    pair += a * t(w)
    for j in range(7):
        F.append(((-1) ** j * a, [face(row, j) for row in rows]))
# Norm squared of projected boundary, up to positive normalization
Y = {}
for b, G in F:
    for s in permutations(G):
        Y.setdefault(tuple(orient(w) for w, d in s), []).append(
            (b, [dict(d) for w, d in s])
        )


@cache
def trans(w, p):
    z = orient("".join(w[i] for i in p))
    return z, tuple(-x for x in z)


@cache
def bit(m, p):
    a = sum(1 << i for i, x in enumerate(p) if m >> x & 1)
    return min(a, 63 - a)


umask = range(8)  # independent reversals of the three circle orders
tot = absum = 0
for p in permutations(range(6)):
    sign = parity(p)
    for a, g in F:
        o = [trans(w, p) for w, d in g]
        for i in umask:
            k = tuple(o[j][i >> j & 1] for j in range(3))
            for b, d in Y.get(k, ()):
                val = sign * a * b * (-1) ** i.bit_count()
                # Independence gives three ordinary dot products.
                for (_, r), s in zip(g, d):
                    val *= sum(c * s.get(tuple(bit(m, p) for m in h), 0) for h, c in r)
                tot += val
                absum += abs(val)
print(mass, pair, tot, absum)
assert tot == 0 and absum > 0 and mass * 5040 == 6 * pair


def orbit(w):
    return min(sorted(min(trans(row, p)) for row in w) for p in permutations(range(7)))


assert all(
    orbit(e) not in [orbit(w) for w in tops]
    for e in [("0123456", "0125634", "0361524"), ("0123456", "0135624", "0316254")]
)
print("avoids both exceptions")
