#show: paper.with(
  title: "Galois Groups of Polynomials with Projective Root Symmetries",
  abstract: "Let p be the least prime divisor of n ≥ 5 and put k = n/p. Among irreducible polynomials over the rationals of degree n whose roots admit a nontrivial Möbius symmetry, the largest possible order of the Galois group is (p − 1)pᵏk!. Equality determines the permutation group. We classify the primitive groups that occur. Besides two affine families of prime degree, the only example is the holomorph of A₅ in degree 60. For icosahedral symmetry we determine the maximum in each admissible degree by varying the projective coordinates of the fibres of Klein’s icosahedral function.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let pgl = math.op("PGL")
#let agl = math.op("AGL")
#let gal = math.op("Gal")
#let sym = math.op("Sym")
#let aut = math.op("Aut")
#let hol = math.op("Hol")
#let tr = math.op("tr")
#let line = $bb(P)^1$
#let qbar = $overline(QQ)$

= 1. Introduction

Let $f in QQ[X]$ be irreducible of degree $n>=5$, with root set $Omega$ and Galois group $G$ acting on $Omega$. Write $H$ for the setwise stabiliser of $Omega$ in $pgl_2 (qbar)$. Bhargava and Yang [1, Theorem 5] proved that $G=S_n$ implies $H=1$. Xiao [2] asked how symmetries of the roots constrain the Galois group. We first determine the largest possible order of $G$.

*Theorem 1.* Suppose $H != 1$. Let $p$ be the least prime divisor of $n$ and $k=n slash p$. Then
$ abs(G) <= (p-1)p^k k!. $
Equality holds precisely when, after labelling the roots by $bb(F)_p times \{1,dots.c,k\}$, the group consists of all permutations
$ (x,i) mapsto (a x+b_i, pi(i)), quad a in bb(F)_p^times, quad b_i in bb(F)_p, quad pi in S_k. $
Equality occurs over $QQ$ for every $n>=5$.

The multiplier $a$ is common to all blocks. The bound is attained by polynomials $g(X^p)$. Their generic geometric group $C_p ≀ S_k$ is a special case of the monodromy calculation in [3]. The factor $p-1$ comes from the cyclotomic field.

*Theorem 2.* If $H != 1$ and $G$ is primitive, the following list is complete up to permutation isomorphism. Write $D_p$ for the dihedral group of order $2p$.

+ $n=p$ is prime, $H ≅ D_p$ and $G=agl_1 (bb(F)_p)$.
+ $n=p$ is prime, $p ≡ 3 ("mod" 4)$, $H ≅ D_p$ and $G=bb(F)_p ⋊ (bb(F)_p^times)^2$ in its affine action.
+ $n=60$, $H ≅ A_5$ and $G=hol(A_5)=A_5 ⋊ aut(A_5)$ acting on $A_5$.

All three cases occur over $QQ$.

*Theorem 3.* Suppose $H ≅ A_5$. Then $n in \{12,20,30\}$ or $n=60r$ for some $r>=1$. The maximum of $abs(G)$ is 240 in each of the first three degrees and $120 dot 60^r r!$ in degree $60r$. In degree 30 one necessarily has $G ≅ S_5 times C_2$.

Gow and McGuire [4, Example 6] report order 240 for a generic fibre of Klein's icosahedral function over $QQ(t)$. To reach 7200 in degree 60 we change coordinates using a second fibre.

= 2. The order bound

More generally, let $Omega$ be a Galois-stable configuration of at least three points over a field $F$ of characteristic zero, with splitting field $L$ and $G=gal(L slash F)$. Each element of its geometric stabiliser $H$ is defined over $L$, since three points and their images determine it. Acting on coefficients gives
$ G <= N_(sym(Omega))(H). quad "(1)" $
Consequently every characteristic subgroup of $H$ has orbits of equal size when $G$ is transitive. By the classification of finite subgroups of $pgl_2$ in characteristic zero [5], $H$ is cyclic, dihedral, $A_4$, $S_4$ or $A_5$. Point stabilisers in $H$ are cyclic, since a finite group of affine transformations embeds in the multiplicative group via the multiplier.

*Proof of Theorem 1.* Suppose first that $H$ has a characteristic subgroup of prime order $q$. This covers cyclic groups and dihedral groups with rotation subgroup of order greater than two, by taking a prime-order subgroup of the rotations. All its orbits have size $q$ by transitivity of $G$ and faithfulness. Label each orbit so that a fixed generator acts by $x mapsto x+1$. Its normaliser consists precisely of the permutations in Theorem 1 with $q$ in place of $p$ and $j=n slash q$ blocks, since conjugation must send the generator to the same power on every orbit. Its order is
$ M_j=(n slash j-1)(n slash j)^j j!. $
For $1<=j<floor(n/2)$,
$ frac(M_(j+1),M_j)=n frac(n-j-1,n-j) (frac(j,j+1))^(j+1)>1. $
Indeed the last factor is at least $1 slash 4$ by monotonicity of $(1-1 slash x)^x$ for $x>=2$, and $n-j>=4$, $n>=6$ whenever such a $j$ exists. Thus $j<=k$ gives the bound, with equality only at $j=k$ and for the full normaliser.

