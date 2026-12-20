# A Quantitative Dirichlet Pólya Inequality for Eccentric Annuli

In the extracted directory, run

    python3 verify.py

Use Python 3.10 or later with NumPy installed and assertions enabled.
Allow several minutes. The checks run offline in a temporary directory.
No compiler or numerical eigensolver is needed.

- rotation.py bounds the integral for blocks of 52 orders.
- disk.py encloses the counts and finds the small-hole exceptions.
  boxes.py groups these cases for certify.py, which checks 1,139 trial
  spaces by integer matrix multiplication and strict diagonal dominance.
- central.py bounds the four integrals by midpoint sums.
- mesh.py uses levels.py to check 442,173 cells with interpolation and
  rounding allowances, including the cost of x/500.

Each bases.json record contains [parameters, bases]. The parameters are
the outer endpoint in units of 1/2000, radius floor in millionths, disk
count, required loss and number of offset cells. Each basis is a row-major
integer matrix whose columns span the trial space for one offset cell.

Expected output includes "peak 41771690000", "certified 1139",
"cells 442173 minimum 2788206" and "All checks passed." The minimum
is in units of 10^-8. The verifier checks the finite inequalities.
The reductions, infinite tails and error estimates are proved in the paper.
