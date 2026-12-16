"""Exact radial moment model for the individual eigenvalue bound in Sections 2–4."""

from fractions import Fraction as F
from math import comb

# Only exact rational arithmetic and integer indexing are used.
from itertools import product


class Grid:
    def __init__(self, shape, default=0):
        self.shape = shape
        self.data = {}
        self.default = default

    def __getitem__(self, k):
        if not isinstance(k, tuple):
            k = (k,)
        if any(isinstance(v, slice) for v in k):
            ranges = [
                range(*v.indices(self.shape[i])) if isinstance(v, slice) else [v]
                for i, v in enumerate(k)
            ]
            return [self.data[t] for t in product(*ranges)]
        return self.data[k]

    def __setitem__(self, k, v):
        self.data[k] = v


def rat(x):
    return x if isinstance(x, F) else F(str(x))


class P:
    def __init__(self, x=0):
        self.a = tuple(map(rat, x)) if isinstance(x, (tuple, list)) else (rat(x),)
        while len(self.a) > 1 and self.a[-1] == 0:
            self.a = self.a[:-1]

    def __add__(self, q):
        if not isinstance(q, P):
            q = P(q)
        return P(
            [
                sum(z)
                for z in zip(
                    self.a + (F(0),) * max(0, len(q.a) - len(self.a)),
                    q.a + (F(0),) * max(0, len(self.a) - len(q.a)),
                )
            ]
        )

    __radd__ = __add__

    def __neg__(self):
        return P([-x for x in self.a])

    def __sub__(self, q):
        return self + -aspoly(q)

    def __rsub__(self, q):
        return aspoly(q) + -self

    def __mul__(self, q):
        q = aspoly(q)
        a = [F(0)] * (len(self.a) + len(q.a) - 1)
        for i, x in enumerate(self.a):
            for j, y in enumerate(q.a):
                a[i + j] += x * y
        return P(a)

    __rmul__ = __mul__

    def __truediv__(self, q):
        return self * (1 / rat(q))

    def __pow__(self, p):
        v = P(1)
        for i in range(p):
            v = v * self
        return v

    def degree(self):
        return len(self.a) - 1

    def bern(self, d):
        assert self.degree() <= d, (self.a, d)
        return [
            sum(
                (self.a[j] * F(comb(i, j), comb(d, j)) for j in range(min(i, len(self.a) - 1) + 1)),
                F(0),
            )
            for i in range(d + 1)
        ]


def aspoly(x):
    return x if isinstance(x, P) else P(x)


def bernpoly(i, d):
    return comb(d, i) * P([0, 1]) ** i * P([1, -1]) ** (d - i)


D = 3
Pmax = 2 * D - 2
DEG = 2
import os

dim = int(os.environ.get("DIRICHLET_DIMENSION", "2"))
q0 = F(dim, 2)
assert 2 <= dim <= 10
mass_cap = F(2 if dim == 2 else 3)
transition_cap = mass_cap * (q0 + 2)
if dim == 2:
    edges = [F(13 * i, 50) for i in range(11)] + list(map(F, [3, 4, 6, 10]))
else:
    edges = [F(0)] + [1 + F(i - 6, 2 * dim) for i in range(1, 13)]
R = edges[-1]
N = len(edges) - 1
r = [P([a, b - a]) for a, b in zip(edges, edges[1:])] + [P([0, 1])]
s = [x * x for x in r]


# Bernstein basis integrals with respect to d r^(d-1) dr, exactly.
def weights_at(a, b, i):
    return (
        dim
        * (b - a)
        * comb(2, i)
        * sum(
            comb(dim - 1, h) * a ** (dim - 1 - h) * (b - a) ** h / F((h + 3) * comb(h + 2, i + h))
            for h in range(dim)
        )
    )


weights = [[weights_at(a, b, i) for i in range(3)] for a, b in zip(edges, edges[1:])]
assert sum(map(sum, weights)) == R**dim
mu = list(range(2 * D))
n = 2 * D
H = Grid((Pmax + 1, Pmax + 1), -1)
for i in range(D):
    for j in range(i, Pmax + 1):
        H[i, j] = H[j, i] = n
        n += 1
K = Grid((Pmax + 1, D, D))
for p in range(Pmax + 1):
    for i in range(D):
        for j in range(i, D):
            K[p, i, j] = K[p, j, i] = n
            n += 1


def sym(m):
    global n
    A = Grid((m, m))
    for i in range(m):
        for j in range(i, m):
            A[i, j] = A[j, i] = n
            n += 1
    return A


LI = sym(D + 1)
G1 = sym(D + 1)
G2 = sym(D + 1)
# Last row/column of LI are rescaled by r. This removes singular bounds at r=0.
low = set(range(n)) - set(LI[:, D]) - set(G1[:, D]) - set(G2[:, D])
diag = (
    set(mu)
    | {K[p, i, i] for p in range(Pmax + 1) for i in range(D)}
    | {A[i, i] for A in [LI, G1, G2] for i in range(D + 1)}
)
base = N * (DEG + 1) * n
tailbase = base
momentbase = base + 3 * n
tot = momentbase + 4 * (Pmax + 2)


