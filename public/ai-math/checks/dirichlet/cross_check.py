"""Expand individual vectors over the rationals and check radial integration."""

from fractions import Fraction as F
import math
from verify import run


def expand(p, m, y):
    D = y["scale"]
    assert type(D) == int and D > 0
    d = m.dim
    if d == 2:
        assert m.edges == [F(13 * i, 50) for i in range(11)] + [3, 4, 6, 10]
    else:
        assert m.edges == [0] + [1 + F(i - 6, 2 * d) for i in range(1, 13)]
    assert set(m.obj) == {j * 78 for j in range(3 * m.N + 1)} and set(m.obj.values()) == {1}
    for j, (a, b) in enumerate(zip(m.edges, m.edges[1:])):
        for k in range(3):
            u = F(0)
            for h in range(k, 3):
                for t in range(h + 1):
                    u += (
                        math.comb(2, k)
                        * math.comb(2 - k, h - k)
                        * (-1) ** (h - k)
                        * math.comb(h, t)
                        * (-a) ** (h - t)
                        * d
                        * (b ** (d + t) - a ** (d + t))
                        / ((d + t) * (b - a) ** h)
                    )
            assert u == m.weights[j][k]
    # Multiply by D^2. Form the affine expression with constant in slot -1.
    r = [F(0)] * (len(p.bounds) + 1)
    for j in m.obj:
        r[j] = F(D * D)
    for key, rows in [("eq", p.eq), ("ineq", p.ineq)]:
        for i, n in y[key]:
            assert type(i) == type(n) == int and 0 <= i < len(rows)
            assert key == "eq" or n >= 0
            row, b = rows[i]
            r[-1] += b * n * D
            for j, value in row.items():
                assert 0 <= j < len(p.bounds)
                r[j] -= value * (n * D)
    for i, v in y["psd"]:
        assert type(i) == int and 0 <= i < len(p.psd)
        g = p.psd[i]
        assert len(v) == len(g) and all(type(a) == int for a in v)
        for a, x in enumerate(v):
            for b, z in enumerate(v):
                if x * z:
                    for j, c in g[a][b].items():
                        assert -1 <= j < len(p.bounds)
                        r[j] += c * (x * z)
    pay = F(0)
    for i, (l, h) in enumerate(p.bounds):
        assert l <= h
        pay += max(l * r[i], h * r[i])
    U = (r[-1] + pay) / D**2
    assert U > 0 and isinstance(U, F)
    return U


if __name__ == "__main__":
    run(expand)
