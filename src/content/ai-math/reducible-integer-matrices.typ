#show: paper.with(
  title: "Reducible Characteristic Polynomials of Integer Matrices in Dimension Four",
  abstract: "Among 4 × 4 integer matrices with entries of absolute value at most T, the number whose characteristic polynomial is a product of two irreducible quadratics has order T¹² log T. Those with an integer eigenvalue have order T¹³ log T. Together these counts give Rivin’s conjectured order in dimension four. We obtain the leading constant for the total reducible count from an asymptotic formula for matrices with an integer eigenvalue in every fixed dimension n ≥ 3. For the quadratic factors we count invariant rational planes. When the lattice of a plane has a large second minimum, the absence of rational eigenvalues supplies two additional short directions in the lattice of matrices preserving it.",
  date: "2026-12-11",
)
#set heading(numbering: none)
#set math.equation(numbering: none)

= 1. Two sources of reducibility

A reducible monic quartic over the integers either has an integer root or is a product of two irreducible quadratics. Dimension four is the first in which the second possibility occurs. For integer matrices of size at most $T$, the two families have orders $T^13 log T$ and $T^12 log T$, respectively. The second count is the subject of §§2–4; we compute the leading constant for the first in §5.

Write $R_n (T)$ and $E_n (T)$ for the numbers of integer $n times n$ matrices of Frobenius norm at most $T$ whose characteristic polynomial is reducible over the rationals or has an integer root, respectively. A superscript $infinity$ denotes the entrywise maximum norm. Rivin conjectured $R_n^infinity (T) asymp T^(n^2-n+1) log T$ \[6, Conjecture 12\]. This order for $E_n^infinity (T)$ follows from Katznelson’s count of singular matrices \[3; 1, Theorem 2.1\]. Martin and Wong obtained asymptotic formulas in dimension two \[5\].

*Theorem 1.* Let $Q_4 (T)$ count matrices of Frobenius norm at most $T$ whose characteristic polynomial is a product of two irreducible quadratics over the rationals. Then
$ Q_4 (T) asymp T^12 log T. $
The subfamily with a repeated quadratic factor has size $O(T^12)$. Both estimates hold for the maximum norm.

Earlier bounds for the larger family with at least one irreducible quadratic factor include $O(T^15 log T)$ of Ostafe and Shparlinski (see \[2, (1.4)\]) and the estimates in \[1, Theorem 1.4; 2, Theorem 1.2\]. That family also contains matrices with integer eigenvalues. Anderson and O’Dorney count matrices preserving rational subspaces under a short-vector hypothesis \[1, Theorem 1.5\]. Our upper bound treats planes outside that range. Their conjecture about all characteristic polynomials with Galois group smaller than $S_n$ also includes irreducible polynomials.

*Theorem 2.* Put $D=n^2-n+1$ and let $v_j$ be the volume of the Euclidean unit ball in dimension $j$. For fixed $n gt.eq 3$,
$ E_n (T)=frac(n(n-1)v_n v_D,2zeta(n)) T^D log T + O_n (T^D). $
Apart from $O_n (T^D)$ exceptions, the characteristic polynomial is $(X-lambda)g(X)$ with $lambda in ZZ$ and $g$ irreducible of degree $n-1$ with Galois group $S_(n-1)$. The same exceptional bound holds in the box model, where
$ E_n^infinity (T)=c_n T^D log T + O_n (T^D), quad
c_n=frac(n-1,2zeta(n)) integral_(bb(S)^(n-1)) V_n (u) dif sigma(u). $
Here $V_n (u)$ is the induced $D$-dimensional volume of the section of $[-1,1]^(n times n)$ given by $A u in RR u$, and $sigma$ is surface measure on the unit sphere.

*Corollary 3.* In dimension four,
$ R_4 (T)=frac(6 v_4 v_13,zeta(4)) T^13 log T + O(T^13), quad
R_4^infinity (T)=c_4 T^13 log T + O(T^13). $
Indeed the two families are disjoint, and the count in Theorem 1 is absorbed by the error in Theorem 2.

