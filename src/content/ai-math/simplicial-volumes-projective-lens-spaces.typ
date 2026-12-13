#show: paper.with(
  title: "Integral and p-Adic Simplicial Volumes of Real Projective Spaces and Lens Spaces",
  abstract: "We prove that the integral simplicial volume of ℝℙ²ᵏ⁺¹ and the weightless mod 2 simplicial volumes of ℝℙ²ᵏ and ℝℙ²ᵏ⁺¹ are all equal to 2ᵏ, correcting earlier computations in odd dimensions. The lower bound follows from cup products of cocycles with disjoint supports. For each prime p, we answer the existence question of Kionke and Löh using two families of standard lens spaces. On lens spaces of order p and sufficiently large odd dimension, the simplicial volume over ℤₚ strictly exceeds that over ℚₚ. On three-dimensional lens spaces of sufficiently large p-power order, it strictly exceeds the weightless mod p simplicial volume. The latter inequality can also be strict for compact manifolds with boundary and torsion-free absolute and relative integral homology.",
  date: "2026-12-13",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let rp = math.bb("RP")
#let cp = math.bb("CP")
#let rk = math.op("rank")

= 1. Introduction

How many singular simplices are needed to represent a fundamental class? For a compact connected oriented manifold $M$, let $norm(M \, partial M)_((bb(F)_p))$ denote the least support size of a relative fundamental cycle over $bb(F)_p$. This is the _weightless simplicial volume_ over $bb(F)_p$. For $R=ZZ, ZZ_p$ or $QQ_p$, write $norm(M \, partial M)_R$ for the infimum of $sum_i abs(a_i)_R$ over such cycles $sum_i a_i sigma_i$ with coefficients in $R$ and distinct simplices outside $partial M$. We use the usual absolute value on $ZZ$ and $abs(p)_p=1/p$ on the $p$-adic integers and their field of fractions. We omit the boundary when it is empty. Over $bb(F)_2$ no orientation is needed.

Reduction and extension of coefficients give, in the closed case,
$ norm(M)_((bb(F)_p)) lt.eq norm(M)_(ZZ_p), quad
  norm(M)_(QQ_p) lt.eq norm(M)_(ZZ_p) lt.eq norm(M)_ZZ. $
The relative inequalities are the same. For fixed $M$ the volumes over $bb(F)_p$, $ZZ_p$ and $QQ_p$ agree for all but finitely many primes. Kionke and Löh ask when either comparison with $norm(M)_(ZZ_p)$ on the right can be strict and how this is related to $p$-torsion in homology \[KL, Theorem 1.1 and Question 1.3\].

Write $L_m^(2k+1) = S^(2k+1) slash C_m$ for the quotient by scalar multiplication by the $m$th roots of unity in $CC^(k+1)$. We first fix the covering degree and vary the dimension.

*Theorem 1.* For $k gt.eq 1$ and every prime $p$,
$ 2^k lt.eq norm(L_p^(2k+1))_((bb(F)_p)) lt.eq norm(L_p^(2k+1))_(ZZ_p)
 lt.eq norm(L_p^(2k+1))_ZZ lt.eq p^k. $
If $2^k gt.eq p$, then $norm(L_p^(2k+1))_(QQ_p)=p$. In particular,
$ norm(rp^(2k+1))_ZZ = norm(rp^(2k+1))_(ZZ_2)
 = 2^k, \
  norm(rp^(2k+1))_((bb(F)_2)) = norm(rp^(2k))_((bb(F)_2)) = 2^k. $

Thus $2^k>p$ gives strict inequality over $QQ_p$. Already for $rp^5$ the volumes over $QQ_2$ and $ZZ_2$ are two and four, respectively. Löh computed $norm(rp^3)_ZZ=norm(L_3^3)_ZZ=2$ \[L, Proposition 4.4\]. The extension of the value two to all odd dimensions in \[F, Example 2.7\] and \[KL, Example 4.4\] fails in dimensions at least five for the integral, weightless mod two and $ZZ_2$ volumes. The value over $QQ_2$ in \[KL\] is unchanged.

Avvakumov and Karasev \[AK, Corollary 1.2 and Example 1.3\] obtain a sharp lower bound of $2^n$ top-dimensional faces for simplicial sets representing $rp^n$ with all closed faces contractible. A singular cycle can identify faces of a simplex with one another. We count its terms by evaluating different representatives of a single cup power.

