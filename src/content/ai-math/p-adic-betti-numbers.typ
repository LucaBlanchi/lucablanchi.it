#show: paper.with(
  title: "Arbitrary p-Adic Betti Numbers of Hyperbolic One-\u{2060}Relator Groups",
  abstract: "For each prime p we construct a hyperbolic limit group Γ with one defining relation and a torsion-free p-adic analytic pro-p group G of dimension nine. As the dense embedding of Γ in G varies, the first p-adic Betti number of Γ takes every value in ℤₚ. A single embedding realizes each prescribed value simultaneously over the rationals and over all finite fields of characteristic different from p. The construction encodes p-adic digits in representations of finite Heisenberg groups.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let UT = math.op("UT")
#let SL = math.op("SL")
#let ord = math.op("ord")
#let im = math.op("im")
#let ind = $bold(1)$
#let verifier = {
  let file = "verify_p_adic_betti.py"
  let path = "/ai-math/checks/" + file
  if sys.inputs.at("format", default: "pdf") == "html" {
    html.elem("a", attrs: (href: path, download: file))[Python verifier]
  } else {
    link("https://lucablanchi.it" + path)[Python verifier]
  }
}

= 1. Introduction

Kionke \[1, §§1.6.2, 7.1\] asks which values $p$-adic Betti numbers can take and whether two injective completions of the fundamental group of a finite aspherical complex can give different values. Both questions admit a common answer, even with the target group fixed.

*Theorem.* For every prime $p$ there exist a torsion-free hyperbolic one-relator group $Gamma$ and a torsion-free $p$-adic analytic pro-$p$ group $G$ of dimension nine with the following property. For each $alpha in ZZ_p$ there is an injective homomorphism $phi: Gamma -> G$ with dense image such that
$ b_1^([p])(Gamma;phi,k)=alpha, quad b_2^([p])(Gamma;phi,k)=alpha-1 $
simultaneously for $k=QQ$ and every finite field $k$ of characteristic different from $p$. Moreover, $Gamma$ is a limit group and has a finite two-dimensional classifying space.

Throughout, $k$ is one of these fields. For a finite connected complex $K$ with fundamental group $Gamma$ and a dense homomorphism $phi$ to a pro-$p$ group $G$, let $K_U$ denote the cover corresponding to $phi^(-1)(U)$. For any descending chain of open normal subgroups $U_n$ with trivial intersection, Kionke's approximation theorem \[1, Theorem 1.1\] gives
$ b_j^([p])(K;phi,k) = lim_(n -> infinity) b_(j)(K_(U_n);k) quad "in" ZZ_p. $
If $K$ is two-dimensional and $G$ infinite, the Euler characteristics of the covers tend to zero in $ZZ_p$. Thus it suffices to prescribe the limit in degree two.

For a presentation with one relator a two-chain in a regular cover is a single element of the group algebra of the deck group. In §2 we construct a system in three variables whose nullity records alternate digits of a $p$-adic integer. A second Heisenberg group supplies matrix units with which to write several copies of this system in one variable (§3). The multiplicity of the resulting representations costs a finite number of digits, recovered using linear characters. In §4 we realize the equations by Fox derivatives. A surface attached along its boundary makes the completion injective while preserving the nullity at every finite level.

= 2. A calculation in the Heisenberg group

Write $H=UT_(3)(ZZ_p)$ and $H_n=UT_(3)(ZZ slash N ZZ)$, where $N=p^n$ and $n>=1$. Let $a,b$ be the elementary generators in positions $(1,2),(2,3)$, and $c=[a,b]$, with $[a,b]=a b a^(-1)b^(-1)$.

We work over an algebraic closure of $k$, which preserves ranks. Fix an eigenvalue $zeta$ of $c$ of order $t=p^i$ and put $m=N/t$. The irreducibles with this central character are indexed by two $m$-th roots of unity $U,V$. The matrices $A,B$ of $a,b$ satisfy
$ A B=zeta B A, quad A^t=U I, quad B^t=V I. $
Indeed $A^t,B^t$ are scalar by Schur's lemma. Starting with an $A$-eigenvector, its first $t$ successive translates under $B$, including the vector itself, have distinct eigenvalues and span an invariant subspace. Conversely these formulas give a representation for each $U,V$, unique since the choices of a $t$-th root of $U$ differ by powers of $zeta$. It is irreducible since $B$ permutes the eigenlines transitively. Each occurs $t$ times in the regular module.

== 2.1. A nonintegral value

