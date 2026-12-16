from flint import arb as A, arb_mat as Mat,ctx
if not __debug__: raise RuntimeError("Run with assertions enabled")
ctx.prec=128
a=A(51519)/1000000
def cdf(x):return (1+(x/A(2).sqrt()).erf())/2
phi=(-a*a/2).exp()/(2*A.pi()).sqrt()
M=896
p=[A(1),a]
sq=[A(j).sqrt() for j in range(M+2)]
for j in range(1,M):p.append((a*p[-1]-sq[j]*p[-2])/sq[j+1])
D=[cdf(a)]
for j in range(1,M):D.append(D[-1]-phi*p[j]*p[j-1]/sq[j])
def gram(i,j):
 if i==j:return D[i]
 return phi*(p[i]*sq[j]*p[j-1]-p[j]*sq[i]*p[i-1])/(i-j)
def eig(i):return (A(59718)*(-A(62458)/100000)**i+A(40282)*(-A(98430)/100000)**i)/100000
target=A(1)/3-eig(M)
order=list(range(1,M,2))+list(range(0,M,2))
G=Mat(M,M,[((target/eig(i)) if i==j else 0)-gram(i,j) for i in order for j in order])
# Odd degrees first. Negative pivots first, then positive pivots.
for k in range(0,M,16):
 B=Mat(16,16,[G[i,j] for i in range(16) for j in range(16)])
 for i in range(16):
  t=Mat(i+1,i+1,[B[l,j] for l in range(i+1) for j in range(i+1)]).det()
  assert t*(-1)**(i+1 if k<M//2 else 0)>0,(i,k,t)
 m=G.nrows()
 if m>16:
  C=Mat(16,m-16,[G[i,j] for i in range(16) for j in range(16,m)])
  G=Mat(m-16,m-16,[G[i,j] for i in range(16,m) for j in range(16,m)])-C.transpose()*B.solve(C)
print('upper OK',a,target,eig(M))
