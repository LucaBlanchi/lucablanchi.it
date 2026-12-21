"""Exact certificates. Run with python3 check.py, no dependencies."""
from collections import Counter
from pathlib import Path
import json
def load(name):
    return json.loads(Path(__file__).with_name(name+'.json').read_text())

def rooted(g,s,i,prev=-1):
    return s[i]+''.join(sorted(rooted(g,s,j,i) for j in g[i] if j!=prev))+')'

def graph(s,edges):
    g=[set() for _ in s]
    for i,j in edges:
        assert (s[i]=='c') != (s[j]=='c')
        g[i].add(j)
        g[j].add(i)
    assert len(edges)==len(s)-1
    seen={0}
    for _ in s:
        seen.update(set().union(*(g[i] for i in seen)))
    assert len(seen)==len(s)
    return g

def component(g,s,i):
    v={i}
    for _ in s:
        v.update(set().union(*(g[j] for j in v)))
    return min(rooted(g,s,j) for j in v)

def boundary(s,edges):
    g=graph(s,edges)
    for i,j in edges:
        if s[i]=='c':
            i,j=j,i
        g[i].remove(j)
        g[j].remove(i)
        x,y=component(g,s,i),component(g,s,j)
        g[i].add(j)
        g[j].add(i)
        if y=='c)' or x==y:
            continue
        yield (x,y,1) if x<y else (y,x,-1)

def check45():
    data=load('trees45')
    f=Counter()
    for m,s,edges in data:
        assert sorted(s)==list('aabbbbcccccc') and type(m)==int and m>0
        assert s.startswith("aca") and edges[:2]==[[0,1],[1,2]] and all(i not in (0,2) and j not in (0,2) for i,j in edges[2:])
        for x,y,sign in boundary(s,edges):
            f[x,y]+=m*sign
    saving=sum(v if x=='a)' else -abs(v) for (x,y),v in f.items())
    print('4 x 5:',len(data),'trees, weight',sum(t[0] for t in data),
          'apex',sum(v for (x,y),v in f.items() if x=='a)'), 'saving',saving)
    assert saving>0

def check44():
    den,rows=load('dual44')
    D={(x,y):v for x,y,v in rows}
    assert den==6 and all(type(v)==int and abs(v)<=den for v in D.values())
    # Generate every coloured tree by adjoining a leaf. Canonicalise
    # at every stage, including trees with no apex yet.
    trees={ch:(ch,[]) for ch in 'abc'}
    for n in range(2,12):
        new={}
        for s,e in trees.values():
            for ch,limit in zip('abc',(2,4,5)):
                if s.count(ch)>=limit:continue
                for i,c in enumerate(s):
                    if (c=='c')==(ch=='c'):continue
                    t,l=s+ch,e+[(i,len(s))]
                    g=graph(t,l)
                    new[min(rooted(g,t,j) for j in range(n))]=(t,l)
        trees=new
    for s,e in trees.values():
        assert sum(sign*(den if x=='a)' else D[x,y]) for x,y,sign in boundary(s,e))==0
    print('4 x 4:',len(trees),'tree equations verified, denominator',den)
    assert len(trees)==1217

if __name__=='__main__':
    check45()
    check44()
