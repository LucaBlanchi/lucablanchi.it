#show: paper.with(
  title: "Integrality of p-Adic Betti Numbers for Analytic Completions",
  abstract: "A compact p-adic analytic group has integral first p-adic Betti numbers for all dense homomorphisms from finitely presented groups if and only if it is virtually abelian. Otherwise, varying the homomorphism from a fixed hyperbolic group realizes every p-adic integer simultaneously over the rationals and all finite fields of characteristic different from p. One can also prescribe the characteristics in which the value is integral and obtain algebraically independent values in the others. Both conclusions hold for dense embeddings of a hyperbolic one-relator group into a fixed torsion-free analytic pro-p group of dimension five.",
  date: "2026-12-15",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let SL = math.op("SL")
#let UT = math.op("UT")
#let ad = math.op("ad")
#let Ad = math.op("Ad")
#let Hom = math.op("Hom")
#let im = math.op("im")
#let ord = math.op("ord")

#let verifier = {
  let file = "verify_p_adic_betti.py"
  let path = "/ai-math/checks/" + file
  if sys.inputs.at("format", default: "pdf") == "html" {
    html.elem("a", attrs: (href: path, download: file))[Python verifier]
  } else {
    link("https://lucablanchi.it" + path)[Python verifier]
  }
}

= 1. The integrality question

Let $phi: Gamma -> G$ have dense image in a compact $p$-adic analytic group. For a finitely presented group $Gamma$, Kionke's approximation theorem \[1, Theorem 1.1\] gives
$ b(phi,k) := b_1^([p])(Gamma;phi,k)
 = lim_(N -> 1) b_1(phi^(-1)(N);k) in ZZ_p, $
where $N$ runs down an exhaustive chain of open normal subgroups of $G$. We use $k_0=QQ$ and $k_ell=FF_ell$ for primes $ell != p$. Passing to a finite extension leaves every rank unchanged. Write $cal P$ for this set of characteristics, including zero.

Kionke \[1, §§1.6.2, 7.1–7.2\] asks when these limits are integers, which values occur, and whether two injective completions of the same aspherical complex can give different values. His Theorem 1.3 gives integrality for virtually abelian $G$. We prove the converse in the following form.

*Theorem 1.* If $G$ is not virtually abelian, there is a torsion-free hyperbolic virtually special group $Gamma$ with a finite two-dimensional classifying space such that the following hold.

+ For every $alpha in ZZ_p$ some dense $phi: Gamma -> G$ has $b(phi,k_c)=alpha$ for all $c in cal P$.
+ For every $S subset.eq cal P$ some dense $phi$ has $b(phi,k_c) in ZZ$ for $c in S$, and the values indexed by $cal P without S$ are algebraically independent over $QQ$. If $0 in S$ or $S$ is finite, the values on $S$ can all equal any one prescribed integer.

Thus virtual abelianness characterizes universal integrality even if one tests only these sources. The maps proving Theorem 1 factor through free groups. Injectivity is a separate issue, since even soluble targets occur in Theorem 1.

*Theorem 2.* For each $p$ there is a torsion-free hyperbolic one-relator limit group with a finite two-dimensional classifying space for which both assertions hold with dense embeddings into a fixed torsion-free analytic pro-$p$ group of dimension five.

On a central character space of a finite quotient, compressing $(a-1)^(-1)$ detects one digit of an exponent. Compressing $(a-1)^(-2)$ detects divisibility by the coefficient characteristic. Two such tests select any finite set of primes. Grabowski and Schick \[3\] obtain infinitely many values as the characteristic varies for homology gradients, which are normalized real limits.

== 1.1. A nonintegral example

For a finite two-dimensional classifying space and an infinite target the Euler characteristics of the covers tend to zero in $ZZ_p$, so the limiting first Betti number is one plus the second. In a one-relator presentation the second Betti number of a regular cover is the common nullity of the evaluated Fox derivatives acting on a single copy of the regular module. A product of two differences already gives a nonintegral limit.

Write $H=UT_(3)(ZZ_p)$ and $H_n=UT_(3)(ZZ slash N ZZ)$, where $N=p^n$ and $n>=1$. Let $a,b$ be the elementary generators in positions $(1,2),(2,3)$, and $c=[a,b]$, with $[a,b]=a b a^(-1)b^(-1)$.

We work over an algebraic closure of $k$, which preserves ranks. Fix an eigenvalue $zeta$ of $c$ of order $t=p^i$ and put $m=N/t$. The irreducibles with this central character are indexed by two $m$-th roots of unity $U,V$. The matrices $A,B$ of $a,b$ satisfy
$ A B=zeta B A, quad A^t=U I, quad B^t=V I. $
Indeed $A^t,B^t$ are scalar by Schur's lemma. Starting with an $A$-eigenvector, its first $t$ successive translates under $B$, including the vector itself, have distinct eigenvalues and span an invariant subspace. Conversely these formulas give a representation for each $U,V$, unique since the choices of a $t$-th root of $U$ differ by powers of $zeta$. It is irreducible since $B$ permutes the eigenlines transitively. Each occurs $t$ times in the regular module.

Consider the presentation $⟨ a,b,z | [a,[b,z]]=1 ⟩$ and the map to $H$ killing $z$. The relator is cyclically reduced with a single positive occurrence of $a$, hence is not a proper power. Thus the presentation complex is aspherical by the one-relator asphericity theorem \[2\]. The only nonzero Fox derivative after evaluation is the one at $z$, equal to $(a-1)(b-1)$.

