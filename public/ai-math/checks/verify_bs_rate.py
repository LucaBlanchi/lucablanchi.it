"""Verify C_0 < 83/25 using Python 3.10+ and the standard library."""

from fractions import Fraction as F
from math import comb as binom, factorial, lcm

n, m, nz = 68, 156, 36  # x, u and z subdivisions


def exp(x):
    return sum(x**j / factorial(j) for j in range(45))


e = exp(F(1))


def logunit(x):
    v = (1 - x) / (1 + x)
    return 2 * sum(v**j / j for j in range(1, 111, 2))


log2 = logunit(F(1, 2))


# Use floor to 48 decimal places instead of continued fractions
def time(x):
    k = 0
    while x < F(1, 2):
        x *= 2
        k += 1
    return F(((k * log2 + logunit(x)) * 10**48) // 1, 10**48)


def blossom(a, b, d, i, j):
    return sum(
        binom(i, k) * binom(d - i, j - k) * a ** (j - k) * b**k for k in range(j + 1)
    ) / binom(d, j)


def table(a, b, d):
    return [[blossom(a, b, d, i, j) for j in range(d + 1)] for i in range(d + 1)]


# Sparse dictionaries in x,u,t
C = {}
D = {}
P = {}
F1 = {}
avg = {}


def plus(d, key, v):
    d[key] = d.get(key, 0) + v


for j, (p, r) in enumerate([(4 - 2 * e, 18 * e - 48), (2, -6), (0, 6)]):
    A = (-255 * p + 137 * r) / F(100)
    B = (94 * p - 87 * r) / F(100)
    V = (j == 0) + A + B
    for k, v in enumerate([V, -2 * A, -3 * B]):
        P[j, k] = v
        C[j + 1, k] = v
        plus(avg, k, v / (j + 2))
    for k, l, v in [
        (0, 1, V),
        (0, 0, -2 * A - 3 * B / 2),
        (1, 0, 2 * A),
        (2, 0, 3 * B / 2),
    ]:
        plus(D, (j, k, l), (1 + j) * v)
        plus(D, (j + 1, k, l), v)
        plus(F1, (k, l), v)


def basis(d, g):
    return table(F(g, 8), F(g + 1, 8), d)


low = min(
    sum(x[j] * u[k] * v for (j, k), v in P.items())
    for a in range(8)
    for b in range(8)
    for x in basis(2, a)
    for u in basis(2, b)
)
if low <= F(6, 1000):
    raise ArithmeticError("Positivity test failed")
# Fold square onto y=x*z, include Jacobian x. Use antisymmetry and absolute value.
poly = {}
for (j, k, l), v in D.items():
    for (r, s), w in C.items():
        plus(poly, (j + r + 1, r, k + s, l), v * w)
        plus(poly, (j + r + 1, j, k + s, l), -v * w)


def vec():
    return [[F(0)] * 5 for _ in range(2)]


entry = vec()
for (k, l), v in F1.items():
    for s, w in avg.items():
        entry[l][k + s] += v * w
cells = []
Zgrid = [z for b in range(nz) for z in table(F(b, nz), F(b + 1, nz), 3)]
for a in range(n):
    left, right = F(a, n), F(a + 1, n)
    el, er = exp(left) + F(2, factorial(45)), exp(right) + F(2, factorial(45))
    for i, x in enumerate(table(left, right, 7)):
        weight = ((8 - i) * el + (i + 1) * er) / (9 * 8 * 4 * n * nz)
        for z in Zgrid:
            coeff = vec()
            for (j, r, k, l), v in poly.items():
                coeff[l][k] += x[j] * z[r] * v
            cells.append((coeff, weight))
cells.append((entry, e + F(2, factorial(45))))


# Integrate the log over Bernstein polynomials directly in local u.
def weights(a, b, i, lo, hi):
    length = b - a
    mass = length / 5

    def primitive(x, L, j):
        return x ** (j + 1) * (L + F(1, j + 1)) / (j + 1)

    M = F(0)
    for k in range(i, 5):
        h = binom(4, i) * binom(4 - i, k - i) * (-1) ** (k - i)
        for j in range(k + 1):
            M += (
                h
                * binom(k, j)
                * (-a) ** (k - j)
                * (primitive(b, lo, j) - primitive(a, hi, j))
                / length**k
            )
    if a == 0:
        return [(lo, mass), (None, M - lo * mass)]
    w = (M - lo * mass) / (hi - lo)
    if not 0 < w < mass:
        raise ArithmeticError("Invalid weight")
    return [(lo, mass - w), (hi, w)]


# Absorb the positive spatial weights into the controls. Clear
# denominators before summing absolute values over all spatial cells.
def scale(rows):
    den = lcm(*(x.denominator for row in rows for x in row))
    return [[x.numerator * (den // x.denominator) for x in row] for row in rows], den


rows, den = scale([[w * x for x in c + d] for (c, d), w in cells])
del cells
answer = 1 + log2 + F(1, 10**12)
for k in range(m):
    a, b = F(k, m) ** 3, F(k + 1, m) ** 3
    lo, hi = time(b), time(a) if k else F(0)
    controls, r = scale(table(a, b, 4))
    for i, (v, w, x, y, z) in enumerate(controls):
        (t, mass), (other, rem) = weights(a, b, i, lo, hi)
        if min(mass, rem) < 0:
            raise ArithmeticError("Negative weight")
        j, h = t.numerator, t.denominator
        # The second value on the first cell is the absolute slope.
        J, H = (1, 0) if other is None else (other.numerator, other.denominator)
        first = last = 0
        for a0, a1, a2, a3, a4, b0, b1, b2, b3, b4 in rows:
            alpha = a0 * v + a1 * w + a2 * x + a3 * y + a4 * z
            beta = b0 * v + b1 * w + b2 * x + b3 * y + b4 * z
            first += abs(h * alpha + j * beta)
            last += abs(H * alpha + J * beta)
        answer += (mass + F(1, 10**29)) * F(first, den * r * h)
        answer += (rem + F(1, 10**29)) * F(last, den * r * max(1, H))

print("Upper bound rounded up:", -((-answer * 10**9) // 1), "/ 1000000000")
if answer >= F(83, 25):
    raise ArithmeticError("Bound not established")
print("Verified: C_0 < 83/25")
