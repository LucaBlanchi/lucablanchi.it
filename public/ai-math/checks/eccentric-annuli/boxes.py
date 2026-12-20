from math import isqrt
from collections import defaultdict
def boxes():
 T=defaultdict(list)
 for row in open("pairs"):
  i,n,k,p=map(int,row.split())
  for j in range(p):T[n,k,j].append(i)
 for (n,k,j),v in T.items():
  i=min(v)
  assert n-k-j>0
  yield max(v)+1,isqrt(10**12*(i*i-16*(i+1)-16000000*(n-k-j))//(i*i)), n,k+j+1
if __name__=='__main__':
 for b in boxes():print(*b)