For the other strict inequality we fix the dimension and vary the covering degree.

*Theorem 2.* Let $M=L_(p^a)^3$ with $a gt.eq 1$ and set $s=norm(M)_((bb(F)_p))$. Then
$ s lt.eq 3p-2, quad norm(M)_(ZZ_p) lt.eq 1+3p(1-p^(-a)). $
Every $ZZ_p$-fundamental cycle has at least $frac(1,2) log_2(p^a)$ simplices in its support. If $p^a>4^s$, then
$ norm(M)_(ZZ_p) gt.eq s + p^(-floor(s log_p 2)). $

For instance, $norm(L_512^3)_(ZZ_2) gt.eq norm(L_512^3)_((bb(F)_2))+1/16$, since $s lt.eq 4$. A lower bound on support size alone would allow the extra coefficients to tend to zero. We rule this out by bounding the elementary divisors of the boundary matrix on the unit coefficients, a quantitative form of the lifting argument in \[KL, §3.3\].

*Theorem 3.* Let $W_a$ be the oriented disc bundle over $S^2$ of Euler number $p^a$ with fibre $D^2$. For every prime $p$ there is an $eta_p>0$ such that for all sufficiently large $a$,
$ norm(W_a \, partial W_a)_(ZZ_p) gt.eq norm(W_a \, partial W_a)_((bb(F)_p)) + eta_p. $

The bundle retracts onto $S^2$, and its relative integral homology is free by Poincaré–Lefschetz duality. The torsion used in the proof occurs in the boundary $L_(p^a)^3$. Whether torsion is necessary for this strict inequality on closed manifolds remains open here.

= 2. Cup products with disjoint supports

We use the full singular chain complex, including degenerate simplices. The constant $1$-cochain $bold(1)$ of value one has coboundary $1-1+1=1$ on every triangle.

*Lemma 4.* Let $M$ be a closed connected $bb(F)_p$-orientable $n$-manifold. Suppose $u in H^2(M;bb(F)_p)$ is represented by a cocycle $b$ taking values in $\{0,1\}$. For $j+2k lt.eq n$, with cohomology over $bb(F)_p$,
$ norm(M)_((bb(F)_p)) gt.eq 2^k rk (u^k ⌣ - : H^j(M) -> H^(j+2k)(M)). $

_Proof._ Put $b_0=b$ and $b_1=b-delta bold(1)$. These cohomologous cocycles have disjoint supports. For $epsilon in \{0,1\}^k$ put $B_epsilon=b_(epsilon_1) ⌣ dots.c ⌣ b_(epsilon_k)$. Choose cocycles $v_i,w_l$ representing bases in degrees $j,n-2k-j$, respectively. For any fundamental cycle $c$ the matrix
$ ((B_epsilon ⌣ v_i ⌣ w_l)(c))_(i,l) $
has the rank in the statement by Poincaré duality. By the Alexander–Whitney formula a simplex contributes a scalar times the outer product of the evaluations of the two bases on their respective faces. Its contribution has rank at most one. Moreover, the $t$th factor of $B_epsilon$ is evaluated on the face with vertices $2t-2,2t-1,2t$, independently of $epsilon$. Hence each simplex contributes to at most one of the $2^k$ matrices. Sum their ranks. $square.stroked.tiny$

For example, on the connected sum $M$ of $r$ copies of $cp^d$, $d gt.eq 3$, take $u$ to be the sum of the mod two hyperplane classes. Multiplication by $u^(d-2)$ sends these classes to their respective $(d-1)$st powers, which are independent. Using also the nonzero $d$th power of a single hyperplane class gives
$ norm(M)_ZZ gt.eq norm(M)_((bb(F)_2)) gt.eq max\{2^d,r 2^(d-2)\}. $

_Proof of Theorem 1._ The circle bundle $L_m^(2k+1) -> cp^k$ has Euler class $m$ times a generator up to sign, since it is obtained by quotienting the fibres of the Hopf bundle by $C_m$. The Gysin sequence shows that the pullback of a generator in degree two has $j$th power generating $H^(2j)(L_m^(2k+1);ZZ) tilde.eq ZZ slash m$ for $1 lt.eq j lt.eq k$. The same holds for any generator in degree two.

