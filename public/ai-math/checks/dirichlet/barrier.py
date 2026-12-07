"""Exact counterexample to the scalar Fourier-moment relaxation (not Polya's conjecture).
Run with Python 3; only standard library used. No optimizer required.
Each annulus [i/24,(i+1)/24] has a finite mixture of constant admissible states.
The six global moment constraints are solved exactly by rational arithmetic.
"""
from fractions import Fraction as F
N=48
DATA= {0: [[508, 996, 2, 702, 599, 2359, 999337]], 1: [[508, 996, 2, 702, 599, 2359, 995458]], 2: [[532, 949, 9, 826, 911, 18404, 996042]], 3: [[556, 909, 14, 3, 128, 1755, 996634]], 4: [[587, 972, 12, 895, 463, 16352, 998735]], 5: [[602, 932, 0, 336, 811, 0, 997636]], 6: [[602, 932, 0, 336, 811, 0, 991469]], 7: [[610, 957, 7, 522, 26, 11427, 985995]], 8: [[649, 856, 1, 24, 70, 1460, 992448]], 9: [[649, 856, 1, 24, 70, 1460, 982248]], 10: [[667, 750, 0, 0, 0, 0, 977326]], 11: [[721, 268, 3, 6, 829, 969, 984594]], 12: [[726, 461, 17, 249, 105, 19502, 978188]], 13: [[774, 197, 15, 191, 363, 9859, 990888]], 14: [[755, 486, 1, 79, 245, 2587, 964492]], 15: [[755, 486, 1, 79, 245, 2587, 936044]], 16: [[787, 483, 21, 763, 24, 34282, 946150], [720, 816, 5, 188, 554, 8840, 900922], [788, 544, 8, 234, 230, 12007, 953686]], 17: [[731, 920, 8, 725, 45, 15731, 896421]], 18: [[667, 1000, 0, 0, 0, 0, 809219]], 19: [[667, 1000, 0, 0, 0, 0, 780858]], 20: [[667, 1000, 0, 0, 0, 0, 752201]], 21: [[667, 1000, 0, 0, 0, 0, 723521]], 22: [[667, 1000, 0, 0, 0, 0, 695054]], 23: [[660, 968, 2, 237, 178, 3389, 652210], [610, 957, 7, 522, 26, 11427, 597806]], 24: [[610, 957, 7, 522, 26, 11427, 572547]], 25: [[610, 957, 7, 522, 26, 11427, 548180]], 26: [[610, 957, 7, 522, 26, 11427, 524743]], 27: [[500, 1000, 0, 0, 0, 0, 423529]], 28: [[500, 1000, 0, 0, 0, 0, 406492]], 29: [[500, 1000, 0, 0, 0, 0, 390243]], 30: [[500, 1000, 0, 0, 0, 0, 374756]], 31: [[479, 923, 3, 127, 59, 4990, 326889]], 32: [[385, 985, 1, 771, 348, 3173, 265668]], 33: [[385, 985, 1, 771, 348, 3173, 255789]], 34: [[333, 1000, 0, 0, 0, 0, 216645]], 35: [[333, 1000, 0, 0, 0, 0, 208947]], 36: [[312, 935, 4, 601, 141, 10084, 178600], [265, 973, 8, 167, 617, 4566, 156705]], 37: [[216, 902, 20, 696, 1, 22958, 114553]], 38: [[333, 500, 250, 1000, 0, 165584, 79879], [167, 1000, 0, 0, 0, 0, 95853]], 39: [[496, 61, 285, 938, 31, 30575, 15312], [333, 250, 500, 1000, 0, 157134, 26996]]}
def state(i,raw):
 a,b,c,d,e,t,U=raw
 w=2*F(a,1000)-1;l=w*w+F(b,1000)*(1-w*w);p=F(c,1000)*(l-w*w);mu=w*w+p;v=F(d,1000)*l*(1-l);d2=l*l+v;rho=(2*F(e,1000)-1)*F(t,10**6);R=l*w+rho;u=F(U,10**6)
 assert 0<=u<=1 and w*w<=mu<=l<=1 and l*l<=d2<=l and rho*rho<=p*v
 r0=F(2*i,N);r1=F(2*(i+1),N);wgt=r1*r1-r0*r0;r=(F(2,3)*(r1**3-r0**3))/wgt;s=(r0*r0+r1*r1)/2
 assert u*((l-mu)+max((r0-w)**2,(r1-w)**2))<=l-mu
 vals=[1-s-mu,1-s*(l+2*mu),mu-r*w,s-l,s*l-d2,s*mu-r*R]
 return [wgt*u*j for j in vals],wgt*u,wgt*u*l
D=DATA
base=[F(0)]*6;diff=[];pairs=[]
for i,r in sorted(D.items()):
 a,_,_=state(i,r[0]);base=[x+y for x,y in zip(base,a)]
 for j,raw in enumerate(r[1:],1):
  b,_,_=state(i,raw);diff.append([y-x for x,y in zip(a,b)]);pairs.append((i,j))
# solve the exact 6x6 linear system by Gauss-Jordan elimination
A=[list(row)+[-b] for row,b in zip(zip(*diff),base)]
for j in range(6):
 p=next(i for i in range(j,6) if A[i][j]);A[j],A[p]=A[p],A[j]
 a=A[j][j];A[j]=[x/a for x in A[j]]
 for i in range(6):
  if i!=j:
   a=A[i][j];A[i]=[x-a*y for x,y in zip(A[i],A[j])]
fr=dict(zip(pairs,[row[-1] for row in A]))
I=F(0);M=F(0);mom=[F(0)]*6
for i,r in sorted(D.items()):
 weights=[F(1)-sum(fr[i,j] for j in range(1,len(r)))]+[fr[i,j] for j in range(1,len(r))]
 assert all(0<=a<=1 for a in weights)
 for t,raw in zip(weights,r):
  a,b,m=state(i,raw);I+=t*b;M+=t*m;mom=[x+t*y for x,y in zip(mom,a)]
assert mom==[0]*6
m=M/I;c=1/I;assert c<F(3,4) and c> (1+1/(4*m-1))/2
print('I',float(I),'c',float(c),'m',float(m),'trace',(float((1+1/(4*m-1))/2)))
print('All pointwise inequalities and six moment constraints verified exactly.')
assert I>F(4,3)

# At ell=1 the logarithmic test with delta=1/1000 already fails on these states.
endpoint = F(0)
for i, states in D.items():
 weights = [1-sum(fr[i,j] for j in range(1,len(states)))]+[fr[i,j] for j in range(1,len(states))]
 for weight, raw in zip(weights, states):
  w = 2*F(raw[0],1000)-1
  ell = w*w+F(raw[1],1000)*(1-w*w)
  if ell == 1:
   endpoint += weight*F(raw[-1],10**6)*F(4*(2*i+1),N*N)*w*w/I
assert endpoint > F(27,1000)
from math import factorial
assert sum(F(7**j,factorial(j)) for j in range(13)) > 1001
print("Logarithmic test: normalized left side > 27, right side < 7.")
