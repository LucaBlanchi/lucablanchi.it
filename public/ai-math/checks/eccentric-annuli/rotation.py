from fractions import Fraction as Q
N=52; B=100000
pi=Q(314159,100000)
def lower(j):
    u=pi*j/B
    return u-u**3/6+u**5/120-u**7/5040
s=0
for j in range(B//2):
    vals=sorted(i*j%B for i in range(N))
    a=sum(vals)+min(i*B-N*v for i,v in enumerate(vals))
    s+=max(0,a-N*(N-1))*lower(j)
bound=s*pi/(N*B**2)
print(float(bound))
assert bound>Q(459,1000)