def moment(p, q):
    return momentbase + 4 * p + q + 1


def tid(j, d):
    return tailbase + d * n + j


rows = []
rhs = []
eq = []
erhs = []
lazy_rows = []
lazy_rhs = []


def add(z, j, v):
    j = int(j)
    v = rat(v)
    if v:
        z[j] = z.get(j, F(0)) + v


def commit(z, b, e=False, lazy=False):
    z = {j: v for j, v in z.items() if v}
    b = rat(b)
    (eq if e else lazy_rows if lazy else rows).append(z)
    (erhs if e else lazy_rhs if lazy else rhs).append(b)


def integ_cell(k, terms, z, weight=P(1)):
    const = F(0)
    # Each variable represents integral of one Bernstein basis polynomial times x_j.
    for j, v in terms:
        a = (aspoly(v) * weight).bern(DEG)
        if j == -1:
            const += sum(x * y for x, y in zip(a, weights[k]))
        else:
            for i, x in enumerate(a):
                add(z, (k * (DEG + 1) + i) * n + j, x)
    return const


def local(k, t, b=0, weight=P(1)):
    z = {}
    c = integ_cell(k, t, z, weight)
    # b is a pointwise constant.
    if b:
        c -= sum(x * y for x, y in zip(weight.bern(DEG), weights[k])) * rat(b)
    commit(z, -c)


def glob(f, b=0, e=False, extra=(), lazy=False):
    z = {}
    b = rat(b)
    for k in range(N):
        b -= integ_cell(k, f(k), z)
    for j, v in f(N):
        pp = aspoly(v)
        if j == -1:
            assert all(x == 0 for x in pp.a), ("tail constant", pp.a)
        else:
            for d, x in enumerate(pp.a):
                if x:
                    assert d <= 2, (j, pp.a)
                    add(z, tid(j, d), x)
    for j, v in extra:
        add(z, j, v)
    commit(z, b, e, lazy)


def grow(t, b=0, e=False):
    z = {}
    for j, v in t:
        add(z, j, v)
    commit(z, b, e)


def neg(z):
    return [(a, -v) for a, v in z]


def err_weighted(p):
    q = 2 * p - 1
    # w/(1-(1-w)t) <= w+(1-w)t.  For p=3 use the coarser bound.
    if q + 1 > Pmax + 1:
        return [(moment(q, 0), 1)]
    return [(moment(q + 1, 0), 1), (moment(q, 1), 1), (moment(q + 1, 1), -1)]


def err_remainder(q, deg):
    # retain t^2 even for the N=2 remainder (t^4<=t^2).
    return [(moment(q + h, 2), (-1) ** h * comb(deg, h)) for h in range(deg + 1)]


def idx(a, b):
    assert a <= Pmax and b <= Pmax
    i = min(a, D - 1)
    j = a - i
    return K[b, i, j]


def C(p):
    return [(mu[p], q0)] + [(idx(a, p - 1 - a), -1) for a in range(p)] if p else [(mu[0], q0)]


for j in range(2 * D - 1):
    glob(lambda k: [(mu[j], s[k] - 1), (mu[j + 1], 1)], e=True)
for p in range(Pmax + 1):
    for i in range(D):
        for j in range(i, D):
            k0 = idx(i + j, p)
            k1 = idx(p, i + j)
            if K[p, i, j] != k0:
                glob(lambda k: [(K[p, i, j], 1), (k0, -1)], e=True)
            if k1 < k0:
                glob(lambda k: [(k0, 1), (k1, -1)], e=True)
            if i + 1 < D:
                glob(lambda k: [(K[p, i, j], s[k] - 1), (K[p, i + 1, j], 1)], e=True)
            if j + 1 < D:
                glob(lambda k: [(K[p, i, j], s[k] - 1), (K[p, i, j + 1], 1)], e=True)
for i in range(D):
    for j in range(i, Pmax + 1):
        glob(lambda k: [(H[i, j], r[k]), (idx(i, j), -1)], e=True)
for p in range(1, Pmax + 2):
    glob(lambda k: neg(C(p)))
    glob(lambda k: C(p) + neg(C(p - 1)))


def ml(p, i, j):
    if i == D and j == D:
        return [(mu[p], 1)]
    if i == D:
        i, j = j, i
    if j == D:
        return [(H[i, p], 1)]
    return [(K[p, i, j], 1)]


def gh(k, p, i, j):
    if p:
        return [((G1 if p == 1 else G2)[i, j], 1)]
    if i == D and j == D:
        return [(-1, 1), (mu[0], -1)]
    if i == D:
        i, j = j, i
    if j == D:
        return [(mu[i], r[k]), (H[i, 0], -1)]
    return [(mu[i + j], 1), (mu[i + j + 1], -1), (K[0, i, j], -1)]