Lift a cocycle representing a generator of $H^1(L_m^(2k+1); ZZ slash m)$ to an integral cochain $A$ with values in $\{0,dots,m-1\}$. The connecting homomorphism for multiplication by $m$ is an isomorphism in these degrees, so $Y=delta A/m$ represents a generator. On a triangle $delta A$ is a multiple of $m$ between $-(m-1)$ and $2(m-1)$. Thus $Y$ takes only the values zero and one. For $p divides m$, the class $[Y]^k$ has nonzero reduction modulo $p$ since it is not divisible by $p$. Apply Lemma 4 with $j=0$. On $rp^(2k)$ use the square of the degree-one generator and the usual cohomology ring over $bb(F)_2$.

For the integral upper bound write $S^(2k+1)$ as the join of $k+1$ circles, with coordinates $(sqrt(t_i) z_i)_(i=0)^k$, where $sum t_i=1$ and $abs(z_i)=1$. Subdivide each circle into the $p$ positively oriented arcs between consecutive $p$th roots of unity, parametrized at constant speed. Join one arc from each circle, ordering the vertices by factors and then by arc orientation. The sum $C$ of these $p^(k+1)$ singular simplices is a cycle. The arcs meeting at an endpoint induce identical parametrized faces with opposite signs. An interior point of a top cell has one preimage of local degree $plus.minus 1$, so $C$ is fundamental up to sign.

The action permutes these parametrized simplices freely. For the covering $pi$ we have $pi_* C=p D$, where $D$ sums the projections of one simplex per orbit. The integral chain groups are torsion-free, so $D$ is a cycle. The covering has degree $p$, hence $D$ is fundamental up to sign and has at most $p^k$ terms.

For $rp^(2k)$ use $S^0 ast (S^1)^(ast k)$ with two arcs per circle and coefficients in $bb(F)_2$. Again take one simplex per antipodal orbit. Pair face incidences at each common endpoint, or across the two points of $S^0$ when that factor is deleted. This pairing commutes with the antipodal action. Paired incidences cannot lie in the same orbit, as the antipodal map fixes no parametrized face. Thus the projected sum is a cycle. Its local degree modulo two at an interior point is one, and it has $2^k$ terms.

Finally, collapsing the boundary of a $(2k+1)$-simplex gives a fundamental cycle of the sphere with one term, since its constant faces cancel in pairs. Pushing forward and dividing by $p$ costs $p$ over $QQ_p$. A cycle of smaller cost has all coefficients in $ZZ_p$ and, if fundamental over $QQ_p$, is fundamental over $ZZ_p$ by injectivity in top homology \[KL, Proposition 2.14\]. This contradicts the lower bound when $2^k gt.eq p$. $square.stroked.tiny$

= 3. Three-dimensional lens spaces

_Proof of Theorem 2._ Write $m=p^a$ and identify $pi_1(M)$ with $ZZ slash m$. We construct an integral cycle of degree prime to $p$, cancelling the boundary at each stage at the cost of a new boundary divisible by a higher power of $p$.

*The cycle.* Choose a based loop $[u]$ for each $u in ZZ slash m$, with $[0]$ constant. Choose a singular triangle $[u | v]$ with edges $01,12,02$ given by $[u],[v],[u+v]$. The loops satisfy the required relation in $pi_1(M)$. The prescribed faces of a tetrahedron agree on their edges and extend over the tetrahedron since $pi_2(M)=0$. We may therefore choose tetrahedra with
$ partial [u | v | w] &= [v | w] - [u+v | w] \
 &quad + [u | v+w] - [u | v]. $
All labels are taken modulo $m$. Put
$ D(u) &= [1 | u]-[u | 1], \
  T(v,w) &= [1 | v | w]-[v | 1 | w]+[v | w | 1]. $
Then $partial T(v,w)=D(v+w)-D(v)-D(w)$. Summing gives
$ B(h)=sum_(j=1)^(p-1) T(h,j h), quad partial B(h)=D(p h)-p D(h). $
Since $D(1)=0$ and $partial [1 | 0 | 1]=-D(0)$, the boundary of
$ C=[1 | 0 | 1]+sum_(i=0)^(a-1) p^i B(p^(a-i-1)) $
vanishes by telescoping.