If $H$ is the Klein four group, $A_4$ or $S_4$, it has a characteristic Klein four subgroup $V$. Its orbits have size two or four. In the first case every point is fixed by one of three involutions, each with two fixed points on $line$. Thus $n=6$ and $G$ preserves three pairs, so it lies in $C_2 ≀ S_3$, precisely the group in Theorem 1. In the second case $n=4s$, $s>=2$. The centraliser of $V$ has order $4^s s!$, by independent translations on its regular orbits and permutations of the orbits. Hence
$ abs(G)<=6 dot 4^s s! < 2^(2s)(2s)!, $
since $(2s)! slash s! >=12$.

For $H ≅ A_5$ the bounds of Theorem 3, proved independently below, are strictly smaller. In degrees 12, 20 and 30 this is immediate. For $n=60r$, use $2^30>120 dot 60$ and $(30r)!>=r!$. This proves the upper bound and the equality criterion.

For sharpness take independent indeterminates $y_1,dots.c,y_k$ and let $F$ be generated over $QQ$ by the elementary symmetric functions of their $p$th powers. The polynomial $product_(i=1)^k (X^p-y_i^p)$ has splitting field $QQ(zeta_p,y_1,dots.c,y_k)$ over $F$, where $zeta_p$ is a primitive $p$th root of unity. Permuting and independently scaling the $y_i$ by $p$th roots of unity and acting on $zeta_p$ give the entire group displayed in Theorem 1 on the roots $zeta_p^x y_i$. Hilbert irreducibility [6] preserves this transitive group at rational specialisations, and multiplication by $zeta_p$ still permutes the roots. $square.stroked.tiny$

= 3. Primitive actions

Let $K$ be generated over $F$ by the cross-ratios of all ordered quadruples of distinct roots. Then
$ K=L^(G ∩ H). quad "(2)" $
Indeed a permutation preserving every cross-ratio agrees with the unique projectivity prescribed by the images of three points, since the cross-ratio with these points determines each remaining point. A simultaneous projective change of coordinates leaves the cross-ratios unchanged.

*Proof of Theorem 2.* Return to $F=QQ$. Every nontrivial subgroup of $sym(Omega)$ normalised by a primitive $G$ is transitive, by considering its orbits. This excludes the cases with characteristic Klein four subgroup. In the prime-order case of §2 it forces $n=p$ and, after a projective change of coordinates, $Omega=mu_p$, the set of $p$th roots of unity. Indeed a generator is conjugate to multiplication by $zeta_p$ and the orbit can be rescaled. Inversion also preserves this set, so $H=D_p$ by the classification and transitivity of the rotation subgroup.

For $mu_p$ the cyclotomic group acts by multipliers and meets $D_p$ in the two multipliers $±1$. Applying (2) to this model gives $K=QQ(zeta_p+zeta_p^(-1))$ in every coordinate system. By (1), $G<=agl_1 (bb(F)_p)$, and transitivity forces it to contain the translation subgroup. By (2) its multipliers map onto $bb(F)_p^times slash \{±1\}$. In the cyclic group $bb(F)_p^times$ the only possibilities are the whole group and, when $p ≡ 3 ("mod" 4)$, the subgroup of squares.

The full group occurs by Theorem 1. For the second case put $s=sqrt(-p) in E=QQ(zeta_p)$ by the quadratic Gauss sum and take
$ F_t (X)=frac((t-s)(1+s X)^p-(t+s)(1-s X)^p,2s) in QQ(t)[X]. $
Over $E(t)$ its roots correspond under $y=(1+s X) slash (1-s X)$ to $y^p=(t+s) slash (t-s)$. The simple zero at $-s$ gives degree $p$, hence all translations on the indices of $zeta_p^i y_0$, for a fixed solution $y_0$. An automorphism over $QQ(t)$ of the compositum with $E$ sending $zeta_p$ to $zeta_p^a$ sends $s$ to $chi(a)s$, where $chi$ is the quadratic character, and $y_0$ to $zeta_p^b y_0^(chi(a))$. On the $X$-roots its multiplier is $a chi(a)$ because changing the sign of $s$ inverts the coordinate $y$. Every $a$ occurs by normality and the resulting multipliers are exactly the squares. Apply Hilbert irreducibility as above.

