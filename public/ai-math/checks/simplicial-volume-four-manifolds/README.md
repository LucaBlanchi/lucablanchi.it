# Finite checks for the four-manifold paper

Use Python 3 with assertions enabled, SymPy 1.14.0 and a C++17 compiler available as g++. No input files or network calls are required. Run from this directory.

    python3 check_blocks.py
    python3 check_four_volumes.py
    python3 extract_sources.py
    cd enumerations
    g++ -std=c++17 -O3 check_rank_three.cpp -o rank
    ./rank
    g++ -std=c++17 -O3 rational.cpp -o rational
    ./rational
    g++ -std=c++17 -O3 primes.cpp -o primes
    ./primes

The first test covers the weighted block and the constructions through rank twelve. The second compiles its own enumeration kernel in a temporary directory. Expect 460 survivors, 20 liftable cases and no admissible residual vector. The rank test can take several minutes. Its seven lines must give the partner/count pairs (1,332), (3,89), (5,518), (6,125), (7,533), (8,454), (9,2119). Check the exit status too.

For the last two programs check every output line for found=0. Expect five rational cases with 16104 partitions in total, then 279 finite-field cases with 811215 partitions. The rational program's integral flag selects integer weight sums and rational elimination, regardless of the printed p parameter. These programs check the finite statements in the proofs. They do not check the topological reduction.
