"""Standard Python 3. Direct tests of the integral blocks and 2-adic certificate."""
from collections import Counter
from itertools import product
from math import gcd
if not __debug__:
    raise RuntimeError("Enable assertions")

def faces(row):
    a,b,c,d,e,f=row
    return [(a-b+d,a-c+e,b-c+f),(d,e,f),(b,c,f),(a,c,e),(a,b,d)]

def step(a,b,t):
    return [(1,(a,a,2*a-b,a,a,a)),(-1,(a,b,0,b,t-a,t-a-b))]

def bridge(t,u):
    return [(1,(0,0,u-t,0,u,u)),(-1,(0,0,0,0,u,t))]

def arm(l):
    return sum((step(a,b,-sum(l[:i])) for i,(a,b) in enumerate(zip(l,l[1:]+[0]))),[])

def diagonal(l,p):
    return arm(l[:p])+[(-s,w) for s,w in arm(l[p:])]+bridge(-sum(l[p:]),-sum(l[:p]))

def hyp(l):
    # Signed incidence of consecutive differences in the orthogonal complement.
    k=len(l)//2
    x=[0]*(2*k+1)
    for i in range(k):
        x[i]+=l[2*i]
        x[k+1+i]+=l[2*i]
        x[k]-=l[2*i+1]
        x[k+1+i]-=l[2*i+1]
        for j in range(i):
            x[j]-=l[2*i+1]
            x[k+1+j]-=l[2*i+1]
    assert sum(x[:k+1])==sum(x[k+1:])
    return arm(x[:k+1])+[(-s,w) for s,w in arm(x[k+1:])]

def inspect(columns):
    n=len(columns[0])
    assert all(len(col)==n for col in columns)
    r=len(columns)
    q=[[0]*r for _ in range(r)]
    incidence={}
    for i in range(n):
        weight=columns[0][i][0]
        assert all(col[i][0]==weight for col in columns)
        data=[col[i][1] for col in columns]
        for h,key in enumerate(zip(*(faces(row) for row in data))):
            incidence.setdefault(key,[0]*n)[i]+=(-1)**h
        for a,b in product(range(r),repeat=2):
            d,e,f=data[b][3:]
            q[a][b]+=weight*data[a][0]*(d-e+f)
    weights=[s for s,_ in columns[0]]
    assert all(sum(x*y for x,y in zip(row,weights))==0 for row in incidence.values())
    return q,list(incidence.values())

def columns(fun,r):
    return [fun([int(j==i) for j in range(r)]) for i in range(r)]

for r in range(1,13):
    for p in range(r+1):
        cs=columns(lambda x:diagonal(x,p),r)
        assert len(cs[0])==2*r+2
        q,_=inspect(cs)
        assert q==[[int(i==j)*(1 if i<p else -1) for i in range(r)] for j in range(r)]
    if not r%2:
        cs=columns(hyp,r)
        assert len(cs[0])==2*r+2
        q,_=inspect(cs)
        assert q==[[int(i==(j^1)) for i in range(r)] for j in range(r)]
print('All diagonal signatures and split even forms through rank 12 passed.')
x = [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 1, 2, 1, 0, 1, 0, 1, 2]
y = [0, 1, 0, 1, 0, -1, 1, 0, 1, 0, 0, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 1, 0, 0, 1, 0, 1, 0, -1, 1, 1, 1, 1, 1, 1]
w=[1,-1,-1,1,-2,2]
q,A=inspect([list(zip(w,[a[i:i+6] for i in range(0,36,6)])) for a in (x,y)])
assert q==[[0,1],[1,0]]
assert sum(2//abs(i) for i in w)==10
from itertools import combinations
def det(m):
    if not m: return 1
    return sum((-1)**i*x*det([row[:i]+row[i+1:] for row in m[1:]])
               for i,x in enumerate(m[0]) if x)
assert any(abs(det([v[1:] for v in rows]))==1 for rows in combinations(A,5))
print('Weighted certificate passed, including a unit minor of the incidence matrix.')