It remains to consider $H ≅ A_5$. Transitivity gives $Omega=H slash P$ with $P$ cyclic of order 1, 2, 3 or 5. For $P != 1$ the centraliser of $H$ is $N_H (P) slash P$ acting on the right, of order two in each case. This contradicts primitivity since $G$ normalises the centraliser.

Thus $H$ is regular of degree 60 and its centraliser $C$ is the opposite regular group. If $G ∩ H=1$, conjugation on $C$ embeds $G$ into $aut(C) ≅ S_5$, since the centraliser of $C$ is $H$. A transitive group of degree 60 and order dividing 120 cannot be primitive. Its point stabiliser is trivial or has order two, and in the latter case lies properly in a Sylow 2-subgroup. In either case it is not maximal. Thus $G ∩ H$ is nontrivial and transitive, giving $H<=G$. Interchanging $H$ and $C$ gives
$ H times C <= G <= hol(H), $
with index two between the extremes.

For a projectivity $h$ represented by $M$, put $I(h)=tr(M)^2 slash det(M)$. This is independent of the representative and invariant under conjugacy. For order five it takes the two values $(3±sqrt(5)) slash 2$, since the eigenvalue ratio is a primitive fifth root of unity. Hence $sqrt(5) in L$, and some element of $G$ induces an outer automorphism of $H$ by exchanging the values. This proves $G=hol(H)$. Its realisation is given in §5. $square.stroked.tiny$

= 4. Icosahedral orbits

Suppose $H ≅ A_5$. By Klein's description of the icosahedral action [7, Appendix], there is one orbit each of sizes 12, 20 and 30 on $line$, and all other orbits have size 60. The exceptional orbits are the fixed points of elements of orders 5, 3 and 2, respectively. All $H$-orbits in $Omega$ have equal size by (1), giving the asserted alternatives for $n$.

Conjugation maps the normaliser of $H$ to $aut(H) ≅ S_5$ with kernel the centraliser. For $r$ regular orbits the centraliser has order $60^r r!$, by independent right translations and permutations of the orbits. On each exceptional orbit it has order two by §3. This proves the bounds in Theorem 3.

For the exceptional orbits the cross-ratio fields over $QQ$ are
$ K_12=QQ(zeta_5), quad K_20=QQ(sqrt(5),sqrt(-3)), quad K_30=QQ(sqrt(5),i). quad "(3)" $
Indeed Klein's quotient $J=-H_20^3 slash T_30^2$ in the notation of [7] has rational coefficients and these three orbits are the reduced fibres over $1,0,infinity$, respectively. Applying (1) and (2) to these rational models bounds the field degrees by $[N_(sym(Omega))(H):H]<=4$. Normalising three points to $0,1,infinity$ puts all points and hence all projectivities in $H$ over the cross-ratio field. Thus $I(h)$ gives $sqrt(5)$ in all three fields.

In degree 12 send the fixed points of an element of order five to $0,infinity$. The ratio of the coordinates of another point and its image is a cross-ratio and a primitive fifth root of unity. The same argument in degree 20 gives a primitive cube root of unity. In degree 30 conjugate a Klein four subgroup to that generated by $z mapsto -z$ and $z mapsto 1 slash z$. Its involutions have fixed points $0,infinity,±1,±i$, giving the cross-ratio $i$. These inclusions prove (3).

In degree 30, (2) and (3) give $abs(G)=4 abs(G ∩ H)$. Since $30 divides abs(G)$, the intersection has order divisible by 15. No proper subgroup of $A_5$ has this property, since groups of order 15 are cyclic and $A_5$ is simple. Hence $G$ is the full normaliser of order 240.

To identify it write $Omega=H slash P$ with $P$ generated by $(1 2)(3 4)$ in cycle notation. Conjugation by the transposition $(1 2)$ preserves $P$ and induces an involution on $H slash P$ acting on the left translations by the corresponding outer automorphism. Together with the left translations it generates a copy of $S_5$. The centraliser of $H$ has order two, is normal in the normaliser and intersects this copy trivially. Thus $G ≅ S_5 times C_2$.

= 5. Realising the icosahedral bounds

Fix Klein's quotient $J$ as in §4 and write $H$ for its geometric deck group. Let $x$ be transcendental over $QQ$ and set $u=J(x)$. We need a projectivity $g_x$ such that changing $x$ to another point of its fibre changes $g_x$ by right composition with an element of $H$.

