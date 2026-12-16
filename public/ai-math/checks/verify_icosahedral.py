"""Exact checks for the examples in Galois Groups of Polynomials with Prescribed
Projective Root Symmetries. Python 3.9+, standard library only.

Run python3 verify_icosahedral.py to check the factor degrees in Section 6.
Use --json to print the four primitive integer polynomials instead (coefficients
in ascending order). Both modes perform all checks. The group-theoretic
deductions from the factor degrees are proved in the paper.
"""
import argparse
import json
from fractions import Fraction
from math import comb, gcd, isqrt, lcm


def check(ok, message):
    if not ok:
        raise ArithmeticError(message)


# Dense coefficient lists, lowest degree first. The zero polynomial is [].
def trim(a):
    while a and not a[-1]:
        a.pop()
    return a


def add(a, b, scale=1):
    out = a + [0] * max(0, len(b) - len(a))
    for i, v in enumerate(b):
        out[i] += scale * v
    return trim(out)


def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, u in enumerate(a):
        if u:
            for j, v in enumerate(b):
                out[i + j] += u * v
    return trim(out)


def taylor(f, j):
    """Coefficient of Y^j in f(X+Y)."""
    return [comb(i, j) * f[i] for i in range(j, len(f))]


def sparse(terms):
    return [terms.get(i, 0) for i in range(max(terms) + 1)]


F = sparse({11: 1, 6: 11, 1: -1})  # homogeneous degree 12, one zero at infinity
H = sparse({20: -1, 15: 228, 10: -494, 5: -228, 0: -1})
T = sparse({30: 1, 25: 522, 20: -10005, 10: -10005, 5: -522, 0: 1})
H3 = mul(mul(H, H), H)
T2 = mul(T, T)


def fibre(t):
    return add(H3, T2, t)


def remainder(a, b, p):
    """Polynomial division over F_p."""
    a = trim([v % p for v in a])
    inv = pow(b[-1], -1, p)
    while len(a) >= len(b):
        c = a[-1] * inv % p
        offset = len(a) - len(b)
        for i, v in enumerate(b):
            a[offset + i] = (a[offset + i] - c * v) % p
        trim(a)
    return a


def gcd_degree(a, b, p):
    while b:
        a, b = b, remainder(a, b, p)
    return len(a) - 1


def frobenius(a, f, p):
    result = [1]
    n = p
    while n:
        if n % 2:
            result = remainder(mul(result, a), f, p)
        a = remainder(mul(a, a), f, p)
        n //= 2
    return result


def factor_degrees(poly, p):
    """Return {degree: number of factors}. All expected degrees are at most 15."""
    f = [v % p for v in poly]
    check(f[-1], f"degree drops modulo {p}")
    df = trim([v % p for v in taylor(f, 1)])
    check(gcd_degree(f, df, p) == 0, f"repeated factor modulo {p}")
    x = a = [0, 1]
    counts = {}
    for d in range(1, 16):
        a = frobenius(a, f, p)
        # gcd(f, X^(p^d)-X) picks out exactly the factors of degree dividing d.
        total = gcd_degree(f, add(a, x, -1), p)
        new = total - sum(j * k for j, k in counts.items() if d % j == 0)
        check(new >= 0 and new % d == 0, "invalid degree count")
        if new:
            counts[d] = new // d
        if sum(j * k for j, k in counts.items()) == len(f) - 1:
            return counts
    raise ArithmeticError("unexpected factor of degree above 15")


def coordinates():
    # J-2=W/V. Work in Z[x]/(W) without selecting a lift x of 2.
    W, V = fibre(2), [-c for c in T2]
    check(len(W) == 61 and W[-1] == 1, "expected a monic polynomial of degree 60")
    terms = [(i, c) for i, c in enumerate(W) if c]

    def product(a, b):
        v = mul(a, b)
        while len(v) >= len(W):
            c = v[-1]
            offset = len(v) - len(W)
            for i, w in terms:
                v[offset + i] -= c * w
            trim(v)
        return v

    def powers(a):
        result = [[1]]
        for _ in range(60):
            result.append(product(result[-1], a))
        return result

    # Invert w=1/g_x(z) as z=x+D/(Aw+B) using W(x)=0.
    P = taylor(W, 1)
    A = product([2], product(P, P))
    B = product([2], add(product(V, taylor(W, 2)), product(taylor(V, 1), P), -1))
    D = product([2], product(P, V))
    return product, powers(A), powers(B), powers(D)


def transform(f, n, coords):
    """Expand (Aw+B)^n f(x+D/(Aw+B)), then divide by the leading coefficient."""
    product, A, B, D = coords
    terms = [product(taylor(f, i), D[i]) for i in range(n + 1)]
    coeffs = []
    for j in range(n + 1):
        v = []
        for i in range(j + 1):
            v = add(v, product(terms[i], B[j - i]), comb(n - i, j - i))
        v = product(v, A[n - j])  # coefficient of w^(n-j)
        if j == 0:
            check(v, "zero leading coefficient")
            lead = v
            h = len(lead) - 1
        # Determine the ratio from one component and verify it on all 60.
        q = Fraction(v[h] if len(v) > h else 0, lead[h])
        check(not add([c * q.denominator for c in v], lead, -q.numerator),
              f"coefficient {j} of degree {n} did not descend")
        coeffs.append(q)
    m = lcm(*(c.denominator for c in coeffs))
    out = [int(c * m) for c in reversed(coeffs)]
    check(gcd(*out) == 1 and out[-1] > 0, "invalid primitive part")
    return out


def verify():
    square = mul(F, F)
    check(not add(fibre(1), mul(mul(square, square), F), -1728), "Klein identity")
    coords = coordinates()
    examples = {n: transform(f, n, coords)
                for n, f in [(12, F), (20, H), (30, T), (60, fibre(3))]}
    for p, a, b in [(181, 5, 3), (421, 3, 5)]:
        check(p % 60 == 1 and all(p % i for i in range(2, isqrt(p) + 1)),
              f"bad prime {p}")
        for t, d in [(2, a), (3, b)]:
            check(factor_degrees(fibre(t), p) == {d: 60 // d},
                  f"unexpected factorisation at {p} for fibre {t}")
        # Independently test the four transformed polynomials. On an exceptional
        # orbit, a rotation fixes precisely the two points on its axis if present.
        for n, poly in examples.items():
            if n == 60:
                expected = {15: 4}
            elif (n, a) in [(12, 5), (20, 3)]:
                expected = {1: 2, a: (n - 2) // a}
            else:
                expected = {a: n // a}
            check(factor_degrees(poly, p) == expected,
                  f"unexpected factorisation at {p} in degree {n}")
    return examples


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", action="store_true", help="emit coefficients as JSON")
    args = parser.parse_args()
    data = verify()
    if args.json:
        print(json.dumps(data, indent=2))
    else:
        print("Klein identity and rational descent in degrees 12, 20, 30, 60 verified.")
        print("Factor degrees on fibres (2, 3): 181 -> (5, 3), 421 -> (3, 5).")
        print("Factor degrees on all four transformed polynomials verified.")