On an irreducible the product $(A-I)(B-I)$ has nullity one if $U=1$ or $V=1$, and zero otherwise. When both equal one, a nonzero $A$-fixed vector has all coordinates nonzero in a $B$-eigenbasis, whereas $im(B-I)$ has zero coordinate on the fixed line. Thus the two nullities do not add in this case. Left and right multiplication have the same rank on each matrix algebra. Summing with regular multiplicities, the second Betti number of the $H_n$-cover is
$ sum_(t divides N) t phi.alt(t)(2N/t-1)
=2N^2-sum_(t divides N) t phi.alt(t)
=frac((p+2)N^2-1,p+1), $
where $phi.alt$ is Euler's totient. The limit is $-1/(p+1)$. Thus $b(phi,k)=p/(p+1)$ for this map. We shall use the same finite Heisenberg representations in §6 to turn a system in many variables into equations on a single vector.

= 2. A central character calculation

== 2.1. Choice of coordinates

The Lie algebra $frak g$ of $G$ is nonabelian, since otherwise the local exponential law gives an abelian open subgroup. We first find a quotient Lie algebra, possibly $frak g$ itself, with a Lie lattice $Lambda$ having basis $Y,x_1,...,x_D$ such that
$ L([Y,x_j])=1 quad (1<=j<=D), quad L=x_1^*. $

Suppose some $y$ induces a nonscalar endomorphism $M$ on $frak g slash QQ_p y$ by $ad(y)$. Choose a linear form $L$ on this quotient with $L,L M$ independent. Otherwise every line in the dual would be invariant and $M$ would be scalar. Take a basis $e,f_2,...,f_D$ with $(L,L M)$ equal to $(1,0)$ on $e$ and $(0,1)$ on every $f_j$, by adding a basis of the common kernel to one lift of $(0,1)$. Put $Y=p^k y$ and $g_j=p^(-k) f_j$. For large $k$, $p^k M$ preserves the lattice on $e,g_2,...,g_D$. Indeed the $e$-coordinates of the images of $e,g_j$ are zero and one, and the remaining coefficients acquire factors $p^(2k)$ and $p^k$, respectively. Take $x_1=e+g_2$ and $x_j=g_j$ for $j>1$. Lift the $x_j$ and multiply them all by a common large power of $p$. This clears denominators in the $Y$-coordinates of the brackets with $Y$ and makes the brackets among the lifts integral. The matrix modulo the line of $Y$ is unchanged. Use the first dual coordinate of the rescaled lifts for $L$.

If no such $y$ exists, the scalar induced by each nonzero $y$ is $theta(y)="tr"(ad(y))/(dim frak g-1)$. Antisymmetry on independent pairs gives $[y,x]=theta(y)x-theta(x)y$. Thus $theta!=0$, every subspace of its kernel is an ideal, and quotienting by a hyperplane of $ker theta$ gives the affine algebra $[Y,x_1]=x_1$.

By the local Lie correspondence \[4, Chs. 4, 9\], an open pro-$p$ subgroup of $G$ maps onto
$ U=exp(p^s Lambda), quad U_i=exp(p^(s+i) Lambda) $
for all sufficiently large $s$, allowing the subgroup to shrink. Indeed the Lie projection respects the local Campbell–Hausdorff law and has open image. In coordinates $p^(-s) log$, cosets of $U_i$ are residue classes modulo $p^i$. We have $[U,U_i] subset.eq U_(i+s)$. Put $h=exp(p^s Y)$ and $a_j=exp(p^s x_j)$. With $[x,y]=x y x^(-1)y^(-1)$,
$ p^(-s) log [h^u,a_j^v]=p^s u v ([Y,x_j]+p R), quad R in Lambda. $
Indeed the analytic commutator series is mixed, with quadratic term the bracket. After scaling both inputs by $p^s$ the terms of degree at least three, divided by $p^(2s)$, have coefficients in $p ZZ_p$ for large $s$. The same scaling makes the normalized group law integral with linear term addition and mixed higher terms divisible by $p$. Translations and their inverses preserve congruences, and the coordinate powers at each depth generate by successive lifting. These arguments apply also at two.

== 2.2. The regular module

Work over an algebraic closure of $k_c$. In the regular module of $U slash U_N$ the $U_n$-invariants give the regular module of $U slash U_n$ once, by coset sums. Split off each exact level $n$ by subtracting the averaging projections for $U_n$ and $U_(n-1)$. For $2s<n<=N$ put $T=p^(n-s)$. The subgroup
$ B=U_(n-s) slash U_n ≃ Lambda slash p^s Lambda $
is central and additive, using coordinates divided by $T$. Choose a primitive $p^s$-th root $zeta$. The exact level consists of the character spaces $z |-> zeta^(A(z))$ for primitive dual vectors $A$ modulo $p^s$, since these are precisely the characters nontrivial on $U_(n-1)/U_n$.

