from flint import arb as A,arb_poly,ctx
if not __debug__: raise RuntimeError("Run with assertions enabled")
from pathlib import Path
ctx.prec=128
data=[list(map(int,l.split())) for l in Path(__file__).with_name('steps.tsv').read_text().splitlines()]
assert data[-1]==[5153,0] and data[0][0]==-500000
x=[A(t)/100000 for t,v in data]
g=[A(v)/10**7 for t,v in data]
c=A(291)/100; d=A(550)/100
for i in range(len(x)-1):
 assert x[i]<x[i+1] and g[i]>=0
 if data[i+1][0]>-15300:assert g[i]>c+d*x[i+1],(x[i],g[i],c+d*x[i+1])
def cdf(t):return (1+(t/A(2).sqrt()).erf())/2
def phi(t):return (-t*t/2).exp()/(2*A.pi()).sqrt()
sq=sum(v*v*(cdf(r)-cdf(l)) for v,l,r in zip(g,x,x[1:]))
a=x[-1]
sigma=A(16)/1000
h=A(50)/1000
near=2*phi((a+h)/(1-sigma*sigma).sqrt())*((a*c*c-d*d*a**3/3)*(2*cdf(h/sigma)-1)-2*c*d*sigma*sigma)
print('norm and end',sq,near/sq,flush=True)
assert near>sq/3
M=14500
ctx.prec=1152
x=[A(t)/100000 for t,v in data]
sqr=[A(j).sqrt() for j in range(M+2)]
co=[A(0) for _ in range(M+1)]
for t,v,old in zip(x,g,[A(0)]+g):
 delta=v-old
 # high precision needed only in normalized Hermite recurrence
 co[0]+=delta*(1-cdf(t))
 u,w=A(0),A(1)
 y=delta*phi(t)
 for j in range(1,M+1):
  co[j]+=y*w/sqr[j]
  u,w=w,(t*w-sqr[j-1]*u)/sqr[j]
ctx.prec=100
coeff=[v*v/sq for v in co]
p=arb_poly([(-1)**i*v for i,v in enumerate(coeff)])
tail=1-sum(coeff)
print('tail',tail,flush=True)
assert coeff[0]>A(1)/3
def val(x):return p(x)-x**(M+1)*tail
def check(l,r,y,z):
 global count
 count+=1
 assert y>A(1)/3 and z>A(1)/3,(l,r,y,z)
 # j(j-1)r^(j-2) <= 2/(1-r)^2
 err=(r-l)**2/(4*(1-r)**2)
 if y>A(1)/3+err and z>A(1)/3+err:return
 m=(l+r)/2
 w=val(m)
 check(l,m,y,w);check(m,r,w,z)
count=0
end=1-2*sigma**2
check(A(0),end,val(A(0)),val(end))
print('lower OK',count)
