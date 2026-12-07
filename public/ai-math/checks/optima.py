from functools import cache
from itertools import combinations
from math import prod
from fractions import Fraction
edges=list(combinations(range(4),2))
def solve(es,k,p):
    m=len(es); full=(1<<m)-1
    dist={}
    for y in range(16):
        w=prod(v if y>>i&1 else 8-v for i,v in enumerate(p))
        if not w: continue
        x=sum(1<<j for j,(u,v) in enumerate(es) if y&(1<<u|1<<v))
        dist[x]=dist.get(x,0)+w
    @cache
    def adaptive(s,yes):
        if yes.bit_count()>=k or s==full: return 0
        w=sum(w for x,w in dist.items() if x&s==yes)
        if not w:return 0
        return w+min(adaptive(s|b,yes)+adaptive(s|b,yes|b) for j in range(m) if not s&(b:=1<<j))
    @cache
    def fixed(s):
        if s==full:return 0
        w=sum(w for x,w in dist.items() if (x&s).bit_count()<k)
        return w+min(fixed(s|b) for j in range(m) if not s&(b:=1<<j))
    return adaptive(0,0),fixed(0)
checks=cases=0; best=0; decreases=None
for graph in range(1,64):
 es=[e for j,e in enumerate(edges) if graph>>j&1]
 for k in range(1,len(es)+1):
  memo={}
  for p in [(1,2,5,7),(4,4,4,4),(0,1,7,8)]:
   def values(v):
    if v not in memo:memo[v]=solve(es,k,v)
    return memo[v]
   a,n=values(p);cases+=1
   assert 8**4*k<=a<=n<=len(es)*8**4
   ratio=Fraction(n,a)
   if ratio>best:best=ratio;witness=(es,k,p)
   for b in range(1,16):
    q=prod(Fraction(8-v,8) for i,v in enumerate(p) if b>>i&1)
    if not q:continue
    ab,nb=values(tuple(0 if b>>i&1 else v for i,v in enumerate(p)))
    assert nb>=n and q*ab<=a
    if ab<a and decreases is None:decreases=(es,k,p,b,a,ab)
    checks+=1
print(cases,checks,best,witness,'A drop',decreases)
