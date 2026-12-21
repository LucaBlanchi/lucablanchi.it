"""Python 3, SymPy 1.14, g++ (C++17). Run with assertions enabled."""
from itertools import product, combinations
import subprocess,tempfile,pathlib
if not __debug__: raise RuntimeError("Enable assertions")
H = ([24, 26, 19, 28, 25, 8, 7, 6, 5, 29, 11, 10, 13, 12, 27, 18, 17, 16, 15, 2, 23, 22, 21, 20, 0, 4, 1, 14, 3, 9], [-1, -1, 0, 0, 0, 0, -1, 0, -1, 0, -1, -2, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, -1, -2, 0, -1, 0, -1, 0, 1, -1, 0, 0, 0, 0, 0], [-1, 0, 0, 0, 1, 0, -1, 0, -1, 0, -1, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, -1, -2, -1, 0, 0, 0, 1, 0])
I = ([22, 2, 1, 21, 15, 8, 7, 6, 5, 24, 25, 18, 13, 12, 17, 4, 19, 14, 11, 16, 23, 3, 0, 20, 9, 10, 27, 26, 29, 28], [0, 0, -1, 0, -1, -2, 1, 0, 1, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0], [-1, 0, -1, 0, -1, -2, -1, -1, -1, -1, -1, -1, 1, 1, 2, 0, 1, 1, 0, 1, 1, 0, 1, 0, -1, -1, -1, -1, -1, -1, 0, 0, 0, 0, 0, 0])
J = ([24, 9, 20, 23, 19, 8, 7, 6, 5, 1, 11, 10, 13, 12, 22, 18, 17, 16, 15, 4, 2, 25, 14, 3, 0, 21, 29, 28, 27, 26], [1, 1, 0, 1, -1, -1, 1, -1, 1, -1, 1, 3, 0, 0, 0, -1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, -1, -1, 0, 0, 1, 0, 0, 0], [1, 0, 0, 0, -1, -1, 0, -1, 0, -1, 0, 1, 0, 0, 0, -1, 0, 0, 1, 0, 1, 0, 1, 2, 1, 0, 0, -1, -1, -1, -1, -1, -1, -1, -1, -1])
F = ([3, 2, 1, 0, 7, 13, 18, 4, 16, 11, 14, 9, 17, 5, 10, 19, 8, 12, 6, 15], [-1, 0, -1, 0, -1, -2, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, -1, 0, -1, 0, 0, -1, -1, 0, -1, 0, 0, -1])
def facevec(t):
    a,b,c,d,e,f=t
    return [(a-b+d,a-c+e,b-c+f),(d,e,f),(b,c,f),(a,c,e),(a,b,d)]
