"""Finite checks for Integrality of p-Adic Betti Numbers for Analytic Completions.

Run python3 verify_p_adic_betti.py (Python 3.9+, standard library).
Tests small quotients and identities only. The analytic, geometric and
infinite-level arguments in the paper are not computer-assisted.
"""

from itertools import product
from math import gcd, prod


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


def digit_system(N, p, lam, char):
    """Appendix A. Compute the rank using the integral companion matrix."""
    # Tensor the regular module with the basis 1, X, ..., X^(p-2).
    cyclic = p - 1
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

    def h(j):
        # Multiply the j-th basis vector by X mod 1 + X + ... + X^(p-1).
        if j % cyclic < cyclic - 1:
            return {j + 1: 1}
        return {j - i: -1 for i in range(cyclic)}

    def join(u, v, w):
        return {j + i * m: c for i, r in enumerate((u, v, w)) for j, c in r.items()}

    def cols():
        for j in range(m):
            R = {j: 1}
            yield join(minus(B(R), R), {}, minus({}, R))
            yield join({}, {}, minus(R, A(R)))
        for j in range(m):
            R = {j: 1}
            l = minus(A(R), h(j))
            l = minus(A(l), g(l))
            v = minus(B(l), l)
            v = minus(A(v), g(v))
            yield join({}, minus(A(v), v), l)

    return 3 * m - rank(cols(), char)


