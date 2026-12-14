"""Finite checks for Arbitrary p-Adic Betti Numbers of Hyperbolic One-Relator Groups.

Run python3 verify_p_adic_betti.py (Python 3.9+, standard library).
Checks selected finite cases of the regular-module nullity, the matrix units,
the residue correction and the Fox boundary. No infinite groups are enumerated.
"""

from itertools import product
from math import gcd


def rank(columns, char):
    """Eliminate sparse columns over a prime field, using bitsets over F_2."""
    basis = {}
    if char == 2:
        for col in columns:
            x = sum(1 << i for i, c in col.items() if c % 2)
            while x:
                i = x.bit_length() - 1
                if i not in basis:
                    basis[i] = x
                    break
                x ^= basis[i]
    else:
        for col in columns:
            u = {i: c % char for i, c in col.items() if c % char}
            while u:
                i = max(u)
                if i not in basis:
                    a = pow(u[i], -1, char)
                    basis[i] = {j: b * a % char for j, b in u.items()}
                    break
                a = u[i]
                for j, b in basis[i].items():
                    r = (u.get(j, 0) - a * b) % char
                    if r:
                        u[j] = r
                    else:
                        u.pop(j, None)
    return len(basis)


def minus(u, v):
    w = u.copy()
    for i, c in v.items():
        w[i] = w.get(i, 0) - c
    return {i: c for i, c in w.items() if c}


def regular(N, p, lam, char, cyclic):
    """Nullity of (1) with a regular marker of the given cyclic order."""
    # Left multiplication on UT_3(Z/N) times C_cyclic, no irreducible decomposition.
    pts = list(product(range(N), range(N), range(N), range(cyclic)))
    idx = {x: i for i, x in enumerate(pts)}
    m = len(pts)

    def shift(v, f):
        return {
            idx[tuple(t % a for t, a in zip(f(*pts[j]), (N, N, N, cyclic)))]: c
            for j, c in v.items()
        }

    def A(v):
        return shift(v, lambda x, y, z, t: (x + 1, y, z + y, t))

    def B(v):
        return shift(v, lambda x, y, z, t: (x, y + 1, z, t))

    def g(v):
        return shift(v, lambda x, y, z, t: (x, y, z + lam, t))

    def h(v):
        return shift(v, lambda x, y, z, t: (x, y, z, t + 1))

    def join(u, v, w):
        return {j + i * m: c for i, r in enumerate((u, v, w)) for j, c in r.items()}

    def cols():
        for j in range(m):
            R = {j: 1}
            yield join(minus(B(R), R), {}, minus({}, R))
            yield join({}, {}, minus(R, A(R)))
        for j in range(m):
            R = {j: 1}
            l = minus(A(R), h(R))
            l = minus(A(l), g(l))
            v = minus(B(l), l)
            v = minus(A(v), g(v))
            yield join({}, minus(A(v), v), l)

    return 3 * m - rank(cols(), char)


