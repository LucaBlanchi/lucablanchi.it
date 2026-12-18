"""Explicit upper obstruction for any positive universal convolution measure."""
from fractions import Fraction as Q
from math import comb, factorial
if not __debug__:raise RuntimeError('Assertions required')
def check():
    L,h=Q(57,10),Q(23,20)
    def mul(p,q):
        r=[0]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            for j,b in enumerate(q):r[i+j]+=a*b
        return r
    def integral(p):
        return sum(Q(a,i+1) for i,a in enumerate(p))
    # coordinate u on [0,1], x=h/2+Lu, mirror on the negative axis.
    P=[100,-16,-71,11,15]
    assert sum(abs(a) for a in P[1:4])<100
    v=mul([0,4,-4],[sum(P[j]*comb(j,i)*2**i*(-1)**(j-i) for j in range(i,len(P))) for i in range(len(P))])
    dv=[(i+1)*v[i+1]/L for i in range(len(v)-1)]
    mass=2*L*integral(v)
    energy=integral(mul(v,v))-integral(mul(dv,dv))
    # K(z)=J1(z)/(2z); truncate at degree 2m. Compute both halves on the right interval.
    m=23
    mom=[sum(Q(a,j+i+1) for j,a in enumerate(v)) for i in range(2*m+1)]
    left=[L**i*mom[i]*L*(-1)**i for i in range(2*m+1)]
    right=[L*sum(comb(i,j)*h**(i-j)*L**j*mom[j] for j in range(i+1)) for i in range(2*m+1)]
    coeff=[Q((-1)**i,4**(i+1)*factorial(i)*factorial(i+1)) for i in range(m+2)]
    av=[L**i*sum(coeff[j]*comb(2*j,i)*(left[2*j-i]+right[2*j-i]) for j in range((i+1)//2,m+1)) for i in range(2*m+1)]
    assert (2*L+h)**2 < 4*(m+2)*(m+3)
    err=abs(coeff[-1])*(2*L+h)**(2*m+2)
    excess=Q(7,10000)
    norm=integral(mul(av,av))
    b=mass*(excess+err)
    assert energy>norm+b*b and (energy-norm-b*b)**2>4*b*b*norm
    print('Excess mass >',excess,'and planar coefficient <',1/(1+4*excess))

if __name__ == '__main__':
    check()