Write $P_g$ for cyclic averaging and $E$ for the $h$-fixed space. Apply to $E$ the operator
$ F=(P_h P_(a_D)) dots.c (P_h P_(a_2)), $
with empty product the identity. Since $h^T,a_j^T$ act by $zeta^(A(Y)),zeta^(A(x_j))$, respectively, a nonzero input requires $A(Y)=0$ and a nonzero output requires $A(x_j)=0$ for $j>1$. Thus only $A=t L$ with $p ∤ t$ can contribute. On such a space
$ P_h a_j^v P_h = cases(0 & "if" T ∤ v, zeta^(A(x_j)v/T) P_h & "if" T divides v). $
Indeed if $r=v_p(v)<n-s$, set $u=p^(n-s-r-1)$. The commutator acts by $zeta^(t p^(s-1) v/p^r)!=1$. Averaging the commutation relation on both sides gives zero. Multiples of $T$ are already in $B$. For $j>1$ exactly one power in every $T$ survives the average over $a_j$, with scalar one. Hence $F=T^(-(D-1)) I$ on these inputs.

The character $t L$ extends to $B ⟨h⟩$ by sending $h$ to one, since $h^T$ generates the intersection. Its eigenspace in the regular module has dimension the subgroup index $p^(D(n-s))$, one coefficient per coset, since $|B|=p^(s(D+1))$ and $[B ⟨h⟩:B]=T$. Summing over $t$ gives the dimension of the selected inputs
$ W_n=(p-1)p^(s-1+D(n-s)). quad "(1)" $

= 3. Two tests in the group algebra

Write $a=a_1$ and $eta=zeta^t$. On a selected character space $a^T=eta I$, so $a-1$ is invertible. Define on $E$
$ S_v=P_h a^v(a-1)^(-1)|_E, quad R_v=P_h a^(v+1)(a-1)^(-2)|_E. $
Compression extracts the constant coefficient modulo $X^T-eta$. For a unit $v in ZZ_p^times$ use its representative modulo $p^n$, writing $v=k T+r$, $0<r<T$. From $(X-1)^(-1)=(1+X+...+X^(T-1))/(eta-1)$ we get the scalars
$ S_0=1/(eta-1), quad S_v=eta^(k+1)/(eta-1), quad
 R_0=(T eta)/(eta-1)^2, quad R_v=(eta^(k+1)(T-r+r eta))/(eta-1)^2. $
For the square the index sums $T-r-1$ and $2T-r-1$ occur $T-r$ and $r$ times. Thus, with $P=p^(s-1)$,
$ S_v^P S_0^(P j)=S_1^(P(j+1)) quad <=> quad k equiv j mod p, quad "(2)" $
since $eta^P$ has order $p$. Also
$ R_v S_0-R_0 S_v=(r-T)S_v S_0. quad "(3)" $
Equality of the two products on the left holds exactly in positive characteristics dividing $T-r$.

== 3.1. Linear equations

We implement any fixed conjunction of these tests by a matrix over an integral free group ring. Each varying power $a^v$ is the image of a single letter. Start with
$ (h-1)z_0=0, quad z_0=sum_(i=1)^(D+1)(c_i-1)w_i, $
where the $c_i$ generate $U_(2s)$ topologically. For a subgroup generated by the $c_i$, the differences $(g-1)z$ span the kernel of its average. Expanding a word by $(u v-1)z=(u-1)v z+(v-1)z$ shows that the displayed sum has precisely this image. Hence only levels above $2s$ enter. Use $F z_0$ as common input to the two sides of each equality, imposing equality of the outputs.

To project $z$ by $P_g$, require $(g-1)z'=0$ and $z-z'=(g-1)w$. For an inverse power of order $b=1,2$ require $u=(a-1)y$ and $(a-1)^b u=z$, then multiply $u$ by the indicated power of $a$ and project by $P_h$. Use fresh variables for each operation. The outputs are unique on selected inputs. On all other inputs $F z_0=0$, and zero has unique inverse output since $im(a-1) inter ker((a-1)^b)=0$ by cyclic semisimplicity.

For the dimension count put $q_i=p^((D+1)i)$, $K_i=p^(D i)$ and let $l$ count all applications of $S$ and $R$. If $I_n$ indicates success of all the tests, the nullity for $N>=2s$ is
$ D q_N+q_(2s)+(1+2(D-1)+2l)K_N-K_(2s)+sum_(n=2s+1)^N W_n(I_n-1). $
Indeed the cutoff equation has fiber dimension $(D+1)q_N-(q_N-q_(2s))$. The initial fixed space has dimension $K_N-K_(2s)$, from which we remove just the failed selected inputs. Each projection or inverse contributes $K_N$ free auxiliary dimensions, the index of the cyclic subgroup. For any fixed system only the terms $W_n I_n$ depend on the exponents or field. The sum converges in $ZZ_p$ by (1).

== 3.2. A common value

Put $m_0=s+1$ and use $v=1+p^(m_0) xi$. At level $s+m_0+i$, (2) reads digit $i$ of $xi$, starting at zero. Take $j$ independent copies for each digit $1<=j<p$. Relative to $xi=0$ the limiting nullity changes by
$ (p-1)p^(s-1+D m_0) sum_(i>=0) e_i p^(D i), $
where $e_i$ are the digits of $xi$. Taking $D$ such systems with independent parameters and multiplicities $1,p,...,p^(D-1)$ interlaces the digits. The range is a coset of $p^J ZZ_p$, $J=s-1+D m_0$.

= 4. Realization and change of target

