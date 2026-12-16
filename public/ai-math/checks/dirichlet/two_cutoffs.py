"""Outer moment model for two spectral cutoffs on continuous ranges."""

from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise SystemExit("Run without -O so that all verification assertions are enabled.")

import model as reference
from inverse_energy import extra_forms

cap = reference.mass_cap
current_cap = 20 if reference.dim == 2 else 100


def add(*terms):
    out = {}
    for scale, row in terms:
        for index, value in row.items():
            out[index] = out.get(index, 0) + scale * value
    return {i: x for i, x in out.items() if x}


def total(rows):
    return add(*((1, row) for row in rows))


def atom(index):
    return {index: F(1)}


class Program:
    def __init__(self):
        self.bounds = list(reference.bounds)
        self.eq = list(zip(reference.eq, reference.erhs))
        self.ineq = list(
            zip(reference.rows + reference.lazy_rows, reference.rhs + reference.lazy_rhs)
        )
        self.psd = list(reference.forms) + (list(extra_forms()) if reference.dim == 2 else [])

    def variable(self, lower, upper):
        index = len(self.bounds)
        self.bounds.append((F(lower), F(upper)))
        return atom(index)

    def equation(self, left, right):
        self.eq.append((add((1, left), (-1, right)), F(0)))

    def row(self, left, right=0):
        self.ineq.append((left, F(right)))

    def le(self, left, right):
        self.row(add((1, left), (-1, right)))

    def constant(self, value):
        return {-1: F(value)} if value else {}

    def quadratic(self, fields):
        self.psd.append(fields)


def matrix(n, entry):
    rows = [[{} for j in range(n)] for i in range(n)]
    for i in range(n):
        for j in range(i, n):
            rows[i][j] = rows[j][i] = entry(i, j)
    return rows


def intervals(a, b, steps):
    return [(a + (b - a) * i / steps, a + (b - a) * (i + 1) / steps) for i in range(steps)]


def box_range(box, thresholds):
    x, X, t, T, _ = box
    gaplo = max(F(0), 1 - X * T)
    gaphi = 1 - x * t
    ranges = []
    for z in thresholds:
        if z is None:
            ranges.append((F(1), F(1)))
        else:
            lo = max(F(-1), 1 - 2 * (z - x) * T / gaplo) if gaplo else F(-1)
            hi = min(F(1), 1 - 2 * (z - X) * t / gaphi) if gaphi else F(1)
            ranges.append((lo, hi))
    values = [g * a * b / 2 for g, a, b in product((gaplo, gaphi), *ranges)]
    return min(values), max(values)


