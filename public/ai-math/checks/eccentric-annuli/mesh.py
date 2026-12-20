"""Check the compact parameter region using integer phase and correlation bounds."""
from functools import lru_cache

import numpy as np

from levels import node

D = 4
R = 10**8
S = 1 << 22
CENTER = 800  # orders below 490, shifts at most 281


def read_node(index):
    m, turns, *values = node(index, D)
    z = np.array(values, dtype=np.int64).reshape(m + 1, 2)
    assert np.abs(z[:, 0]).max() <= 2 * S and np.abs(z[:, 1]).max() <= S
    full = np.zeros((2, 2 * CENTER + 1), dtype=np.int64)
    full[:, CENTER - m:CENTER + m + 1] = z[np.abs(np.arange(-m, m + 1))].T
    return turns, m, -int(full[0].sum()), full


def check():
    levels = {i: read_node(i) for i in range(2 * D, 400 * D + 3)}
    deficit = {i: R * i*i // (4 * D**2) - row[0] for i, row in levels.items()}

    def error(i):
        a, b, c, e = (levels[j][0] for j in range(i - 1, i + 3))
        span = e - c - b + a + R // (5 * D) + 100
        diff = c - b + 50
        assert span >= 0 and diff > 0
        return 55 * span // 100 + 38 * diff // (100 * D) + R // (16 * D**2) + 20

    # Each vertex is shared by at most four cells with slightly different
    # shift ranges. Cache the running maximum up to the largest such range.
    @lru_cache(maxsize=2048)
    def correlations(a, b):
        _, m, _, y = levels[b]
        x = levels[a][3]
        end = 2 * (a + 2 - b) // D
        assert 0 <= end and m + end <= CENTER
        lo, hi = CENTER - m, CENTER + m + 1
        real = np.correlate(x[0, lo:hi + end], y[0, lo:hi], mode="valid")
        imag = np.correlate(x[1, lo:hi + end], y[1, lo:hi], mode="valid")
        return np.maximum.accumulate(real + imag)

    def corner(a, b, k):
        worst = max(0, int(correlations(a, b)[k]))
        numerator = (levels[a][2] + levels[b][2]) * S - worst
        lower = numerator // (S*S // R + 1)
        return deficit[a] - deficit[b] + 19 * lower // 100

    errors = {i: error(i) for i in range(2 * D + 1, 400 * D)}
    minimum = 100 * R
    cells = 0
    for i in range(4 * D, 400 * D):
        for j in range(max(2 * D + 1, i * 65 // 100 - 1), i):
            if 100 * (j + 1) < 65 * i or 100 * (i + 1 - j) < 145 * D:
                continue
            k = 2 * (i + 1 - j) // D
            best = min(corner(a, b, k) for a in (i, i+1) for b in (j, j+1))
            margin = best - errors[i] - errors[j] - R // 500 - R * (i+1) // (500 * D)
            assert margin > 0, (i, j, margin)
            minimum = min(minimum, margin)
            cells += 1
    print("cells", cells, "minimum", minimum)
    assert (cells, minimum) == (442173, 2788206)


if __name__ == "__main__":
    check()