Use the identity on $pi_1(M)$ for the cocycle in §2 and write $x$ for its reduction modulo $p$ and $y$ for that of $Y$. With least nonnegative residues,
$ (x ⌣ y)[u | v | w] = u floor(frac(v+w,m)) mod p. $
On $T(v,w)$ the last two contributions cancel. Of the terms in $B(p^(a-1))$, only the one with $j=p-1$ contributes, and $[1 | 0 | 1]$ contributes zero. Thus $⟨x ⌣ y,C⟩=1$ over $bb(F)_p$. The degree of $C$ is a $p$-adic unit. Dividing by this degree over $ZZ_p$ and reducing modulo $p$ gives
$ s lt.eq 1+3(p-1), quad norm(M)_(ZZ_p) lt.eq 1+3(p-1) sum_(i=0)^(a-1) p^(-i). $

*The support bound.* Let $c$ be a $ZZ_p$-fundamental cycle with $N$ distinct simplices in its support. Form the finite semi-simplicial set $X$ of these simplices and their faces, identifying equal singular simplices. The corresponding cycle $c_X$ on its realization maps to $c$ under evaluation $f: abs(X) -> M$ \[KL, Lemma 3.1\]. With $ZZ_p$ coefficients,
$ f^* [Y] ⌢ [c_X] in H_1(abs(X); ZZ_p) $
is killed by $m$ and maps to a generator of $H_1(M;ZZ_p) ≃ ZZ slash m$ by naturality and Poincaré duality. Its order is therefore exactly $m$. Since $ZZ_p$ is flat over $ZZ$, the $p$-primary torsion here comes from $H_1(abs(X);ZZ)$.

Every minor of order $r$ of either $partial_2$ or $partial_3$ of $X$ has absolute value at most $2^r$. Each column of $partial_2$ is a standard basis vector plus a difference of two standard basis vectors. Each column of $partial_3$ is the sum of two such differences. Expand by multilinearity. Each resulting determinant is zero or $plus.minus 1$, by expansion along a column with at most one nonzero entry, or because the rows sum to zero if there is no such column.

Each triangle occurs at least twice among the $4N$ face incidences, as a single occurrence would have nonzero coefficient in $partial c$. Thus $partial_2$ has at most $2N$ columns. The torsion of its cokernel equals that of $H_1(abs(X);ZZ)$ since the image of $partial_1$ is free. Its order is the greatest common divisor of the maximal-rank minors by Smith normal form. Hence
$ m lt.eq abs(op("Tor") H_1(abs(X);ZZ)) lt.eq 2^(2N). quad "(1)" $

*The norm gap.* Suppose $m>4^s$ and put $e=floor(s log_p 2)$. At least $s$ coefficients of $c$ are units by reduction modulo $p$. More than $s$ units already cost at least $s+1$. Otherwise let $A$ be the integer matrix of the boundaries of the $s$ simplices with unit coefficients, and $u in ZZ_p^s$ their coefficient vector.

If every other coefficient belongs to $p^(e+1) ZZ_p$, then $A u equiv 0 mod p^(e+1)$. For $r=rk A>0$ the product of the nonzero invariant factors divides a nonzero minor of absolute value at most $2^r lt.eq 2^s$. Each factor has $p$-adic valuation at most $e$. In Smith coordinates the first $r$ entries of $u$ are therefore divisible by $p$. Setting them to zero and changing back gives $u' equiv u mod p$ with $A u'=0$. For $r=0$ take $u'=u$.

The new cycle reduces to a fundamental cycle, so its class is a unit multiple of $[M]$ over $ZZ_p$. Rescaling contradicts (1) with $N=s$. Thus some additional coefficient costs at least $p^(-e)$. Taking the infimum proves the claim. $square.stroked.tiny$

= 4. Disc bundles over the sphere

The projection of a boundary cycle to $S^2$ bounds because $H_3(S^2;bb(F)_p)=0$. We need a bound on the size of a filling independent of the Euler number.

*Lemma 5.* Let $X$ be a finite three-dimensional semi-simplicial set and let $z$ be a cycle over $bb(F)_p$ made up of its characteristic $3$-simplices. As $g:abs(X) -> S^2$ ranges over maps pulling the integral generator in degree two back to torsion, the cycles $g_* z$ admit fillings over $bb(F)_p$ of uniformly bounded support.

_Proof._ There are only finitely many possible pullbacks, since $H^2(abs(X);ZZ)$ is finitely generated. On the $2$-skeleton the pullback determines the homotopy class of the restriction. Indeed, equal pullbacks give homotopic maps into $cp^infinity = K(ZZ,2)$. After making the restrictions cellular in $S^2$, apply cellular approximation to the homotopy relative to its ends. Its domain has dimension three, so its image lies in the $3$-skeleton $cp^1 = S^2$. Choose a reference map for each pullback that occurs. By homotopy extension we may arrange that $g$ agrees with its reference map on the $2$-skeleton. The prism of the homotopy uses at most four simplices per term of $z$.

