"""Finite checks for the two groups of order 3^10 in Section 7.

Run with Python 3, without dependencies: python3 verify_word_pairs.py
The pencil and distribution arguments are proved in the paper.
"""

from collections import Counter
from itertools import combinations, product

CODES = ("200022110222020200001", "210202020212012222200")
EXPECTED = (
    (4, 42, 100, 216, 240, 220, 156, 80, 31, 2, 2),
    (5, 40, 102, 209, 251, 216, 158, 73, 33, 6, 0),
)


def points(n):
    """One vector on each line in F_3^n, first nonzero entry one."""
    return [(0,) * i + (1,) + tail
            for i in range(n) for tail in product(range(3), repeat=n - i - 1)]


def dot(u, v):
    return sum(a * b for a, b in zip(u, v)) % 3


def matrix(code, x, y, z):
    # Indices start at zero. A and B have their first three rows
    # supported on the fourth and third superdiagonals, respectively.
    m = [[0] * 7 for _ in range(7)]
    for i in range(3):
        m[i][i + 4] = x
        m[i][i + 3] = y
    for (i, j), c in zip(combinations(range(7), 2), code):
        m[i][j] = (m[i][j] + z * int(c)) % 3
        m[j][i] = -m[i][j] % 3
    return m


def check(code):
    plane, space = points(3), points(7)
    radicals = {}
    for a in plane:
        m = matrix(code, *a)
        kernel = [v for v in space if all(dot(row, v) == 0 for row in m)]
        if len(kernel) != 1:
            raise ValueError(f"{code}: corank is not one at {a}")
        radicals[a] = kernel[0]

    for normal in plane:
        vectors = [radicals[a] for a in plane if dot(a, normal) == 0]
        # All 3^4 combinations must be distinct.
        columns = list(zip(*vectors))
        span = {tuple(dot(c, col) for col in columns)
                for c in product(range(3), repeat=4)}
        if len(vectors) != 4 or len(span) != 81:
            raise ValueError(f"{code}: dependent radicals on line {normal}")

    counts = Counter(sum(dot(h, v) == 0 for v in radicals.values()) for h in space)
    if len(set(radicals.values())) != 13 or sum(counts.values()) != 1093:
        raise ValueError("Unexpected projective point or hyperplane count")
    return counts


def main():
    for code, expected in zip(CODES, EXPECTED):
        counts = check(code)
        if counts != Counter({i: n for i, n in enumerate(expected) if n}):
            raise ValueError(f"{code}: unexpected intersection counts {counts}")
        print(code, ":", [counts[i] for i in range(11)])
    print("OK: 13 ranks and 13 pencils per group. Hyperplane maxima 10 and 9.")


if __name__ == "__main__":
    main()
