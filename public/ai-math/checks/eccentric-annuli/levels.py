# Node data for the disk scattering phases. All arithmetic integral.
from math import isqrt
from functools import lru_cache
import sys
if not __debug__: raise RuntimeError("Run with assertions enabled")
P=1<<2400
Q=1<<46
S=1<<22
pi=3141592653589793*Q//10**15
gamma=577215664901533*Q//10**15
def log1(w):
 t=w; s=0
 for i in range(20):
  s+=t//(2*i+1)
  t=t*w*w//(Q*Q)
 return 2*s
def log(a,b):
 if a<b:return -log(b,a)
 s=0
 while a>=2*b:b*=2;s+=log1(Q//3)
 return s+log1((a-b)*Q//(a+b))
H=[0]
for j in range(1,1104):H.append(H[-1]+P//j)
@lru_cache(None)
def series(a,b):
 J=[];Y=[]
 for n in (0,1):
  t=P if not n else P*a//(2*b)
  s=v=0
  for k in range(1101):
   s+=t;v+=t*(H[k]+H[k+n])//P
   t=(-t*a*a)//(4*b*b*(k+1)*(k+1+n))
  J.append(s)
  Y.append(-v//2-(P*b//a if n else 0))
 return J,Y
def atan(z):
 if z>Q//2:return pi//4-atan((Q-z)*Q//(Q+z))
 p=z; s=0
 for j in range(24):
  s+=p//(2*j+1)
  p=-p*z*z//(Q*Q)
 return s
def node(i,D):
 assert 2*D<=i<=401*D
 # retain modes through ceil(x)+9*ceil(ceil(x)^(1/3))+10
 a=(i+D-1)//D
 h=1
 while h**3<a:h+=1
 M=a+9*h+10
 assert M<490 and (2*M*D//i+4)**M < 1<<1320
 j,y=series(i,D)
 j=j.copy();y=y.copy()
 for m in range(1,M):
  j.append(2*m*D*j[-1]//i-j[-2])
  y.append(2*m*D*y[-1]//i-y[-2])
 g=gamma+log(i,2*D)
 cnt=sum(2*m+1 for m in range(M) if j[m]*j[m+1]<0)
 A=cnt*Q
 w=[]
 for m in range(M+1):
  assert abs(j[m])>P>>150
  u=abs(j[m]); v=-(y[m]+g*j[m]//Q)*(1 if j[m]>0 else -1)
  # tan(pi a)=pi*u/(2*v)
  u=u*pi;v*=2*Q
  r=atan(min(u,abs(v))*Q//max(u,abs(v)))
  if u>abs(v):r=pi//2-r
  if v<0:r=pi-r
  A+=(1+(m>0))*(r*Q//pi)
  z=u*u+v*v
  w.extend([(-2*u*u*S)//z,(2*u*v*S)//z])
 assert r<10000 and (M+1)*D*100>=101*i
 return [M,A*10**8//Q,*w]
if __name__=='__main__':
 D=int(sys.argv[1])
 for i in range(2*D,400*D+3):
  print(*node(i,D))
