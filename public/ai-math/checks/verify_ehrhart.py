#!/usr/bin/env python3
"""Finite checks for Ehrhart Periods and McMullen Indices of Rational Polytopes.

Run python3 verify_ehrhart.py from the directory containing this file
(anc/ in the source ZIP). Requires Python 3.10+ and no third-party packages.

The polygon counts use three points per residue class modulo 12. For the
584 caps (dimensions 2 through 5, q = 2 through 7), compare direct slice
counts with the roots-of-unity filter on (d+1)q consecutive inputs. This
suffices since the residual has degree at most d and period dividing q.
Compute Phi_q(X^k) by taking the mean-zero periodic antidifference of
Phi_q(X^(k-1)). For q = 2 the two extension weights coincide, so only
one is tested. The three-dimensional cancellation uses q = 2 through 30.

All checks use exact arithmetic.
They test the formulas on the stated finite families, not the general theorem.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import ceil, comb, floor, lcm


def check(ok, context):
    if not ok:
        raise ArithmeticError(context)


def slices(kind, weights, a, end):
    """Count lattice points in the transverse slices by interval endpoints."""
    def count(h):
        if kind == "ray":
            return 1
        lo, hi = {"A": (0, h*a), "B": (0, h), "C": (-h, (a+1)*h),
                  "D": (-h, (2*a+1)*h)}[kind]
        return hi//a + (-lo)//a + 1

    counts = [count(h) for h in range(end+1)]
    for b in weights:
        for h in range(b, end+1):
            counts[h] += counts[h-b]
    return counts


def direct(q, j, kind, weights, size):
    N = (q-1)**2
    counts = slices(kind, weights, q-1, N*size)
    return [sum(counts[h]*(n+1+2*h)**j for h in range(n % q, n*N+1, q))
            for n in range(1, size+1)]


@lru_cache(None)
def phi(q, k):
    """Inverse transform of X^k on nontrivial q-th roots, zero at 1.

    F_k(n)-F_k(n-1)=F_(k-1)(n). The integration constant gives mean zero.
    """
    if k == 0:
        return tuple(int(i == 0)-Q(1, q) for i in range(q))
    prev = phi(q, k-1)
    values = [Q(0)]
    for i in range(1, q):
        values.append(values[-1]+prev[i])
    mean = sum(values)/q
    return tuple(x-mean for x in values)


def filtered(q, j, kind, weights, size):
    """Use the formal generating functions, independently of slice counts."""
    a = q-1
    # Keys are exponents of U,V. Keep the two formal weights separate at q=2.
    g = {"ray": {(1, 0): 1}, "A": {(2, 0): 1}, "B": {(1, 1): 1},
         "C": {(2, 0): 1, (1, 1): 2, (1, 0): -2},
         "D": {(2, 0): 2, (1, 1): 2, (1, 0): -3}}[kind]
    u = weights.count(1)
    g = {(i+u, k+len(weights)-u): c for (i, k), c in g.items()}
    result = [Q(0)]*size
    for order in range(j+1):
        # Apply rho to the current derivative, then expand X^i (1-X)^k.
        coeff = defaultdict(int)
        deriv = defaultdict(int)
        for (i, k), c in g.items():
            for t in range(k+1):
                coeff[i+t] += c*comb(k, t)*(-1)**t
            deriv[i+1, k] += c*i
            deriv[i, k+1] += c*a*k
            deriv[i, k] -= c*(i+a*k)
        values = [sum(c*phi(q, power)[r] for power, c in coeff.items())
                  for r in range(q)]
        for n in range(1, size+1):
            result[n-1] += comb(j, order)*2**order*(n+1)**(j-order)*values[n % q]
        g = {key: c for key, c in deriv.items() if c}
    return result


def polynomial(seq, d):
    for _ in range(d+1):
        seq = [b-a for a, b in zip(seq, seq[1:])]
    return not any(seq)


def check_caps():
    total = 0
    for d, q in product(range(2, 6), range(2, 8)):
        size = (d+1)*q
        for j in range(d):
            r = d-j
            for kind in (["ray"] if r == 1 else "ABCD"):
                for weights in product(sorted({1, q-1}), repeat=max(0, r-2)):
                    args = q, j, kind, weights, size
                    residual = [x-y for x, y in zip(direct(*args), filtered(*args))]
                    check(polynomial(residual, d), (d, args))
                    total += 1
    check(total == 584, total)
    print("Cap formula: 584 cases passed")
    for q in range(2, 31):
        a = direct(q, 1, "A", (), 4*q)
        c = direct(q, 1, "C", (), 4*q)
        b = direct(q, 0, "B", (1,), 4*q)
        check(polynomial([x+y+4*q*z for x, y, z in zip(a, c, b)], 3), q)
    print("Three-dimensional cancellation: q = 2 through 30 passed")


def hull(points):
    def chain(pts):
        part = []
        for x, y in pts:
            while len(part) >= 2:
                (a, b), (c, d) = part[-2:]
                if (c-a)*(y-b) > (d-b)*(x-a):
                    break
                part.pop()
            part.append((x, y))
        return part[:-1]
    pts = sorted(set(points))
    return chain(pts)+chain(reversed(pts))


def check_polygon():
    points = [(0, 0)]
    for s, (q, kind) in enumerate([(2, "ray"), (3, "A"), (3, "B"),
                                   (4, "A"), (4, "C")], 1):
        for h in (0, (q-1)**2):
            k = Q(h-1, q)
            v = Q(h, q-1)
            ends = {"ray": (-h, 1+h), "A": (0, h),
                    "B": (0, v), "C": (-v, h+v)}[kind]
            for u in ends:
                points.append((15*s+u-k, 180*s*s+24*s*(u-k)+k))
    vertices = hull(points)
    check_hull(vertices, 17, 78088, 1)
    shifted = [(x, y-6000) for x, y in vertices]
    symmetric = hull(shifted + [(-x, -y) for x, y in shifted])
    check(set(symmetric) == {(-x, -y) for x, y in symmetric}, "symmetry")
    check_hull(symmetric, 34, 1176176, 2)


def check_hull(vertices, size, area, copies):
    check(len(vertices) == size, vertices)
    denom = lcm(*(x.denominator for point in vertices for x in point))
    area2, lines = 0, []
    for (x, y), (a, b) in zip(vertices, vertices[1:]+vertices[:1]):
        area2 += x*b-y*a
        slope = Q(b-y, a-x)  # no vertical edge in this polygon
        intercept = y-slope*x
        lines.append((slope, intercept, a > x))
    # Multiply y - slope*x by the slope denominator for a primitive normal.
    index = lcm(*((m.denominator*c).denominator for m, c, _ in lines))
    check((area2, denom, index) == (2*area, 12, 2), (area2, denom, index))

    # Slice the final convex hull directly, with no cap-counting identities.
    for n in range(1, 37):
        total = 0
        for x in range(ceil(n*min(vertices)[0]), floor(n*max(vertices)[0])+1):
            lo = max(m*x+n*c
                     for m, c, lower in lines if lower)
            hi = min(m*x+n*c for m, c, lower in lines if not lower)
            total += max(0, floor(hi)-ceil(lo)+1)
        expected = area*n*n + 1 + copies*(Q(65, 6)*n - n*Q(n % 2, 2) - Q(n % 3, 3))
        check(total == expected, (n, total, expected))
    print(f"Polygon: {size} vertices, area {area}, indices (12, 2, 1), 36 counts passed")


if __name__ == "__main__":
    check_polygon()
    check_caps()