= 2. Lattices attached to a rational plane

For a rational subspace $W subset RR^n$ put $Lambda_W=W ∩ ZZ^n$ and $H(W)=det Lambda_W$, the covolume in its span. Its orthogonal lattice has the same covolume. For a rank-$r$ lattice $Gamma$ write $lambda_i (Gamma)$ for its Euclidean successive minima. We use Minkowski’s second theorem and the standard bounds
$ det Gamma asymp_r product_(i=1)^r lambda_i (Gamma), quad
\#(Gamma ∩ B_T) lt.double_r product_(i=1)^r max\{1,T\/lambda_i (Gamma)\}. $
A fundamental cell may be chosen of diameter $O_r (lambda_r (Gamma))$. If its diameter is $O(L)$ with $L lt.double T$, the count in a radius-$T$ ball differs from volume divided by covolume by $O_r (T^(r-1)L\/det Gamma)$: only cells meeting a boundary layer of thickness $O(L)$ contribute to the error. For a union of residue classes occupying a fraction $theta$ modulo $q Gamma$, the corresponding upper bound is
$ theta frac(op("vol")(B_T),det Gamma) + O_r ((T^(r-1)q L)/(det Gamma)), quad q L lt.double T. $
Apply the cell bound to each translate of $q Gamma$. Both estimates also apply to central sections of a dilated cube: after rescaling, each section contains a unit ball and is contained in a ball of bounded radius, so its boundary layer has uniformly bounded volume times its thickness.

Let $cal(L)_W=\{A in M_n (ZZ): A W subset W\}$. If $dim W=k$, its rank and covolume are
$ op("rank") cal(L)_W=n^2-k(n-k), quad det cal(L)_W=H(W)^n. $
Indeed its real normal space consists of tensors in $W^perp ⊗ W$ under $u ⊗ w mapsto u w^T$. The integral lattice in this space is $Lambda_(W^perp) ⊗ Lambda_W$: each primitive factor extends to an integral basis in its ambient copy of $ZZ^n$. The tensor determinant formula gives $H(W)^n$, and primitive orthogonal lattices in a unimodular lattice have equal covolumes. The matrices $w e_i^T$ and $e_i u^T$ with $w in Lambda_W$, $u in Lambda_(W^perp)$ span the preserving space over the reals: their sum is the space of maps carrying $W$ into itself. Thus its last minimum is $O_n (lambda_k (Lambda_W)+lambda_(n-k) (Lambda_(W^perp)))$.

In dimension four, Schmidt’s count of unoriented rational planes \[7\] and partial summation give
$ \#\{W:H(W) lt.eq R\}=frac(15,2zeta(3))R^4+O(R^(7/2)), quad
sum_(H(W) lt.eq R) H(W)^(-4)=frac(30,zeta(3))log R+O(1). $

*Lemma 4.* On $R lt.eq H(W)<2R$, the number of planes with $lambda_1 (Lambda_W) lt.eq s$ is $O(R^3 s^2)$ for $1 lt.eq s lt.double sqrt(R)$. The number also satisfying $lambda_1 (Lambda_(W^perp)) lt.eq t$ is $O(R^2 s^2 t^2)$ whenever $s,t gt.eq 1$ and $s t lt.double R$.

_Proof._ Fix a primitive $w in W$ of length $a$. Planes through $w$ correspond to primitive lines in the orthogonal projection of $ZZ^4$ onto $w^perp$. This lattice has rank three and determinant $1/a$; its projected coordinate vectors generate it and have length at most one. A primitive projected representative has length $H(W)/a$. For $a lt.eq s lt.double sqrt(R)$ the lattice bound at radius $2R/a$ gives $O(R^3/a^2)$ choices. Summing over primitive $w$ of length at most $s$ gives the first assertion.

