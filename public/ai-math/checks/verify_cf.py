"""Finite part of the dichotomic growth lemma. Run with Python 3."""
from fractions import Fraction


def require(condition):
    if not condition:
        raise ArithmeticError("interval comparison failed")


def length(a, b):
    q, r = divmod(a, b)
    return costs[q] + (1 + length(b, r) if r else costs[b])


costs = [None, 0, 1, 2]
for n in range(4, 512):
    m = n.bit_length() - 1
    costs.append(m if n == 2**m else length(n, n >> ((m + 1) // 2)))

lo, hi = Fraction(7, 5), Fraction(3, 2)
for _ in range(80):
    mid = (lo + hi) / 2
    if mid**12 - 9 * mid**6 + 1 > 0:
        hi = mid
    else:
        lo = mid
a, A = 1 / (hi**6 - 1), 1 / (lo**6 - 1)
b, B = (1 + a) / hi, (1 + A) / lo
c, C = 1 / hi, 1 / lo
require(C < 1 and B < 1 and c > A)
u, U = (1 - B) / (C - a), (1 - b) / (c - A)
require(Fraction(1, 7) < u <= U < Fraction(1, 2))
require(hi**9 < 32 and 3 * (lo - 1) > C / b)
for q in range(1, 512):
    for y, h in [(0, B), (u, 1 + A * U), (1, 1 + A)]:
        upper = hi**(1 + costs[q]) * h
        if q != 1:
            require(q + y + a > upper)
        if q != 7:
            require(b * (q + y) + c > upper)
print("All 511 quotients verified.")
