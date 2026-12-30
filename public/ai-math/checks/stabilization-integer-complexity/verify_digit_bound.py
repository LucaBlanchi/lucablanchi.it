"""Rational comparisons for the product case of the ternary digit bound."""
from fractions import Fraction
from math import ceil


def check(i):
    left = Fraction(i, 100)
    right = left + Fraction(1, 100)
    bound = ceil(6 + 12 * (1 + right)**2)
    j = 0
    while 3**j < bound**100:
        j += 1
    upper = 2 * (1 + right * max(6, Fraction(j, 60)))
    x = Fraction(693, 1000) * (left + left / (2 + 2 * left))
    term = total = Fraction(1)
    for k in range(1, 51):
        term *= x / k
        total += term
    if upper > Fraction(13, 2) * total:
        raise ArithmeticError(f"Comparison failed on [{left}, {right}]")


for index in range(1600):
    check(index)
print("All 1600 intervals verified.")