Take the unique projectivity agreeing with $J(z)-J(x)$ through second order at $x$, namely
$ g_x (z)=frac(2 J'(x)^2 (z-x),2 J'(x)-J''(x)(z-x)). quad "(4)" $
The derivative is nonzero at the generic point. Uniqueness follows since two distinct projectivities cannot have a difference vanishing to order three. For every $a in H$, the expansion of $g_(a x) (a z)$ agrees to the same order with $J(a z)-J(a x)=J(z)-J(x)$. Thus
$ g_(a x) = g_x compose a^(-1). quad "(5)" $

First take $r$ further independent transcendentals $y_1,dots.c,y_r$, put $t_j=J(y_j)$ and let $F$ be generated over $QQ$ by $u$ and the elementary symmetric functions of the $t_j$. Consider
$ Omega=⋃_(j=1)^r g_x (J^(-1)(t_j)). $
By (5) this set depends only on $u$ and the unordered values $t_j$. More precisely every automorphism over $F$ permutes the original fibres and replaces $x$ by some $a x$, and $g_x$ is defined by a rational formula over $QQ$. Hence the configuration descends to $F$. Its full projective symmetry group is $g_x H g_x^(-1)$ since no larger finite subgroup of $pgl_2$ contains $A_5$.

The extension $qbar(x,y_1,dots.c,y_r) slash (qbar F)$ is Galois of degree $60^(r+1) r!$. Indeed, independent deck transformations on each variable and permutations of the last $r$ variables give this many automorphisms, and ordering the $t_j$ and solving the $r+1$ fibre equations gives the matching upper bound. These automorphisms act faithfully on the roots $g_x (h y_j)$, $h in H$. An element in the kernel must fix each orbit index. If it sends $x$ to $a x$ and $y_j$ to $b_j y_j$, it sends the label $h$ in orbit $j$ to $a^(-1) h b_j$ by (5). Fixing every label forces $b_j=a$ and $a$ central, hence trivial.

Thus the geometric group is transitive of order $60^(r+1) r!$. It embeds by restriction into the arithmetic group and fixes $sqrt(5)$, which belongs to the splitting field by §3 but not to the purely transcendental field $F$. Its index is therefore at least two, hence exactly two by §4.

For a single exceptional orbit $Delta$ use $F=QQ(u)$ and $Omega=g_x (Delta)$. Again (5) gives descent. Over $qbar(u)$ the cover $J(x)=u$ acts faithfully and transitively on the roots by (5), giving precisely the group $g_x H g_x^(-1)$. The cross-ratio field over $F$ is $F K_n$ by (3), of degree four over $F$. Thus (2) gives arithmetic order $4 dot 60=240$.

After a fixed rational change of coordinates avoiding infinity, the monic polynomial on the configuration lies in $F[X]$. Hilbert irreducibility [6] preserves the arithmetic group at rational specialisations. We may exclude ramification of the variable fibres, collisions, poles and singular coordinate changes by taking norms of the relevant nonvanishing conditions over the finite choices of lifts. Thus icosahedral symmetry persists, and transitivity gives irreducibility.

For $r=1$ the group is the full holomorph. Left and right translations already act primitively since a subgroup strictly containing the diagonal in $A_5 times A_5$ contains a nonidentity element of the first factor, hence that entire factor by simplicity. This finishes the proofs of Theorems 2 and 3. $square.stroked.tiny$

= References

\[1\] M. Bhargava and A. Yang. #link("https://doi.org/10.1112/blms.12625")[On the number of integral binary $n$-ic forms having bounded Julia invariant]. _Bull. Lond. Math. Soc._ *54* (2022), 1232–1248.

\[2\] S. Y. Xiao. #link("https://mathoverflow.net/questions/282722/relation-between-the-galois-group-of-a-polynomial-and-the-symmetry-of-its-roots")[Relation between the Galois group of a polynomial and the symmetry of its roots]. MathOverflow, question 282722 (2017).

\[3\] A. Esterov and L. Lang. #link("https://doi.org/10.1007/s00029-021-00741-3")[Sparse polynomial equations and other enumerative problems whose Galois groups are wreath products]. _Selecta Math. (N.S.)_ *28* (2022), article 22.

\[4\] R. Gow and G. McGuire. #link("https://arxiv.org/abs/2109.06693")[On the realization of subgroups of $pgl(2,F)$, and their automorphism groups, as Galois groups over function fields]. arXiv:2109.06693 (2021).

\[5\] A. Beauville. #link("https://arxiv.org/abs/0909.3942")[Finite subgroups of $pgl_2 (K)$]. _Contemp. Math._ *522* (2010), 23–29.

\[6\] J.-P. Serre. _Topics in Galois Theory_. Second edition. A K Peters, 2008.

\[7\] P. Doyle and C. McMullen. #link("https://math.dartmouth.edu/~doyle/docs/icos/icos.pdf")[Solving the quintic by iteration]. _Acta Math._ *163* (1989), 151–180.