Consider the presentation $⟨ a,b,z | [a,[b,z]]=1 ⟩$ and the map to $H$ killing $z$. The relator is cyclically reduced with a single positive occurrence of $a$, so the presentation complex is aspherical by the one-relator asphericity theorem \[2\]. The only nonzero Fox derivative after evaluation is the one at $z$, equal to $(a-1)(b-1)$.

On an irreducible the product $(A-I)(B-I)$ has nullity one if $U=1$ or $V=1$, and zero otherwise. When both equal one, a nonzero $A$-fixed vector has all coordinates nonzero in a $B$-eigenbasis, whereas $im(B-I)$ has zero coordinate on the fixed line. Thus the two nullities do not add in this case. Left and right multiplication have the same rank on each matrix algebra. Summing with regular multiplicities, the second Betti number of the $H_n$-cover is
$ sum_(t divides N) t phi.alt(t)(2N/t-1)
=2N^2-sum_(t divides N) t phi.alt(t)
=frac((p+2)N^2-1,p+1), $
where $phi.alt$ is Euler's totient. The limit is $-1/(p+1)$. To prescribe the limit we next let a central element vary.

== 2.2. Reading a digit

Write $lambda=sum_(i>=1) e_i p^(i-1)$ with $0<=e_i<p$ and $e_1=1$. Put $g=c^lambda$, read modulo $N$ in $H_n$. For each nontrivial $p$-th root of unity $h$, consider the following equations on three copies of the left regular module, writing $v=L R$ and $L=(a-g)(a-h)$.
$ (b-1)W=0, quad (a-1)(a-g)(b-1)v=0, quad v-W=(a-1)T. quad "(1)" $
Let $D_(n)(lambda)$ be the sum of their nullities over these $p-1$ choices of $h$.

*Lemma 1.* We have
$ D_(n)(lambda)=(p-1)lr((5N^2-3-N-frac(p(N^2-1),p+1)
 -sum_(i=2)^n e_i p^(2i-1))). quad "(2)" $

_Proof._ For $t=1$ we have $g=1$. If $A=1$, then $R,T$ are free and $W=0$. Otherwise $T$ is determined, $W$ is free precisely for $B=1$, and $R$ is free precisely for $B=1$ or $A=h$. The sum over all scalar pairs is $5N-3$ per $h$.

Suppose $t>1$. If $U!=1$, both $L$ and $(A-I)(A-g)$ are invertible. Then $v,W$ range independently over $ker(B-I)$ and determine $R,T$, giving nullity $2 ind_(V=1)$.

For $U=1$ take a basis with $A u_x=zeta^x u_x$ for $0<=x<t$. Then $B$ shifts the basis forward, with $B u_(t-1)=V u_0$. Write $ell=lambda mod t$ with $1<=ell<t$ and $h=zeta^j$. The second equation in (1) imposes equality of consecutive coordinates of $v$ except at $0,ell$. Thus $v$ is constant on $[0,ell-1]$ and on $[ell,t-1]$. Since $v in im L$, its coordinates at $ell,j$ vanish. The second interval is zero, and the first can be nonzero only if $j>=ell$. The last equation imposes $W_0=v_0$. If $V!=1$ this forces $v=W=0$, while for $V=1$ it determines the constant vector $W$. Including the choices of lifts $T,R$, the nullity is
$ 1+(2-ind_(j=ell))+ind_(V=1) ind_(j>=ell). $

The possible $j$ are $t/p,2t/p,dots,(p-1)t/p$. For $i=1$ all satisfy $j>=ell=1$, with one equality. For $i>=2$ we have $0<ell-e_i t/p<t/p$, so exactly $p-1-e_i$ satisfy the inequality and none gives equality. Summing over $U,V,h$ for this central character gives
$ (p-1)(5m-1)-m ind_(i=1)-e_i ind_(i>=2). $
Multiply by $t phi.alt(t)$ and sum over $i=1,dots,n$. Adding the scalar contribution and using $sum_(i=1)^n p^i phi.alt(p^i)=p(N^2-1)/(p+1)$ gives (2). $square.stroked.tiny$

= 3. Reduction to one variable

Let $G_0=H times H$. We shall construct a fixed column of elements of $ZZ[F]$, where $F$ is free on finitely many letters. Each entry has augmentation zero. We vary a dense map $rho:F -> G_0$ and take the common kernel of the entries acting by left multiplication on $k[H_n times H_n]$ via $rho$.