for A in [LI, G1, G2]:
    for i in range(D):
        glob(lambda k: [(A[i, D], 1 if A is LI else r[k]), (A[i, 0], -1)], e=True)
        for j in range(i, D):
            if i + 1 < D:
                glob(lambda k: [(A[i, j], s[k] - 1), (A[i + 1, j], 1)], e=True)
            if j + 1 < D:
                glob(lambda k: [(A[i, j], s[k] - 1), (A[i, j + 1], 1)], e=True)
glob(lambda k: [(LI[D, D], 1), (mu[0], -1)], e=True)
if dim == 2:
    for order in range(Pmax + 1):

        def terms(k):
            t = []
            for p in range(order + 1):
                i = min(p, D - 1)
                j = p - i
                t += [(mu[p], 1), (LI[i, j], -1), (G1[i, j], -1)]
            return t

        glob(terms, 1)

# Transition moment constraints: all polynomial identities are integrated exactly.
for p in range(Pmax + 2):
    glob(lambda k: C(p), extra=[(moment(p, 0), -1)], e=True)
for p in range(Pmax + 1):
    i = min(p, D - 1)
    j = p - i
    glob(
        lambda k: [(h, 2 * v) for h, v in gh(k, 0, i, j)],
        extra=[(moment(p, -1), -1), (moment(p, 0), 1), (moment(p + 1, 0), -1)],
        e=True,
    )
    for q, A in [(1, G1), (2, G2)]:
        glob(
            lambda k: [(A[i, j], 2)],
            extra=[(moment(p, q - 1), -1), (moment(p, q), 1), (moment(p + 1, q), -1)],
            e=True,
        )
for p in range(Pmax + 2):
    for a in range(Pmax + 2 - p):
        for q in range(-1, 3):
            for b in range(3 - q):
                grow(
                    [
                        (moment(p + i, q + j), -((-1) ** (i + j)) * comb(a, i) * comb(b, j))
                        for i in range(a + 1)
                        for j in range(b + 1)
                    ]
                )
if dim == 2:
    grow([(moment(p, 0), 1) for p in range(Pmax + 2)] + [(moment(0, 1), 1)], 2)

