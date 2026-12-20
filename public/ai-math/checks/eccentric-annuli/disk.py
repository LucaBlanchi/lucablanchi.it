"""Enclose disk counts by signed perturbations of the Jacobi pivots."""
import numpy as np

F = 2000
S = 1 << 30


def counts(grid, upper):
    """Count all suffixes together, in batches of positive frequencies i/F."""
    assert grid.dtype == np.int64 and 0 <= grid[0] <= grid[-1] <= 7500 * F
    assert np.all(grid[1:] > grid[:-1])
    result = np.zeros_like(grid)
    for start in range(int(grid[0] == 0), len(grid), 4096):
        x = grid[start:start + 4096]
        last = (x + F - 1) // F + 32
        count = result[start:start + len(x)]
        # When a frequency first enters the batch, subtract S or 0
        # instead of using a pivot from the previous order.
        pivot = np.ones_like(x)
        adjust = -2 if upper else 2
        for j in range(int(last[-1]), 0, -1):
            reciprocal = (S * S) // pivot
            if j >= last[0]:
                reciprocal[last == j] = S if upper else 0
            pivot = (2 * j * F * S) // x - reciprocal + adjust
            pivot[pivot == 0] = -1 if upper else 1
            if j > last[0]:
                pivot[last < j] = 1
            count += (2 * j - 1) * (pivot < 0)
    return result


def exceptions():
    grid = np.concatenate([np.arange(a * F, b * F, step, dtype=np.int64)
                           for a, b, step in [(0, 100, 1), (100, 300, 10),
                                              (300, 1000, 40), (1000, 7500, 100)]])
    grid = np.append(grid, 7500 * F)
    end = int(np.searchsorted(grid, 4875 * F))
    assert grid[end] == 4875 * F
    lower = counts(grid[:end], False)
    peak = np.maximum.accumulate(grid[1:end + 1] ** 2 - 4 * F**2 * lower)
    assert peak[-1] == 41771690000
    print("peak", peak[-1])
    left, right = grid[2 * F:-1], grid[2 * F + 1:]
    upper = counts(right, True)
    # First inner right endpoint at or above 0.65 times the outer endpoint.
    limit = np.searchsorted(100 * grid[1:end + 1], 65 * right)
    gap = left**2 - 4 * F**2 * upper - peak[limit] - 16 * right
    bad = np.flatnonzero(gap <= 0)
    assert len(bad) == 11250 and left[bad[-1]] < 160000
    assert np.all(right[bad] == left[bad] + 1)
    return left[bad], upper[bad], lower[:55 * F]


def pairs():
    left, upper, lower = exceptions()
    assert np.all(lower[1:] >= lower[:-1])
    starts = np.r_[0, np.flatnonzero(np.diff(lower)) + 1]
    ends = np.r_[starts[1:], len(lower)]
    k = lower[starts]
    for i, n in zip(left, upper):
        cutoff = 65 * (i + 1)
        y = np.minimum(ends, (cutoff + 99) // 100)
        gap = i*i - y*y - 16*(i + 1) - 4 * F**2 * (n - k)
        for l in np.flatnonzero((k < n) & (100 * starts <= cutoff) & (gap <= 0)):
            yield int(i), int(n), int(k[l]), 1 + (-int(gap[l])) // (4 * F**2)


if __name__ == "__main__":
    with open("pairs", "w") as out:
        for row in pairs():
            print(*row, file=out)