For an integral matrix over a free group ring use a new generator $z_i$ per row. In column $j$ replace each term $n g$ in row $i$ by $g^(-1) z_i^n g$ and multiply to form a word $W_j$. Append a product of commutators on fresh pairs of private letters to each reduced $W_j$ until the length exceeds $6 max(1,|W_j|)$. Every piece containing a private letter has length at most one, since both neighbours differ in the inverse cyclic word. All other pieces fit in $W_j$. No relator is a proper power. The $C'(1/6)$ theorems \[5, Ch. V\] give asphericity and hyperbolicity, and Wise and Agol \[6, 7\] give virtual specialness.

Killing the new letters retracts onto the free group. At this retraction the Fox derivatives at the $z_i$ are the original entries with group elements inverted. The others vanish. Inverting the regular basis changes the right cellular action into left multiplication by the original matrix. Hence in every regular cover induced by a finite quotient of the free group the second Betti number equals the nullity. Add free generators for density as needed. This also proves chain independence of each limiting nullity by \[1, Theorem 1.1\]. As in §1.1, the limiting first Betti number is one plus this nullity for infinite targets.

Let $H$ be the preimage of a Sylow $p$-subgroup modulo an open normal pro-$p$ subgroup of $G$. Take $V subset.eq H$ open with a surjection $pi:V -> U$ as in §2. Lift every matrix letter to $V$ and impose invariance on every variable under generators of $ker pi$, a closed analytic subgroup. For open normal $N$ of $G$ contained in $V$, restriction gives $b=[G:V]$ regular copies for $V slash N$. In each, kernel invariance gives the regular module of $U slash pi(N)$ by coset sums. The images form a cofinal chain since the inverse image of each open subgroup of $U$ is open in $G$. No division by $b$ in the coefficient field is needed. All increments are therefore multiplied by $b$.

Set $M=J+v_p(b)$. Choose nested open subgroups $H_i$ starting at $H_0=H$ with each successive index $p$, up to $H_M$. For each $i<M$ impose invariance on one variable under $H_(i+1)$ and one more letter sent either to one or to an element of $H_i without H_(i+1)$. The two limiting dimensions are $[G:H]p^(i+1)$ and $[G:H]p^i$. Using $p-1$ copies per position gives every residue modulo $p^M$ up to translation, since $[G:H](p-1)$ is a unit. Thus a fixed matrix supplies any common offset in $ZZ_p$. We take direct sums of systems using separate letters for independently chosen parameters.

= 5. Prescribing characteristics

Add one system from §3.1 with three comparisons on the same input. Use (2) with $j=1$ and exponent $w=1+sum_(i>=1) p^(m_i)$, where $m_i>=s+1$ increase with $m_(i+1)/m_i -> infinity$. Only levels $n_i=s+m_i$ pass. Use (3) twice, with separate unit exponents $v,v'$. At step $i$ we may prescribe *exactly* any finite set $L_i$ of positive characteristics for which both equalities hold.

