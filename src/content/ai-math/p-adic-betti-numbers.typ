#show: paper.with(
  title: "p-Adic Betti Numbers of One-Relator Groups",
  abstract: "For each prime p we construct a torsion-free one-relator group whose first p-adic Betti number takes every value in ℤₚ. Only the homomorphism to a fixed metabelian pro-p group varies. The same homomorphism realizes the prescribed value over the rationals and over every finite field of characteristic different from p. This answers a question of Kionke.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)

= 1. Introduction

Let $X$ be a connected finite CW-complex and $phi: pi_(1)(X) -> G$ a homomorphism with dense image in a pro-$p$ group. Throughout, $k$ is $QQ$ or a finite field of characteristic different from $p$. For any descending chain of open normal subgroups $U_n$ of $G$ with trivial intersection, Kionke’s approximation theorem [1, Theorem 1.1] gives
$ b_j^([p])(X;phi,k) = lim_(n -> infinity) b_(j)(tilde(X) slash phi^(-1)(U_n); k) quad "in" ZZ_p. $
Here $tilde(X)$ is the universal cover. The map $phi$ need not be injective.

Kionke [1, §7.1] asks whether every $p$-adic integer occurs and observes that even a single value outside $ZZ$ was unknown. We obtain all values in degree one.

*Theorem.* For each prime $p$ there exist a metabelian pro-$p$ group $G$ and a finite aspherical presentation complex $X$ on thirteen generators with one relator with the following property. For every $alpha in ZZ_p$ there is a homomorphism $phi: pi_(1)(X) -> G$ with dense image such that, simultaneously for all the fields $k$ above,
$ b_1^([p])(X;phi,k) = alpha, quad b_2^([p])(X;phi,k) = alpha - 1. $

Thus $pi_(1)(X)$ is torsion-free. The theorem leaves open the general problem of finding conditions for integrality [1, Question 7.2].

For $L^2$-Betti numbers, Grabowski [2] and Pichot, Schick and Żuk [3] realized every nonnegative real number using coverings. Here we count periodic configurations on a square torus. A grid of spacing $p^i$ has $p^(2i)$ translates. Two elements of a completed group ring specify how many labels the grid admits, giving the digit at position $i$ in base $p^2$. A single relator converts the count into a Betti number.

= 2. Periodic configurations

Put $R=bb(F)_(p)[[T,S]]$ and $G=R^6 ⋊ ZZ_p^2$, where $(u,v)$ acts on the additive module by multiplication by $(1+T)^u (1+S)^v$. For $N=p^n$ put
$ H_N=(ZZ slash N ZZ)^2, quad R_N=bb(F)_(p)[H_N], quad B_N=R_N^6, quad G_N=B_N ⋊ H_N. $
Writing $t,s$ for the two translations, we have $R_N=R slash (T^N,S^N)$ via $T=t-1$, $S=s-1$. Hence $G$ is the inverse limit of the finite $p$-groups $G_(p^n)$. The translates of the six module generators span $B_N$ for every $N$, so these generators together with $t,s$ topologically generate $G$.

Let $Delta$ be free on $t,s,a_V,a_H,a_D,a_r,a_0,a_1,b_0,b_1$. Send the first eight generators to the translations and the six module generators. Given digits $0 lt.eq c_i < p^2$, write $c_i=d_(0i)+p d_(1i)$ with $0 lt.eq d_(j i)<p$ and send
$ b_j arrow.r.bar F_(j)(T) a_V, quad F_(j)(T)=sum_(i gt.eq 0) d_(j i) T^(p^i-1) quad (j=0,1). $
This defines a dense map $rho:Delta -> G$. Write $rho_N$ for its projection onto $G_N$.

On $H_N$ take three binary functions $V,H,D$, constant in directions $(0,1),(1,0),(1,1)$, respectively. Require everywhere
$ D=1 ==> V=H, quad V=H=1 ==> D=1. quad "(1)" $
Write $A$ for the columns where $V=1$ and $B$ for the rows where $H=1$. Take two constant labels $L_0,L_1 in bb(F)_p$. Define
$ F_(j)(t-1)=sum_(q=0)^(N-1) f_(j q) t^q quad "in" R_N, quad
  Y_(j)(x,y)=sum_(q=0)^(N-1) f_(j q) V(x+q,y). $
At every $(x,y) in A times B$ require
$ [L_0]+p[L_1] < [Y_(0)(x+1,y)] + p[Y_(1)(x+1,y)], quad "(2)" $
where brackets denote least nonnegative residues.