Write $X,Y,Z=[X,Y]$ for the generators and central commutator in the second factor. Choose $d=p^r>=3(p+1)$ and put $s=2r+2$. The letters $a,b,X,Y$ always map to the standard generators, ensuring density.

First impose invariance under $X^(p^s),Y^(p^s),Z^(p^s)$. For $n>=s$ these elements generate the kernel of reduction in the second factor, by triangular coordinates. The invariant subspace is the regular module of $H_n times H_s$ with coset sums as a basis. All subsequent operators may therefore be computed in this quotient.

== 3.1. Matrix units

In $H_s$ let $E$ project onto the irreducibles where $Z$ has order $d$, $Y^d=1$ and $X^d$ has order $p$. These projections are defined over $ZZ[1 slash p]$. Indeed, averaging the powers of an element projects onto its fixed space. For an element $x$, the projector for exact order $p^i$ is the average over $⟨x^(p^i)⟩$ minus that over $⟨x^(p^(i-1))⟩$. First select the order of $Z$. On this summand $X^d,Y^d$ are central, so the remaining projections commute.

For each primitive central eigenvalue of order $d$ and each $h=X^d$ of order $p$ there is one such irreducible. Choose a $Y$-fixed vector $v_0!=0$ in it. Put
$ e=E d^(-1) sum_(l=0)^(d-1) Y^l, quad e_(i j)=X^i e X^(-j) quad (0<=i,j<d). $
In the basis $X^k v_0$ these are matrix units, since $e X^(k-j)v_0$ vanishes for $k!=j$ and equals $v_0$ otherwise.

Put $M=3(p+1)$ and include the multiplier $E-sum_(j=0)^(M-1)e_(j j)$. On the first $M$ coordinates use (1) once with $lambda_0$ and $p$ times with $lambda_1$, using disjoint triples of coordinates. Replace $h$ by $X^d$ and $g$ by a letter $g_l$ sent to $c^(lambda_l)$ for $l=0,1$. For each row $(m_j)_(0<=j<M)$ include the multiplier $sum_(j=0)^(M-1) e_(0 j) m_j$. The entries commute with the matrix units on this summand, so the zeroth coordinate of the output is the given row applied to the input.

The dimension contributed by $E$ is therefore
$ d phi.alt(d) (D_(n)(lambda_0)+p D_(n)(lambda_1)). quad "(3)" $
There are $phi.alt(d)$ central choices and $d$ regular copies for each choice of the central character and $h$. The sum over $h$ is already included in $D_n$.

== 3.2. The remaining digits

Let $e_i,f_i$ be the digits of $lambda_0,lambda_1$ respectively, with $e_1=f_1=1$. By (2) the variable part of (3) tends to
$ -(p-1)^2 p^s w, quad w=sum_(i>=2)(e_i+p f_i)p^(2(i-2)), $
since $d phi.alt(d)p^3=(p-1)p^s$. The pairs of digits give every $w in ZZ_p$. It remains to prescribe the residue modulo $p^s$.

In the second factor let $J_(i j)$ select the linear characters satisfying
$ Z=1, quad ord(X)=p^i, quad Y=X^j quad (1<=i<=s, 0<=j<=p-2). $
After projecting onto $Z=1$, the last condition uses the average for $Y X^(-j)$. The sets are disjoint, each of size $phi.alt(p^i)$. Let $J$ be the sum of their projections and the projection onto the trivial character. Include the multipliers
$ 1-E-J, quad J(a-1), quad J(b-1). $
Thus each character retained in $J$ contributes just the invariant line of the first factor. For each pair include $J_(i j)(q_(i j)-1)$ with a new letter sent to $1$ to keep that character set or to $X$ to discard it. Keeping $t_i$ sets at level $i$ contributes, together with the trivial character,
$ 1+sum_(i=1)^s t_i phi.alt(p^i)=1+(p-1)u, quad u=sum_(i=1)^s t_i p^(i-1). $
Here $0<=t_i<p$, so $u$ runs from $0$ to $p^s-1$.

Lift the finite group algebra expressions to words in the free generators, using $Z=[X,Y]$, and clear each denominator by a power of $p$. This preserves the kernels over every allowed field. Each multiplier has augmentation zero, since $E$ vanishes on the trivial character and $J$ retains it. By (2) and (3) the limiting nullity is
$ 1-d phi.alt(d)(p-1)(2p+3)+(p-1)u-(p-1)^2 p^s w. quad "(4)" $
Choose $u$ to match the desired residue, then solve for $w$ in $ZZ_p$. This proves that a fixed column suffices.