def verify(cert,goal):
    p,x,y=cert
    n=len(p)//5
    assert len(x)==len(y)==6*n
    assert all(p[j]==i!=j for i,j in enumerate(p))
    seen={0}
    for _ in range(n):
        seen.update([j//5 for i,j in enumerate(p) if i//5 in seen])
    assert len(seen)==n
    for v in x,y:
        faces=sum([facevec(v[i:i+6]) for i in range(0,len(v),6)],[])
        assert all(faces[i]==faces[j] for i,j in enumerate(p))
    def oriented(t):
        return all(t[i//5]*(-1)**(i%5)==-t[j//5]*(-1)**(j%5) for i,j in enumerate(p))
    t=[1]*3+[-1]*3 if n==6 else [1]*4
    if n==6: assert oriented(t)
    else: assert not any(oriented(z) for z in product([1,-1],repeat=4))
    def cup(v,w):
        k=sum(t[i//6]*v[i]*(w[i+3]-w[i+4]+w[i+5]) for i in range(0,len(v),6))
        return k if n==6 else k%2
    assert [[cup(v,w) for w in (x,y)] for v in (x,y)]==goal
verify(H,[[0,1],[1,0]])
verify(I,[[1,0],[0,1]])
verify(J,[[1,0],[0,-1]])
verify(F,[[0,1],[1,0]])
print("Four upper certificates passed.",flush=True)
cpp=r"""
#include <algorithm>
#include <iostream>
using namespace std;
// Each row is a linear form in 24 variables over F_2.
unsigned face[20][3], pivot[24], front[4], back[4];
int partner[20];
unsigned reduce_row(unsigned x) {
    for(int k=0;k<24;k++) if((x>>k)&1u) x ^= pivot[k];
    return x;
}
bool independent(unsigned *u) {
    unsigned l=reduce_row(u[0]^u[1]), r=reduce_row(u[1]^u[2]);
    return l && r && l!=r;
}
void scan(unsigned mask,int last) {
    if(!mask) {
        for(int i:partner) cout << i << " ";
        cout << "\n";
        return;
    }
    int i=__builtin_ctz(mask);
    mask ^= 1u<<i;
    for(unsigned y=mask;y;y&=y-1) {
        int j=__builtin_ctz(y);
        // Undiscovered simplices can be relabelled in order of discovery.
        if(j/5>last+1) break;
        int added[3], k=0;
        for(int h=0;h<3;h++) {
            unsigned t=face[i][h]^face[j][h];
            while(t) {
                int l=__builtin_ctz(t);
                if(!pivot[l]) { pivot[l]=t; added[k++]=l; break; }
                t ^= pivot[l];
            }
        }
        partner[i]=j;
        partner[j]=i;
        if(independent(front) && independent(back))
            scan(mask^(1u<<j),max(last,j/5));
        while(k) pivot[added[--k]]=0;
    }
}
int main() {
    for(int i=0;i<4;i++) {
        unsigned a=1u<<(6*i),b=a*2,c=a*4,d=a*8,e=a*16,f=a*32;
        unsigned m[5][3]={{a^b^d,a^c^e,b^c^f},{d,e,f},{b,c,f},{a,c,e},{a,b,d}};
        front[i]=a;
        back[i]=d^e^f;
        for(int j=0;j<5;j++) copy(m[j],m[j]+3,face[5*i+j]);
    }
    scan((1u<<20)-1,0);
}
"""
with tempfile.TemporaryDirectory() as tmp:
    exe=str(pathlib.Path(tmp)/'scan')
    subprocess.run(['g++','-std=c++17','-O3','-x','c++','-','-o',exe],input=cpp,text=True,check=True)
    survivors=subprocess.check_output([exe],text=True).splitlines()
assert len(survivors)==460
import sympy as s
from itertools import combinations
X=s.symbols('x:24');F=[];L=[];R=[]
for i in range(4):
 a,b,c,d,e,f=X[6*i:6*i+6]
 F.extend([(a-b+d,a-c+e,b-c+f),(d,e,f),(b,c,f),(a,c,e),(a,b,d)])
 L.append(a);R.append(d-e+f)
def mat(l):return s.Matrix(l).jacobian(X)
P=mat(L).T*mat(R)
F=[mat(t) for t in F]
from sympy.polys.matrices import DomainMatrix
from sympy.polys.matrices.normalforms import smith_normal_decomp
def kernel(A):
 D,S,T=smith_normal_decomp(DomainMatrix.from_Matrix(A).convert_to(s.ZZ))
 D,S,T=D.to_Matrix(),S.to_Matrix(),T.to_Matrix()
 assert S*A*T==D and D.is_diagonal() and abs(T.det(method='domain-ge'))==1
 B=T[:,[i for i in range(T.cols) if D[:,i].is_zero_matrix]]
 assert (A*B).is_zero_matrix
 return B
# Binary label of each tetrahedron uses three bits per cocycle.
masks=[[sum(int(x%2)<<j for j,x in enumerate(r)) for r in v.tolist()] for v in F]
def bd(a,b,n,signs):
 u=0
 for i in range(5*n):
  if i not in signs:continue
  k=sum(((x&a).bit_count()%2+2*((x&b).bit_count()%2))<<(2*j) for j,x in enumerate(masks[i]))
  u^=1<<k
 return u
single={bd(a,b,1,range(5)) for a in range(64) for b in range(64)}
assert len(single)==3204
# For the mod-four test, the eight sign choices are taken up to global sign.
passed=0
for line in survivors:
    p=list(map(int,line.split()))
    A=s.Matrix.vstack(*(F[i]-F[j] for i,j in enumerate(p) if i<j))
    B=kernel(A)
    Q=(B.T*P*B)%2
    assert Q==Q.T
    if not any((Q[i,i]*Q[j,j]+Q[i,j])%2 for i,j in combinations(range(Q.rows),2)):
        continue
    passed+=1
    assert all(x==0 for x in Q.diagonal()) and B.cols==3
    i,j=next((i,j) for i,j in combinations(range(3),2) if Q[i,j])
    a,b=[sum(int(x%2)<<r for r,x in enumerate(B[:,k])) for k in (i,j)]
    for t in product([1,-1],repeat=3):
        signs=(1,)+t
        D=[i for i,j in enumerate(p) if i<j and signs[i//5]*(-1)**(i%5)==signs[j//5]*(-1)**(j%5)]
        residual=bd(a,b,4,D)
        assert residual and residual not in single
assert passed==20
print("460 survivors, 20 liftable rank-two cases, all alternating. Mod-four tests passed.")
