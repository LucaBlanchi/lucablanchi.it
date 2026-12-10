"""Inverse-energy Gram matrices for the two-cutoff program (§4.3)."""
import model


def labels_for(affine):
    # (power, column, degree of the radial test); -1 marks an inverse-energy vector.
    labels = [(power, col, 0) for power in (-1, 0, 1) for col in range(model.D + 1)]
    labels.append((2, model.D, 0))
    if affine:
        labels += [(p, i, 1) for p, i, _ in labels if (p, i) != (-1, model.D)]
    return labels


def gram_entry(cell, offset, left, right):
    p, i, degree = left
    q, j, other_degree = right
    radius = model.r[cell]
    star = model.D

    if p == q == -1:
        scale = radius ** (int(i == star) + int(j == star))
        terms = [(model.LI[i, j], 1)]
        for power in range(2 * offset):
            terms.extend((index, -scale * v) for index, v in model.ml(power, i, j))
    elif min(p, q) == -1:
        inverse_col = i if p == -1 else j
        scale = radius if inverse_col == star else model.P(1)
        terms = [(index, scale * v) for index, v in model.ml(offset + max(p,q), i,j)]
    else:
        terms = model.ml(p + q, i, j) + model.neg(model.ml(p + q + 1, i, j))
    z = model.P([0, 1])
    return model.form_entry(cell, terms, z ** (degree + other_degree))


def extra_forms():
    for affine in (False, True):
        labels = labels_for(affine)
        for cell in range(model.N):
            for offset in range(3):
                yield [[gram_entry(cell, offset, left, right) for right in labels]
                       for left in labels]
