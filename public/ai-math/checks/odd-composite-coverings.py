"""Finite checks for the odd composite degree theorem. Run with Python 3."""
from itertools import product
from math import factorial, isqrt


def least_factor(n):
    return next((d for d in range(2, isqrt(n) + 1) if n % d == 0), n)


def in_block_stabilizer(parts, q, r):
    # The induced permutation on q blocks has one, three or two orbits.
    if all(x % q == 0 for x in parts) or all(x % r == 0 for x in parts):
        return True
    for i, x in enumerate(parts):
        if x % r == 0:
            other_orbit = q - x // r
            if all(y % other_orbit == 0 for j, y in enumerate(parts) if i != j):
                return True
    return False


def forces(k, a, b, q, r, s):
    small = {j for j in (k, a, b, k+a, k+b, a+b) if j <= s}
    return small == {k} and not in_block_stabilizer((k, a, b), q, r)


def finite_ranges():
    for n in range(15, 81, 2):
        q = least_factor(n)
        if q < n:
            assert factorial(n // q)**q * factorial(q) > 200 * n**(isqrt(n-1)+1)
    pairs = 0
    for r in range(5, 46, 2):
        for q in range(5, r+1, 2):
            n = q*r
            if least_factor(n) != q:
                continue
            pairs += 1
            s = n//3
            for k in range(1, s+1):
                assert any(forces(k, a, n-k-a, q, r, s)
                           for a in range((n-k)//2, k-1, -1)), (n, k)
    assert pairs == 80
    print("Primitive order bounds below 81 and all witnesses for 80 block sizes verified.")


def mul(x, y):
    # F_8 in the polynomial basis modulo X^3 + X + 1.
    z = 0
    while y:
        if y & 1:
            z ^= x
        y >>= 1
        x <<= 1
        if x & 8:
            x ^= 11
    return z


def projective_nine():
    inverse = {x: next(y for y in range(1, 8) if mul(x, y) == 1) for x in range(1, 8)}
    signs = [0, 0]
    group = set()
    for a, b, c, d in product(range(8), repeat=4):
        if mul(a, d) == mul(b, c) or next(v for v in (a,b,c,d) if v) != 1:
            continue
        for e in range(3):
            permutation = []
            for x in range(9):  # 8 is the point at infinity.
                if x == 8:
                    u, v = a, c
                else:
                    for _ in range(e):
                        x = mul(x, x)
                    u, v = mul(a, x) ^ b, mul(c, x) ^ d
                permutation.append(mul(u, inverse[v]) if v else 8)
            group.add(tuple(permutation))
            assert sum(x > y for i, x in enumerate(permutation)
                       for y in permutation[i+1:]) % 2 == 0
            cycle = [0]
            x = permutation[0]
            while x:
                cycle.append(x)
                x = permutation[x]
            if len(cycle) == 9:
                parity = sum(x > y for i, x in enumerate(cycle) for y in cycle[i+1:]) % 2
                signs[parity] += 1
    assert len(group) == 1512 and sorted(signs) == [0, 504]
    print("PΓL(2,8): 1512 even permutations; all 504 full cycles in one split class.")


if __name__ == "__main__":
    finite_ranges()
    projective_nine()
