"""Sharp cyclic-order bound for three surfaces. Python 3.10+, no solver."""

from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import combinations, permutations, product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

SIX = list(permutations(range(6)))
SEVEN = list(permutations(range(7)))


def sign(p):
    return (-1) ** sum(a > b for a, b in combinations(p, 2))


def triple(y, z):
    return tuple(range(len(y))), tuple(map(int, y)), tuple(map(int, z))


def normalize(row):
    x = tuple((a - row[0]) % len(row) for a in row)
    y = tuple((-a) % len(row) for a in x)
    return (x, 1) if x < y else (y, -1)


def transform(rows, p):
    words = []
    s = sign(p)
    for row in rows:
        word, direction = normalize(tuple(row[i] for i in p))
        words.append(word)
        s *= direction
    return tuple(sorted(words)), s


def extend(data):
    """Expand signed face orbits, checking all ties including stabilizers."""
    out = {}
    for (y, z), value in data.items():
        for p in SIX:
            key, s = transform(triple(y, z), p)
            old = out.setdefault(key, value * s)
            assert old == value * s
    return out


@cache
def delete(row, i):
    return normalize(tuple(a - (a > row[i]) for j, a in enumerate(row) if j != i))


def faces(rows):
    for i in range(7):
        (x, a), (y, b), (z, c) = (delete(row, i) for row in rows)
        yield tuple(sorted((x, y, z))), (-1) ** i * a * b * c


def mask(f):
    """One bit per permutation, set for a negative sign."""
    return int(''.join('1' if f(p) < 0 else '0' for p in SEVEN), 2)


PARITY = mask(sign)


@cache
def triangle(row, start):
    def orientation(p):
        a, b, c = (row[i] for i in p[start:start + 3])
        return (b - a) * (c - b) * (c - a)
    return mask(orientation)


def t(rows):
    x, y, z = rows
    negative = PARITY ^ triangle(x, 0) ^ triangle(y, 2) ^ triangle(z, 4)
    return 5040 - 2 * negative.bit_count()


def ranks(labels):
    # Wang (4) lists labels in cyclic order.
    return ''.join(str(labels.index(str(i))) for i in range(len(labels)))


h = extend({('012345', '014253'): -2, ('012453', '025143'): -2,
            ('013524', '015342'): 4, ('013524', '021354'): 4,
            ('013524', '021453'): 4, ('013524', '031452'): 3})
wang = extend({(ranks('013524'), ranks('025143')): 1})
words = {normalize((0,) + p)[0] for p in permutations(range(1, 7))}
assert len(words) == 360
original = corrected = sharp = 0
for y, z in product(words, repeat=2):
    rows = tuple(range(7)), y, z
    v = t(rows)
    a = b = 0
    for key, s in faces(rows):
        a += s * h.get(key, 0)
        b += s * wang.get(key, 0)
    original = max(original, abs(v))
    corrected = max(corrected, abs(v + 16 * b))  # 5040/315
    sharp = max(sharp, abs(3 * v + 56 * a))  # 56 * (270 Theta + hD)
assert (original, corrected, sharp) == (1232, 1120, 56 * 46)
print(len(words)**2, "pairs, maxima", original, corrected, sharp // 56)

cycle = [(-1, '0143652', '0361425', -560, -16),
         (-1, '0135624', '0315264', -1008, 8),
         (-2, '0135624', '0316254', -1008, 8),
         (2, '0125634', '0361524', 784, 4)]
boundary = Counter()
mass = pairing = 0
for coefficient, y, z, value, correction in cycle:
    rows = triple(y, z)
    assert t(rows) == value
    assert sum(s * h.get(key, 0) for key, s in faces(rows)) == correction
    mass += abs(coefficient)
    pairing += coefficient * value
    # Alternation commutes with deletion boundary. Omit the common 1/6!.
    for key, s in faces(rows):
        for p in SIX:
            word, direction = transform(key, p)
            boundary[word] += coefficient * s * direction
assert not any(boundary.values())
assert (mass, pairing) == (6, 5152)
assert Fraction(5040 * mass, pairing) == Fraction(270, 46) == Fraction(135, 23)
print("zero boundary, mass <=", mass, "scaled pairing", pairing, "optimum", Fraction(270, 46))
