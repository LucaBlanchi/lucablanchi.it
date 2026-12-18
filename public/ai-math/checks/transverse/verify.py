"""Exact verifier for line stencils, optionally averaged over directions.
No external packages. Run python3 verify.py
"""
import json,math
from pathlib import Path
from fractions import Fraction as F
from functools import lru_cache
if not __debug__: raise RuntimeError('Assertions required')
S=10**22
D=8000
U=10**8
def atan_bounds(b):
    t=sum(F((-1)**i,(2*i+1)*b**(2*i+1)) for i in range(20))
    return t,t+F(1,41*b**41)
a0,a1=atan_bounds(5)
b0,b1=atan_bounds(239)
pi0=F(314159265358979323846,10**20)
assert F(31415926535,10**10)<pi0<16*a0-4*b1<16*a1-4*b0<pi0+F(1,10**20)
def positive(A):
    last=1
    for i,row in enumerate(A):
        p=row[i]
        assert p>0,('non-positive pivot',i)
        for j in range(i+1,len(A)):
            for k in range(j,len(A)):
                A[j][k]=(A[j][k]*p-row[j]*row[k])//last
        last=p
def sphere(n,u,v):
    # cos, w sin, w^2 cos at angle u/v. |absolute error| < 2/S per result.
    if u==0:return S,0,S//n
    m=(u+v-1)//v
    assert 0<m<=6600
    P=10**(m//2+45)
    a=P;b=c=g=0
    for j in range(3*m+48):
        b+=a;c+=a*u//(v*(2*j+n));g+=a*(2*j+1)//(2*j+n)
        a= -a*u*u//((2*j+2)*(2*j+n)*v*v)
    return b*S//P,c*S//P,g*S//P
def verify(data):
    n=data['n'];s=F(data['s'],data.get('den',1));K=data['K'];N=len(K)//3
    assert type(n)==int and type(data["s"])==int and type(data.get("den",1))==int
    assert 1<=n<=9 and 2<=N<=12 and 0<s<=300 and len(K)==3*N
    for i,row in enumerate(K):
        assert len(row)==3*N and all(type(x)==int and x==K[j][i] and abs(x)<=100*10**9 for j,x in enumerate(row))
    for mask in range(1<<N):
        active=lambda i:(mask>>(i//3))&1
        I=[i for i in range(3*N) if i%3==2 or active(i)]
        positive([[(10**9 if i==j and i%3==2 and active(i) else 0)-K[i][j] for j in I] for i in I])
    Z=10**9*N
    H=[]
    for j in range(N):
        def h(a,b):return (1 if j==0 else 2)*sum(K[3*i+a][3*(i+j)+b] for i in range(N-j))
        H.append((h(0,0),h(1,1),h(1,0)-h(0,1),h(0,2)+h(2,0),h(1,2)-h(2,1),h(2,2)))
    # Bound |P''|/(1+q^2) on every affine segment with |m|<=2 and |m'|<=6.
    def curv(m,l):
        C=F(2)
        for j,row in enumerate(H):
            r=F(s*j,100)
            for k,a,b,g in zip(row,[1,1,1,m,m,m*m],[0,2,1,l,l+m,2*m*l],[0,2,0,0,2*l,2*l*l]):
                C+=abs(k)*(g+2*r*b+r*r*a)/Z
        return math.ceil(C)
    J=curv(2,6);J0=curv(0,0)
    # P times Z*S*D^2, excluding m, plus linear/quadratic terms.
    @lru_cache(maxsize=20000)
    def abc(i):
        assert i<=D*200
        A=(i*i-D*D)*Z*S;B=C=0
        for j,(x,y,z,a,b,c) in enumerate(H):
            co,si,cc=sphere(n,s.numerator*j*i,s.denominator*100*D)
            A+=x*D*D*co+y*i*i*cc+z*i*D*si
            B+=a*D*D*co+b*i*D*si;C+=c*D*D*co
        return A-10**7*(D*D+i*i)*Z,B,C
    # Analytic tail from Q onward.
    if n==1:
        # Bound the trigonometric polynomial in q^2 via Chebyshev polynomials on [-1,1].
        # |T_j'(z)|<=j^2, so the nearest-node cost below is valid.
        L=10000
        def at(i):
            t,u=1,i
            z=H[0][1]
            for j in range(1,N):
                z=z*L+H[j][1]*u
                t,u=u,2*i*u-L*L*t
            return z
        margin=F(min(at(i) for i in range(-L,L+1)),L**(N-1))-F(sum(j*j*abs(row[1]) for j,row in enumerate(H)),2*L)
    def tail(Q):
        loss=F(abs(H[0][1]),n)
        for j,row in enumerate(H[1:],1):
            bound=F(1,n)
            if n==2:bound=min(bound,F(14,100)+F(700,s*j*Q))
            if n>=3:bound=min(bound,F(1600,s*j*Q))
            loss+=abs(row[1])*bound
        if n==1:loss=-margin
        return (Z-loss)*Q**2> Z+sum(abs(x)+abs(z)*Q for x,y,z,*_ in H)
    Q=next((x for x in range(3,201) if tail(x)),None)
    assert Q, 'tail'
    def segment(i,k):
        lo=min(abc(i)[0],abc(k)[0])
        assert lo>=0,('tail node',i/D,k/D,lo/(Z*S*D**2))
        if lo*8*D**2>=J0*(k-i)**2*Z*S*(D*D+k*k):return
        assert k>i+1,('tail spacing',i,k,J0)
        j=(i+k)//2;segment(i,j);segment(j,k)
    end=D*136//100
    segment(end,Q*D)
    mass=0;prev=0;maxs=0
    for i in range(end+1):
        a,b,c=abc(i)
        a-=((J+1)*Z*S*(D*D+(i+1)**2)+8*D*D-1)//(8*D*D)
        def ok(m):return (a*U+b*m)*U+c*m*m>=0
        if ok(0):m=0
        else:
            assert b>0 and c<=0
            hi=min(2*U,(-b*U)//(2*c)) if c else 2*U
            assert ok(hi),('empty',i/D,J,a/(Z*S*D**2))
            lo=0
            while hi-lo>1:
                k=(hi+lo)//2
                if ok(k):hi=k
                else:lo=k
            m=hi
        assert 0<=m<=2*U and ok(m)
        if i:
            maxs=max(maxs,abs(m-prev)*D)
            assert maxs<=6*U,('slope',i/D,maxs/U)
            mass+=(i*prev-(i-1)*m)*(n+1)*(i**n-(i-1)**n)+(m-prev)*n*(i**(n+1)-(i-1)**(n+1))
        prev=m
    assert prev==0 and mass>0
    A=F(mass,(n+1)*U*D**n) # n times radial integral
    d=n+1
    ratio=F(31415926535,2*10**10) if d%2==0 else F(2)
    for k in range(4 if d%2==0 else 3,d+1,2):ratio*=F(k-1,k)
    c,hi=0,10**7
    while hi-c>1:
        mid=(hi+c)//2
        if F(mid,10**7)**d<=(ratio/(2*A))**2:c=mid
        else:hi=mid
    assert F(c,10**7)**d<=(ratio/(2*A))**2
    print('d',d,'C >=',c,'/ 10000000','Q',Q,'curv',J,J0,'slope',maxs/U,flush=True)
    return c
if __name__=='__main__':
    matrices=json.loads(Path(__file__).with_name('matrices.json').read_text())
    assert [a['n'] for a in matrices]==list(range(1,10))
    for entry,expected in zip(matrices,[9522395,9224807,9235841,9298730,9363484,9422637,9474543,9518228,9555488]):
        assert verify(entry)>=expected
    from obstruction import check
    check()
