"""Two exact cyclic-order certificates. Each has a single exceptional orbit."""

from verify import di, tops, theta, H, comp, inv, norm, sgn, delt
from pathlib import Path
from functools import lru_cache


def word(s):
    return tuple(map(int, s))


values = {
    ("012345", "014253"): (-1, -1),
    ("012453", "025134"): (-1, -1),
    ("012453", "025143"): (-1, 0),
    ("012453", "025413"): (0, -1),
    ("013524", "015342"): (2, 0),
    ("013524", "021354"): (2, 4),
    ("013524", "021453"): (3, 3),
    ("013524", "031452"): (2, 2),
}
data = {(word(a), word(b)): v for (a, b), v in values.items()}


@lru_cache(None)
def correction(rows):
    images = []
    for i in range(3):
        for h, _ in H:
            p = comp(inv(rows[i]), h)
            image = [norm(comp(w, p)) for w in rows]
            sign = sgn(p)
            for _, s in image:
                sign *= s
            assert image[i][0] == tuple(range(6))
            images.append((tuple(sorted(q[0] for q in image))[1:], sign))
    key, s = min(images)
    v = data.get(key, (0, 0))
    assert v == (0, 0) or (key, -s) not in images
    return (s * v[0], s * v[1])


def main():
    bad = [[], []]
    count = 0
    for rows in tops():
        count += 1
        t = int(theta(rows))
        assert t % 28 == 0
        value = [t // 28] * 2
        for j in range(7):
            h = correction(tuple(delt(w, j) for w in rows))
            for i in range(2):
                value[i] += (-1) ** j * h[i]
        for i in range(2):
            if abs(value[i]) > 30:
                bad[i].append((rows, value[i]))
    assert count == 1705
    e = word("0123456")
    assert bad == [
        [((e, word("0125634"), word("0361524")), 32)],
        [((e, word("0135624"), word("0316254")), -34)],
    ]

    def orbit(rows):
        return min(
            tuple(sorted(norm(comp(w, comp(inv(v), p)))[0] for w in rows))
            for v in rows
            for p, _ in di(7)
        )

    excluded = {orbit(b[0][0]) for b in bad}
    for line in Path(__file__).with_name("cycle.tsv").read_text().splitlines():
        assert orbit(tuple(map(word, line.split()[1::3]))) not in excluded
    print(count, "orbits. Exceptions:", bad)


if __name__ == "__main__":
    main()
