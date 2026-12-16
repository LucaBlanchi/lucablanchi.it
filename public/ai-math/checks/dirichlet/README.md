# Verification of the planar Dirichlet eigenvalue bound

Extract the ZIP into one directory. Both checkers use Python 3, the standard library and exact rational arithmetic. Run with assertions enabled (the default).

    python3 verify.py
    python3 cross_check.py

In the paper source ZIP, run these commands from anc/. Both checkers use two-cutoffs.json there and two-cutoffs.json.gz in the standalone package. The second checker also accepts an explicit witness path.

Both commands reconstruct the same two-cutoff program and read the same witness. The first groups quadratic tests by matrix. The second expands each test into a scalar inequality. Both must give the following upper bound on the mass:

    M <= 894681729375486023354783772344455140526517761759819301/684001604429990556866956800000000000000000000000000000

The reciprocal exceeds 76451947/100000000. Both verifiers check this comparison exactly after accounting for the residual in every coordinate.

## Constraints, formulas and code

The references below are to the numbered equations and sections of the article. Indices in the witness start at zero.

| Constraint | Mathematical source | Implementation |
| --- | --- | --- |
| Integrated occupations, momenta and kinetic energies | Plancherel (3.1), with a factor of 1, ξ or ∣ξ∣² | `model.py`, global equalities after `C`, then after `gh` |
| Positive transition measures and trace bounds | Commutator (2.3), divided differences (2.4), trace inequality §2.3 | `model.py`, `C`, `joint_forms` and mixed localizing moment matrices |
| Low- and high-energy Gram matrices | (2.1), §3.1 and §4.1, including the compression of the planar trace operator | `model.py`, `ml`, `gh`, `build` |
| Radial cells and tails | §4.2, Bernstein moments on finite cells and weighted Plancherel on r > 10 | `model.py`, `integ_cell`, `form_entry`, tail rows and `bounds` |
| Filtered density and current | (3.2)–(3.4), tested and integrated as in §3.3 | `model.py`, `test`, `adaptive_form`, `coupled_transport`, `coupled_current` |
| Inverse-energy Gram matrices | §4.3, products with powers −½ and +½ of the low-energy operator | `inverse_energy.py`, `gram_entry` and `extra_forms` |
| Lower-band mass and energy | (1.1) gives m_A ≤ 2a. The three inequalities in §4.3 bound its first two energy moments | `two_cutoffs.py`, `model`, immediately after `band_int` |
| Transition boxes and oriented band balances | §2.3, outgoing minus incoming. §4.3, Gram kernel (1 − Xt)c_z c_z′/2 | `two_cutoffs.py`, `model` (including `enclosure`) and `box_range` |
| Weak radial identities and receiving-band Grams | §4.3, weak tests at both cutoffs, inverse-energy bounds and signed tails | `two_cutoffs.py`, `weak`, `vacancy` and `add_local` |
| Dual bound and residual correction | (4.1), selecting the maximizing endpoint for each residual coefficient | `two_cutoffs.py`, `verify`; `cross_check.py` with `verify.py`, `quadratic_test` |

## Other calculations in the article

Run `python3 current.py` for the radial current bound of §2.1 in dimensions 3 through 6. Run `python3 barrier.py` for the scalar example in the appendix.

To check the extracted files against the manifest, run `shasum -a 256 -c SHA256SUMS` on macOS or `sha256sum -c SHA256SUMS` on Linux.