*Lemma.* The number of configurations $(V,H,D,L_0,L_1)$ is
$ P_N=p^2 (3 dot 2^N - 2) + sum_(i=0)^n c_i p^(2i). quad "(3)" $

_Proof._ If $A,B$ are nonempty, the diagonal through each $(a,b) in A times B$ has $D=1$. Hence $A-a=B-b$. Fixing $b$ shows that $A$ is invariant under translation by every difference of its elements. Thus $A$ and $B$ are cosets of the same subgroup, say
$ A=a+m ZZ slash N ZZ, quad B=b+m ZZ slash N ZZ, quad m=p^i. $
Exactly the diagonals $x-y equiv a-b mod m$ meet $A times B$. On every other diagonal $V$ and $H$ differ somewhere. Thus (1) determines $D$, and all $m^2$ pairs of cosets work.

At a marked intersection $V(x+1+q,y)=1$ precisely when $q equiv m-1 mod m$. Hence $Y_(j)(x+1,y)$ is the coefficient of $t^(m-1)$ in $F_(j)(t-1)$ modulo $t^m-1$. This coefficient is $d_(j i)$. Earlier terms have smaller degree, later terms vanish since $(t-1)^m=t^m-1$, and the term of degree $m-1$ has leading coefficient $d_(j i)$ if nonzero. Thus (2) allows exactly $c_i$ label pairs.

If exactly one of $A,B$ is empty, the other is arbitrary and nonempty, and $D=0$. If both are empty, each diagonal can be chosen independently. These cases contribute $p^2 (2(2^N-1)+2^N)$ configurations. $square.stroked.tiny$

= 3. A kernel over the finite group algebras

We construct a single $Q in ZZ[Delta]$, independent of the digits and of $N$, such that the common kernel on $k[G_N]$ of right multiplication by
$ t-1, quad s-1, quad rho_(N)(Q) $
has dimension $(p-1)P_N$. Extend scalars to a field $K$ containing a primitive $p$th root of unity $zeta$. This does not change the dimension.

A character $chi:B_N -> K^times$ is specified by six functions $V',H',D',r,L'_0,L'_1$ on $H_N$ with values in $bb(F)_p$. For example, $chi(h a_V h^(-1))=zeta^(V'(h))$. Require $r$ to be constant and nonzero. Divide the other functions by $r$ and impose the conditions of §2. The exponent of $chi(h rho_(N)(b_j) h^(-1))$ divided by $r$ is then $Y_(j)(h)$ by the definition of $rho$. Thus exactly $(p-1)P_N$ characters qualify.

All tests at a point use a fixed tuple $g_1,dots,g_l$ of words in $Delta$. Take the six module generators, their conjugates by $t,s,t s$, and $t b_j t^(-1)$ for $j=0,1$. The neighbours test constancy in the specified directions, and the last two words supply the values in (2). Include the tests that $r != 0$ and $V,H,D$ are binary. Let $E subset.eq bb(F)_p^l$ consist of the exponent tuples failing at least one test. It is invariant under simultaneous multiplication by $bb(F)_p^times$, since this preserves the zero test on $r$ and all ratios when $r != 0$.

For a primitive complex $p$th root $xi$ put
$ Q=sum_(z in E) product_(j=1)^l (sum_(u=0)^(p-1) xi^(-u z_j) g_j^u), quad "(4)" $
in the indicated order. Its coefficients are algebraic integers fixed by the cyclotomic Galois group, hence integers. All $rho_(N)(g_j)$ lie in $B_N$. Evaluating (4) at a character gives $p^l$ if its exponent tuple lies in $E$ and zero otherwise, by orthogonality. This holds also in positive characteristic by the homomorphism $ZZ[xi] -> K$ sending $xi$ to $zeta$. In particular $p^l != 0$ in $K$.

Put $e_chi=sum_(a in B_N) chi(a)^(-1) a$. The vectors $e_chi h$ form a basis of $K[G_N]$ as $chi$ and $h in H_N$ vary. Right multiplication by $t$ and $s$ translates the second index, so the common kernel of $t-1,s-1$ has basis $w_chi=sum_(h in H_N) e_chi h$. For $g in B_N$,
$ (e_chi h)g=chi(h g h^(-1)) e_chi h. $
Consequently $w_chi rho_(N)(Q)=0$ exactly when the tests pass at every translate. Distinct characters have disjoint sets of basis vectors in these products. This proves the dimension formula.

