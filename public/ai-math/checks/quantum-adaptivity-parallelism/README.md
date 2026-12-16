# The Critical Window for Nonadaptive Quantum Query Complexity

From this directory, in a Python 3 virtual environment, run

    python3 -m pip install python-flint==0.9.0
    python3 upper.py
    python3 lower.py

Leave assertions enabled. Both scripts use Arb ball arithmetic. No optimizer is needed.
The upper bound on the bias at a = 0.051519 ends with "upper OK".
The lower bound at a = 0.051530 ends with "lower OK" and the bisection count.
The two columns of steps.tsv are integer breakpoints and values in units of
10^-5 and 10^-7 respectively. Each value applies up to the next breakpoint.
The last row terminates the support. See Appendix A for the proof.
These checks concern the uniform-input limit. The query coefficient is a/2.
