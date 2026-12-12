# Irreducibility and Autocorrelation of Biased Random Binary Polynomials

Extract both files and run `python3 verify.py` with assertions enabled.
Python 3.9 or later suffices. No packages, network access or solver are needed.

The six rows at the top of the script are the parameters for §3.1.
Divide the first two integers by 1000, the next seven (U, V, y, z, w, x, τ)
by 10,000,000 and the last (T) by 1,000,000.

The script enumerates the sixteen quadruples, checks (4) and (5), and
bounds (6) at the endpoints after checking convexity. For §3.3 it
checks the shifted sums and both entropy comparisons. Logarithms are
enclosed using the series in §3.1. All comparisons are rational.

Expected output:

    Section 3.1: (4), (5), (6) on all six intervals OK
    Section 3.3: prefix weights and entropy gaps OK

These checks cover the finite inequalities only.