= 4. Realization by one relator

*Lemma 2.* Let $M_1,dots,M_l in ZZ[F]$ have augmentation zero, with $F$ free of finite rank. There exist a finite aspherical one-relator presentation complex $K$, a torsion-free analytic pro-$p$ group $P$ of dimension three and an embedding $theta:pi_(1)(K) -> P$ with the following property.

Every dense map $rho:F -> G_0$ to a pro-$p$ group extends to a map $rho'$ on $pi_(1)(K)$ such that $(rho',theta)$ is dense in $G_0 times P$. For every pair of finite continuous quotients $Q,P'$ of $G_0,P$, the cover with deck group $Q times P'$ has second Betti number
$ dim_k {y in k[Q] : rho_(Q)(M_i)y=0 " for all " i}, quad "(5)" $
where $rho_Q$ denotes the induced group ring map. Moreover $pi_(1)(K)$ is hyperbolic and fully residually free.

== 4.1. The amalgam

_Proof._ Write $M_i^*=sum_g n_(i g)(g-1)$, where $*$ denotes the involution induced by inversion. Enlarge $F$ to a free group $A$ by adjoining $r,x$, one letter $z_i$ per equation and three private letters $h_(i g),k_(i g),l_(i g)$ per nonzero summand. In a fixed order form $U=[r,x] product_(i,g) [g h_(i g), z_i^(n_(i g)) [k_(i g),l_(i g)]].$
Let $B$ be free on one pair of letters for each displayed outer commutator, including the first, and let $V$ be the product of their commutators. Sending the pairs to the corresponding arguments defines an injection $iota:B -> A$ with $iota(V)=U$. Indeed killing $F$ and the $z_i$ leaves $r,x$, the $h_(i g)$ and the nontrivial commutators $[k_(i g),l_(i g)]$ in distinct free factors.

Neither $U$ nor $V$ is a proper power, as projection onto the first pair gives a basic commutator. Thus the cyclic edge groups in
$ Gamma=A ast_(⟨U⟩=⟨V⟩) B $
are maximal cyclic, hence malnormal and undistorted. The amalgam is hyperbolic by \[3, Theorem 2\] and torsion-free since finite subgroups fix a vertex in the Bass–Serre tree. Join two roses by a cylinder along $U,V$. Its universal cover is a tree of contractible spaces with contractible edge spaces. Collapsing the edge joining the basepoints gives the aspherical presentation complex $K$ with relator $U V^(-1)$.

For integers $j$ map $Gamma$ to $A$ by fixing $A$ and sending $b in B$ to $U^j iota(b) U^(-j)$. Each nontrivial element survives for all sufficiently large $j$. For elements conjugate into a vertex group this follows from injectivity there. Otherwise cyclically reduce to alternating syllables off the edge. The elements between successive powers $U^(plus.minus j)$ do not commute with $U$, since its centralizer is $⟨U⟩$ and $iota^(-1)(⟨U⟩)=⟨V⟩$. Baumslag's lemma \[4, Lemma 2.1\] gives the assertion, hence full residual freeness.

== 4.2. The embedding

Let $P$ be the closure in $SL_(2)(ZZ_p)$ of the group generated by
$ R=I+2p E_(1 2), quad S=I+2p E_(2 1). $
These matrices freely generate by ping-pong on the real cones $abs(x)>abs(y)$ and $abs(y)>abs(x)$. The congruence filtration makes $P$ pro-$p$. For $g!=1$ in $P$ the minimum valuation of the entries of $g-I$ increases by exactly one on taking the $p$-th power, by the binomial formula (the initial valuation is at least two for $p=2$). Hence $P$ is torsion-free. It is analytic as a closed subgroup. The two one-parameter subgroups obtained by taking $p$-adic powers of $R,S$ have tangent directions $E_(1 2),E_(2 1)$ which, with their bracket, span the Lie algebra of $SL_2$.

Embed $A$ in $P$ with $r,x$ sent to $R,S$. To see that we can add the other free generators one at a time, let $L$ be the dense free subgroup obtained so far. For a nontrivial word in $L ast ⟨y⟩$ and an arbitrary nonempty open set in $P$, choose $a in L$ in that set. Substitute $y=a Y$ and cyclically reduce in $L ast ⟨Y⟩$. Choose $u in L$ commuting with none of the intervening nonidentity coefficients. Each of their cyclic centralizers contains at most one of the pairwise noncommuting elements $R S^k$, $k in ZZ$. Taking $Y=u^(p^m)$ gives $a Y -> a$ and eventually a nontrivial value by Baumslag's lemma. Constant words and pure powers are immediate. Thus each word has a closed zero set with empty interior. Baire's theorem gives the next generator.

