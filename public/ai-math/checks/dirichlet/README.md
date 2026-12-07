# Verification of the individual Dirichlet eigenvalue bounds

This archive accompanies *Lower Bounds for Dirichlet Eigenvalues and a Faber–Krahn Limit for Clustered Eigenvalues*. Section 2.1 gives a coefficient of 0.771 in dimensions three and higher. Sections 2.2–4 give the planar coefficient 0.75007.

## Reproduce the calculation

Extract the entire ZIP, open a terminal in the directory containing this README, and run the following commands using Python 3 with assertions enabled. All checks use only the standard library and run offline.

    python3 current.py
    python3 verify.py

The first command checks the radial shell bounds for dimensions 3 through 6. Li–Yau covers all higher dimensions. The second command prints the exact mass upper bound and its reciprocal as fractions. On success the final line reads:

    Verified: coefficient > 0.75007 > 3/4

An assertion failure or a nonzero exit status means verification failed. To check the scalar example and logarithmic test in the appendix separately, run:

    python3 barrier.py

Its final line reads:

    Logarithmic test: normalized left side > 27, right side < 7.

## Files

- `current.py` verifies the four finite shell estimates in Section 2.1.
- `model.py` constructs the rational constraints derived in Sections 2–4.
- `witness.json.gz` contains the dual multipliers and quadratic tests. Leave it compressed.
- `verify.py` evaluates inequality (4.1) using the model and witness.
- `barrier.py` checks the appendix example independently of the witness.
- `SHA256SUMS` records the SHA-256 digests of these five files and this README. To check the extracted files, run `shasum -a 256 -c SHA256SUMS` on macOS or `sha256sum -c SHA256SUMS` on Linux.
