# Universal bounds for Dirichlet eigenvalues (Theorem 1)

Use Python 3.11 or later with assertions enabled. No optimizer or third-party packages are required. Extract this ZIP and run either or both commands in its directory. In the paper source archive use the anc/ directory instead.

    python3 verify.py
    python3 cross_check.py

To check a single dimension, append its number, e.g. python3 verify.py 3.
The input for d = 2 is two-cutoffs.json. For each d from 3 to 10 the corresponding file is higher-d.json, for example higher-3.json. The standalone ZIP stores them compressed with gzip. The programs accept either form.

Both checks construct the same system. The first clears denominators and adds outer products using integers. The second expands one test at a time using fractions and independently computes each Bernstein weight. Each prints the exact upper bound U for normalized mass M and checks U² cᵈ < 1 for the following values of c.

| d | c |
|---|---|
| 2 | 0.76451947 |
| 3 | 0.80118481 |
| 4 | 0.83649181 |
| 5 | 0.86110877 |
| 6 | 0.87920225 |
| 7 | 0.89299525 |
| 8 | 0.90384108 |
| 9 | 0.91262499 |
| 10 | 0.91989691 |

These programs check the finite rational inequalities. The proof that every domain gives a feasible vector is in §§2–4. Theorems 2 and 3 do not use the code.

## Constraints, formulas and code

The references below are to the numbered equations and sections of the article. Indices in the witness start at zero.

| Constraint | Mathematical source | Implementation |
| --- | --- | --- |
| Integrated occupations, momenta and kinetic energies | Plancherel (3.1), with a factor of 1, ξ or ∣ξ∣² | `model.py`, global equalities after `C`, then after `gh` |
| Positive transition measures and planar trace bounds | Commutator (2.3), divided differences (2.4), trace inequality §2.3 | `model.py`, `C`, `joint_forms` and mixed localizing moment matrices |
| Low- and high-energy Gram matrices | (2.1), §3.1 and §4.1, including the compression of the longitudinal projection | `model.py`, `ml`, `gh`, `build` |
| Radial cells and tails | §4.2, Bernstein moments on finite cells and weighted Plancherel on r > R, where R is 10 in the plane and 1 + 3/d otherwise | `model.py`, `integ_cell`, `form_entry`, tail rows and `bounds` |
| Filtered density and current | (3.2)–(3.4), tested and integrated as in §3.3 | `model.py`, `test`, `adaptive_form`, `coupled_transport`, `coupled_current` |
| Inverse-energy Gram matrices | §4.3, additional planar products with powers −½ and +½ of the low-energy operator | `inverse_energy.py`, `gram_entry` and `extra_forms` |
| Lower-band mass and energy | (1.1) gives m_A ≤ C₀ a^floor(d/2). The three inequalities in §4.3 bound its first two energy moments | `two_cutoffs.py`, `model`, immediately after `band_int` |
| Transition boxes and oriented band balances | §2.3, outgoing minus incoming, with σ = d/2 (q0). §4.3, Gram kernel (1 − Xt)c_z c_z′/2 | `two_cutoffs.py`, `model` (including `enclosure`) and `box_range` |
| Weak radial identities and receiving-band Grams | §4.3, weak tests at both cutoffs, inverse-energy bounds and signed tails | `two_cutoffs.py`, `weak`, `vacancy` and `add_local` |
| Dual bound and residual correction | (4.1), selecting the maximizing endpoint for each residual coefficient | verify.py, aggregate and cross_check.py, expand |

## Witness format

The planar file contains a dual object. For each higher dimension the file itself is the dual object. The scale is a positive integer D. Each eq or ineq pair [index, n] assigns the weight n/D to one row, with nonnegative weights required for inequalities. Each psd pair [index, v] tests the specified matrix against v/D. The objective samples the zeroth occupation field in all three Bernstein slots on each cell and in the constant tail slot.

Run python3 barrier.py for the separate scalar example in Appendix A.

To check the extracted files against the manifest, run shasum -a 256 -c SHA256SUMS on macOS or sha256sum -c SHA256SUMS on Linux.
