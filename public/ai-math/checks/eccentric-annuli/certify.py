import json
from functools import lru_cache
import numpy as np
from boxes import boxes
if not __debug__: raise RuntimeError("Run with assertions enabled")
P=1<<2400
Q=1<<46
H=[0]
for k in range(1,604):H.append(H[-1]+P//k)
@lru_cache(None)
def seq(a,b,N,second):
 assert b<=10*a and a<=80*b and N<=150
 J=[];Y=[]
 for n in (0,1):
  t=P if not n else P*a//(2*b)
  s=v=0
  for k in range(601):
   s+=t
   if second:v+=t*(H[k]+H[k+n])//P
   t=(-t*a*a)//(4*b*b*(k+1)*(k+1+n))
  J.append(s)
  if second:Y.append(-v//2-(P*b//a if n else 0))
 for j in range(1,N):
  J.append((2*j*b*J[-1])//a-J[-2])
  if second:Y.append((2*j*b*Y[-1])//a-Y[-2])
 return J,Y
def radial(a,b,M):
 J,Y=seq(a,b,M+1,True)
 assert M*b>a and all(abs(v)>P>>100 for v in J)
 assert J[M]>0 and J[M+1]>0 and Y[M+1]<Y[M]-(P>>100)<0 and Y[M]<-(P>>100)
 assert all(abs(y)<=P<<100 for y in Y)
 B=[Q*y//j for y,j in zip(Y,J)]
 cnt=sum((2*j+1) for j in range(M) if J[j]*J[j+1]<0)
 return np.array(B[M:0:-1]+B[:M+1],dtype=object),cnt
def neglog(a,b):
 assert b<=10*a<=10*b

 # evaluate at full precision
 w=P*(b-a)//(b+a)
 t=w; s=0
 for k in range(300):
  s+=t//(2*k+1)
  t=t*w*w//(P*P)
 return 2*s*Q//P
def test(t,u,n,k,N,basis):
 assert type(N) is int and N>0
 # radii and centres in units 1/(2000000N)
 b=2000000*N
 s=2*N*u-(1000000-u)
 L=t//2000+3; M=t*s//(2000*b)+2
 B,cnt=radial(t,2000,L)
 assert cnt==n
 C,c=radial(t*s,2000*b,M)
 C=C-neglog(s,b)
 p=k-c
 if p<=0:return True
 h=np.arange(-L,L+1)[:,None]-np.arange(-M,M+1)
 err=(8*(L+M+2)*max(abs(B))+20*Q)*Q
 for i in range(N):
  J,_=seq(t*(2*i+1)*(1000000-u),2000*b,M+L,False)
  v=[Q*j//P for j in J]
  U=np.array(v,dtype=object)[abs(h)]*np.where((h<0)&(h%2==1),-1,1)
  assert U.dtype==object and C.dtype==object and B.dtype==object
  T=U.T@(B[:,None]*U)
  T[np.diag_indices_from(T)]+=err-Q*Q*C
  # Exact integer arithmetic, including both matrix products.
  V=np.array(basis[i],dtype=object)
  assert V.shape==(2*M+1,p) and all(type(v) is int for v in V.flat)
  W=V.T@(T@V)
  assert all(2*W[j,j]+sum(abs(W[j]))<0 for j in range(p))
 return True

if __name__=='__main__':
 with open("bases.json") as source:
  cert=json.load(source)
 total=0
 for box,(args,basis) in zip(boxes(),cert,strict=True):
  assert list(box)==args[:4] and all(type(v) is int for v in args)
  assert test(*args,basis)
  total+=args[-1]
 assert len(cert)==144 and total==1139
 print("certified",total)