def model(cut, steps, use_weak, local=False, signed=False):
    p = Program()
    Pdim = reference.q0
    dim = reference.dim

    P = reference.P
    degree = reference.DEG
    d = reference.N
    h = 1 - cut

    def index(cell, k, field):
        return (cell * (degree + 1) + k) * reference.n + field

    def base(cell, field, k):
        return atom(index(cell, k, field)) if cell < d else atom(reference.tid(field, k))

    def integral(field):
        return total(
            [base(cell, field, k) for cell in range(d) for k in range(degree + 1)]
            + [base(d, field, 0)]
        )

    # Positive measures in 1-X on each spectral interval, for every
    # radial Bernstein weight and the first three weights in the tail.
    low = {}
    for cell in range(d + 1):
        for k in range(degree + 1):
            bound = reference.weights[cell][k] if cell < d else cap / reference.R ** (2 - k)
            for band, (l, u) in enumerate(((h, F(1)), (F(0), h))):

                def moment(j):
                    if band == 0:
                        return p.variable(0, bound)
                    return add((1, base(cell, reference.mu[j], k)), (-1, low[cell, k, 0, j]))

                for j in range(6):
                    low[cell, k, band, j] = moment(j)

                def U(j):
                    return low[cell, k, band, j]

                for z, sg in ((l, 1), (u, -1)):
                    p.quadratic(
                        matrix(3, lambda i, j: add((sg, U(i + j + 1)), (-sg * z, U(i + j))))
                    )
            if cell < d:
                for j in (0, 1, 2):
                    for band in (0, 1):
                        p.le(low[cell, k, band, j], base(cell, reference.mu[j], k))

    def band_int(band, j, weight=lambda cell: P(1), tail=0):
        return total(
            [
                total(
                    [
                        add((co, low[cell, k, band, j]))
                        for k, co in enumerate(weight(cell).bern(degree))
                    ]
                )
                for cell in range(d)
            ]
            + ([low[d, tail, band, j]] if tail is not None else [])
        )

    mass = [band_int(b, 0) for b in (0, 1)]
    energy = [add((1, mass[b]), (-1, band_int(b, 1))) for b in (0, 1)]
    second = [add((2, energy[b]), (-1, mass[b]), (1, band_int(b, 2))) for b in (0, 1)]
    for b in (0, 1):
        p.equation(band_int(b, 0, lambda c: reference.s[c], 2), energy[b])
        if b == 0:
            p.row(mass[b], cap * cut ** int(Pdim))
            p.row(add((cut, mass[b]), (-1, energy[b])), cut ** (1 + int(Pdim)) / (1 + Pdim))
            p.row(
                add((cut**2, mass[b]), (-2 * cut, energy[b]), (1, second[b])),
                2 * cut ** (2 + int(Pdim)) / ((1 + Pdim) * (2 + Pdim)),
            )
            p.row(
                add(
                    (cut**2, mass[b]), (-(2 + 2 / Pdim) * cut, energy[b]), (1 + 2 / Pdim, second[b])
                )
            )
    boxes = {}
    for pair, (x, X, t, T) in enumerate(((0, cut, 1, 1 / cut), (0, cut, 0, 1), (cut, 1, 0, 1))):
        boxes[pair] = [
            (l, u, v, w, p.variable(0, reference.transition_cap))
            for (l, u), (v, w) in product(
                intervals(F(x), F(X), steps), intervals(F(t), F(T), steps)
            )
        ]
    AB, AC, BC = (boxes[i] for i in range(3))

    def boxed(group, function):
        return total([add((function(x, X, t, T), row)) for x, X, t, T, row in group])

    def enclosure(row, up, down, fn, gn=lambda x, X, t, T: (0, 0)):
        for mode, sign in ((0, -1), (1, 1)):
            a = boxed(up, lambda *b: fn(*b)[mode])
            b = boxed(down, lambda *b: gn(*b)[1 - mode])
            p.row(add((sign, row), (-sign, a), (sign, b)))

    def gamma(x, X, t, T):
        return t, T

    def spectral_energy(x, X, t, T):
        return x * t, X * T

    def weighted_source(x, X, t, T):
        return x * x * t, X * X * T

    for j in range(6):
        for q in range(4):
            enclosure(
                atom(reference.moment(j, q - 1)),
                AC + BC,
                [],
                lambda x, X, t, T: ((1 - X) ** j * t**q, (1 - x) ** j * T**q),
            )
    internal = [p.variable(0, cap) for _ in range(2)]
    internal_weight = [p.variable(0, cap) for _ in range(2)]
    cross = p.variable(0, cap)
    enclosure(cross, AB, [], lambda x, X, t, T: (max(F(0), 1 - X * T) / 2, (1 - x * t) / 2))
    p.equation(integral(reference.K[0, 0, 0]), add((1, internal[0]), (1, internal[1]), (2, cross)))
    for i, (up, dn, l, u) in enumerate(((AB + AC, [], 0, cut), (BC, AB, cut, F(1)))):
        enclosure(add((Pdim, mass[i])), up, dn, gamma, gamma)
        enclosure(
            add((Pdim, energy[i]), (1, internal[i])), up, dn, spectral_energy, lambda *b: (1, 1)
        )
        p.le(add((l, internal[i])), internal_weight[i])
        p.le(internal_weight[i], add((u, internal[i])))
        # At a downward edge the coefficient is Y=1/t. AB has t>=1.
        enclosure(
            add((Pdim, second[i]), (2, internal_weight[i])),
            up,
            dn,
            weighted_source,
            lambda x, X, t, T: (1 / T, 1 / t),
        )
    for group in (AB + AC, AC + BC):
        if dim == 2:
            p.row(boxed(group, lambda x, X, t, T: t / X + t * t), 2)
        p.row(boxed(group, lambda x, X, t, T: 1), reference.transition_cap)

    if not use_weak and not local:
        return p

    # Weak, simultaneous transport. All functions below are integrated
    # against d r^(d-1) dr. The Gram vectors use g=r*phi for the radial test.
    cells = reference.N0
    nodes = []
    for n in range(cells):
        table = []
        for c in range(d):
            a, b = reference.edges[c : c + 2]
            if n == c:
                table.append(P([1, -1]))
            elif n == c + 1:
                table.append(P([0, 1]))
            else:
                table.append(P())
        nodes.append(table)

    def coeff(cell, poly, fields):
        return total([add((w, fields[k])) for k, w in enumerate(poly.bern(degree))])

    radial = {}
    for n, test in enumerate(nodes):
        for z in (cut, F(1)):
            upper, lower = [], []
            for cell, phi in enumerate(test):
                if not any(phi.a):
                    continue
                a, b = reference.edges[cell : cell + 2]
                f = [
                    (low[cell, k, 0, 0] if z == cut else base(cell, reference.mu[0], k))
                    for k in range(degree + 1)
                ]
                chord = P([a * a, b * b - a * a])
                upper.append(coeff(cell, phi * chord, f))
                lower.append(coeff(cell, phi * (chord - (b - a) ** 2 / 4), f))
            q = p.variable(0, cap)
            p.le(total(lower), q)
            p.le(q, total(upper))
            radial[z, n] = q

    def weak(z, n):
        values = []
        for cell, phi in enumerate(nodes[n]):
            if not any(phi.a):
                continue
            r = reference.r[cell]
            dr = reference.edges[cell + 1] - reference.edges[cell]
            derivative = (phi.a[1] / dr) if len(phi.a) > 1 else F(0)
            div = dim * phi + derivative * r
            if z == cut:
                deficit = [
                    add((1, low[cell, k, 0, 1]), (-h, low[cell, k, 0, 0]))
                    for k in range(degree + 1)
                ]
            else:
                deficit = [base(cell, reference.mu[1], k) for k in range(degree + 1)]
            values.append(add((-F(1, 2), coeff(cell, div, deficit))))
        return total([radial[z, n]] + values)

    def source_raw(n):
        values = [radial[F(1), n]]
        for cell, phi in enumerate(nodes[n]):
            if any(phi.a):
                values.append(
                    reference.form_entry(
                        cell, [(reference.H[0, 0], -reference.r[cell] * phi)], P(1)
                    )
                )
        return total(values)

    def vacancy(receiver, i, j):
        values = []
        for cell in range(cells):
            w = nodes[i][cell] * nodes[j][cell] * reference.edges[cell + 1] ** 2
            if receiver == 1:
                fields = [low[cell, k, 1, 0] for k in range(degree + 1)]
            else:
                fields = [
                    add(
                        (1, p.constant(reference.weights[cell][k])),
                        (-1, base(cell, reference.mu[0], k)),
                    )
                    for k in range(degree + 1)
                ]
            values.append(coeff(cell, w, fields))
        return total(values)

    if use_weak:
        B = [p.variable(-current_cap, current_cap) for _ in nodes]
        for recv, edges, labels in ((1, AB, (cut,)), (2, AC + BC, (cut, F(1), None))):
            size = len(labels)

            def entry(i, j):
                if j < size:
                    u, v = labels[i], labels[j]
                    # B->C crosses 1 only. Its raw column is retained.
                    group = edges if recv == 1 or cut not in (u, v) else AC
                    value = p.variable(-cap, cap)
                    enclosure(value, group, [], lambda *args: box_range((*args, None), (u, v)))
                    return value
                if i >= size:
                    return vacancy(recv, i - size, j - size)
                k = j - size
                if recv == 1:
                    return B[k]
                if i == 0:
                    return add((1, weak(cut, k)), (-1, B[k]))
                if i == 1:
                    return weak(F(1), k)
                return source_raw(k)

            p.quadratic(matrix(size + len(nodes), entry))
    if local:
        add_local(
            p,
            cut,
            AB,
            boxes,
            base,
            low,
            internal,
            cross,
            nodes,
            weak,
            enclosure,
            coeff,
            use_weak,
            signed,
        )

    return p