The finitely many reference cycles have fixed fillings. On each tetrahedron the two maps now agree on the boundary. Their difference as singular simplices is the image of the fixed cycle $d$ on $S^3$ obtained by doubling a tetrahedron and subtracting the two characteristic simplices. It remains to fill $f_* d$ uniformly for maps $f:S^3 -> S^2$.

Let $nu:S^3 -> S^2$ be the Hopf map. Since $S^2$ is simply connected, based and free homotopy classes agree. Write $[f]=(r+p q)[nu]$ in $pi_3(S^2)$ with $0 lt.eq r<p$. Choose based representatives $f_j$ of $j[nu]$ and a fixed based map $D:S^3 -> S^3$ of degree $p$. Precomposition by $D$ acts by multiplication by $p$ on $pi_3(S^2)$. Hence $f$ is homotopic to the pinch map $S^3 -> S^3 ∨ S^3$ followed on the two summands by $f_r$ and $f_q compose D$. The prism cost is again bounded.

The pinched cycle differs from the sum of the two copies of $d$ by a fixed boundary, since both projections of the pinch map have degree one. Fix fillings of the $p$ possible images of $d$ on the first summand. For the second, $D_* d$ bounds a fixed chain modulo $p$. Push this chain forward by $f_q$. The number of terms is independent of $q$. $square.stroked.tiny$

_Proof of Theorem 3._ Put $P=partial W_a$ and write $pi:P -> S^2$ for the bundle projection. Up to orientation $P=L_(p^a)^3$. By Theorem 2 it has a mod $p$ fundamental cycle $c$ with at most $3p-2$ terms. Its semi-simplicial model $(X,c_X)$ ranges over a finite list up to isomorphism, since the face counts are bounded and the coefficients belong to a finite field. The composite $abs(X) -> P -> S^2$ pulls the integral generator back to torsion because $H^2(P;ZZ) ≃ ZZ slash p^a$. Lemma 5 gives a uniformly bounded filling of $pi_* c$.

Fibrewise contraction to the zero section gives a prism between $c$ and the image of $pi_* c$ in $W_a$. Combining it with the filling gives a chain with boundary $c$. This represents the relative fundamental class, since the boundary map in degree four is an isomorphism. Thus $s_a=norm(W_a \, P)_((bb(F)_p)) lt.eq K_p$ for some integer $K_p$ independent of $a$.

Conversely, represent a relative $ZZ_p$-fundamental cycle by $N$ simplices outside $P$. Its boundary represents $[P]$ with at most $5N$ terms. By (1), $p^a lt.eq 4^(5N)$. For $p^a>4^(5K_p)$ no such cycle can be supported on $s_a$ simplices.

Apply the norm argument of §3 to the relative boundary matrix on the unit coefficients. Each column of $partial_4$ is the sum of two differences of standard basis vectors and one standard basis vector, with rows in $P$ deleted. Hence its minors of order $r$ are bounded by $3^r$. With $e=floor(K_p log_p 3)$, a cycle of norm less than $s_a+p^(-e)$ would have exactly $s_a$ unit coefficients. Its reduction modulo $p$ would then lift to a fundamental cycle on these same simplices by the Smith normal form argument of §3. This is impossible, proving the claim with $eta_p=p^(-e)$. $square.stroked.tiny$

= References

\[AK\] S. Avvakumov and R. Karasev. #link("https://doi.org/10.1007/s00454-026-00823-z")[Topological lower bounds on the sizes of simplicial complexes and simplicial sets]. _Discrete Comput. Geom._ *75* (2026), 661–666.

\[F\] C. Löh. #link("https://arxiv.org/abs/1808.09497")[Simplicial volume with $bb(F)_p$-coefficients]. _Period. Math. Hungar._ *80* (2020), 38–58.

\[KL\] S. Kionke and C. Löh. #link("https://doi.org/10.1017/S0017089520000385")[A note on $p$-adic simplicial volumes]. _Glasg. Math. J._ *63* (2021), 563–583.

\[L\] C. Löh. #link("https://arxiv.org/abs/1509.00204")[Odd manifolds of small integral simplicial volume]. _Ark. Mat._ *56* (2018), 351–375.
