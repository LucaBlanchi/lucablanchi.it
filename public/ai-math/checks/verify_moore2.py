"""Finite models for Q_2 simplicial volume. Run with python3 (no dependencies)."""
from itertools import combinations, permutations, product


def model(n, cells, blocks):
    # A face is a pair (top simplex index, tuple of retained vertices).
    # Propagate identifications by deleting the same vertex on either side.
    V = tuple(range(n+1))
    top = [(s,V) for s in range(cells)]
    def delete(face, i):
        s,t = face
        return s, t[:i]+t[i+1:]
    def facet(i):
        s, j = divmod(i, n+1)
        return delete(top[s], j)
    parent = {}
    def root(x):
        while x in parent:
            x = parent[x]
        return x
    def glue(x, y):
        x,y = root(x),root(y)
        if x != y:
            parent[max(x,y)] = min(x,y)
            if len(x[1]) > 1:
                for i in range(len(x[1])):
                    glue(delete(x,i), delete(y,i))
    for block in blocks:
        for i in block[1:]:
            glue(facet(block[0]), facet(i))
    F = [sorted({root((s,t)) for s in range(cells) for t in combinations(V,k+1)})
         for k in range(n+1)]
    idx = {x:i for layer in F for i,x in enumerate(layer)}
    def key(x):
        return idx[root(x)]
    def faces(x):
        return [key(delete(x,i)) for i in range(len(x[1]))]
    D = [None]
    for k in range(1,n+1):
        a = [[0]*len(F[k]) for _ in F[k-1]]
        for j,x in enumerate(F[k]):
            for i,h in enumerate(faces(x)):
                a[h][j] += (-1)**i
        D.append(a)
    # Kill tree edges, then any edge occurring once in a triangle
    # whose two other edges have been killed, or with all three edges equal.
    seen = {0}
    killed = set()
    while True:
        prev = len(killed)
        for i,x in enumerate(F[1]):
            u,v = faces(x)
            if (u in seen) != (v in seen):
                seen.update([u,v])
                killed.add(i)
        if prev == len(killed):
            break
    assert len(seen)==len(F[0])
    while True:
        prev = len(killed)
        for x in F[2]:
            live = [i for i in faces(x) if i not in killed]
            if len(live)==1 or (len(live)==3 and len(set(live))==1):
                killed.update(live)
        if prev == len(killed):
            break
    assert len(killed)==len(F[1])
    # Steenrod square by the cup-i formula, using four deleted indices.
    terms = []
    for s in range(cells):
        pairs = []
        for U in combinations(V,4):
            left = [j for i,j in enumerate(U) if (i+j)%2==0]
            if len(left)==2:
                right = set(U)-set(left)
                pairs.append(tuple(key((s,tuple(j for j in V if j not in part)))
                                   for part in (left,right)))
        terms.append(pairs)
    def sq(x,z):
        return sum(c*x[i]*x[j] for c,pairs in zip(z,terms) for i,j in pairs)%2
    return list(map(len,F)), D, sq


def diagonal(A):
    # Unimodular row and column operations. The models need only pivots
    # whose absolute value divides the entire remaining submatrix.
    A = [r[:] for r in A]
    ans = []
    while True:
        v = min(((abs(x),i,j) for i,r in enumerate(A)
                 for j,x in enumerate(r) if x), default=None)
        if not v:
            return ans
        d,i,j = v
        assert all(x%d==0 for r in A for x in r)
        a = A.pop(i)
        A = [[x-r[j]//a[j]*y for h,(x,y) in enumerate(zip(r,a)) if h!=j]
             for r in A]
        ans.append(d)


def mul(a,x):
    return [sum(t*u for t,u in zip(r,x)) for r in a]


def low(n, blocks):
    size,D,sq = model(n,1,blocks)
    assert all(t%4==0 for t in mul(D[n],[1]))
    prev = 0
    for i in range(1,n//2+2):
        diag = diagonal(D[i])
        assert all(t==1 for t in diag)
        assert prev+len(diag)==size[i-1]-(i==1)
        prev = len(diag)
    for x in product(range(2),repeat=size[n-2]):
        if all(t%2==0 for t in mul(zip(*D[n-1]),x)):
            assert sq(x,[1])==0


def high(n,blocks,z):
    size,D,sq = model(n,len(z),blocks)
    assert not any(mul(D[n],z))
    if n==5:
        assert size==[1,1,1,2,5,2]
        assert [diagonal(a) for a in D[1:]]==[[],[1],[],[1,2],[1]]
    vals = (0,1) if n==5 else (0,1,-1)
    for x in product(vals, repeat=size[n-2]):
        d = mul(zip(*D[n-1]),x)
        if all((t%2 if n==5 else t)==0 for t in d) and sq(x,z):
            print(n,size,x)
            return
    raise ArithmeticError("No witness")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    high(5,[(0,2,9),(3,5,8),(4,1),(6,11),(10,7)],[1,2])
    high(6,zip(range(0,14,2),[1,3,9,11,13,7,5]),[1,-1])
    high(11,zip(range(0,12,2),[11,7,9,1,3,5]),[1])
    for n in (5,7,9):
        A,B = tuple(range(0,n+1,2)),tuple(range(1,n+1,2))
        for order in permutations(B):
            low(n,zip(A,order))
        if n==7:
            low(n,[A,B])
        if n==9:
            for a,b in product(A,B):
                low(n,[(a,b),tuple(x for x in A if x!=a),tuple(x for x in B if x!=b)])
        print("checked",n)
