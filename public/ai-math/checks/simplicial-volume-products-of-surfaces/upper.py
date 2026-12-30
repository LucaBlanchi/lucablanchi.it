"""Exact check for the bound C_3 <= 6, Python 3.10+ standard library."""

from collections import Counter
from itertools import permutations
from pathlib import Path
from functools import lru_cache


def sign(p):
    return (-1) ** sum(x > y for i, x in enumerate(p) for y in p[i + 1 :])


def orientation(x, y, z):
    return sign((x, y, z))


@lru_cache(None)
def evaluation(rows):
    ans = 0
    for p in permutations(range(7)):
        term = sign(p)
        for i, w in enumerate(rows):
            term *= orientation(*(w[k] for k in p[2 * i : 2 * i + 3]))
        ans += term
    return ans


def split(n, u):
    return min(tuple(sorted(u)), tuple(i for i in range(n) if i not in u))


def parse(word, tree, coeff):
    w = tuple(map(int, word))
    t = tuple(tuple(map(int, x)) for x in tree.split(","))
    assert sorted(w) == list(range(7))
    assert len(set(t)) == len(t) == 4
    for u in t:
        assert 2 <= len(u) <= 5 and split(7, u) == u
        assert set(u) <= set(w) and len(set(u)) == len(u)
        assert sum((i + 1) % 7 not in u for i in u) == 1
        for v in t:
            # All splits use the side containing 0.
            assert set(u) <= set(v) or set(v) <= set(u) or set(u) | set(v) == set(w)
    weights = list(map(int, coeff))
    assert len(weights) == 24 and sum(weights) == 6
    return w, [(q, c) for q, c in zip(permutations(t), weights) if c]


def face(row, k):
    w, law = row
    j = w[k]
    v = tuple(i - (i > j) for i in w if i != j)
    result = Counter()
    for q, c in law:
        new = []
        for u in q:
            a = [i - (i > j) for i in u if i != j]
            if 2 <= len(a) <= 4:
                edge = split(6, a)
                if edge not in new:
                    new.append(edge)  # decreasing priorities, first wins
        assert len(new) == 3
        result[tuple(new)] += c
    return v, tuple(sorted(result.items()))


@lru_cache(None)
def transform(law, a, s):
    return tuple(
        sorted(
            (tuple(split(6, [(a + s * i) % 6 for i in u]) for u in q), c)
            for q, c in law
        )
    )


def key(rows):
    # Simultaneous permutations of six positions, factor permutations
    # and dihedral actions. The smallest first word is 012345.
    best = None
    for v, _ in rows:
        for start in range(6):
            for direction in (1, -1):
                p = tuple(v.index((start + direction * i) % 6) for i in range(6))
                t = sign(p)
                output = []
                for w, law in rows:
                    candidates = []
                    for s in (1, -1):
                        a = (-s * w[p[0]]) % 6
                        word = tuple((a + s * w[i]) % 6 for i in p)
                        candidates.append((word, a, s))
                    word, a, s = min(candidates)
                    t *= s
                    output.append((word, transform(law, a, s)))
                z = tuple(sorted(output))
                if best is None or z < best:
                    best = z
                    signs = {t}
                elif z == best:
                    signs.add(t)
    return best, sum(signs)


def main():
    boundary = Counter()
    opposite = set()
    mass = pairing = count = 0
    types = Counter()
    for line in Path(__file__).with_name("cycle.tsv").read_text().splitlines():
        c, *data = line.split()
        assert len(data) == 9
        c = int(c)
        rows = [parse(*data[a : a + 3]) for a in (0, 3, 6)]
        value = evaluation(tuple(w for w, _ in rows))
        count += 1
        mass += abs(c)
        pairing += c * value
        types[value] += c
        for j in range(7):
            z, s = key([face(row, j) for row in rows])
            if not s:
                opposite.add(z)
            boundary[z] += (-1) ** j * s * c
    print("Terms", count, "types", types, "mass", mass, "5040 times pairing", pairing)
    print("Face keys", len(boundary), "residual", sum(map(abs, boundary.values())))
    assert len(opposite) == 4
    assert count == 24 and len(boundary) == 52 and not any(boundary.values())
    assert mass == 64 and pairing == 53760 and 5040 * mass == 6 * pairing


if __name__ == "__main__":
    main()