def add_local(
    p, cut, AB, boxes, base, low, internal, cross, nodes, weak, enclosure, coeff, use_weak, signed
):
    P = reference.P
    degree = reference.DEG
    d = reference.N
    # (source band, cutoff), with cutoff None for raw gradients.
    labels = [
        [(0, None), (1, None)],
        [(0, None), (1, None), (0, cut)],
        [(0, None), (1, None), (0, cut), (0, F(1)), (1, F(1))],
    ]
    if not use_weak:
        labels = [ds[:2] for ds in labels]
    gs = {}
    hs = {}
    js = {}

    def sum_blocks(fields, recv, i, j):
        return total(
            [fields[recv, c, k][i][j] for c in range(d) for k in range(degree + 1)]
            + [fields[recv, d, 0][i][j]]
        )

    for c in range(d + 1):
        for k in range(degree + 1 if c < d else 1):
            t = c, k
            pop = [low[c, k, i, 0] for i in (0, 1)]
            energies = [add((1, pop[i]), (-1, low[c, k, i, 1])) for i in (0, 1)]
            direction = [
                *pop,
                add((1, p.constant(reference.weights[c][k])), (-1, base(c, reference.mu[0], k)))
                if c < d
                else {},
            ]
            for recv, ds in enumerate(labels):
                key = recv, *t
                n = len(ds)
                g = gs[key] = matrix(n, lambda i, j: p.variable(0 if i == j else -cap, cap))
                inv = js[key] = matrix(2, lambda i, j: p.variable(0 if i == j else -cap, cap))
                if c < d:
                    h = hs[key] = [p.variable(-current_cap, current_cap) for _ in ds]
                    p.quadratic([row + [hi] for row, hi in zip(g, h)] + [h + [direction[recv]]])
                    if recv < 2:
                        p.quadratic(
                            [row + [hi] for row, hi in zip(inv, h[:2])] + [h[:2] + [energies[recv]]]
                        )
                else:
                    p.quadratic(g)
                if recv < 2:
                    hi = cut if recv == 0 else F(1)
                    p.quadratic(matrix(2, lambda i, j: add((1, inv[i][j]), (-1 / hi, g[i][j]))))
                else:
                    p.quadratic(inv)
                if recv > 0:
                    lo = cut if recv == 1 else F(1)
                    p.quadratic(matrix(2, lambda i, j: add((-1, inv[i][j]), (1 / lo, g[i][j]))))
            for i, j in ((0, 0), (0, 1), (1, 1)):
                p.equation(
                    total([gs[recv, *t][i][j] for recv in range(3)]), energies[i] if i == j else {}
                )
            p.quadratic(
                matrix(
                    2,
                    lambda i, j: add(
                        (1, pop[i] if i == j else {}),
                        (-1, total([js[recv, *t][i][j] for recv in range(3)])),
                    ),
                )
            )
            p.equation(
                total([gs[recv, *t][i][j] for recv, i, j in product(range(2), repeat=3)]),
                base(c, reference.K[0, 0, 0], k),
            )
            if c < d:
                p.equation(
                    total([js[2, *t][i][j] for i, j in product(range(2), repeat=2)]),
                    base(c, reference.G1[0, 0], k),
                )
                p.equation(hs[0, *t][1], hs[1, *t][0])
                p.equation(
                    total([hs[recv, *t][i] for recv, i in product(range(2), repeat=2)]),
                    base(c, reference.H[0, 0], k),
                )
                a, b = reference.edges[c : c + 2]
                for i in range(2):
                    current = total([hs[recv, *t][i] for recv in range(3)])
                    p.le(add((a, pop[i])), current)
                    p.le(current, add((b, pop[i])))

    for c in range(d):
        r = reference.r[c]
        for i, k in product(range(2), repeat=2):
            phi = reference.bernpoly(k, 1)
            p.equation(
                total(
                    [
                        coeff(c, phi, [hs[recv, c, j][i] for j in range(degree + 1)])
                        for recv in range(3)
                    ]
                ),
                coeff(c, r * phi, [low[c, j, i, 0] for j in range(degree + 1)]),
            )

    def test_current(recv, i, test):
        return total(
            [
                coeff(c, reference.r[c] * phi, [hs[recv, c, k][i] for k in range(degree + 1)])
                for c, phi in enumerate(test)
                if any(phi.a)
            ]
        )

    if signed:
        tail = []
        for recv in range(2):
            for i in range(2):
                weighted = p.variable(-cap / reference.R, cap / reference.R)
                tail.append(weighted)
                g = gs[recv, d, 0][i][i]
                vacancy = low[d, 2, recv, 0]
                p.quadratic([[vacancy, weighted], [weighted, g]])
                rH = total(
                    [
                        coeff(c, reference.r[c], [hs[recv, c, k][i] for k in range(degree + 1)])
                        for c in range(d)
                    ]
                    + [weighted]
                )
                p.equation(sum_blocks(gs, recv, i, i), rH)
        p.equation(total(tail), base(d, reference.H[0, 0], 1))

    if use_weak:
        for n, test in enumerate(nodes):
            p.equation(weak(cut, n), total([test_current(recv, 2, test) for recv in (1, 2)]))
            p.equation(weak(F(1), n), total([test_current(2, i, test) for i in (3, 4)]))

    def reduce_g(receiver, src):
        if receiver == src:
            return []
        return boxes[{(0, 1): 0, (1, 0): 0, (0, 2): 1, (1, 2): 2}[src, receiver]]

    for recv, ds in enumerate(labels):
        for i, (src, z) in enumerate(ds):
            for j, (other, w) in enumerate(ds[i:], start=i):
                val = sum_blocks(gs, recv, i, j)
                if src != other:
                    p.equation(val, {})
                elif recv != src:
                    if recv > src:
                        enclosure(
                            val,
                            reduce_g(recv, src),
                            [],
                            lambda *args: box_range((*args, None), (z, w)),
                        )
                    else:
                        p.equation(val, cross)
                elif i == j:
                    p.equation(val, internal[src])
        for i in range(2):
            for j in range(i, 2):
                v = sum_blocks(js, recv, i, j)
                if i != j:
                    p.equation(v, {})
                elif recv != i:
                    if recv > i:
                        enclosure(
                            v,
                            reduce_g(recv, i),
                            [],
                            lambda x, X, t, T: (max(0, 1 - X * T) * t / 2, (1 - x * t) * T / 2),
                        )
                    else:
                        p.row(
                            add(
                                (-1, v),
                                *[(max(0, 1 - X * T) / (2 * X), row) for x, X, t, T, row in AB],
                            )
                        )
