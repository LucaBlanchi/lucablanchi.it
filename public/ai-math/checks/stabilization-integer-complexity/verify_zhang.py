"""Run with Python 3. Exact formula sizes and mixed-radix sums."""
from operator import add, mul


def node(op, left, right):
    x, i = left
    y, j = right
    return op(x, y), i + j


def power(k):
    if k < 1:
        raise ValueError(k)
    return 2**k, k


def product(*args):
    value = args[0]
    for arg in args[1:]:
        value = node(mul, value, arg)
    return value


def plus_two(x):
    return node(add, power(1), x)


def check(actual, expected):
    if actual != expected:
        raise ArithmeticError((actual, expected))
    print(actual)


def blocks():
    six, ten, x34, x130 = map(plus_two, map(power, (2, 3, 5, 7)))
    x82 = plus_two(product(power(3), ten))
    x386 = plus_two(product(power(6), six))
    x1042 = plus_two(product(power(3), x130))
    x1562 = plus_two(product(six, power(1), x130))
    # Every occurrence contributes its full cost, even for equal subtrees.
    core = plus_two(product(power(3), ten, x34, x82, x386))
    check(product(power(15), core), (6**16, 47))
    check(product(power(7), core), (18**8, 39))
    other = plus_two(product(power(1), six, x1042, x1562))
    check(product(power(9), other), (10**10, 39))


def total(b, k, v):
    # Reconstruct the costs of b, 2b, ..., 5b by all last operations.
    cost = [0, 1]
    for t in range(2, 6):
        sums = [cost[j] + cost[t-j] for j in range(1, t)]
        products = [cost[j] + cost[t//(b*j)] for j in range(1, t)
                    if t % (b*j) == 0]
        cost.append(min(sums + products))
    check(cost, v)
    size = 6*b**(k-1)
    digits = [0]
    for t in range(1, size):
        digits.append(digits[t//b] + t % b)
    # Choose the position of radix six independently for each residue.
    places = [b**i for i in range(k)]
    return sum(k-1 + 6//b + min(digits[r % p] + v[(r//p) % 6]
                                + digits[r//(6*p)] for p in places)
               for r in range(size))


if __name__ == "__main__":
    blocks()
    check(total(2, 16, [0, 1, 2, 3, 3, 4]), 5064450)
    check(total(3, 9, [0, 1, 2, 2, 3, 4]), 731682)