def prediction(p, n, lam):
    N = p**n
    base = (p - 1) * (5 * N * N - 3 - p * (N * N - 1) // (p + 1) - N)
    return base - (p - 1) * sum(
        (lam // p ** (i - 1) % p) * p ** (2 * i - 1) for i in range(2, n + 1)
    )


def units(p, r, char):
    """Test the projected matrix units on every selected irreducible."""
    d = p**r
    root = next(
        a for a in range(2, char) if pow(a, d, char) == 1 and pow(a, d // p, char) != 1
    )
    count = 0
    for b in range(1, d):
        if gcd(b, d) > 1:
            continue
        z = pow(root, b, char)
        for t in range(1, p):
            h = pow(root, t * d // p, char)

            def X(i, j):
                k, l = divmod(j + i, d)
                return l, pow(h, k, char)

            def Y(i, j):
                return pow(z, -i * j, char)

            for k in range(d):
                j, coef = X(1, k)
                assert coef * (Y(1, k) - z * Y(1, j)) % char == 0
                assert X(d, k) == (k, h)
                for j in range(d):
                    u, c = X(-j, k)
                    c = c * sum(Y(l, u) for l in range(d)) * pow(d, -1, char) % char
                    for i in range(d):
                        v, f = X(i, u)
                        assert (
                            (c * f % char == 1 and v == i)
                            if j == k
                            else (c * f % char == 0)
                        )
                        count += 1
    return count


def fox(char):
    """Compare lifted relator paths with left kernels on the first factor."""
    # u=[r,x] product [g_i h_i, z^n_i [k_i,l_i]], v=surface boundary.
    # Right regular Fox derivatives, both finite factors noncommutative.
    H = list(product(range(2), repeat=3))

    def mul(a, b):
        return (a[0] ^ b[0], a[1] ^ b[1], a[2] ^ b[2] ^ (a[0] & b[1]))

    def inv(a):
        return mul(mul(a, a), a)

    def pair(a, b):
        return tuple(map(mul, a, b))

    def inverse(a):
        return tuple(map(inv, a))

    pts = list(product(H, repeat=2))
    idx = {a: i for i, a in enumerate(pts)}
    e, a, b = H[0], H[4], H[2]
    one = (e, e)
    val = {1: (a, a), 2: (b, b), 3: (e, a), 4: (e, b), 5: (e, mul(a, b))}

    def rev(w):
        return [-x for x in w[::-1]]

    def comm(w, t):
        return w + t + rev(w) + rev(t)

    def ev(w):
        s = one
        for x in w:
            s = pair(s, val[x] if x > 0 else inverse(val[-x]))
        return s

    def check(terms):
        u = comm([3], [4])
        args = [([3], [4])]
        for j, (g, n) in enumerate(terms):
            h = 6 + 3 * j
            for i in range(3):
                val[h + i] = (e, H[(i + 2 * j + 1) % 8])
            y = g + [h]
            w = [5 if n > 0 else -5] * abs(n) + comm([h + 1], [h + 2])
            args.append((y, w))
            u += comm(y, w)
        v = []
        for j, (y, w) in enumerate(args):
            i = 40 + 2 * j
            val[i] = (e, ev(y)[1])
            val[i + 1] = (e, ev(w)[1])
            v += comm([i], [i + 1])
        rel = u + rev(v)
        assert ev(rel) == one

        def col(point):
            f = {}
            for x in rel:
                if x < 0:
                    point = pair(point, inverse(val[-x]))
                key = abs(x) * len(pts) + idx[point]
                f[key] = f.get(key, 0) + (1 if x > 0 else -1)
                if x > 0:
                    point = pair(point, val[x])
            return f

        def left(point):
            f = {}
            for g, n in terms:
                y = H.index(mul(inv(ev(g)[0]), point))
                f[y] = f.get(y, 0) + n
                j = H.index(point)
                f[j] = f.get(j, 0) - n
            return f

        lhs = len(pts) - rank(map(col, pts), char)
        rhs = len(H) - rank(map(left, H), char)
        assert lhs == rhs, (lhs, rhs)
        return lhs

    return [
        check(t)
        for t in [
            [],
            [([1], 1)],
            [([-2, -1], 1), ([-1], -1), ([-2], -1)],
            [([1, 2], -3), ([2, 1], 2)],
        ]
    ]


def residues(p, r):
    """Enumerate the choices of low digits and check the valuation of the tail."""
    d = p**r
    s = 2 * r + 2
    mult = d * (d - d // p)
    assert d >= 3 * (p + 1)
    assert mult * (p - 1) * p**3 == (p - 1) ** 2 * p**s
    choices = {0}
    for i in range(1, s + 1):
        order = p**i
        # The selected characters have X primitive, Y = X**j.
        pairs = {
            (x, (j * x) % order) for x in range(order) if x % p for j in range(p - 1)
        }
        phi = order - order // p
        assert len(pairs) == (p - 1) * phi
        choices = {a + t * phi for a in choices for t in range(p)}
    assert len({a % (p**s) for a in choices}) == p**s
    return p**s


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so that assertions are enabled.")
    for p, r, char in [(2, 4, 17), (3, 3, 109), (5, 2, 101)]:
        print(
            f"p={p}, d={p**r}: {units(p, r, char)} matrix-unit checks, {residues(p, r)} residues"
        )
    for char in [3, 5, 7]:
        print(f"Fox nullities in characteristic {char}: {fox(char)}")
    for p, n, char in [
        (2, 1, 3),
        (2, 2, 3),
        (2, 3, 3),
        (2, 3, 5),
        (3, 1, 2),
        (3, 2, 2),
        (5, 1, 2),
    ]:
        N = p**n
        vals = []
        for lam in range(1, N, p):
            # Remove the trivial marker, which occurs once in the cyclic module.
            z = regular(N, p, lam, char, p) - regular(N, p, lam, char, 1)
            assert z == prediction(p, n, lam), (
                p,
                n,
                lam,
                char,
                z,
                prediction(p, n, lam),
            )
            vals.append(z)
        print(f"p={p}, n={n}, characteristic {char}: {vals}", flush=True)
    print("All finite checks passed.")