= 4. A single relator

Write $Q=sum_g n_g g$ in $ZZ[Delta]$. Adjoin three generators $x,y,z$ and take the relator
$ w=t x t^(-1) x^(-1) s y s^(-1) y^(-1) product_g g z^(n_g) g^(-1), $
where the product is over the support of $Q$ in any fixed order. Let $X$ be the presentation complex. Setting $y=z=1$ sends $w$ to $t x t^(-1) x^(-1)$, a cyclically reduced word with just one positive occurrence of $x$. It cannot be a proper power, so neither can $w$. The one-relator asphericity theorem [4] applies.

Extend $rho$ by sending $x,y,z$ to the identity. This kills $w$ and defines $phi:pi_(1)(X) -> G$. Let $X_N$ be the connected cover given by the kernel of the induced map onto $G_N$. To compute its cellular boundary, let $epsilon$ be the retraction onto $Delta$ sending $x,y,z$ to one. For the Fox derivatives [5], with $partial_(u)(a b)=partial_u a+a partial_u b$ on words, we have
$ epsilon(partial_x w)=t-1, quad epsilon(partial_y w)=s-1, quad epsilon(partial_z w)=Q. $
Indeed each conjugate $g z^(n_g) g^(-1)$ maps to one and contributes $n_g g$ to the last derivative, also for negative $n_g$. Its two paths along $g$ cancel in every old coordinate, as do the paths along $t,s$ in the commutators. Thus the other ten derivatives vanish after applying $epsilon$.

With left deck action the boundary of the two-cell at $h in G_N$ is the left translate by $h$ of the boundary at the identity. Hence on coefficients the boundary is
$ k[G_N] -> k[G_N]^13, quad u arrow.r.bar (0,dots,0,u(t-1),u(s-1),u rho_(N)(Q)). $
There are no three-cells. By §3 and $chi(X)=1-13+1=-11$,
$ b_(2)(X_N;k)=(p-1)P_N, quad b_(1)(X_N;k)=1+11 abs(G_N)+b_(2)(X_N;k). $

The kernels of $G -> G_(p^n)$ decrease to the identity and $abs(G_N)=p^(6N^2) N^2$ tends to zero $p$-adically. Put $omega=lim_(n -> infinity) 2^(p^n)$ in $ZZ_p$, the Teichmüller lift of $2 mod p$ for odd $p$ and zero for $p=2$. By (3) and approximation,
$ b_2^([p])(X;phi,k)=(p-1)(p^(2)(3 omega-2)+sum_(i gt.eq 0)c_i p^(2i)). $
Choose the $c_i$ to be the base-$p^2$ digits of $(alpha-1)/(p-1)-p^(2)(3 omega-2)$. This is possible since $p-1$ is a unit. The relator and $G$ are independent of this choice. $square.stroked.tiny$

*Remark.* One can instead keep the fundamental group free of rank ten and prescribe $b_4^([p])$. Wedge three $3$-spheres onto the rose of rank ten. Its universal cover is $2$-connected, so by Hurewicz the vector $(t-1,s-1,Q)$ in its third homology $ZZ[Delta]^3$ is represented by a map from $S^3$. Attach one four-cell along its projection. The same kernel now computes $b_(4)(X_N;k)$, and the digit choice uses $alpha$ in place of $alpha-1$.

= References

\[1\] S. Kionke. #link("https://doi.org/10.1112/jlms.12326")[On $p$-adic limits of topological invariants]. _J. Lond. Math. Soc._ *102* (2020), 498–534.

\[2\] Ł. Grabowski. #link("https://doi.org/10.1007/s00222-013-0497-5")[On Turing dynamical systems and the Atiyah problem]. _Invent. Math._ *198* (2014), 27–69.

\[3\] M. Pichot, T. Schick and A. Żuk. #link("https://doi.org/10.1112/jlms/jdv026")[Closed manifolds with transcendental $L^2$-Betti numbers]. _J. Lond. Math. Soc._ *92* (2015), 371–392.

\[4\] E. Dyer and A. T. Vasquez. #link("https://doi.org/10.1017/S1446788700015147")[Some small aspherical spaces]. _J. Austral. Math. Soc._ *16* (1973), 332–352.

\[5\] R. H. Fox. #link("https://webhomes.maths.ed.ac.uk/~v1ranick/papers/fox1.pdf")[Free differential calculus. I. Derivation in the free group ring]. _Ann. of Math._ *57* (1953), 547–560.
