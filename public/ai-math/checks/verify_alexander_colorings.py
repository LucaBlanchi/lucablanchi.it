"""Run python3 verify_alexander_colorings.py (standard library only).

Check the two Seifert-matrix counts and exhaust the two mixed-exponent
cases left by the primary decomposition in Section 4. The reduction to
these cases and the general classification are proved in the paper.
"""
from itertools import product


def check_example():
    # Coordinates on A = Z/27 + Z/3. Invert R by tabulating its action.
    elements = list(product(range(27), range(3)))
    inverse = {((2*a + 9*b) % 27, 2*b % 3): (a, b) for a, b in elements}
    if len(inverse) != 81:
        raise ValueError("R is not bijective")
    T = {x: ((x[0]-a) % 27, (x[1]-b) % 3) for x, (a, b) in inverse.items()}
    dual = {v: k for k, v in T.items()}
    if len(dual) != 81:
        raise ValueError("T is not bijective")

    X = ((2, 1, 0), (0, 2, 3), (0, 0, 2))
    Y = tuple(tuple(X[j][i] - (i == j) for j in range(3)) for i in range(3))

    def kernel_size(action, B, C):
        # One off-diagonal block of tV - V^T, namely tB - C^T.
        # Generate its image from the six cyclic generators of A^3.
        image = {(0,) * 6}
        moduli = (27, 3) * 3
        for j in range(3):
            for e, order in [((1, 0), 27), ((0, 1), 3)]:
                v = [B[i][j]*action[e][k] - C[j][i]*e[k]
                     for i in range(3) for k in range(2)]
                image = {tuple((a + h*b) % q for a, b, q in zip(u, v, moduli))
                         for u in image for h in range(order)}
        return 81**3 // len(image)

    for name, action, expected in [('A', T, 3**14), ('A*', dual, 3**15)]:
        sizes = kernel_size(action, X, Y), kernel_size(action, Y, X)
        total = 81 * sizes[0] * sizes[1]
        if total != expected:
            raise ValueError((name, sizes, total))
        print(name, "block kernels", sizes, "colorings", total)


def check_mixed(p, m, expected):
    # (Z/p^2)^m + (Z/p)^m. Each row is reduced modulo its target order.
    mod = [p*p]*m + [p]*m
    indices = range(2*m)

    def complement(A):
        return tuple(tuple(((i == j) - A[i][j]) % mod[i] for j in indices)
                     for i in indices)

    def adjoint(A):
        # Pairing sum_i x_i y_i / mod[i] modulo 1.
        return tuple(tuple(A[j][i] * mod[i] // mod[j] for j in indices)
                     for i in indices)

    def invertible(A):
        # The reduction modulo p is block triangular.
        for i in (0, m):
            det = A[i][i] if m == 1 else (
                A[i][i]*A[i+1][i+1] - A[i+1][i]*A[i][i+1])
            if det % p == 0:
                return False
        return True

    def conjugates(A):
        for i in indices:
            for j in indices:
                if i == j:
                    continue
                # Conjugate by I + h E_ij, with h the least allowed step.
                h = max(1, mod[i] // mod[j])
                B = [list(row) for row in A]
                for k in indices:
                    B[i][k] = (B[i][k] + h*B[j][k]) % mod[i]
                for k in indices:
                    B[k][j] = (B[k][j] - h*B[k][i]) % mod[k]
                yield tuple(map(tuple, B))
            for u in range(2, mod[i]):
                if u % p == 0:
                    continue
                inv = next(v for v in range(mod[i]) if u*v % mod[i] == 1)
                B = [list(row) for row in A]
                for k in indices:
                    B[i][k] = B[i][k]*u % mod[i]
                    B[k][i] = B[k][i]*inv % mod[k]
                yield tuple(map(tuple, B))

    rows = [product(*(range(0, q, max(1, q // r)) for r in mod)) for q in mod]
    remaining = {A for A in product(*rows)
                 if invertible(A) and invertible(complement(A))}
    if len(remaining) != expected:
        raise ValueError("Unexpected number of admissible operators")

    # A path proves conjugacy. We need no assumption that the moves
    # generate the full automorphism group.
    while remaining:
        start = remaining.pop()
        orbit, todo = {start}, [start]
        while todo:
            for B in conjugates(todo.pop()):
                if B in remaining:
                    remaining.remove(B)
                    orbit.add(B)
                    todo.append(B)
        for A in orbit:
            if adjoint(A) not in orbit and complement(A) not in orbit:
                raise ValueError(("No conjugacy witness", A))
    print("Order", p**(3*m), "checked", expected, "admissible operators")


if __name__ == "__main__":
    check_example()
    check_mixed(3, 1, 27)
    check_mixed(2, 2, 16384)
    print("All checks passed.")
