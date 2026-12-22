"""Run python3 verify_lens.py (Python 3.9+, standard library).
Integral simplicial volume of L(20,q). Counts include all face pairings.
"""
from collections import defaultdict
from itertools import combinations_with_replacement, permutations, product


def faces(m, a, b, c):
    return ((b, c), ((a+b) % m, c), (a, (b+c) % m), (a, b))


def residue(m, chain):
    return sum(s*a*((b+c)//m) for s, a, b, c in chain) % m


def boundary(m, chain):
    rows = [0]*(m*m)
    for s, a, b, c in chain:
        for i, (x, y) in enumerate(faces(m, a, b, c)):
            rows[x*m+y] += s*(-1)**i
    return rows


def projections(k):
    # A sorted signed multiset has just one cut at floor(k/2).
    letters = list(product((1, -1), range(4), range(4), range(4)))
    # In a chain of length at most six every boundary coefficient is
    # between -12 and 12. Vanishing of this base-16 sum detects zero
    # by successively reducing modulo 16 and dividing by 16.
    code = {t: sum(x << (4*i) for i, x in enumerate(boundary(4, [t])))
            for t in letters}
    phi = {t: residue(4, [t]) for t in letters}

    def parts(n):
        for part in combinations_with_replacement(letters, n):
            yield part, sum(map(code.get, part)), sum(map(phi.get, part)) % 4

    index = defaultdict(list)
    for left, d, h in parts(k//2):
        index[d, h].append(left)
    for right, d, h in parts(k-k//2):
        for left in index.get((-d, (1-h) % 4), ()):
            # Use the same order as letters (positive sign first).
            if not left or letters.index(left[-1]) <= letters.index(right[0]):
                yield left + right


def pairings(chain):
    groups = defaultdict(lambda: ([], []))
    for j, (s, a, b, c) in enumerate(chain):
        x, y, z = 3*j, 3*j+1, 3*j+2
        forms = (((y,), (z,)), ((x,y), (z,)), ((x,), (y,z)), ((x,), (y,)))
        for i, label in enumerate(faces(4, a, b, c)):
            groups[label][s*(-1)**i < 0].append(forms[i])
    pos = []
    choices = []
    for plus, minus in groups.values():
        if len(plus) != len(minus):
            raise ArithmeticError("unbalanced projection")
        pos.extend(plus)
        choices.append(permutations(minus))
    for blocks in product(*choices):
        yield zip(pos, (f for block in blocks for f in block))


def lifts(n, pairs):
    # Row echelon form over F_5. Each row has leading entry one.
    pivots = {}
    for lf, rf in pairs:
        for lhs, rhs in zip(lf, rf):
            row = [0]*n
            for j in lhs:
                row[j] += 1
            for j in rhs:
                row[j] -= 1
            for i in range(n):
                t = row[i] % 5
                if not t:
                    continue
                if i not in pivots:
                    inv = pow(t, -1, 5)
                    pivots[i] = [(j, -row[j]*inv % 5) for j in range(i+1, n)
                                 if row[j] % 5]
                    break
                for j, coeff in pivots[i]:
                    row[j] += t*coeff
    free = sorted(set(range(n)) - pivots.keys())
    back = sorted(pivots.items(), reverse=True)
    v = [0]*n
    for values in product(range(5), repeat=len(free)):
        for j, val in zip(free, values):
            v[j] = val
        for i, row in back:
            v[i] = sum(v[j]*c for j, c in row) % 5
        yield v


def main():
    A = [(1,5,5,5), (-1,15,15,15), (-1,10,5,10)]
    B = [(1,4,4,4), (1,8,16,8), (1,8,8,8)]
    D = [(1,4,4,4), (1,4,8,4), (-1,12,4,12), (-1,16,16,16)]
    for chain, h in [(A,5), (B,8), (D,4)]:
        if any(boundary(20, chain)) or residue(20, chain) != h:
            raise ArithmeticError("bad witness")
    for k in range(1, 7):
        counts = [0]*5
        cycles = matches = 0
        for chain in projections(k):
            cycles += 1
            signs = [(3*j, t[0]) for j, t in enumerate(chain)]
            for pairs in pairings(chain):
                matches += 1
                for v in lifts(3*k, pairs):
                    h = sum(s*v[i] for i, s in signs if v[i+1]+v[i+2] >= 5)
                    counts[h % 5] += 1
        print(k, cycles, matches, counts, flush=True)
        if counts[1] or counts[4] or (k < 6 and any(counts[1:])):
            raise ArithmeticError("unexpected residue")
    if min(counts[2:4]) == 0:
        raise ArithmeticError("missing known lifts")


if __name__ == '__main__':
    main()