Now fix primitive $w in W$, $u in W^perp$ of lengths $a,b$. Project $u^perp ∩ ZZ^4$ orthogonally to $w^perp$. The kernel lattice is $ZZ w$, so the projected rank-two lattice has determinant $b/a$. In a rank-two lattice of determinant $Delta$ there are $O(1+r^2/Delta)$ primitive lines of length at most $r$: if the ball contains two independent vectors use the lattice bound, and otherwise there is at most one line. Thus the fixed pair lies on $O(1+R^2/(a b))=O(R^2/(a b))$ admissible planes.

On dyadic length ranges with $a lt.eq b$ there are $O(a^4)$ choices of $w$ and $O(b^3/a)$ choices of $u$ for each. Indeed the lattice orthogonal to $w$ has determinant $a$ and last minimum $O(a)$, as witnessed by $w_i e_j-w_j e_i$ for $w_i != 0$ and $j != i$. Multiplication gives $O(R^2 a^2 b^2)$ per pair of ranges. Interchange the two lattices for the opposite ordering and sum geometrically up to $s,t$. $square.stroked.tiny$

Write $L=lambda_2 (Lambda_W)$ and $M=lambda_2 (Lambda_(W^perp))$. On the same height range Minkowski gives $lambda_1 (Lambda_W) asymp R/L$. For $K gt.eq 1$ Lemma 4 therefore gives
$ \#\{W:L>K sqrt(R)\} lt.double R^4 K^(-2), quad sum_W (L+M) lt.double R^(9/2). $
The tail bound holds for $M$ by orthogonality; integration gives the second estimate.

= 3. Short invariant planes and short matrices

*Lemma 5.* Each matrix counted by $Q_4 (T)$ preserves a rational plane of height $O(T^2)$.

_Proof._ For distinct irreducible quadratic factors $f,g$, let $W=ker f(A)$, $V=ker g(A)$ and $B=g(A)$. Then $B$ has image $W$, kernel $V$ and norm $O(T^2)$ by the bounds on the roots of $g$. Its second exterior power is a rank-one integer matrix. Its column and row lines are generated by the primitive Plücker vectors of $W$ and $V^perp$, so it is a nonzero integer multiple of their outer product. Hence $H(W)H(V) lt.eq norm(⋀^2 B) lt.double T^4$. For minimal polynomial $f^2$ take $B=f(A)$: its image and kernel are the same plane (the module is cyclic of dimension four). For minimal polynomial $f$, the vectors $e_i,A e_i$ span an invariant plane of height $O(T)$; a rational dependence would give a rational eigenvalue. $square.stroked.tiny$

*Lemma 6.* Let $N_W^* (T)$ count matrices of norm at most $T$ preserving $W$ with no rational eigenvalue. For $H(W) lt.double T^2$,
$ N_W^* (T) lt.double frac(T^12,H(W)^4) max\{1,min(L,M)\/T\}^3. $

_Proof._ Assume the count is nonzero and choose a matrix $A$ in it. Transposition exchanges $W$ and $W^perp$, so take $L gt.eq M$. For $L lt.eq T$ the spanning matrices in §2 give twelve independent vectors of length $O(T)$.

For $L>T$, choose a shortest $w in Lambda_W$, of length $O(sqrt(H(W)))=O(T)$. The matrices $w e_i^T$ and $e_i u_j^T$ for two independent $u_j in Lambda_(W^perp)$ of length at most $M$ span a space of dimension $4+8-2=10$. Their restrictions to $W$ take values in $RR w$. The vectors $w,A w$ are independent: a scalar relating them would be rational. If $(a I+b A)W subset RR w$, evaluation at $w$ forces $b=0$, and then $a=0$. Thus $I,A$ add two independent directions of length $O(T)$. For $M lt.eq T$ this completes a set of twelve short matrices.

