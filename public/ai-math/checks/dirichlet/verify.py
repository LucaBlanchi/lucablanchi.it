"""Verify the rational bound in Section 4. Run python3 verify.py in this directory."""
import gzip
import json
from fractions import Fraction
from pathlib import Path

if not __debug__:
    raise SystemExit("Run without -O so that all model assertions are enabled.")

import model


def quadratic_test(index, vector):
    """Return the scalar row obtained from vᵀGv ≥ 0."""
    assert 0 <= index < len(model.forms)
    matrix = model.forms[index]
    assert len(vector) == len(matrix)
    row = {}
    bound = Fraction(0)
    for i, x in enumerate(vector):
        for j, y in enumerate(vector):
            if not (x and y):
                continue
            for column, value in matrix[i][j].items():
                if column == -1:
                    bound += x * y * value
                else:
                    row[column] = row.get(column, 0) - x * y * value
    return row, bound


def verify(witness):
    assert witness["variables"] == len(model.bounds)
    inequalities = model.rows + model.lazy_rows
    limits = model.rhs + model.lazy_rhs
    residual = model.obj.copy()
    upper = Fraction(0)
    for kind, weight, index, *extra in witness["multipliers"]:
        weight = Fraction(weight)
        if kind == "equality":
            assert 0 <= index < len(model.eq)
            row, bound = model.eq[index], model.erhs[index]
        elif kind == "linear":
            assert weight >= 0 and 0 <= index < len(inequalities)
            row, bound = inequalities[index], limits[index]
        elif kind == "psd":
            assert weight >= 0
            row, bound = quadratic_test(index, list(map(Fraction, extra[0])))
        else:
            raise ValueError(f"Unknown constraint type: {kind}")
        upper += weight * bound
        for column, value in row.items():
            residual[column] = residual.get(column, 0) - weight * value

    for column, value in residual.items():
        assert 0 <= column < len(model.bounds)
        low, high = model.bounds[column]
        assert low <= high
        upper += max(value * low, value * high)
    assert upper == Fraction(witness["upper"]) and upper > 0
    assert 1 / upper > Fraction(75007, 100000)
    return upper


if __name__ == "__main__":
    with gzip.open(Path(__file__).with_name("witness.json.gz"), "rt") as source:
        upper = verify(json.load(source))
    print("Mass upper bound:", upper)
    print("Eigenvalue coefficient lower bound:", 1 / upper)
    print("Verified: coefficient > 0.75007 > 3/4")
