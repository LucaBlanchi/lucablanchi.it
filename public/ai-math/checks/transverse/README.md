# Lower Bounds for Dirichlet Eigenvalues by Transverse Fourier Multipliers

Use Python 3.10 or later, standard library only. Keep the three files together.
Run `python3 verify.py` with assertions enabled. A successful run exits with
status zero after nine coefficient lines and the two-interval obstruction.
The first coefficient is 9522395 / 10000000 and the last is 9555488 / 10000000.

Theorem 2 uses matrices.json in increasing dimension. K is the symmetric matrix
multiplied by 10^9, n is the transverse dimension and the spacing is
s / (100 * den), with den defaulting to 1. The checker enumerates all support
patterns, reconstructs the symbol, proves the frequency inequality between
nodes and on the tail, and integrates it. Q denotes the tail cutoff.
The displayed slopes are for inspection only.

For Proposition 6, run `python3 obstruction.py` separately or as part of the
above command. It evaluates the polynomial integrals and remainder from §4.1.
Neither program checks the analytic reductions or is needed for Theorems 1 and 3.
