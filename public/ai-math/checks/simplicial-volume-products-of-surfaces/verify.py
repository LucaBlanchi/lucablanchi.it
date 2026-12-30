"""Exact check of a lower bound for C_3. Python >=3.10, NumPy.
The table stores b in the integer inequality. The correction to Theta
uses b divided by 5040*10**6.
The enumerated trees here have no ranks. Pull back by forgetting ranks.
Run with assertions enabled. No LP solver required.
"""

import numpy as np, itertools as it
from pathlib import Path
from itertools import permutations, product, combinations
from functools import lru_cache as cache
from fractions import Fraction
from collections import defaultdict


def perms(n):
    return list(permutations(range(n)))


def sgn(p):
    return (-1) ** sum((x > y for i, x in enumerate(p) for y in p[i + 1 :]))


def di(n):
    return [
        (tuple(((j + k * i) % n for i in range(n))), k)
        for j in range(n)
        for k in (1, -1)
    ]


def comp(a, b):
    return tuple((a[i] for i in b))


def inv(w):
    return tuple((w.index(i) for i in range(len(w))))


def norm(w):
    n = len(w)
    s = (
        1
        if (w[1] - w[0]) % n < (w[0] - w[1]) % n
        or ((w[1] - w[0]) % n == (w[0] - w[1]) % n and (w[2] - w[0]) % n < n // 2)
        else -1
    )
    return (tuple((s * (v - w[0]) % n for v in w)), s)


def roots(l, r):
    if l == r:
        yield []
        return
    for k in range(l, r):
        for a in roots(l, k):
            for b in roots(k + 1, r):
                yield (a + b + [tuple(range(l, r + 1))])


def splits(n, a):
    return tuple(
        sorted(
            set(
                (
                    min(tuple(sorted(x)), tuple((i for i in range(n) if i not in x)))
                    for x in a
                    if 2 <= len(x) <= n - 2
                )
            )
        )
    )


def trees(n):
    return [splits(n, a) for a in roots(1, n - 1)]


T = trees(7)
U = trees(6)


def tdel(t, k):
    return U.index(splits(6, [[i - int(i > k) for i in x if i != k] for x in t]))


D = np.array([[tdel(t, k) for t in T] for k in range(7)])
H = di(6)
A = np.array([[U.index(splits(6, [comp(p, x) for x in t])) for t in U] for p, s in H])


def tops():
    n = 7
    e = tuple(range(n))
    W = [(0,) + p for p in permutations(range(1, n)) if p[0] <= 3]
    S = set()
    for i0, b in enumerate(W):
        for c in W[i0:]:
            if (b, c) in S:
                continue
            rows = (e, b, c)
            for i, j, k in [(0, 1, 2), (1, 0, 2), (2, 0, 1)]:
                r = inv(rows[i])
                for h, s in di(n):
                    p = comp(r, h)
                    u, v = sorted([norm(comp(rows[x], p))[0] for x in [j, k]])
                    S.add((u, v))
            yield rows


P = np.array(perms(7))
S = np.array([sgn(p) for p in perms(7)])


@cache(None)
def ori(w, i):
    a, b, c = np.array(w)[P[:, i : i + 3]].T
    return (np.sign(b - a) * np.sign(c - a) * np.sign(c - b)).astype(np.int8)


def theta(rows):
    return np.sum(S * ori(rows[0], 0) * ori(rows[1], 2) * ori(rows[2], 4))


def delt(w, k):
    return tuple((i - int(i > w[k]) for i in w if i != w[k]))


def normx(w):
    v, s = norm(w)
    return (v, s, H.index((tuple((s * (i - w[0]) % 6 for i in range(6))), s)))


def construct():
    e = tuple(range(6))
    V = sorted(set((norm(p)[0] for p in perms(6))))
    F = {}
    N = 0
    T = np.indices((14, 14, 14)).reshape(3, -1)
    idlist = []
    for b, c in it.combinations_with_replacement(V, 2):
        rows = (e, b, c)
        if rows in F:
            continue
        targets = defaultdict(list)
        for a, h in H:
            for m in permutations(range(3)):
                p = comp(inv(rows[m[0]]), a)
                image = [normx(comp(rows[k], p)) for k in m]
                out = tuple((t[0] for t in image))
                sign = sgn(p) * np.prod([t[1] for t in image])
                action = sum(
                    (14 ** (2 - j) * A[t[2], T[m[j]]] for j, t in enumerate(image))
                )
                targets[out].append((action, sign))
        L = np.zeros(2744, dtype=np.int32)
        for q in range(2744):
            if L[q]:
                continue
            ss = set(((v[q], s) for v, s in targets[rows]))
            if (q, -1) in ss:
                continue
            N += 1
            for j, s in ss:
                L[j] = s * N
        for out, seq in targets.items():
            t, s = seq[0]
            y = np.empty_like(L)
            y[t] = s * L
            for action, sign in seq:
                assert np.array_equal(y[action], sign * L)
            F[out] = y.reshape(14, 14, 14)
    print("N", N, len(F), flush=True)
    assert N == 137984 and len(F) == 3600
    return F


def verify():
    scale = 10**6
    x = np.loadtxt(Path(__file__).with_name("correction.csv"), dtype=np.int64)
    assert len(x) == 137985 and x[0] == 0 and (max((abs(int(i)) for i in x)) < 10**12)
    F = construct()
    mx = 0
    seen = 0
    for rs in tops():
        seen += 1
        val = np.full((42, 42, 42), scale * int(theta(rs)), dtype=np.int64)
        for k in range(7):
            v = [delt(w, k) for w in rs]
            p = inv(v[0])
            f = [normx(comp(w, p)) for w in v]
            sign = (-1) ** k * sgn(p) * int(np.prod([a[1] for a in f]))
            face = F[tuple((a[0] for a in f))]
            indices = [A[f[i][2], D[rs[i][k]]] for i in range(3)]
            ids = face[np.ix_(*indices)]
            val += sign * np.sign(ids) * x[abs(ids)]
        mx = max(mx, int(abs(val).max()))
    assert seen == 1705 and mx == 843453227
    print("Order types:", seen, "Tree triples tested:", seen * 42**3)
    print("Maximum:", mx, "Lower bound:", Fraction(5040 * scale, mx))


if __name__ == "__main__":
    verify()
