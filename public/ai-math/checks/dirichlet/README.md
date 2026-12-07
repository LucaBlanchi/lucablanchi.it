# Verification of the planar Dirichlet eigenvalue bound

This archive accompanies *Lower Bounds for Dirichlet Eigenvalues in the Plane and a Faber–Krahn Limit for Clustered Eigenvalues*. Sections 2–4 derive a finite relaxation for the normalized Fourier mass. The calculation below verifies a rational upper bound on that mass. Its reciprocal exceeds 3/4, giving the planar bound |Ω|λₖ ≥ 3πk.

## Reproduce the calculation

Extract the entire ZIP, open a terminal in the directory containing this README, and run the following command using Python 3 with assertions enabled. Both checks use only the standard library and run offline.

    python3 verify.py

The verifier prints the exact mass upper bound and its reciprocal as fractions. On success the final line reads:

    Verified: coefficient > 0.75007 > 3/4

An assertion failure or a nonzero exit status means verification failed. To check the scalar example and logarithmic test in the appendix separately, run:

    python3 barrier.py

Its final line reads:

    Logarithmic test: normalized left side > 27, right side < 7.

## Files

- `model.py` constructs the rational constraints derived in Sections 2–4.
- `witness.json.gz` contains the dual multipliers and quadratic tests. Leave it compressed.
- `verify.py` evaluates inequality (4.1) using the model and witness.
- `barrier.py` checks the appendix example independently of the witness.
- `SHA256SUMS` records the SHA-256 digests of these four files and this README. To check the extracted files, run `shasum -a 256 -c SHA256SUMS` on macOS or `sha256sum -c SHA256SUMS` on Linux.