If $M>T$, first use only a shortest $u in Lambda_(W^perp)$, also of length $O(T)$. The rank-one matrices now span $4+4-1=7$ directions; adjoining $I,A$ gives nine. Restoring the second $u_j$ gives twelve directions of length $O(M)$. In the product bound of §2 the first nine factors are $O(T/lambda_i)$ and the last three are $O(M/lambda_i)$. Using the determinant $H(W)^4$ proves the claim. $square.stroked.tiny$

= 4. Counting invariant planes

*Theorem 7.* Fix $C gt.eq 1$. Let $J(T,X)$ count pairs $(A,W)$ with $norm(A) lt.eq T$, with two distinct irreducible quadratic factors in the characteristic polynomial, and with $W$ a rational invariant plane of height at most $X$. Uniformly for $1 lt.eq X lt.eq C T^2$,
$ J(T,X)=frac(30v_12,zeta(3)) T^12 log X+O_C (T^12). $

_Proof._ Work on a dyadic height range $R lt.eq H<2R$ truncated at $X$, and put $S=T/sqrt(R)$. For $L,M lt.eq T$ count all preserving matrices by volume. The main term per plane is $v_12 T^12/H^4$, and §2 bounds the total boundary error by $O(T^11 sqrt(R))$. Summing this geometrically up to $C T^2$ costs $O_C (T^12)$.

If exactly one minimum exceeds $T$, Lemma 6 and the tail bound in §2 give $O(T^12 min\{1,S^(-2)\})$ matrices counted with their planes. The volume terms omitted whenever either minimum exceeds $T$ obey the same bound. These errors are summable because $S^(-2)=R/T^2$.

For $L gt.eq M>T$, group each minimum in intervals with endpoints differing by a factor two. Minkowski bounds the two shortest lengths by $O(R/L)$ and $O(R/M)$; their product is $O_C (R)$ since $L M>T^2$. Lemma 4 bounds the number of planes in these ranges by $O_C (R^6/(L^2 M^2))$. Multiplication by the bound in Lemma 6 gives $O_C (T^9 R^2 M/L^2)$. For fixed $L$ the dyadic sum of $M$ up to $L$ is $O(L)$, and the dyadic sum of $1/L$ for $L>T$ is $O(1/T)$. The resulting $O_C (T^8 R^2)$ per height range sums to $O_C (T^12)$. Transposition covers $M>L>T$.

It remains to remove unwanted factorizations from the volume count on $L,M lt.eq T$. For bounded $S$ there are only $O_C (1)$ ranges, each contributing $O(T^12)$. For large $S$, discarding $L+M>sqrt(R)sqrt(S)$ costs $O(T^12/S)$ by §2. Choose $s asymp sqrt(log S)$ distinct primes above a fixed constant with product $q lt.eq S^(1/4)$. Bertrand’s postulate supplies the primes in successive dyadic intervals, taking the implied constant in $s$ sufficiently small.

