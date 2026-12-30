"""Upper certificate on ranked trees. Python 3.10+ and NumPy."""

from collections import Counter
from fractions import Fraction
from functools import cache
import gzip
from itertools import permutations, product
import json
from math import prod
from pathlib import Path

import numpy as np
from verify import T, sgn, theta, tops

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

ROOT = Path(__file__).parent
WORDS = list(tops())
assert len(WORDS) == 1705 and len(T) == 42


def laws():
    rows = [[] for _ in T]
    for line in (ROOT / 'laws.tsv').read_text().splitlines():
        index, *lists = line.split()
        i = int(index)
        assert 0 <= i < len(T) and len(lists) == 16
        assert all(sorted(q) == list('0123') for q in lists)
        rows[i].append([tuple(T[i][int(k)] for k in q) for q in lists])
    assert sum(map(len, rows)) == 644 and all(0 < len(r) <= 18 for r in rows)
    return rows


LAWS = laws()


def weights():
    """Each pair gives a zero run followed by one signed coefficient."""
    data = np.zeros(44886776, dtype=np.int64)
    start = count = 0
    for part in range(40):
        path = ROOT / f'weights{part:02}.json'
        raw = path.read_bytes() if path.exists() else gzip.decompress(
            path.with_suffix('.json.gz').read_bytes())
        items = json.loads(raw)
        assert len(items) % 2 == 0 and all(type(x) is int for x in items)
        skip, values = np.asarray(items, dtype=np.int64).reshape(-1, 2).T
        assert len(skip) <= len(data) and 0 <= skip.min() <= skip.max() < len(data)
        assert -10**12 <= values.min() <= values.max() <= 10**12 and values.all()
        positions = start + np.cumsum(skip + 1) - 1
        assert positions[-1] < len(data)
        data[positions] = values
        start = int(positions[-1]) + 1
        count += len(values)
    assert count == np.count_nonzero(data) == 10791554
    return data


@cache
def transports(i, j):
    """Keep all signed maps to the least triple of circular label lists."""
    best = None
    for p in permutations(k for k in range(7) if k != j):
        rows = []
        sign = sgn((j,) + p)  # includes the deletion sign
        for axis, word in enumerate(WORDS[i]):
            labels = sorted(range(6), key=lambda k: word[p[k]])
            k = labels.index(0)
            labels = labels[k:] + labels[:k]
            if labels[1] > labels[-1]:
                labels = [0] + labels[:0:-1]
                sign *= -1
            keep = tuple(word[p[k]] for k in labels)
            rows.append((tuple(labels), axis, keep))
        key = tuple(sorted(row[0] for row in rows))
        if best is None or key < best:
            best, maps = key, []
        if key == best:
            for order in permutations(rows):
                if tuple(row[0] for row in order) == best:
                    maps.append((sign, tuple(row[1:] for row in order)))
    return best, maps


face_ids = {}


@cache
def restrict(tree, keep):
    def face(ranking):
        result = []
        for edge in ranking:
            # Use the smaller of the two bit masks in target ranks.
            mask = sum(1 << j for j, k in enumerate(keep) if k in edge)
            mask = min(mask, 63 - mask)
            if 2 <= mask.bit_count() <= 4 and mask not in result:
                result.append(mask)
        assert len(result) == 3
        return face_ids.setdefault(tuple(result), len(face_ids))

    outcomes = []
    for law in LAWS[tree]:
        c = Counter(map(face, law))
        assert len(c) <= 2 and len(set(c.values())) == 1
        outcomes.append((min(c), max(c)))  # duplicate a point mass
    assert len(face_ids) <= 84
    return np.array(outcomes, dtype=np.int32).T


@cache
def pairing(i):
    return int(theta(WORDS[i]))


def verify():
    data = weights()
    residual = {}
    budget = Counter()
    offset = mass = total = 0
    blocks = (ROOT / 'blocks.tsv').read_text().splitlines()
    assert len(blocks) == 12375
    for line in blocks:
        i, *trees = map(int, line.split())
        assert 0 <= i < len(WORDS) and len(trees) == 3
        assert all(0 <= k < len(T) for k in trees)
        shape = tuple(len(LAWS[k]) for k in trees)
        block = data[offset:offset + prod(shape)].reshape(shape)
        offset += block.size
        indices = np.nonzero(block)
        values = block[indices]
        # At most 18**3 entries of magnitude <= 10**12 per block.
        cost = int(abs(values).sum())
        mass += cost
        t = pairing(i)
        assert t != 0
        total += abs(t) * int(values.sum())
        if t < 0:
            values = -values
        for j in range(7):
            key, maps = transports(i, j)
            if key not in residual:
                residual[key] = len(maps), np.zeros(84**3, dtype=np.int64)
            n, array = residual[key]
            assert n == len(maps)
            budget[key] += 8 * n * cost
            assert budget[key] < 2**63
            for sign, order in maps:
                codes = [restrict(trees[a], keep)[:, indices[a]] for a, keep in order]
                for x, y, z in product(*codes):
                    np.add.at(array, (x * 84 + y) * 84 + z, values * sign)

    assert offset == len(data) and len(residual) == 13
    error = sum(Fraction(int(abs(b).sum()), 8 * n) for n, b in residual.values())
    print('mass bound', mass, 'scaled pairing', total, 'boundary norm', error)
    assert (mass, total, error) == (100000005106557245, 84345271182019297296, 10219207)
    loss = 363 * error
    assert total > 5040 * loss
    bound = Fraction(5040 * (mass + loss), total - 5040 * loss)
    assert bound == Fraction(250000022040323465, 41837922860007791) < 6
    print('upper bound', bound)


if __name__ == '__main__':
    verify()
