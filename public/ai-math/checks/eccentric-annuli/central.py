# all integer trigonometric tables
from math import isqrt,comb,factorial
Q=10**14
pi=314159265358979
B=10000
with open('geom','w') as f:
 for j in range(800):
  z=(2*j-799)*Q//1000
  g=isqrt(Q*Q-z*z)
  a=sum(comb(2*k,k)*z**(2*k+1)//(4**k*(2*k+1)*Q**(2*k)) for k in range(75))
  print(g//10000,(pi//2-a)//10000,file=f)
with open('table','w') as f:
 for j in range(31419):
  x=Q*j//B
  print(sum((-1)**k*x**(2*k)*10**7//(Q**(2*k)*factorial(2*k)) for k in range(21)),file=f)