In a unimodular basis extending a basis of $Lambda_W$, the residues of $cal(L)_W$ are block upper triangular, with unrestricted diagonal blocks of size two. At each prime $p$ a fixed positive fraction of residues has distinct irreducible characteristic polynomials on the two blocks: there are $(p^2-p)/2$ monic irreducible quadratics, each represented by a conjugacy class of size $|op("GL")_2(bb(F)_p)|/(p^2-1)$. One successful prime suffices over the rationals. By the Chinese remainder theorem the failing classes have fraction $O(exp(-c s))$ modulo $q$. The residue-class estimate in §2 applies since $q(L+M)/T lt.double S^(-1/4)$. The total error on this range is therefore
$ O(T^12 (S^(-1)+S^(-1/4)+exp(-c' sqrt(log S)))). $
Each term sums to $O(T^12)$ as $S$ increases geometrically; for the last term use $sum_(j gt.eq 1) exp(-c''sqrt(j))<infinity$. All bounds remain valid on the truncated range. Summing the volume terms by Schmidt’s formula proves the theorem. $square.stroked.tiny$

_Proof of Theorem 1._ A matrix with distinct factors has exactly two rational invariant planes, the two nonisomorphic simple summands. Thus $J(T,T^2)/2$ is a lower bound. By Lemma 5, $J(T,C T^2)$ for sufficiently large $C$ counts each such matrix at least once. For a repeated irreducible factor, Lemma 5 still supplies one plane below this cutoff. Its incidence is included in the discarded congruence classes on the good ranges and in the bounds of Lemma 6 on the other ranges, giving $O(T^12)$ in total. Norm comparison gives the box estimates. In particular the lower and upper limiting ratios of $Q_4 (T)/(T^12 log T)$ lie between $30v_12/zeta(3)$ and $60v_12/zeta(3)$. A leading constant for matrices would require controlling how often both planes lie below the cutoff. $square.stroked.tiny$

= 5. Matrices with an integer eigenvalue

Identify primitive integer vectors up to sign and write $H=norm(v)$ and $L(v)=lambda_(n-1) (v^perp ∩ ZZ^n)$.

*Lemma 8.* On $R lt.eq H<2R$, put $a=(n-1)/(n-2)$. For $K gt.eq 1$,
$ \#\{[v]: L(v)>K R^(1/(n-1))\} lt.double_n R^n K^(-a), quad
sum_([v]) L(v) lt.double_n R^(n+1/(n-1)). $

_Proof._ Minkowski’s theorem for the orthogonal lattice of determinant $H$ supplies a primitive $w$ orthogonal to $v$ of length at most $r=C_n K^(-1/(n-2))R^(1/(n-1))$. If $r<1$ the count vanishes. For fixed $w$, its orthogonal lattice has last minimum $O_n (norm(w))=O_n (R)$ by the coordinate-vector construction of Lemma 4. Thus it contains $O_n (R^(n-1)/norm(w))$ candidates for $v$. Summing over $w$ gives $O_n (R^(n-1)r^(n-1))$ as claimed. Integrating the tail uses $a>1$. $square.stroked.tiny$

_Proof of Theorem 2._ For a primitive $v$, an integral matrix preserving its line acts there by an integer $lambda$. The preserving lattice has rank $D$, determinant $H^n$ and a cell of diameter $O_n (L(v))$: subtract $lambda I$ and take a basis of $v^perp ∩ ZZ^n$ in each row, then adjoin $I$. If $A-lambda I$ has rank $n-1$, its rows contain $n-1$ independent vectors of length $O_n (T)$, and a nonzero vector of cofactors spans its kernel. Thus $L(v) lt.eq C_n T$ and $H lt.eq Y=C_n T^(n-1)$ for a fixed sufficiently large $C_n$.

Count incidences $(A,[v])$ with these cutoffs. The boundary errors in §2 sum to $O_n (T^(D-1) R^(1/(n-1)))$ on a dyadic height range by Lemma 8. The volume excluded by $L(v)>C_n T$ satisfies the same estimate, using the bound $L(v)/(C_n T)$ for its indicator. The total is $O_n (T^D)$. Counting primitive vectors up to sign and summing by parts gives
$ sum_(H lt.eq Y) H^(-n)=frac(n v_n,2zeta(n))log Y+O_n (1). $
Multiplying by $v_D T^D$ gives the leading coefficient in Theorem 2.

To pass from incidences to matrices put $S=T/R^(1/(n-1))$. The bounded-$S$ ranges cost $O_n (T^D)$ in total by the lattice bound with $L(v) lt.eq C_n T$. For large $S$, the vectors with $L(v)>R^(1/(n-1))sqrt(S)$ within the cutoffs cost $O_n (T^D S^(-a/2))$ by Lemma 8. For the other vectors use the primes and modulus of §4. In a unimodular basis beginning with $v$, the quotient block of size $d=n-1$ ranges freely over $M_d (bb(F)_p)$ at each prime.

For every partition of $d$, a positive proportion of these blocks have squarefree characteristic polynomial of the given factorization type, uniformly for large $p$. There are $gt.double_d p^d$ such monic polynomials by the count of irreducibles over a finite field; each gives a single conjugacy class with centralizer in the general linear group of size at most $p^d$. Require an irreducible reduction at one prime and, for $d gt.eq 3$, the types $(d-1,1)$ and $(2,1,dots,1)$ each at some prime. Squarefree reductions give elements of the corresponding cycle types in the Galois group. The irreducible quotient is transitive, the $(d-1)$-cycle makes its point stabilizer transitive on the other points, and double transitivity conjugates the transposition to every transposition. Thus the group is $S_d$. For $d=2$ irreducibility suffices.

For each required type the fraction missing it at all $s$ primes is $O_n (exp(-c_n s))$. The union bound and the cell estimate with $q L(v)/T lt.double S^(-1/4)$ give total exceptional count per range
$ O_n (T^D(S^(-a/2)+S^(-1/4)+exp(-c'_n sqrt(log S)))). $
This sums to $O_n (T^D)$. Each surviving incidence has a unique rational eigenline, since its quotient polynomial is irreducible of degree at least two. Every matrix with a one-dimensional rational eigenspace satisfies the cutoffs for that line. To cover eigenspaces of dimension at least two, sum over $|lambda| lt.eq T$: then $A-lambda I$ has rank at most $n-2$ and norm $O_n (T)$. Katznelson’s fixed-rank bound \[4, Theorem 1\] gives $O_n (T^(n(n-2)+1) log T)$ matrices in total, including the scalar matrices. This is absorbed by $O_n (T^D)$.

For the entrywise box the same arguments use the cube-section estimate in §2 and $|lambda| lt.eq n T$. The main term for $[v]$ acquires the weight $V_n (v/H)$ in place of $v_D$. This weight is even and Lipschitz: an orthogonal rotation taking $u$ to a nearby $u'$ can be chosen within $O(norm(u-u'))$ of the identity. Its conjugation takes one preserving space isometrically to the other and sandwiches the rotated cube between dilates by $1 ± O_n (norm(u-u'))$. For a Lipschitz angular weight, summing over unit cubes out to radius $Y$ incurs error $O_n (Y^(n-1))$: away from zero the local Lipschitz constant is $O_n (1/H)$, and boundary cubes have the same total order. Möbius inversion preserves this error for $n gt.eq 3$. Dividing by two for signs and summing by parts yields
$ sum_(H lt.eq Y) frac(V_n (v/H),H^n) = frac(log Y,2zeta(n)) integral_(bb(S)^(n-1)) V_n (u) dif sigma(u)+O_n (1). $
Since $log Y=(n-1)log T+O_n (1)$, this gives the stated box coefficient. $square.stroked.tiny$

= References

\[1\] T. C. Anderson and E. M. O’Dorney. #link("https://arxiv.org/abs/2506.06463")[Galois groups of random integer matrices]. _Math. Proc. Cambridge Philos. Soc._ (2026).

\[2\] T. Browning, F. Gundlach and W. Sawin. #link("https://arxiv.org/abs/2610.18226")[Counting matrices with given characteristic polynomial] (2026).

\[3\] Y. R. Katznelson. Singular matrices and a uniform bound for congruence groups of SLₙ(ℤ). _Duke Math. J._ *69* (1993), 121–136.

\[4\] Y. R. Katznelson. Integral matrices of fixed rank. _Proc. Amer. Math. Soc._ *120* (1994), 667–675.

\[5\] G. Martin and E. B. Wong. #link("https://msp.org/ant/2008/2-8/ant-v2-n8-p05-s.pdf")[The number of 2 × 2 integer matrices having a prescribed integer eigenvalue]. _Algebra Number Theory_ *2* (2008), 979–1000.

\[6\] I. Rivin. #link("https://arxiv.org/abs/math/0604489")[Counting reducible matrices, polynomials, and surface and free group automorphisms] (2006).

\[7\] W. M. Schmidt. Asymptotic formulae for point lattices of bounded determinant and subspaces of bounded height. _Duke Math. J._ *35* (1968), 327–339.
