"""Exact small-instance checks of hazard-price and submodular probing.
Run with Python 3; no dependencies. The checks are not a proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from random import Random
from collections import Counter


def bits(x):
    while x:
        bit = x & -x
        yield bit.bit_length() - 1
        x -= bit


def compress(edges, p):
    groups = {}
    for i, pv in enumerate(p):
        inc = sum(1 << e for e, edge in enumerate(edges) if edge >> i & 1)
        if inc and pv:
            groups[inc] = 1 - (1 - groups.get(inc, F(0))) * (1 - pv)
    incs = list(groups)
    return [sum(1 << i for i, inc in enumerate(incs) if inc >> e & 1)
            for e in range(len(edges))], list(groups.values()), incs


def scenarios(edges, p):
    for y in range(1 << len(p)):
        mass = F(1)
        for i, pv in enumerate(p):
            mass *= pv if y >> i & 1 else 1 - pv
        if mass:
            yield y, sum(1 << e for e, edge in enumerate(edges) if edge & y), mass


def exact_opt(m, sc, utility, goal):
    dist = Counter()
    for _, x, mass in sc:
        dist[x] += mass
    allmask = (1 << m) - 1
    @lru_cache(None)
    def dp(pos, neg):
        if utility(pos) == goal or (pos | neg) == allmask:
            return F(0)
        mass = sum(q for x, q in dist.items() if x & pos == pos and not x & neg)
        if not mass:
            return F(0)
        return min(
            mass + dp(pos | (1 << e), neg) + dp(pos, neg | (1 << e))
            for e in bits(allmask ^ (pos | neg)))
    return dp(0, 0)


def run(edges, p, inc, y, x, utility, goal, method):
    n, m = len(p), len(edges)
    allmask = (1 << m) - 1
    weights = [(1-v)/v if method == 'dual' else 1/v for v in p]
    slack = weights[:]
    dual, roots = [], []
    pos = tested = processed = 0
    positive_explorations = 0
    neg_count = 0
    active_roots = 0
    for _ in range(n + 1):
        if utility(pos) == goal:
            break
        coeff = [utility(pos | iv) - utility(pos) for iv in inc]
        avail = [v for v in range(n) if not processed >> v & 1 and coeff[v]]
        for v in bits(y & processed):
            assert coeff[v] == 0
        for v in avail:
            assert not inc[v] & tested
        if not avail:
            assert utility(x) < goal
            tested = allmask
            break
        if method == 'dual':
            v = min(avail, key=lambda i: (slack[i]/coeff[i], i))
            z = slack[v]/coeff[v]
            dual.append((pos, z))
            for i in avail:
                slack[i] -= z * coeff[i]
                assert slack[i] >= 0
        else:
            v = min(avail, key=lambda i: (weights[i]/coeff[i], i))
        roots.append(v)
        if y >> v & 1:
            active_roots |= 1 << v
        queue = [v]
        while queue and utility(pos) < goal:
            u = queue.pop()
            if processed >> u & 1:
                continue
            processed |= 1 << u
            while utility(pos) < goal:
                elig = [e for e in bits(inc[u] & ~tested) if utility(pos | (1 << e)) > utility(pos)]
                if not elig:
                    break
                e = elig[0]
                tested |= 1 << e
                if not x >> e & 1:
                    neg_count += 1
                    # Every endpoint of this edge is now known inactive.
                    processed |= edges[e]
                    break
                pos |= 1 << e
                positive_explorations += 1
                queue.extend(bits(edges[e] & ~processed))
    else:
        raise AssertionError('Too many iterations')
    success = utility(x) == goal
    assert utility(pos) == goal if success else tested == allmask
    W = sum(weights[v] for v in bits(active_roots))
    R0 = len(roots) - active_roots.bit_count()
    rho = max(1, max((e.bit_count() for e in edges), default=0))
    if success:
        assert tested.bit_count() <= R0 + rho * positive_explorations
    if method == 'dual':
        for v in bits(y):
            assert sum(z*(utility(S | inc[v])-utility(S)) for S,z in dual) <= weights[v]
        for u,v in combinations(bits(active_roots), 2):
            assert not inc[u]&inc[v]
        if success:
            # Exact minimum weighted active-cause cover is an even stronger comparator.
            best = None
            for J in range(1 << n):
                if J & ~y:
                    continue
                U = 0
                for v in bits(J): U |= inc[v]
                if utility(U) == goal:
                    w = sum(weights[v] for v in bits(J))
                    best = w if best is None else min(best,w)
            assert W <= (2-F(1,goal))*best
    elif success:
        d = max(utility(iv) for iv in inc)
        H = sum((F(1,i) for i in range(1,d+1)), F(0))
        best = None
        for J in range(1 << n):
            if J & ~y: continue
            U = 0
            for v in bits(J): U |= inc[v]
            if utility(U) == goal:
                w = sum(weights[v] for v in bits(J))
                best = w if best is None else min(best,w)
        assert W <= H*best
    return tested.bit_count(), W, R0, len(roots)


def check_instance(edges, probabilities, utility, goal, method):
    m = len(edges)
    before = Counter()
    for _, x, mass in scenarios(edges, probabilities): before[x] += mass
    edges, p, inc = compress(edges, probabilities)
    sc = list(scenarios(edges, p))
    after = Counter()
    for _, x, mass in sc: after[x] += mass
    assert before == after
    opt = exact_opt(m, sc, utility, goal)
    C = EW = ER0 = ER = EWs = ER0s = F(0)
    rho = max(1, max((e.bit_count() for e in edges), default=0))
    for y,x,q in sc:
        cost,W,R0,R = run(edges,p,inc,y,x,utility,goal,method)
        C += q*cost; EW += q*W; ER0 += q*R0; ER += q*R
        if utility(x)==goal:
            EWs += q*W; ER0s += q*R0
    if method=='dual':
        assert EW == ER0
        assert ER0s <= EWs
        bound = 3*rho-2-F(rho-1,goal) if rho>=2 else 3-F(1,goal)
    else:
        assert EW == ER
        d = max((utility(iv) for iv in inc),default=0)
        H = sum((F(1,i) for i in range(1,d+1)),F(0))
        beta = max(1, max((utility(1 << e) for e in range(m)), default=0))
        bound = rho*(H+beta)
    assert opt <= C <= bound*opt, (C,opt,bound,edges,p,goal)
    return C/opt


def main():
    rng = Random(20261207)
    ps = [F(0),F(1,10),F(1,3),F(1,2),F(4,5),F(1)]
    totals=Counter(); maxrat={}
    for t in range(200):
        n=rng.randrange(2,7)
        rho=2 if t<100 else rng.randrange(2,n+1)
        universe=[sum(1<<i for i in e) for s in range(1,rho+1) for e in combinations(range(n),s)]
        edges=rng.sample(universe,rng.randrange(1,min(8,len(universe))+1))
        p=[rng.choice(ps) for _ in range(n)]
        for k in range(1,len(edges)+1):
            u=lambda F,k=k:min(k,F.bit_count())
            val=check_instance(edges,p,u,k,'dual')
            key='cardinality_rank_two_generator' if rho==2 else 'cardinality_other_rank_parameters'
            totals[key]+=1;maxrat[key]=max(maxrat.get(key,F(0)),val)
        # Arbitrary coverage objective: each observed test covers a subset of labels.
        Q=rng.randrange(1,6)
        labels=[rng.randrange(1,1<<Q) for _ in edges]
        goal=0
        for b in labels:goal|=b
        goal=goal.bit_count()
        def u(S):
            a=0
            for j in bits(S):a|=labels[j]
            return a.bit_count()
        val=check_instance(edges,p,u,goal,'greedy')
        key='submodular_coverage';totals[key]+=1;maxrat[key]=max(maxrat.get(key,F(0)),val)
        # Partition-matroid rank: each physical probe belongs to one color.
        colors=[1 << Random(12345+17*t+e).randrange(4) for e in range(len(edges))]
        allcolors=0
        for b in colors: allcolors |= b
        def rank(S):
            a=0
            for j in bits(S): a |= colors[j]
            return a.bit_count()
        val=check_instance(edges,p,rank,allcolors.bit_count(),'greedy')
        key='partition_matroid';totals[key]+=1;maxrat[key]=max(maxrat.get(key,F(0)),val)
    for key in totals:
        print(key, totals[key], 'maximum ratio', str(maxrat[key]), float(maxrat[key]))
    print('All assertions passed; total',sum(totals.values()))

if __name__=='__main__':main()
