"""Finite inequalities of Sections 3.1 and 3.3. Python 3, standard library."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O")

# Endpoints / 1000, U V y z w x tau / 10^7, T / 10^6.
rows = [
    (15, 35, 1752970, 218650, 302680, 1735733, 220000, 2122244, 219721, 1028276),
    (35, 65, 2288558, 458653, 505101, 2240719, 498843, 2891241, 484687, 1067207),
    (65, 95, 2711372, 631956, 691368, 2615797, 766936, 3488490, 731644, 1114624),
    (95, 115, 2997107, 858550, 825212, 2865643, 1001256, 3905695, 940623, 1158694),
    (115, 124, 3159006, 1000493, 902819, 2994660, 1138835, 4135125, 1059712, 1187883),
    (124, 129, 3248899, 1074317, 946778, 3074515, 963625, 4258071, 891726, 1204762),
]


def series(a):
    assert 1 <= a <= 2
    z = Q(a - 1, a + 1)
    lo = 2 * sum(z**i / i for i in range(1, 63, 2))
    return lo, lo + 2 * z**63 / (63 * (1 - z*z))


def log_bounds(a):
    assert a > 0
    if a < 1:
        lo, hi = log_bounds(Q(1, a))
        return -hi, -lo
    k = 0
    while a > 2:
        a = Q(a, 2)
        k += 1
    return tuple(x + k*y for x, y in zip(series(a), series(2)))


def upper(*terms):
    return sum(c * log_bounds(a)[int(c > 0)] for c, a in terms)


def gap(s, t, u2, v2, h):
    # log t - b(s) - h H(s), where u2 and v2 are U^2 and V^2.
    return upper((1, t), (-2*s*(1-s), u2), (-s*s, v2),
                 (h*s, s), (h*(1-s), 1-s))


def groups(u, v):
    W = (1, u, v)
    result = defaultdict(list)
    for a, b, c, d in product((0, 1), repeat=4):
        result[a+b-c-d, a-d].append((a-c, W[a+b] * W[c+d]))
    return result


def check_row(left, right, *values):
    u, v, y, z, w, x, tau, t = (Q(a, 10**7) for a in values)
    t *= 10
    assert min(values) > 0 and max(x, tau) <= 1 and t >= 1 + v*v
    R = groups(u, v)

    def g(k, e):
        return (y if e else 1, z, w)[abs(k)]

    def phi(k):
        return (1, x, tau)[abs(k)] if abs(k) <= 2 else 0

    for (k, e), entries in R.items():
        for f0 in (-1, 0, 1):
            assert sum(m for f, m in entries if f == f0) <= t*g(k, e)  # (5)
        for L, alpha, beta, Z in product(range(-2, 3), (-1, 1), (-1, 1), range(-4, 5)):
            total = sum(m*g(L, a)*phi(Z + alpha*f + beta*a)
                        for f, m in entries for a in (-1, 0, 1) if (L, a) in R)
            assert total <= t*g(k, e)*phi(L)  # (4)
    assert upper((-8, u), (4, v)) < 8  # convexity
    for end in (left, right):
        assert gap(Q(end, 1000), t, u*u, v*v, 2) < -Q(3, 1000)  # (6)


last = 15
for row in rows:
    assert last == row[0] < row[1]
    check_row(*row)
    last = row[1]
assert last == 129
print("Section 3.1: (4), (5), (6) on all six intervals OK")

# Section 3.3: upper bounds on the square roots for the local sums only.
u2, v2 = Q(95, 1000), Q(17, 1000)
u, v = Q(30823, 100000), Q(13039, 100000)
assert u*u >= u2 and v*v >= v2
x, t = Q(378, 1000), Q(1279, 1000)
R = groups(u, v)
for k, sign, Z in product(range(-2, 3), (-1, 1), range(-2, 3)):
    total = sum(m*(1 if Z + sign*e == 0 else x)
                for (K, e), entries in R.items() if K == k for f, m in entries)
    assert total <= t*(1 if k == 0 else x)
assert upper((-4, u2), (2, v2)) < 16
for s in (Q(129, 1000), Q(1, 5)):
    assert gap(s, 2*t, u2, v2, 4) < -Q(19, 10000)
s = Q(1, 5)
assert upper((1, 2 + 4*s*(1-s)), (2*s, s), (2*(1-s), 1-s)) < 0
print("Section 3.3: prefix weights and entropy gaps OK")
