# A Finite Linear Program for the Simplicial Volume of Products of Surfaces

Run in this directory (anc/ in the source ZIP) with Python 3.10 or later.
Leave assertions enabled. No optimization software is needed.

    python3 cyclic.py
    python3 upper.py
    python3 gram.py
    python3 verify.py
    python3 boundary.py
    python3 exceptions.py

The first three use the standard library. The last three require NumPy
(python3 -m pip install numpy). Keep all files together.

- cyclic.py checks 129600 pairs of cyclic words. Expect maxima 1232,
  1120 (Wang) and 46 in the respective scalings, zero boundary, mass
  bound 6 and scaled pairing 5152. The optimum 135/23 applies only
  to the relaxation using cyclic orders.
- upper.py checks cycle.tsv, including tree and probability data. Expect
  24 terms, mass bound 64, scaled pairing 53760, 52 face keys, residual 0.
- gram.py independently checks the pairing and the squared norm of the
  projected boundary, up to a positive factor. Expect 64 53760 0 4684800.
- verify.py checks correction.csv. Expect 137984 nonzero signed orbit
  indices, 126320040 triples and maximum 843453227.
- boundary.py checks the strict upper bound on ranked trees. Expect mass
  bound 100000005106557245, scaled pairing 84345271182019297296 and
  boundary norm 10219207. The upper bound including the boundary cost
  is 250000022040323465/41837922860007791. The script uses blocks.tsv,
  laws.tsv and weights00.json through weights39.json. Both plain JSON
  and .json.gz files are supported. Each flat array consists of pairs
  (number of zeros, next nonzero weight), continued across files.
  After the last pair, pad with zeros to 44886776 positions.
- exceptions.py checks the two restricted inequalities on 1705 cyclic
  types and exclusion of both exceptional types from the exact ratio-six cycle.
  The two exceptional values are 32 and -34.

Read cycle.tsv as text, preserving leading zeros. Each line contains
a signed coefficient and three blocks of a cyclic word, comma-separated
splits and 24 weights in sixths. The correction table has one integer per
line, beginning with the entry for index zero. See the paper for the
ordering conventions. The two restricted inequalities do not establish
an unrestricted lower bound of six.