Indeed, given the two residues modulo $p^a$ from the preceding step (initially one modulo $p$), choose a positive integer $delta$ congruent to $-v$ modulo $p^a$ and divisible by all primes in $L_i$. Choose $delta'$ congruent to $-v'$ modulo $p^a$, zero modulo the primes in $L_i$ and one modulo every other prime divisor of $delta$. The Chinese remainder theorem applies since $p$ does not divide $delta$. Now take $m_i$ as large as needed with $p^(m_i)>max(delta,delta')$. Set the new residues to $p^(m_i)-delta$ and $p^(m_i)-delta'$. These choices persist and (3) tests the common prime divisors. With $w=1$ the system contributes only its constant term, proving the first assertion on this same source.

Partition the steps into disjoint infinite sets $J_c$ indexed by $cal P$. The sums
$ X_c=sum_(i in J_c) b W_(n_i) $
are algebraically independent. Otherwise choose a nonzero integral polynomial of least total degree giving a relation on a finite subfamily. Denote this polynomial by $P$. Truncating at step $i$ gives an integer of absolute value $O(p^(D m_i deg P))$ divisible by $p^(s-1+D m_(i+1))$, hence zero for all sufficiently large $i$. Along the infinitely many steps changing one particular coordinate, divide the difference of successive polynomial values by the increment. In the $p$-adic limit the corresponding partial derivative vanishes, contradicting minimality for any variable occurring.

For each positive $c$ outside $S$ include $c$ exactly at steps in $J_c$. If $0 in S$, include no other primes and choose the common first Betti number before increments to be the desired integer $z$. Otherwise set it to $z-X_0$. At steps in $J_0$ also include the positive primes of $S$, taking only the first $i$ in increasing order when $S$ is infinite. Each such prime then receives $X_0$ up to a finite integer error, with no error for finite $S$. In this case the remaining values are $z-X_0$ and $z-X_0+X_c$, algebraically independent by an invertible affine change on each finite family containing zero. This proves Theorem 1.

= 6. Reduction to one variable

To prove Theorem 2 we need a column of operators of augmentation zero. Matrix units in a finite Heisenberg group let us put the unknowns of §3 into the coordinates of a single vector. In §7 we realize this finite group as a quotient of the three-dimensional group used to obtain faithfulness.

== 6.1. Matrix units

Apply §§2–5 to $D=ZZ_p ⋊ ZZ_p$, with $1$ in the second factor acting by multiplication by $1+p^2$. This group is torsion-free and no open subgroup is abelian. Write $nu$ for the limiting nullity. Choose $d=p^r>1$ at least the number of columns and $s>=max(2,2r-1)$. Put $Q=UT_3(ZZ slash p^s ZZ)$, with generators $X,Y$ and $Z=[X,Y]$.

In $Q$ let $E$ project onto the irreducibles where $Z$ has order $d$ and $X^d=Y^d=1$. With $P_g$ denoting cyclic averaging, first apply $P_(Z^d)-P_(Z^(d slash p))$. On its image $X^d,Y^d$ are central, so we can next apply $P_(X^d)P_(Y^d)$. By §1.1 each primitive central eigenvalue of order $d$ gives one irreducible of degree $d$, with basis the first $d$ translates by $X$ of a $Y$-fixed vector. Thus
$ e_(i j)=X^i (E/d sum_(l=0)^(d-1) Y^l) X^(-j), quad 0<=i,j<d, $
are matrix units. Indeed the middle average projects onto the initial basis line and kills the other translates, whose $Y$-eigenvalues are distinct from one.

Number the $l$ columns from zero. Impose the multipliers
$ E-sum_(j=0)^(l-1)e_(j j), quad sum_(j=0)^(l-1)e_(0 j) m_j quad "for each row" (m_j). $
The first kills unused coordinates. The second applies the given row to the input and places its output in coordinate zero, since elements of the first factor commute with the units. Each of the $phi.alt(d)$ selected irreducibles occurs $d$ times in the regular module. Thus the contribution at each finite stage is $C$ times the original nullity, with $C=d phi.alt(d)=(p-1)p^(2r-1)$.

== 6.2. The low digits

Let $J_(i j)$ select the linear characters with
$ Z=1, quad ord(X)=p^i, quad Y=X^j quad (1<=i<=2r-1, 0<=j<=p-2). $
After projecting onto $Z=1$, use the same difference of averages for $X$ and the average for $Y X^(-j)$. The sets are disjoint, each of size $phi.alt(p^i)$. Let $J$ be the sum of these projections and the projection onto the trivial character. Impose
$ 1-E-J, quad J(g-1) quad "for each generator" g "of" D. $
Each retained character contributes the invariant line of the first factor. For each pair impose $J_(i j)(q_(i j)-1)$ with a new letter sent to one to keep the set or to $X$ to discard it. Keeping $t_i$ sets at level $i$ gives a total of
$ 1+sum_(i=1)^(2r-1)t_i phi.alt(p^i)=1+(p-1)u, quad u=sum_(i=1)^(2r-1)t_i p^(i-1). $
The projectors have coefficients in $ZZ[1 slash p]$. All multipliers annihilate the trivial representation, so their lifts to the free group ring have augmentation zero. Clearing powers of $p$ preserves the equations in every allowed field.

This gives a fixed column of multipliers $M_i in ZZ[F]$ and varying dense maps $rho:F -> D times Q$ with limiting common nullity
$ 1+(p-1)u+C nu, quad 0<=u<p^(2r-1). $
Include independent generating letters for both factors to ensure density. Since $0<=t_i<p$, the term $1+(p-1)u$ runs through all residues modulo $p^(2r-1)$. After the Euler shift by one we can therefore still prescribe any common first Betti number. For the second assertion of Theorem 1 use §5 with $C X_c$ in place of $X_c$. The sums remain algebraically independent and any finite errors remain integers.

= 7. Realization by one relator

== 7.1. The realization lemma

Fix $m=p^s$ with $s>=2$. Let $P$ be the closed subgroup of $SL_2(ZZ_p)$ generated by $R=I+m E_(1 2)$ and $S=I+m E_(2 1)$. It is pro-$p$ by the congruence filtration and torsion-free since taking a $p$-th power increases the minimum entry valuation of $g-I$ by one for $g!=I$. The $p$-adic powers of $R,S$ give the two elementary tangent directions, whose bracket completes a basis of $frak(s l)_2$. Thus $P$ is open of dimension three.

*Realization lemma.* Let $pi:P -> Q$ be a continuous surjection onto a finite group, with kernel $K$. Let $F$ be free of finite rank and $M_1,...,M_l in ZZ[F]$ have augmentation zero. There is a torsion-free hyperbolic one-relator limit group $Gamma$ with a finite two-dimensional classifying space and a retraction $r:Gamma -> F$ with the following property.

For every pro-$p$ group $D$ and dense map $rho=(lambda,sigma):F -> D times Q$ there is a dense embedding
$ Phi=(lambda compose r,theta_sigma):Gamma -> D times P, quad pi compose theta_sigma=sigma compose r. $
Here $theta_sigma:Gamma -> P$ is itself an embedding and can be fixed for each $sigma$, independently of $D$ and $lambda$. For any finite continuous quotient $D times P -> Delta$, let $J$ be the image of $1 times K$, and let $overline(rho)$ be the composite $F -> D times Q -> Delta slash J$. Over every field $k$, the connected cover induced by $Phi$ with deck group $Delta$ has second Betti number
$ dim_k {y in k[Delta slash J] : overline(rho)(M_i)y=0 " for all " i}. quad "(4)" $
In particular, for product quotients $D slash N times P slash L$ with $L subset.eq K$, the operators act on $k[D slash N times Q]$. For $Q=1$ the same embedding into $P$ works for all $D$ and $lambda$.

== 7.2. The amalgam

_Proof._ Choose a finite topological generating tuple $(k_j)$ of the open subgroup $K$, including $R^(|Q|), S^(|Q|)$. Write $M_i^*=sum_g n_(i g)(g-1)$ with $*$ induced by inversion. Enlarge $F$ to a free group $A$ by adjoining a pair $r_j,x_j$ per tuple entry, one $z_i$ per equation and a private triple for each nonzero summand. Form
$ U=product_j [r_j,x_j] product_(i,g) [g h_(i g), z_i^(n_(i g))[k_(i g),l_(i g)]]. $
Let $B$ be free on matching pairs, $V$ the product of their commutators and $iota:B -> A$ the map sending each pair to the displayed arguments. Take
$ Gamma=A ast_(⟨U⟩=⟨V⟩) B. $
The retraction $r$ kills $B$ and all added letters of $A$, since each second argument in $U$ then becomes trivial.

Killing $F$ and the $z_i$ leaves the leading pairs, the $h_(i g)$ and the nontrivial commutators $[k_(i g),l_(i g)]$ in distinct free factors, proving injectivity of $iota$. Projection onto the first leading pair gives a basic commutator, so neither $U$ nor $V$ is a proper power. The edge subgroups are maximal cyclic, hence malnormal and undistorted. The combination theorem \[9, Theorem 2\] gives hyperbolicity. Every finite subgroup fixes a vertex in the Bass–Serre tree, so $Gamma$ is torsion-free. Joining the two roses by a cylinder along $U,V$ gives a complex whose universal cover is a tree of contractible spaces with contractible edge spaces. Collapsing the edge joining the basepoints gives the aspherical presentation complex with relator $U V^(-1)$.

For integers $n$ define $f_n:Gamma -> A$ by fixing $A$ and sending $b in B$ to $U^n iota(b) U^(-n)$. Every nonidentity element survives for all sufficiently large $n$. This is immediate for conjugates of vertex elements. Otherwise cyclically reduce to alternating syllables off the edge. The coefficients between successive powers $U^(plus.minus n)$ do not commute with $U$, since its centralizer is $⟨U⟩$ and $iota^(-1)(⟨U⟩)=⟨V⟩$. Baumslag's large powers lemma \[10, Lemma 2.1\] applies. This proves that $Gamma$ is fully residually free, hence a limit group.

== 7.3. Embeddings with prescribed reduction

We need $theta_sigma$ to send $B$ densely into $K$. Simply composing $f_n$ with an embedding of $A$ can fail, since $g h_(i g)$ may survive in $Q$. Instead we use the retractions to find an irreducible component on which no nontrivial word vanishes identically.

Work in the representation variety $Hom(Gamma,SL_2)$ over $QQ_p$. Allow $F$ to vary freely, put the leading pairs on both sides equal to $(k_j,1)$ and set all other letters outside $F$ equal to one. This irreducible family satisfies $U=V=1$.

These points are smooth in the whole representation variety. Varying the second letters of the leading pairs of $B$ gives, up to sign, the sum of the images of $Ad(k_j)-1$ on $frak(s l)_2$. Its annihilator under the trace pairing is the common Lie centralizer, zero already for the two opposite unipotents, whose Lie centralizers are the two elementary lines. Thus the differential of the relator map is surjective, also over $QQ_2$.

The family is a product of copies of $SL_2$, so it lies in one irreducible component $C$, unique by smoothness. The families $f_n^* Hom(A,SL_2)$ pass through the smooth point with $F$ trivial, since $U=1$ and the matching pairs agree under $iota$. Each has irreducible closure as the image of a product of copies of $SL_2$ under a word map, hence lies in $C$. For every nonidentity word in $Gamma$ some $f_n$ preserves it, and $A$ embeds in $SL_2(QQ_p)$ since $R,S$ freely generate by ping-pong on the real cones $|x|>|y|$ and $|y|>|x|$, and a free group of rank two contains free groups of every finite rank. Thus each such word equation is proper on $C$.

Now lift $sigma$ on the free generators to $P$ and take the corresponding point of the first family. A small analytic neighbourhood in $C(QQ_p)$ preserves all the required reductions and keeps the $B$ images generating $K$ topologically, by reduction modulo its open Frattini subgroup. Every nonempty open subchart is Zariski dense in $C$ by the smooth-point argument of \[8, Proposition 3.5.75\]. Indeed an étale projection is locally open and the image of a proper closed subset has smaller dimension. The countably many nonidentity word equations are therefore closed and nowhere dense in the chart. Baire's theorem gives an embedding $theta_sigma$ with $pi compose theta_sigma=sigma compose r$ and $overline(theta_sigma(B))=K$.

== 7.4. The cellular boundary

The map $Phi$ is injective by faithfulness of $theta_sigma$. Its image closure contains $1 times K$ and projects onto $D times Q$ by compactness and density of $rho$. Hence $Phi$ has dense image.

Fix the quotient $Delta$ in (4). Label edges by right multiplication in $Delta$. By Fox calculus \[11\] the boundary of $f in k[Delta]$ has entries $f partial_y(U V^(-1))$, evaluated in $Delta$. Since $U V^(-1)$ evaluates to one, these are $f partial_y U$ on the letters of $A$ and $-f partial_y V$ on those of $B$.

For a commutator $C=[a,b]$ the two equations are
$ f=f a b a^(-1), quad f a=f C. $
The first gives $f a=f a b$ and $f C=f b^(-1)$. The second now gives $f a b=f$, so $f a=f b=f$. The converse is immediate. The pairs in $V$ are disjoint, so induction removes the preceding commutators, each of which already fixes $f$. Thus the $B$ equations impose right invariance by $J$, exactly the image of $B$ in $Delta$.

Since $J$ is normal, coset sums identify this subspace with one copy of the right regular module of $Delta slash J$, even when the characteristic divides $|J|$. The action now factors through $overline(rho) compose r$. Each commutator prefix in $U$ evaluates to one. In a pair indexed by $(i,g)$, the second argument evaluates to one, so derivatives of the first argument contribute zero. The second contributes $n_(i g)(g-1)$ at $z_i$ and zero elsewhere. The leading pairs contribute nothing. Thus the surviving entries are right multiplications by the images of $M_i^*$. Inversion of the regular basis turns these into left multiplications by $overline(rho)(M_i)$. There are no three-cells, proving (4). $square.stroked.tiny$

== 7.5. Proof of Theorem 2

Take $D,Q,s$ and the column of §6. The elements of $P$ have diagonal entries one modulo $m^2$ and off-diagonal entries zero modulo $m$. In coordinates $(12,23,13)$ on $Q$ put
$ pi: mat(a,b;c,d) |-> (b/m,c/m,(a-1)/m^2) mod m. $
Matrix multiplication gives the cross term $b c'/m^2$ in the last coordinate, so this is a homomorphism. It is onto since $R,S$ map to $X,Y$.

Apply the lemma to this $pi$. The product quotients with $L subset.eq K$ are cofinal. By (4) the limiting second Betti number is exactly the limiting nullity in §6.2. The Euler shift gives both assertions for the same $Gamma$ and the torsion-free target $D times P$ of dimension five. $square.stroked.tiny$

*Remark.* When $Q=1$ one can avoid the representation variety. Embed $A$ freely in $P$ with $r_1,x_1$ sent to $R,S$. Indeed, given a dense free subgroup generated so far, each nontrivial word in one additional letter has a closed zero set with empty interior. In any open set choose an element $a$ of the subgroup and substitute $a Y$ for the letter. After cyclic reduction, take $Y=u^(p^n)$ with $u$ in the subgroup commuting with none of the intervening nonidentity coefficients. Such $u$ exists since each cyclic centralizer contains at most one of the pairwise noncommuting $R S^j$. The large powers lemma applies for large $n$, with constant words and pure powers immediate. Baire now supplies each successive generator.

Fix this embedding on $A$ and send $b in B$ to $U^eta iota(b) U^(-eta)$ for $eta in ZZ_p$, as in the compact group argument of \[12, §5\]. Every open ball contains arbitrarily large positive integers, so §7.2 and Baire give a faithful choice. The image of $B$ contains a simultaneous conjugate of $R,S$ and is dense in $P$.

Taking the entire $D times Q$ of §6 as the first factor in this trivial-quotient construction gives dimension five with torsion. Replacing $Q$ there by $UT_3(ZZ_p)$ gives dimension eight without torsion. In the latter case lift the column and impose invariance under generators of the reduction kernel by adjoining their differences from one. Coset sums again recover the finite factor. The prescribed reduction in §7.3 achieves both dimension five and torsion-freeness.

*Finite checks.* The #verifier checks the example in §1.1, the two tests and their simultaneous use, the matrix units and residue choices, the finite quotient of §7.5 and sample cellular boundaries. It also checks (A.1) directly on regular modules.

= References
#set par(spacing: 0.45em)

\[1\] S. Kionke. #link("https://doi.org/10.1112/jlms.12326")[On $p$-adic limits of topological invariants]. _J. Lond. Math. Soc._ *102* (2020), 498–534.

\[2\] E. Dyer and A. T. Vasquez. #link("https://doi.org/10.1017/S1446788700015147")[Some small aspherical spaces]. _J. Austral. Math. Soc._ *16* (1973), 332–352.

\[3\] Ł. Grabowski and T. Schick. #link("https://arxiv.org/abs/1410.1693")[On computing homology gradients over finite fields]. _Math. Proc. Cambridge Philos. Soc._ *162* (2017), 507–532.

\[4\] J. D. Dixon, M. P. F. du Sautoy, A. Mann and D. Segal. _Analytic pro-$p$ groups_. 2nd ed., Cambridge University Press, 1999.

\[5\] R. C. Lyndon and P. E. Schupp. _Combinatorial group theory_. Springer, 1977.

\[6\] D. T. Wise. Cubulating small cancellation groups. _Geom. Funct. Anal._ *14* (2004), 150–214.

\[7\] I. Agol. The virtual Haken conjecture. _Doc. Math._ *18* (2013), 1045–1087.

\[8\] B. Poonen. #link("https://math.mit.edu/~poonen/papers/Qpoints.pdf")[Rational points on varieties]. Graduate Studies in Mathematics *186*, American Mathematical Society, 2017.

\[9\] O. Kharlampovich and A. Myasnikov. #link("https://arxiv.org/abs/math/9605205")[Hyperbolic groups and free constructions]. _Trans. Amer. Math. Soc._ *350* (1998), 571–613.

\[10\] E. Breuillard, T. Gelander, J. Souto and P. Storm. #link("https://arxiv.org/abs/math/0602635")[Dense embeddings of surface groups]. _Geom. Topol._ *10* (2006), 1373–1389.

\[11\] R. H. Fox. #link("https://webhomes.maths.ed.ac.uk/~v1ranick/papers/fox1.pdf")[Free differential calculus. I. Derivation in the free group ring]. _Ann. of Math._ *57* (1953), 547–560.

\[12\] J. Barlev and T. Gelander. #link("https://arxiv.org/abs/0904.3771")[Compactifications and algebraic completions of limit groups]. _J. Anal. Math._ *112* (2010), 261–287.

#if sys.inputs.at("format", default: "pdf") == "pdf" { pagebreak(weak: true) }
= Appendix A. Reading digits in the Heisenberg group
#set par(spacing: 1.15em)

The Heisenberg group admits a direct alternative to (2). The position of a single break in a sequence of coordinates records a digit. Let $N=p^n$, $n>=1$, and take the elementary generators $a,b$ in positions $(1,2),(2,3)$ of $H_n=UT_3(ZZ slash N ZZ)$. Write
$ lambda=sum_(i>=1) e_i p^(i-1), quad 0<=e_i<p, quad e_1=1, quad g=[a,b]^lambda. $
In a fixed free group ring the only letter whose image varies is the one sent to $g$. Over an algebraically closed field of characteristic different from $p$, let $h$ run through the nontrivial $p$-th roots of unity. For $R,T,W$ in the left regular module put $v=(a-g)(a-h)R$ and impose
$ (b-1)W=0, quad (a-1)(a-g)(b-1)v=0, quad v-W=(a-1)T. $
The sum of the nullities over $h$ is
$ D_n(lambda)=(p-1)lr((5N^2-3-N-frac(p(N^2-1),p+1)-sum_(i=2)^n e_i p^(2i-1))). quad "(A.1)" $

_Proof._ Fix an eigenvalue $zeta$ of $[a,b]$ of order $t=p^i$ and put $m=N/t$. On a simple module the matrices $A,B$ of $a,b$ satisfy $A B=zeta B A$, $A^t=U I$, $B^t=V I$. The first $t$ translates of an $A$-eigenvector under $B$ have distinct eigenvalues and span the module. Conversely, for each pair of $m$-th roots $U,V$, choose a $t$-th root of $U$ as initial eigenvalue and let $B$ shift the basis with final multiplier $V$. Changing the root only shifts the starting line. Each module occurs $t$ times in the regular representation.

For $t=1$ we have $g=1$. If $A=1$, then $W=0$ and $R,T$ are free. Otherwise $T$ is determined, $W$ is free exactly when $B=1$, and $R$ is free exactly when $B=1$ or $A=h$. This gives $2N+(N-1)+(2N-2)=5N-3$ per $h$.

Suppose $t>1$. If $U!=1$, then $A-I,A-g,A-h$ are invertible. Thus $v,W$ range independently over $ker(B-I)$ and determine $R,T$, giving nullity $2 bold(1)_(V=1)$.

For $U=1$ choose $A u_x=zeta^x u_x$ for $0<=x<t$, with $B$ shifting forward and $B u_(t-1)=V u_0$. Write $ell=lambda mod t$ with $1<=ell<t$ and $h=zeta^j$. The second equation makes consecutive coordinates of $v$ equal except at $0,ell$. The coordinates at $ell,j$ vanish by the definition of $v$. Hence $v$ vanishes on $[ell,t-1]$ and is constant on $[0,ell-1]$, with a nonzero constant possible only for $j>=ell$. The last equation requires $W_0=v_0$. If $V!=1$ this forces $v=W=0$, while for $V=1$ it determines the constant vector $W$. The lift $T$ contributes one dimension. The kernel for $R$ has dimension two unless $j=ell$, when it is a single eigenline. The nullity is therefore
$ 3-bold(1)_(j=ell)+bold(1)_(V=1) bold(1)_(j>=ell). $

The possible $j$ are $t/p,2t/p,...,(p-1)t/p$. For $i=1$ all satisfy $j>=ell=1$, with one equality. For $i>=2$, $0<ell-e_i t/p<t/p$, so exactly $p-1-e_i$ qualify and none equals $ell$. Summing over $U,V,h$ for this $zeta$ gives
$ (p-1)(5m-1)-m bold(1)_(i=1)-e_i bold(1)_(i>=2). $
Multiply by $t phi.alt(t)$ and sum over $i=1,...,n$. Adding the scalar contribution and using $sum_(i=1)^n p^i phi.alt(p^i)=p(N^2-1)/(p+1)$ gives (A.1). $square.stroked.tiny$

The companion matrix of $1+X+...+X^(p-1)$ has precisely the required eigenvalues, each once. Substituting it for $h$ therefore realizes $D_n$ by an integral system. Relative to $lambda=1$, its limiting nullity changes by $-(p-1)p^3 sum_(i>=2)e_i p^(2(i-2))$. Taking one copy with exponent $lambda$ and $p$ copies with an independent exponent interlaces their digits. Since $p-1$ is a unit, the range is a coset of $p^3 ZZ_p$. Filling the three low digits as in §4 and applying §§6–7 gives a one-relator realization of every common value.
