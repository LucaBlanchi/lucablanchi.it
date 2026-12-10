"""Cross-check a continuous-cutoff witness with the reference row verifier."""
import argparse
import gzip
import json
from fractions import Fraction
from pathlib import Path

from two_cutoffs import certified_program, reference
from verify import verify


def check(path):
    with gzip.open(path,"rt") as source:
        witness=json.load(source)
    program=certified_program(witness)
    dual=witness["dual"]
    scale=dual["scale"]
    reference.eq,reference.erhs=map(list,zip(*program.eq))
    reference.rows,reference.rhs=map(list,zip(*program.ineq))
    reference.lazy_rows,reference.lazy_rhs=[],[]
    reference.forms=program.psd
    reference.bounds=program.bounds
    rows=[
        [kind,str(Fraction(v,scale)),i]
        for kind,name in (("equality","eq"),("linear","ineq")) for i,v in dual[name]
    ]
    rows.extend(["psd",str(Fraction(1,scale**2)),i,vector] for i,vector in dual["psd"])
    upper=verify(dict(variables=len(program.bounds),multipliers=rows,upper=witness["upper"]))
    assert upper==Fraction(witness["upper"])
    assert 1/upper > Fraction(76451947, 100000000)
    print("Independently checked rational upper bound:",upper)
    print("M <=",float(upper),"and c >=",float(1/upper))


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("witness",type=Path)
    check(parser.parse_args().witness)
