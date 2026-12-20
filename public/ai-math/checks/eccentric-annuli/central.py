"""Integer midpoint bounds for the four ranges of the separation t."""
from math import comb, factorial, isqrt

Q = 10**14
PI = 314159265358979
PERIOD = 62831853072  # 2 pi in units of 10^-10


def geometry(j):
    u = (2*j - 799) * Q // 1000
    root = isqrt(Q*Q - u*u)
    arcsin = sum(comb(2*k, k) * u**(2*k+1) // (4**k * (2*k+1) * Q**(2*k))
                 for k in range(75))
    return root // 10000, (PI//2 - arcsin) // 10000


def cosine(j):
    x = Q * j // 10000
    return sum((-1)**k * x**(2*k) * 10**7 // (Q**(2*k) * factorial(2*k))
               for k in range(21))


def check():
    points = [geometry(i) for i in range(800)]
    table = [cosine(j) for j in range(31419)]
    start = 58
    for end, bound in [(200, 445), (480, 785), (720, 1092), (880, 1160)]:
        worst = 0
        for j in range(start, end + 1):
            for k in range((3*j + 2)//80 + 1):
                total = 0
                for root, angle in points:
                    z = (abs(j*root - 40*k*angle) // 20) % PERIOD
                    total += table[min(z, PERIOD - z) // 1000000]
                worst = max(worst, total)
        lower = 8000000000 - worst
        assert lower > bound * 5000000
        print(f"{lower}/5000000000")
        start = end + 1


if __name__ == "__main__":
    check()
