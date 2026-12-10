# Verification of the individual Dirichlet eigenvalue bounds

Extract the ZIP into one directory. All commands below run offline with Python 3 and the standard library. Leave the witnesses compressed and enable assertions (the default).

    python3 verify.py

This checks both steps of the planar bound. First, `check_moments.py` adds the inverse-energy Gram matrices to `model.py` and verifies the auxiliary coefficient 0.75034755 using `moment-witness.json.gz`. Next, `two_cutoffs.py` builds the program in §4 with cutoffs 9/10 and 1 and verifies `two-cutoffs.json.gz`. The final line is:

    Verified: planar coefficient > 0.76451947

The exact mass upper bound printed immediately above this line includes the coordinate-bound correction. To expand the same quadratic tests as separate scalar rows and check the arithmetic a second way, run:

    python3 cross_check.py two-cutoffs.json.gz

To verify the radial current bound of §2.1 (0.771 in dimensions 3 through 6, with higher dimensions covered by Li–Yau) and the separate example in the appendix, run:

    python3 current.py
    python3 barrier.py

A nonzero exit status indicates failure. On macOS use `shasum -a 256 -c SHA256SUMS` to check the extracted files, or use `sha256sum -c SHA256SUMS` on Linux.