def digit_formula(p, n, lam):
    N = p**n
    base = (p - 1) * (5 * N * N - 3 - p * (N * N - 1) // (p + 1) - N)
    return base - (p - 1) * sum(
        (lam // p ** (i - 1) % p) * p ** (2 * i - 1) for i in range(2, n + 1)
    )


def example(p, n, char):
    """Section 1.1. Left multiplication by (a-1)(b-1) on UT_3."""
    m = p**n

    def col(x, y, z):
        # Left translation by b increments y. Then a adds the new y to z.
        def row(i, j, k):
            return ((i % m) * m + j % m) * m + k % m

        return {
            row(x+1, y+1, z+y+1): 1, row(x+1, y, z+y): -1,
            row(x, y+1, z): -1, row(x, y, z): 1,
        }

    dim = m**3 - rank((col(*g) for g in product(range(m), repeat=3)), char)
    assert (p+1)*dim == (p+2)*m*m - 1
    return dim


def compressed(p, s, t, q):
    """Section 3. Work over F_q in the basis 1, X, ..., X^(T-1)."""
    T, m = p**t, p**s
    z = next(x for x in range(2, q) if pow(x, m, q) == 1 and pow(x, m//p, q) != 1)
    count = hits = 0
    for j in range(1, m):
        if j % p == 0:
            continue
        eta = pow(z, j, q)
        inv = pow(eta-1, -1, q)
        square = [0]*T
        for a, b in product(range(T), repeat=2):
            square[(a+b) % T] += inv**2 * (eta if a+b >= T else 1)

        def evaluate(v):
            i = (-v) % T
            factor = pow(eta, (v+i)//T, q)
            return inv*factor % q, square[i]*factor % q

        S0, R0 = evaluate(0)
        S1, _ = evaluate(1)
        for v in range(1, m*T):
            if v % p == 0:
                continue
            k, r = divmod(v, T)
            S, R = evaluate(v)
            assert S*(eta-1) % q == pow(eta, k+1, q)
            assert (R*S0-R0*S-(r-T)*S*S0) % q == 0
            assert ((R*S0-R0*S) % q == 0) == ((T-r) % q == 0)
            hits += int((T-r) % q == 0)
            for d in range(p):
                lhs = pow(S*pow(S0, d, q), m//p, q)
                rhs = pow(S1, (d+1)*(m//p), q)
                assert (lhs == rhs) == (k % p == d)
            count += 1
    return count, hits


def supports(p):
    """Section 5. Exercise all subsets of six primes at successive depths."""
    primes = [q for q in (2, 3, 5, 7, 11, 13, 17) if q != p]
    v = v2 = w = 1
    M = p
    history = []
    for mask in range(1 << len(primes)):
        f = prod(q for i, q in enumerate(primes) if mask >> i & 1)
        inv = pow(f, -1, M)
        a = f*((-v*inv) % M)
        b = f*((-v2*inv) % M)
        # Search the required progression. No large gaps are needed here.
        while gcd(a, b) != f:
            b += M*f
        T = p*M
        while T <= max(a, b):
            T *= p
        assert (T-a) % M == v and (T-b) % M == v2
        w += T
        v, v2, M = T-a, T-b, T
        history.append((T, f))
    for T, f in history:
        assert w//T % p == 1 and gcd(T-v % T, T-v2 % T) == f
    return len(history)


def quotient(p, s):
    """Section 7.5. Enumerate the reduction modulo m^3 by its generators."""
    m = p**s

    def mul(A, B):
        a, b, c, d = A
        e, f, g, h = B
        return tuple(v % m**3 for v in (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h))

    def proj(A):
        a, b, c, d = A
        assert (a-1) % m**2 == (d-1) % m**2 == b % m == c % m == 0
        return b//m % m, c//m % m, (a-1)//m**2 % m

    def heis(x, y):
        a, b, c = x
        u, v, w = y
        return (a+u) % m, (b+v) % m, (c+w+a*v) % m

    R, S = (1, m, 0, 1), (1, 0, m, 1)
    one = (1, 0, 0, 1)
    seen = {one}
    todo = [one]
    while todo:
        g = todo.pop()
        for h in (R, S):
            k = mul(g, h)
            assert proj(k) == heis(proj(g), proj(h))
            if k not in seen:
                todo.append(k)
                seen.add(k)
    assert len(set(map(proj, seen))) == m**3
    return len(seen)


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
        h = 1  # X^d is trivial in the selected sector.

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


def fox(char, modulus):
    """Section 7.4. Reduce UT_3 mod 4 to UT_3 mod 2 or the trivial quotient."""
    points = list(product(range(4), repeat=3))
    small = list(product(range(modulus), repeat=3))

    def mul(a, b, m=4):
        x, y, z = a
        u, v, w = b
        return (x+u) % m, (y+v) % m, (z+w+x*v) % m

    def inv(a):
        x, y, z = a
        return -x % 4, -y % 4, (x*y-z) % 4

    def rev(w):
        return [-x for x in w[::-1]]

    def comm(w, t):
        return w + t + rev(w) + rev(t)

    one = (0, 0, 0)
    val = {1: (1, 0, 0), 2: (0, 1, 0), 3: (0, 0, 2)}
    leading = []
    for i, g in enumerate([(modulus, 0, 0), (0, modulus, 0), (0, 0, modulus)]):
        a = 4 + 2*i
        val[a], val[a+1] = g, one
        leading.append(([a], [a+1]))

    def ev(w):
        s = one
        for x in w:
            s = mul(s, val[x] if x > 0 else inv(val[-x]))
        return s

    def check(terms):
        pairs = leading.copy()
        for j, (g, n) in enumerate(terms):
            h = 10 + 3*j
            val[h], val[h+1], val[h+2] = (2, 2, 0), (2, 0, 0), (0, 2, 0)
            w = [3 if n > 0 else -3]*abs(n) + comm([h+1], [h+2])
            pairs.append((g + [h], w))
        u, v = [], []
        for j, (a, b) in enumerate(pairs):
            u += comm(a, b)
            i = 40 + 2*j
            # The B images generate the kernel, even though a can survive
            # reduction. Every second argument here evaluates centrally.
            val[i], val[i+1] = (val[4+2*j] if j < 3 else one), ev(b)
            v += comm([i], [i+1])
        rel = u + rev(v)
        assert ev(rel) == one

        def boundary(point):
            f = {}
            for x in rel:
                if x < 0:
                    point = mul(point, inv(val[-x]))
                key = abs(x)*len(points) + points.index(point)
                f[key] = f.get(key, 0) + (1 if x > 0 else -1)
                if x > 0:
                    point = mul(point, val[x])
            return f

        def left(point):
            f = {}
            for g, n in terms:
                y = small.index(mul(inv(ev(g)), point, modulus))
                f[y] = f.get(y, 0) + n
                j = small.index(point)
                f[j] = f.get(j, 0) - n
            return f

        lhs = len(points) - rank(map(boundary, points), char)
        rhs = len(small) - rank(map(left, small), char)
        assert lhs == rhs, (lhs, rhs)
        return lhs

    return [check(t) for t in [
        [], [([1], 1)], [([-2, -1], 1), ([-1], -1), ([-2], -1)],
        [([1, 2], -3), ([2, 1], 2)],
    ]]


def residues(p, r):
    """Enumerate the choices of low digits and check the valuation of the tail."""
    d = p**r
    s = 2 * r - 1
    mult = d * (d - d // p)
    assert mult == (p - 1) * p**s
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
    # Formula (4) also holds when the kernel order is zero in the field.
    for char in [2, 3, 5, 7]:
        for modulus in [1, 2]:
            print(f"Fox (char {char}, quotient order {modulus**3}): {fox(char, modulus)}")
    for p, n, char in [(2, 1, 3), (2, 2, 5), (2, 3, 3), (3, 2, 2), (5, 1, 7)]:
        print(f"UT_3 mod {p**n}, characteristic {char}: {example(p, n, char)}")
    tests = [(2, 2, 5, 5), (2, 3, 6, 17), (2, 4, 7, 17),
             (3, 2, 4, 19), (5, 1, 3, 11), (7, 1, 3, 29)]
    cases, hits = map(sum, zip(*(compressed(*args) for args in tests)))
    print(f"{cases} scalar comparisons, {hits} divisibility hits")
    for p in (2, 3, 5, 7):
        print(f"p={p}: {supports(p)} supports")
    for p, s in [(2, 2), (2, 3), (3, 2)]:
        print(f"m={p**s}: checked projection on {quotient(p, s)} elements")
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
            z = digit_system(N, p, lam, char)
            assert z == digit_formula(p, n, lam), (
                p,
                n,
                lam,
                char,
                z,
                digit_formula(p, n, lam),
            )
            vals.append(z)
        print(f"(A.1) p={p}, n={n}, characteristic {char}: {vals}", flush=True)
    print("All finite checks passed.")