joint_forms = []
for a, b in [(0, 0), (1, 0), (0, 1), (0, 2)]:
    for mode in [0, 1]:
        mons = [
            (i, j) for i in range((Pmax - a) // 2 + 1) for j in range(2) if 2 * j + b + mode <= 3
        ]
        if not mons:
            continue
        fm = []
        for i, j in mons:
            row = []
            for ii, jj in mons:
                w = i + ii + a
                v = j + jj + b - 1
                z = [(moment(w, v), 1)]
                if mode:
                    z += [(moment(w + 1, v) if b == 0 else moment(w, v + 1), -1)]
                row.append(z)
            fm.append(row)
        joint_forms.append(fm)
if dim == 2:
    # Piecewise-linear compactly supported test phi. The squared radial field g^2
    # is degree 4; for DEG=2 use the exact quadratic majorant from its chord plus
    # max(0,-phi_slope)*h^2/4. Both are nonnegative on the cell.
    def test(cent, width):
        cent = rat(cent)
        width = rat(width)
        vals = [max(F(0), 1 - ((x - cent) / width) ** 2) ** 2 for x in edges]
        phi = []
        der = []
        g = []
        div = []
        g2 = []
        for k, (a, b) in enumerate(zip(edges, edges[1:])):
            h = b - a
            v = vals[k]
            w = vals[k + 1]
            p = P([v, w - v])
            d = (w - v) / h
            phi.append(p)
            der.append(P(d))
            g.append(r[k] * p)
            div.append(2 * p + r[k] * d)
            g2.append(
                g[-1] ** 2
                if DEG >= 4
                else P([a * v + max(F(0), -d) * h * h / 4, b * w - a * v]) ** 2
            )
        for x in [phi, der, g, div, g2]:
            x.append(P(0))
        return phi, der, g, div, g2

    TESTS = [
        test(c, w)
        for c, w in [
            (0, ".45"),
            (".45", ".4"),
            (".85", ".4"),
            ("1.2", ".35"),
            ("1.6", ".4"),
            (0, "1.3"),
            (0, "2.2"),
            (".55", ".65"),
            (".7", "1.0"),
        ]
    ]
    for p in range(1, Pmax + 2):
        for phi, der, g, div, g2 in TESTS[:7]:
            for sg in [-1, 1]:
                for A in map(rat, [".3", "1.5", 5]):
                    B = 2 / A
                    q = min(2 * p - 1, Pmax + 1)

                    # g^2 majorant times (1-u) >= true g^2 (1-u).
                    # Put constant inside the integral, so no numerical quadrature is used.
                    def terms(k):
                        return [(-1, -B * g2[k]), (mu[0], B * g2[k]), (mu[p], sg * div[k])] + [
                            (H[a, p - 1 - a], -sg * 2 * g[k]) for a in range(p)
                        ]

                    glob(terms, extra=[(moment(q, 1), -A)], lazy=True)
    filters = [
        (1, [(G1[1, D], 1)], 1, 2),
        (1, [(G1[1, D], 1), (G2[1, D], 1), (G2[2, D], -1)], 1, 4),
        (2, [(G1[2, D], 1)], 3, 2),
    ]
    for p, high, cp, degree in filters:
        for phi, der, g, div, g2 in TESTS:
            for sg in [-1, 1]:
                for A in map(rat, [".3", 1, 3, 10, 30]):

                    def terms(k):
                        return (
                            [(mu[p], sg * div[k]), (G1[D, D], -2 / A * g2[k])]
                            + [(j, -4 * sg * g[k] * v) for j, v in high]
                            + [(H[a, p - 1 - a], -2 * sg * g[k]) for a in range(p)]
                        )

                    glob(
                        terms, extra=[(j, -A * v) for j, v in err_remainder(cp, degree)], lazy=True
                    )
    for p in range(1, D + 1):
        for phi, der, g, div, g2 in TESTS[:7]:
            for sg in [-1, 1]:
                for A in map(rat, [".3", 1, 3, 10]):
                    glob(
                        lambda k: (
                            [(mu[p], sg * div[k]), (G1[D, D], -2 / A * g2[k])]
                            + [(H[a, p - 1 - a], -2 * sg * g[k]) for a in range(p)]
                        ),
                        extra=[(j, -A * v) for j, v in err_weighted(p)],
                        lazy=True,
                    )
    for p in range(1, D):
        cp = F((2 * p) ** (2 * p), (2 * p + 1) ** (2 * p + 1))
        for deg in [2, 4] if p == 1 else [2]:
            high = [(G1[p, p], 1)]
            if deg == 4:
                high += [(G2[1, 1], 1), (G2[1, 2], -1)]
            for phi, der, g, div, g2 in TESTS:
                for sg in [-1, 1]:
                    for A1, A2 in [
                        (rat(a), rat(b))
                        for a, b in [
                            (".2", ".2"),
                            (".6", ".4"),
                            ("1.5", "1."),
                            (4, 2),
                            (10, 4),
                            (30, 8),
                        ]
                    ]:

                        def terms(k):
                            q = phi[k]
                            return (
                                [
                                    (mu[2 * p], sg * 2 * q),
                                    (H[p, p], sg * der[k]),
                                    (G1[p, p], -2 * q * q / A1),
                                    (G1[D, D], -2 * cp / A2 * q * q),
                                ]
                                + [(K[p - 1 - h, h, p], -sg * 4 * q) for h in range(p)]
                                + [(j, -sg * 4 * q * v) for j, v in high]
                            )

                        glob(
                            terms,
                            extra=[(j, -A1 * v) for j, v in err_remainder(2 * p - 1, deg)]
                            + [(j, -A2 * v) for j, v in err_weighted(p)],
                            lazy=True,
                        )
    # Previous less precise current transport is valid and useful as well.
    for p in range(1, D):
        cp = F((2 * p) ** (2 * p), (2 * p + 1) ** (2 * p + 1))
        for phi, der, g, div, g2 in TESTS[:7]:
            for sg in [-1, 1]:
                for A1, A2 in [
                    (rat(a), rat(b)) for a, b in [(".2", ".2"), (".6", ".4"), ("1.5", "1."), (4, 2)]
                ]:
                    B = 2 * cp / A2

                    def terms(k):
                        q = phi[k]
                        return [
                            (-1, -B * q * q),
                            (mu[0], B * q * q),
                            (mu[2 * p], sg * 2 * q - 2 * q * q / A1),
                            (mu[2 * p + 1], 2 * q * q / A1),
                            (K[0, p, p], 2 * q * q / A1),
                            (H[p, p], sg * der[k]),
                        ] + [(K[p - 1 - h, h, p], -sg * 4 * q) for h in range(p)]

                    glob(terms, extra=[(moment(2 * p - 1, 1), -(A1 + A2))], lazy=True)

# Rigorous tail relaxation: all low variables are bounded in modulus by u.
# For each tail moment degree d, |int r^d x| <= int r^d u.
for d in range(3):
    for j in low:
        if j != mu[0]:
            grow([(tid(j, d), 1), (tid(mu[0], d), -1)])
            if j not in diag:
                grow([(tid(j, d), -1), (tid(mu[0], d), -1)])
grow([(tid(mu[0], 0), R * R), (tid(mu[0], 2), -1)])
grow([(tid(mu[0], 1), R), (tid(mu[0], 2), -1)])
grow([(tid(mu[0], 0), R), (tid(mu[0], 1), -1)])
# Li-Yau and the energy bound.
glob(lambda k: [(mu[0], 1)], mass_cap)
glob(lambda k: [(mu[0], s[k] - 1)])
# Tail first moment cross terms bounded by mass/R using Plancherel/Cauchy.
for A in [LI, G1, G2]:
    for i in range(D):
        for sign in [-1, 1]:
            glob(lambda k: [(mu[0], -1 / R)], extra=[(tid(A[i, D], 0 if A is LI else 1), sign)])
            for b in [R, 2 * R, 4 * R, 8 * R, 16 * R, 32 * R]:
                glob(
                    lambda k: [(mu[0], -1 / (2 * b))],
                    extra=[(tid(A[i, D], 0 if A is LI else 1), sign), (tid(mu[0], 0), -b / 2)],
                )


# Each cell: affine/degree-two PSD matrices, then integrate with positive Bernstein weights.
def build(k):
    mats = []

    def create(m, fun):
        mats.append([[fun(i, j) for j in range(m)] for i in range(m)])

    create(D, lambda i, j: [(mu[i + j + 1], 1)])
    create(D, lambda i, j: [(mu[i + j], 1), (mu[i + j + 1], -1)])
    A = D * D

    def joint(i, j):
        if i < A and j < A:
            return [(K[i // D + j // D, i % D, j % D], 1)]
        if i >= A and j >= A:
            return [(mu[i + j - 2 * A], 1)]
        if i >= A:
            i, j = j, i
        return [(H[i % D, i // D + j - A], 1)]

    create(A + D, joint)
    A2 = (D - 1) * D
    create(
        A2,
        lambda i, j: [
            (K[i // D + j // D + 1, i % D, j % D], 1),
            (K[i // D + j // D + 2, i % D, j % D], -1),
        ],
    )

    def primal(i, j):
        return gh(k, 0, i, j)

    create(D + 1, primal)
    for p in range(Pmax + 1):

        def dual(i, j):
            if i < D and j < D:
                return [(mu[i + j], 1)] + [(K[a, i, j], -1) for a in range(p + 1)]
            if i == D and j == D:
                return [(-1, 1)] + [(mu[a], -s[k]) for a in range(p + 1)]
            if i == D:
                i, j = j, i
            return [(mu[i], 1)] + [(H[i, a], -r[k]) for a in range(p + 1)]

        create(D + 1, dual)
    M = D + 1
    create(2 * M, lambda i, j: gh(k, i // M + j // M, i % M, j % M))
    create(M, lambda i, j: gh(k, 1, i, j) + neg(gh(k, 2, i, j)))
    create(M, lambda i, j: gh(k, 0, i, j) + neg(gh(k, 1, i, j)))

    def linv(i, j):
        a, b = i % M, j % M
        if i < M and j < M:
            return [(LI[a, b], 1)]
        if i >= M and j >= M:
            return ml(0, a, b) + neg(ml(1, a, b))
        return [
            (z, v * (r[k] if (i < M and a == D) or (j < M and b == D) else 1))
            for z, v in ml(0, a, b)
        ]

    create(2 * M, linv)
    create(
        M,
        lambda i, j: (
            [(LI[i, j], 1)]
            + [
                (a, -v * r[k] ** ((i == D) + (j == D)))
                for p in range(Pmax + 1)
                for a, v in ml(p, i, j)
            ]
        ),
    )

    def full(i, j):
        if i < D and j < D:
            return [(mu[i + j], 1), (LI[i, j], -1), (G1[i, j], -1)]
        if i == D and j == D:
            return [(-1, 1), (LI[D, D], -1), (G1[D, D], -s[k])]
        if i == D:
            i, j = j, i
        return [(mu[i], 1), (LI[i, D], -1), (G1[i, D], -r[k])]

    create(M, full)
    create(M, lambda i, j: ml(1, i, j) + neg(ml(2, i, j)))
    return mats


forms = []


def form_entry(k, t, weight):
    z = {}
    c = integ_cell(k, t, z, weight)
    if c:
        z[-1] = c
    return z


for k in range(N):
    # Integral inequalities valid with nonnegative Bernstein weights.
    local(k, [(mu[0], 1)], 1)
    local(k, [(mu[p], s[k]) for p in range(Pmax + 1)], 1)
    for h in range(DEG + 1):
        wt = bernpoly(h, DEG)
        for j in low:
            if j != mu[0]:
                local(k, [(j, 1), (mu[0], -1)], weight=wt)
                if j not in diag:
                    local(k, [(j, -1), (mu[0], -1)], weight=wt)
        for p in range(2 * D - 1):
            local(k, [(mu[p + 1], 1), (mu[p], -1)], weight=wt)
        for p in range(Pmax):
            for i in range(D):
                local(k, [(K[p + 1, i, i], 1), (K[p, i, i], -1)], weight=wt)
    for mat in build(k):
        deg = max(aspoly(v).degree() for row in mat for entry in row for j, v in entry)
        for h in range(DEG - deg + 1):
            wt = bernpoly(h, DEG - deg)
            forms.append([[form_entry(k, entry, wt) for entry in row] for row in mat])
# Tail PSD forms: keep each principal submatrix whose entries only involve low variables
# and constant coefficients (no constants). Then integrate with weights r^0 and r^2.
for mat in build(N):
    m = len(mat)
    indices = [
        i for i in range(m) if all(j in low and aspoly(v).degree() == 0 for j, v in mat[i][i])
    ]
    indices = [
        i
        for i in indices
        if all(all(j in low and aspoly(v).degree() == 0 for j, v in mat[i][j2]) for j2 in indices)
    ]
    if not indices:
        continue
    for d in [0, 2]:
        fm = []
        for i in indices:
            row = []
            for j in indices:
                z = {}
                for a, v in mat[i][j]:
                    add(z, tid(a, d), aspoly(v).a[0])
                row.append(z)
            fm.append(row)
        forms.append(fm)
for mat in joint_forms:
    fm = []
    for row in mat:
        rr = []
        for entry in row:
            z = {}
            for j, v in entry:
                add(z, j, v)
            rr.append(z)
        fm.append(rr)
    forms.append(fm)
# Matrix of arbitrary piecewise-linear radial test functions. Each PSD form
# encodes all linear combinations of nodal test functions, not just fixed bumps.
# For g=r phi we majorize g^2 by b^2 phi^2 in each cell [a,b].
# This is an exact outer relaxation even for signed test functions.
N0 = edges.index(F(13, 5)) if dim == 2 else N
filters = [
    (1, [(G1[1, D], 1)], 1, 2),
    (1, [(G1[1, D], 1), (G2[1, D], 1), (G2[2, D], -1)], 1, 4),
    (2, [(G1[2, D], 1)], 3, 2),
]


def affine_sum(entries):
    z = {}
    for entry, mult in entries:
        for j, v in entry.items():
            add(z, j, mult * v)
    return z


def adaptive_form(kind, p, high, err1, err2=(), A1=F(1), A2=F(1)):
    # For a test with coefficient vector t, |L(t)| <= C + Q(t).
    # Since this holds for every scalar multiple of t, [[C,L/2],[L/2,Q]] >= 0.
    C0 = {}
    for j, v in err1:
        add(C0, j, A1 * v)
    for j, v in err2:
        add(C0, j, A2 * v)
    L = [{} for _ in range(N0)]
    Q = [[{} for _ in range(N0)] for _ in range(N0)]
    cp = F((2 * p) ** (2 * p), (2 * p + 1) ** (2 * p + 1))
    for k in range(N0):
        a, b = edges[k], edges[k + 1]
        h = b - a
        basis = [(k, P([1, -1]), P(-1 / h))]
        if k + 1 < N0:
            basis.append((k + 1, P([0, 1]), P(1 / h)))
        for i, phi, der in basis:
            g = r[k] * phi
            div = dim * phi + r[k] * der
            if kind.startswith("density"):
                terms = (
                    [(mu[p], div)]
                    + [(H[j, p - 1 - j], -2 * g) for j in range(p)]
                    + [(j, -4 * g * v) for j, v in high]
                )
            else:
                terms = (
                    [(mu[2 * p], dim * phi), (H[p, p], der)]
                    + [(K[p - 1 - j, j, p], -4 * phi) for j in range(p)]
                    + [(j, -4 * phi * v) for j, v in high]
                )
            z = form_entry(k, terms, P(1))
            for j, v in z.items():
                add(L[i], j, v / 2)
            for i2, phi2, _ in basis:
                q = phi * phi2
                if kind == "density_weighted":
                    terms = [(G1[D, D], 2 / A1 * b * b * q)]
                elif kind == "density_unweighted":
                    terms = [(-1, 2 / A1 * b * b * q), (mu[0], -2 / A1 * b * b * q)]
                elif kind == "current_weighted":
                    terms = [(G1[p, p], 2 / A1 * q), (G1[D, D], 2 * cp / A2 * q)]
                elif kind == "current_unweighted":
                    terms = [
                        (mu[2 * p], 2 / A1 * q),
                        (mu[2 * p + 1], -2 / A1 * q),
                        (K[0, p, p], -2 / A1 * q),
                        (-1, 2 * cp / A2 * q),
                        (mu[0], -2 * cp / A2 * q),
                    ]
                else:
                    raise ValueError(kind)
                z = form_entry(k, terms, P(1))
                for j, v in z.items():
                    add(Q[i][i2], j, v)
    forms.append([[C0] + L] + [[L[i]] + Q[i] for i in range(N0)])


for p in range(1, Pmax + 2):
    adaptive_form("density_unweighted", p, [], [(moment(min(2 * p - 1, Pmax + 1), 1), 1)])
for p in range(1, D + 1):
    adaptive_form("density_weighted", p, [], err_weighted(p))
for p, high, q, deg in filters:
    adaptive_form("density_weighted", p, high, err_remainder(q, deg))
for p in range(1, D):
    for A1, A2 in [(F(1), F(1)), (F(1), F(1, 4)), (F(1), F(4))]:
        adaptive_form(
            "current_unweighted",
            p,
            [],
            [(moment(2 * p - 1, 1), 1)],
            [(moment(2 * p - 1, 1), 1)],
            A1,
            A2,
        )
        for deg in [2, 4] if p == 1 else [2]:
            high = [(G1[p, p], 1)]
            if deg == 4:
                high += [(G2[1, 1], 1), (G2[1, 2], -1)]
            adaptive_form(
                "current_weighted", p, high, err_remainder(2 * p - 1, deg), err_weighted(p), A1, A2
            )

# Stronger intracell moment coupling. For a pointwise PSD matrix A(r),
# take the Gram matrix of vector-valued tests with affine coefficients.
# Only duplicate rows whose polynomial degrees permit exact integration at degree 2.
for k in range(N):
    for mat in build(k):
        m = len(mat)
        deg = [[max([aspoly(v).degree() for j, v in entry] + [0]) for entry in row] for row in mat]
        chosen = []
        for i in range(m):
            if deg[i][i] == 0 and max(deg[i]) <= 1 and all(deg[i][j] == 0 for j in chosen):
                chosen.append(i)
        if not chosen:
            continue
        desc = (
            [(i, P([1, -1])) for i in chosen]
            + [(i, P([0, 1])) for i in chosen]
            + [(i, P(1)) for i in range(m) if i not in chosen]
        )
        forms.append([[form_entry(k, mat[i][j], a * b) for j, b in desc] for i, a in desc])
    # Scalar moment consistency for the most important occupation variables.
    for terms in (
        [[(mu[0], 1)], [(-1, 1), (mu[0], -1)]]
        + [[(mu[j], 1)] for j in range(1, 2 * D)]
        + [[(mu[j], 1), (mu[j + 1], -1)] for j in range(2 * D - 1)]
    ):
        forms.append(
            [
                [form_entry(k, terms, a * b) for b in [P([1, -1]), P([0, 1])]]
                for a in [P([1, -1]), P([0, 1])]
            ]
        )


# Cross-correlated residual Gram matrix (all test functions share the same high space).
def coupled_transport(specs, weighted=True, sharper=False):
    m = len(specs)
    nt = N0
    A = [[{} for _ in specs] for _ in specs]
    for i, (p, n0) in enumerate(specs):
        for j, (q, n1) in enumerate(specs):
            a = p + q - 1
            d = n0 + n1
            for h in range(d + 1):
                coeff = 8 * (-1) ** h * comb(d, h)
                b = d + (not weighted)
                if sharper:
                    add(A[i][j], moment(a + h + 1, b), coeff)
                    add(A[i][j], moment(a + h, b + 1), coeff)
                    add(A[i][j], moment(a + h + 1, b + 1), -coeff)
                else:
                    add(A[i][j], moment(a + h, b), coeff)
    B = [[{} for _ in range(nt)] for _ in range(nt)]
    L = [[{} for _ in range(nt)] for _ in specs]
    for k in range(nt):
        a, b = edges[k], edges[k + 1]
        h = b - a
        basis = [(k, P([1, -1]), P(-1 / h))]
        if k + 1 < nt:
            basis.append((k + 1, P([0, 1]), P(1 / h)))
        for i, phi, der in basis:
            g = r[k] * phi
            div = dim * phi + r[k] * der
            for j, (p, n0) in enumerate(specs):
                terms = [(mu[p], div)] + [(H[v, p - 1 - v], -2 * g) for v in range(p)]
                if n0 >= 1:
                    terms += [(G1[p, D], -4 * g)]
                if n0 >= 2:
                    terms += [(G2[p, D], -4 * g), (G2[p + 1, D], 4 * g)]
                for ix, v in form_entry(k, terms, P(1)).items():
                    add(L[j][i], ix, v)
            for i2, phi2, _ in basis:
                terms = (
                    [(G1[D, D], b * b * phi * phi2)]
                    if weighted
                    else [(-1, b * b * phi * phi2), (mu[0], -b * b * phi * phi2)]
                )
                for ix, v in form_entry(k, terms, P(1)).items():
                    add(B[i][i2], ix, v)
    forms.append(
        [A[i] + L[i] for i in range(m)] + [[L[i][j] for i in range(m)] + B[j] for j in range(nt)]
    )


coupled_transport([(1, 0), (2, 0), (3, 0), (1, 1), (2, 1)], True)
coupled_transport([(1, 0), (2, 0), (3, 0)], False)
coupled_transport([(1, 0), (2, 0)], True, True)
coupled_transport([(1, 0), (2, 0)], False, True)
# Mixed localizing moment matrices for the positive measure Y times the crossing measure.
for a, b in [(0, 0), (1, 0), (0, 1), (1, 1), (0, 2), (1, 2)]:
    for c, d in [(0, 0), (1, 0), (0, 1), (1, 1)]:
        mons = [
            (i, j) for i in range(3) for j in range(2) if 2 * i + a + c <= 5 and 2 * j + b + d <= 3
        ]
        if len(mons) < 2:
            continue
        fm = []
        for i, j in mons:
            row = []
            for ii, jj in mons:
                z = {}
                for h in range(c + 1):
                    for v in range(d + 1):
                        add(z, moment(i + ii + a + h, j + jj + b + v - 1), (-1) ** (h + v))
                row.append(z)
            fm.append(row)
        forms.append(fm)


# Coupling the density and current transport remainders for the same filter.
# The commutator part of the current error pairs the SAME residual operator
# with D_Q^{-1/2}R_a W^p q instead of theta_a D_Q^{-1/2}Qe.
def coupled_current(p, Nser, A1, A2):
    nt = N0
    span = 2 * nt
    C0 = {}
    L = [{} for _ in range(span)]
    Q = [[{} for _ in range(span)] for _ in range(span)]
    er = err_weighted(p) if Nser == 0 else err_remainder(2 * p - 1, 2 * Nser)
    for j, v in er:
        add(C0, j, A1 * v)
    for j, v in err_weighted(p):
        add(C0, j, A2 * v)
    cp = F((2 * p) ** (2 * p), (2 * p + 1) ** (2 * p + 1))
    high = [(G1[p, D], 1)] if Nser else []
    high2 = [(G1[p, p], 1)] if Nser else []
    if Nser == 2:
        high += [(G2[p, D], 1), (G2[p + 1, D], -1)]
        high2 += [(G2[p, p], 1), (G2[p, p + 1], -1)]
    for k in range(nt):
        a, b = edges[k], edges[k + 1]
        h = b - a
        basis = [(k, P([1, -1]), P(-1 / h))]
        if k + 1 < nt:
            basis.append((k + 1, P([0, 1]), P(1 / h)))
        for i, psi, der in basis:
            phi = r[k] * psi
            phi_der = psi + r[k] * der
            div = dim * psi + r[k] * der
            den = (
                [(mu[p], div)]
                + [(H[v, p - 1 - v], -2 * phi) for v in range(p)]
                + [(j, -4 * phi * v) for j, v in high]
            )
            cur = (
                [(mu[2 * p], dim * phi), (H[p, p], phi_der)]
                + [(K[p - 1 - v, v, p], -4 * phi) for v in range(p)]
                + [(j, -4 * phi * v) for j, v in high2]
            )
            for off, terms in [(0, den), (nt, cur)]:
                for j, v in form_entry(k, terms, P(1)).items():
                    add(L[i + off], j, v / 2)
            for i2, psi2, _ in basis:
                w = b * b * psi * psi2
                for a0, b0, terms in [
                    (0, 0, [(G1[D, D], 2 * w / A1)]),
                    (0, nt, [(G1[p, D], 2 * w / A1)]),
                    (nt, 0, [(G1[p, D], 2 * w / A1)]),
                    (nt, nt, [(G1[p, p], 2 * w / A1), (G1[D, D], 2 * cp * w / A2)]),
                ]:
                    for j, v in form_entry(k, terms, P(1)).items():
                        add(Q[i + a0][i2 + b0], j, v)
    forms.append([[C0] + L] + [[L[i]] + Q[i] for i in range(span)])


if dim == 2:
    for p, Nser in [(1, 0), (1, 1), (1, 2), (2, 0), (2, 1)]:
        for A1, A2 in [(F(1), F(1)), (F(1), F(1, 4)), (F(1, 4), F(1)), (F(4), F(1))]:
            coupled_current(p, Nser, A1, A2)
else:
    for p, Nser in [(1, 2), (2, 1)]:
        for A1, A2 in [(F(4), F(1)), (F(1), F(1))]:
            coupled_current(p, Nser, A1, A2)


# Finite bounds, with exact rational scales. A variable is an integral, not a sample.
bounds = []
for k in range(N):
    a = edges[k]
    for w in weights[k]:
        for j in range(n):
            b = w
            if a > 0:
                if j in low:
                    b = min(w, mass_cap / a**2)
                if j in LI[:D, D]:
                    b = min(w, mass_cap / a)
                if j in G1[:D, D] or j in G2[:D, D]:
                    b = min(w, mass_cap / a**2)
                if j == G1[D, D] or j == G2[D, D]:
                    b = min(w, w / a**2)
            if j == LI[D, D]:
                b = min(w, mass_cap)
            bounds.append((F(0) if j in diag else -b, b))
for d in range(3):
    for j in range(n):
        b = F(0)
        if j in low:
            b = mass_cap / R ** (2 - d)
        if j == LI[D, D] and d == 0:
            b = mass_cap
        if j in LI[:D, D] and d == 0:
            b = mass_cap / R
        if (j in G1[:D, D] or j in G2[:D, D]) and d == 1:
            b = mass_cap / R
        bounds.append((F(0) if j in diag else -b, b))
bounds += [(F(0), transition_cap)] * (4 * (Pmax + 2))
assert len(bounds) == tot
obj = {tid(mu[0], 0): F(1)}
for k in range(N):
    for h in range(DEG + 1):
        obj[(k * (DEG + 1) + h) * n + mu[0]] = F(1)
