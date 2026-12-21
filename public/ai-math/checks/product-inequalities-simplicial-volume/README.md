# Finite checks for the product paper

Run with Python 3, assertions enabled, and SymPy 1.14.0 installed.

    python3 lift.py
    python3 check.py

The first check certifies 39 lower facets and total absolute determinant 1080. The second uses the standard library only. Its positive check gives 16 trees, total weight 24, 48 apex terms and saving 1. The files trees45.json and dual44.json must be beside check.py. The last check of 1217 equations is an auxiliary negative test for a restricted construction in bidegree (4,4). The upper bound in the paper does not use this last result.
