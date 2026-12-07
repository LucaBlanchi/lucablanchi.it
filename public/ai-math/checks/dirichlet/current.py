"""Radial shell bounds for the signed-current estimate in Section 2.1.

Use r=|xi|, f=occupation, x=sqrt(g/f), y=sqrt((1-f)/f), f>0.
Then |H/f|<=x, |r-H/f|<=y sqrt(1-x*x). Hence
 y >= (r-x)_+/sqrt(1-x*x),
 H/f >= max(-x, r-y sqrt(1-x*x)).
The zero denominator at x=1 is covered by the original inequalities.
At f=0 all terms vanish. With gamma=k/1000 positive, p=d/2, consider
 (a/1000-r*r)*f-(1/p-gamma)*g-gamma*r*H.
Its integral is at least (a/1000-1)*mass by the commutator bound and
the identity integral(rH)=integral(g). With C=1/p-gamma its local value
is bounded above by min(A,B+D*y)/(1+y*y), where
 A=a/1000-r*r-C*x*x+gamma*r*x,
 B=a/1000-(1+gamma)*r*r-C*x*x, D=gamma*r*sqrt(1-x*x).
All enclosure calculations use signed integer arithmetic in units 1/P.
For each radial shell the float heuristic proposes a height. The exact
check bisects x intervals; a value exceeding U would require both
 y*y < A/U-1 and U*y*y-D*y+U-B < 0.
The code checks the minimum of the quadratic on an outward enclosure.
This method uses neither spectral bands, trace thresholds, Young
multipliers, nor routines from the original verifier.
"""
from math import sqrt, isqrt

P = 1 << 29
N = 16384
def up(a,b):
    return -((-a)//b)
def sqrtup(a):
    return isqrt(a)+1

def height_guess(r,d,a,k):
    # Maximize min(A, B+D*y)/(1+y*y) for each trial x=sqrt(g/f).
    a,k=a/1000,k/1000
    best=0.
    for j in range(129):
        x=j/128
        root=sqrt(1-x*x)
        if root==0 and r>x: continue
        L=max(0,r-x)/root if root else 0
        A=a-r*r-(2/d-k)*x*x+k*r*x
        B=a-(1+k)*r*r-(2/d-k)*x*x
        D=k*r*root
        choices=[L]
        if D:
            choices.extend((max(L,(sqrt(B*B+D*D)-B)/D),max(L,(A-B)/D)))
        best=max(best,max(min(A,B+D*y)/(1+y*y) for y in choices))
    return max(1,int((best+.000045)*P))

def accepts(lo,hi,U,d,a,k):
    intervals=[(0,P)]
    while intervals:
        l,h=intervals.pop()
        root=sqrtup(P*P-l*l)
        L=max(0,lo-h)*P//root
        # C = 2/d - k/1000.
        common=up(a*P,1000)-((2000-d*k)*l*l//(1000*d*P))
        A=common-lo*lo//P+up(k*hi*h,1000*P)
        if A<=U: continue
        T=sqrtup((A-U)*P*P//U)
        if T<=L: continue
        B=common-(1000+k)*lo*lo//(1000*P)
        D=up(k*hi*root,1000*P)
        # Compare U*y^2-D*y+U-B against zero everywhere on [L/P,T/P].
        if D*P<=2*U*L:
            ok=U*L*L-D*P*L+(U-B)*P*P>=0
        elif D*P>=2*U*T:
            ok=U*T*T-D*P*T+(U-B)*P*P>=0
        else:
            ok=4*U*(U-B)>=D*D
        if ok: continue
        if h-l<=P//65536: return False
        mid=(l+h)//2
        intervals.extend(((l,mid),(mid,h)))
    return True

def check(d,a,k,target):
    if N<=0 or 2*P%N or not (a>1000 and k>0 and d*k<2000):
        raise ValueError("Invalid trial or inexact shell endpoints")
    if 1000*4-2*k<a or 4000<k:
        raise ValueError("Tail test failed")
    total=0
    for i in range(N):
        lo,hi=2*i*P//N,2*(i+1)*P//N
        # A <= a-r²+k*r for all x; decreasing beyond the retained shells.
        if a*P*P-1000*lo*lo+k*lo*P<=0 and 2000*lo>=k*P: break
        U=height_guess(lo/P,d,a,k)
        while not accepts(lo,hi,U,d,a,k):
            U+=P//50000
        total+=U*((i+1)**d-i**d)
    # J is bounded by the radial upper sum, with exact shell volumes.
    numerator=(a-1000)*P*N**d
    denominator=1000*(2**d)*total
    if numerator**2*1000**d <= target**d*denominator**2:
        raise ArithmeticError((numerator/denominator)**(2/d))
    print(f"d={d} exceeds {target}/1000; lower endpoint (rounded)",
          (numerator/denominator)**(2/d),flush=True)

if __name__=="__main__":
    for trial in [(3,1781,372,771), (4,1565,276,771),
                  (5,1442,220,771), (6,1363,183,771)]:
        check(*trial)
