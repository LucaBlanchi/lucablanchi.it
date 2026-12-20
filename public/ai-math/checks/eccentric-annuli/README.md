# A Quantitative Dirichlet Pólya Inequality for Eccentric Annuli

In this directory run

    python3 verify.py

Use Python 3.10 or later, NumPy and a 64-bit C++17 compiler with __int128
and the undefined behavior sanitizer (tested with Apple clang). Set CXX
to the compiler path if needed. Leave assertions enabled. Allow several
minutes. The script compiles and runs the included sources in a temporary
directory without downloading data.

The small-hole proof uses rotation.py, disk.cpp, ranges.cpp, boxes.py and
certify.py. Each bases.json record contains [parameters, bases]. Parameters
are the outer endpoint in units 1/2000, radius floor in millionths, disk
count, required loss and number of offset cells. Each basis is a row-major
integer matrix whose columns span a trial space. No numerical eigensolver
runs during verification. The checker recomputes the cases and checks the
compressed forms by strict diagonal dominance.

For large holes central.py and central.cpp bound the four integrals.
levels.py builds the phase table and mesh.cpp checks the interpolated
bounds after charging x/500 at the right edge of each cell.

Expected output includes certified 1139, fails 0 min 2788206 and
All checks passed. The minimum uses units of 10^-8. The verifier covers
the finite inequalities. See the paper for the reductions, interpolation,
infinite tails and roundoff bounds.