We now use the compact group argument of Barlev and Gelander \[5, §5\]. For $eta in ZZ_p$ fix the embedded $A$ and map $b in B$ to $U^eta iota(b) U^(-eta)$. This respects the amalgamation and depends continuously on $eta$. Every open ball contains arbitrarily large positive integers, so §4.1 shows that the zero set of each nontrivial word has empty interior. Baire's theorem gives an embedding $theta$. Moreover $theta(B)$ is dense in $P$, as it contains a simultaneous conjugate of $R,S$.

Extend $rho$ by killing all added letters of $A$ and all of $B$. This gives $rho'$ since $rho'(U)=1$. The closure of the image of $(rho',theta)$ contains $1 times P$ and projects onto $G_0$ by compactness, proving density.

== 4.3. The boundary map

Label edges by right multiplication in $D=Q times P'$. The boundary of a two-chain $f in k[D]$ has entries $f partial_(y)(U V^(-1))$, with the Fox derivatives \[6\] evaluated in $D$. These are $f partial_y U$ on the letters of $A$ and $-f partial_y V$ on those of $B$.

For a commutator $C=[a,b]$ the vanishing of the two entries is equivalent to
$ f=f a b a^(-1), quad f a=f C. $
The first gives $f a=f a b$ and $f C=f b^(-1)$. The second now gives $f a b=f$, so $f a=f b=f$. The converse is immediate. Since the pairs in $V$ are disjoint, induction removes the preceding commutators, each of which already fixes $f$. Thus the $B$ equations impose right invariance under the image of $B$, precisely $1 times P'$. Equivalently,
$ f=y ⊗ sum_(b in P') b, quad y in k[Q]. $

On this subspace right multiplication factors through $Q$. Every commutator prefix in $U$ evaluates to one there. In each factor indexed by $(i,g)$ the second argument evaluates to one, so derivatives of the first argument contribute zero. The second argument contributes $n_(i g)(g-1)$ at $z_i$ and zero elsewhere. The leading commutator contributes nothing. The remaining equations are therefore $y rho_(Q)(M_i^*)=0$. Applying the involution gives $rho_(Q)(M_i)y^*=0$ for all $i$. There are no three-cells, proving (5). $square.stroked.tiny$

_Proof of the theorem._ Apply Lemma 2 to the column of §3 with $G_0=H times H$. Each $H$ is torsion-free by triangular coordinates and has dimension three. Thus $G=H times H times P$ has dimension nine. Along the product of the congruence towers, (5) identifies the second Betti numbers with the nullities computed in §3. Choose (4) equal to $alpha-1$. Approximation and the Euler characteristic identity of §1 give the result. $square.stroked.tiny$

*Finite calculations.* The #verifier checks (2) on regular modules for small quotients, the matrix units and residue choices in §3, and (5) on sample relators. It uses only the Python standard library.

= References

\[1\] S. Kionke. #link("https://doi.org/10.1112/jlms.12326")[On $p$-adic limits of topological invariants]. _J. Lond. Math. Soc._ *102* (2020), 498–534.

\[2\] E. Dyer and A. T. Vasquez. #link("https://doi.org/10.1017/S1446788700015147")[Some small aspherical spaces]. _J. Austral. Math. Soc._ *16* (1973), 332–352.

\[3\] O. Kharlampovich and A. Myasnikov. #link("https://arxiv.org/abs/math/9605205")[Hyperbolic groups and free constructions]. _Trans. Amer. Math. Soc._ *350* (1998), 571–613.

\[4\] E. Breuillard, T. Gelander, J. Souto and P. Storm. #link("https://arxiv.org/abs/math/0602635")[Dense embeddings of surface groups]. _Geom. Topol._ *10* (2006), 1373–1389.

\[5\] J. Barlev and T. Gelander. #link("https://arxiv.org/abs/0904.3771")[Compactifications and algebraic completions of limit groups]. _J. Anal. Math._ *112* (2010), 261–287.

\[6\] R. H. Fox. #link("https://webhomes.maths.ed.ac.uk/~v1ranick/papers/fox1.pdf")[Free differential calculus. I. Derivation in the free group ring]. _Ann. of Math._ *57* (1953), 547–560.
