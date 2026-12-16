"""Verify Theorem 1 by summing integer Gram matrices. Optional argument: dimension."""

import gzip
import json
import math
import os
from fractions import Fraction as F
from pathlib import Path
import subprocess
import sys

COEFFICIENTS = (
    76451947,
    80118481,
    83649181,
    86110877,
    87920225,
    89299525,
    90384108,
    91262499,
    91989691,
)


def run(check):
    if not __debug__:
        raise SystemExit("Enable assertions")
    if len(sys.argv) == 1:
        for d in range(2, 11):
            subprocess.run([sys.executable, sys.argv[0], str(d)], check=True)
        return
    d = int(sys.argv[1])
    assert len(sys.argv) == 2 and 2 <= d <= 10
    os.environ["DIRICHLET_DIMENSION"] = str(d)
    from two_cutoffs import model, reference

    assert reference.dim == d
    p = model(F(9, 10), 16 if d == 2 else 12, True, True, True)
    path = Path(__file__).with_name("two-cutoffs.json" if d == 2 else f"higher-{d}.json")
    if path.exists():
        data = json.loads(path.read_bytes())
    else:
        with gzip.open(str(path) + ".gz") as f:
            data = json.load(f)
    witness = data["dual"] if d == 2 else data
    assert type(witness["scale"]) is int and witness["scale"] > 0
    assert all(isinstance(v, (int, F)) and isinstance(w, (int, F)) and v <= w for v, w in p.bounds)
    assert (len(p.bounds), len(p.psd)) == ((6457, 1725) if d == 2 else (5365, 1411))
    upper = check(p, reference, witness)
    assert isinstance(upper, F) and upper > 0
    if d == 2:
        assert upper == F(data["upper"])
    c = COEFFICIENTS[d - 2]
    assert upper**2 * F(c, 10**8) ** d < 1
    print(f"d={d}   coefficient > 0.{c:08d}   M <= {upper}", flush=True)


def aggregate(p, m, witness):
    # Clear all model denominators, including the affine constants in slot -1.
    scale = witness["scale"]
    denominator = 1
    for row, b in p.eq + p.ineq:
        denominator = math.lcm(denominator, b.denominator, *(v.denominator for v in row.values()))
    for matrix in p.psd:
        for i, row in enumerate(matrix):
            for j, entry in enumerate(row):
                assert entry == matrix[j][i]
                assert all(-1 <= k < len(p.bounds) for k in entry)
                denominator = math.lcm(denominator, *(v.denominator for v in entry.values()))

    def lift(x):
        return x.numerator * (denominator // x.denominator)

    unit = scale**2 * denominator
    residual = [0] * (len(p.bounds) + 1)
    for i in range(3 * m.N + 1):
        residual[78 * i] = unit
    for key, rows in (("eq", p.eq), ("ineq", p.ineq)):
        for i, n in witness[key]:
            assert type(i) is int and type(n) is int and 0 <= i < len(rows)
            assert key == "eq" or n >= 0
            row, b = rows[i]
            residual[-1] += lift(b) * n * scale
            for j, x in row.items():
                assert 0 <= j < len(p.bounds)
                residual[j] -= lift(x) * n * scale

    matrices = {}
    for i, vector in witness["psd"]:
        assert type(i) is int and 0 <= i < len(p.psd)
        assert len(vector) == len(p.psd[i]) and all(type(x) is int for x in vector)
        if i not in matrices:
            matrices[i] = [[0] * len(vector) for _ in vector]
        for j, a in enumerate(vector):
            for k in range(j + 1):
                matrices[i][j][k] += a * vector[k] * (1 if k == j else 2)
    for i, matrix in matrices.items():
        for j, row in enumerate(matrix):
            for k, n in enumerate(row[: j + 1]):
                for col, value in p.psd[i][j][k].items():
                    residual[col] += lift(value) * n
    correction = sum(max(v * l, v * h) for v, (l, h) in zip(residual, p.bounds))
    return (F(residual[-1]) + correction) / unit


if __name__ == "__main__":
    run(aggregate)
