#show: paper.with(
  title: "p-Adic Approximation in Non-Normal Towers",
  abstract: "For compact p-adic analytic completions, Kionke’s approximation theorem for p-adic Betti numbers and torsion holds along arbitrary open subgroups tending to the identity. We give sharp congruences in terms of the power filtration of a uniform subgroup. In contrast, for a single finite aspherical two-complex and its full pro-p completion, the possible simultaneous limits of the second rational Betti number and the order of the prime-to-p torsion in first homology fill ℤₚ × (1 + pℤₚ). This holds even for towers in which every subgroup has index p in an open normal subgroup tending to the identity.",
  date: "2026-12-15",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let ord = math.op("ord")
#let tor = math.op("tors")

= 1. Approximation without normality

Let $X$ be a connected finite CW-complex and $phi: pi_1(X) -> G$ a dense homomorphism to a virtually pro-$p$ group. For an open subgroup $H$ write $X_H$ for the connected cover associated to $phi^(-1)(H)$. Put
$ b_j(H;k)=dim_k H^j(X_H;k), quad T_j(H)=|tor H^j(X_H;ZZ[1 slash p])|, $
where $k$ is $QQ$ or a finite field of characteristic different from $p$. Along any descending chain of open normal subgroups with trivial intersection these numbers converge in $ZZ_p$ to limits $beta_j(k)$ and $tau_j$ independent of the chain \[1, Theorem 1.1\].

Kionke \[1, §1.6.4\] asks for a $p$-adic analogue of the Farber condition permitting non-normal chains. For analytic groups it suffices that the subgroups eventually lie in every neighbourhood of the identity. This is automatic for descending chains with trivial intersection, by compactness.

*Theorem 1.* Suppose $G$ is compact $p$-adic analytic. Fix an open uniform pro-$p$ subgroup $U$ and put $U_d=U^(p^d)$. For every open $H subset.eq U_d$, $d>=0$,
$ v_p(T_j(H)-tau_j) &>= d+1, \
 v_p(b_j(H;QQ)-beta_j(QQ)) &>= d, \
 v_p(b_j(H;FF_ell)-beta_j(FF_ell)) &>= v_p(ord_(p^(d+1))(ell)), $
where $ell!=p$ is prime and $ord$ denotes multiplicative order. All three bounds are sharp already for $G=ZZ_p$.

The last bound tends to infinity for fixed $ell$, since the prime-to-$p$ part of the order divides $p-1$ and $ell$ has infinite order in $ZZ_p^times$. Extension of the coefficient field leaves ranks unchanged.

*Theorem 2.* For each prime $p$ there is a finite aspherical two-complex $X$ with residually $p$ fundamental group $Gamma$ such that, for the canonical embedding into its pro-$p$ completion, the normal limits are $(beta_2(QQ),tau_2)=(0,1)$. The set of limits of $(b_2(H_i;QQ),T_2(H_i))$ over descending chains of open subgroups with trivial intersection is exactly
$ ZZ_p times (1+p ZZ_p). $
Every pair is attained with $H_i$ non-normal of index $p$ in an open normal subgroup $N_i$ tending to the identity.

In particular, each nonidentity element eventually fixes no coset of $H_i$, since it eventually lies outside $N_i$. Even this strengthening of the usual Farber condition does not suffice.

= 2. A cyclic action at the last nontrivial level

For uniform $U$, every element of $U_i$ is a $p^i$-th power and $[U_i,U_j] subset.eq U_(i+j+1)$ by the lower $p$-series description \[2, Theorem 3.6\]. These properties hold at two as well.

*Lemma.* For any finite continuous $U$-set $Omega$ and $H subset.eq U_d$,
$ |Omega^H| equiv |Omega| mod p^(d+1). $

_Proof._ Work on a transitive orbit. Let $t$ be least such that $U_t$ acts trivially. If $t<=d$ every point is fixed by $H$. Otherwise take $g in U_(t-1)$ acting nontrivially. Its image is central of order $p$, hence has no fixed points. Write $g=x^(p^d)$ with $x in U_(t-1-d)$. Then $x$ commutes with $H$ in this action. Its image generates a cyclic group of order $p^(d+1)$ acting freely, since every nontrivial subgroup contains the image of $g$. It preserves $Omega^H$, proving the congruence. $square.stroked.tiny$

For a finite-dimensional representation $W$ factoring through a finite quotient of $U$, the same argument gives
$ dim W - dim W^H equiv 0 mod D, quad
 D=cases(phi.alt(p^(d+1)) & k=QQ, ord_(p^(d+1))(ell) & k=FF_ell). $
Indeed reduce by Maschke's theorem to a simple module, with $t>d$ as above. The kernel of $g-1$ is a proper submodule, hence zero. The operator $x$ preserves $W^H$, and $g-1$ remains invertible on $W slash W^H$. Every eigenvalue of $x$ on this quotient therefore has order $p^(d+1)$. The irreducible factors of the corresponding cyclotomic polynomial have degree $D$.

_Proof of Theorem 1._ For an open normal $J$ of $G$ contained in $H$, the covering $X_J -> X_H$ has deck group $H slash J$, a finite $p$-group. Transfer identifies cohomology downstairs with the invariants upstairs for either coefficient ring, since $p$ is invertible. Taking torsion commutes with invariants. Apply the lemma to the finite torsion subgroup upstairs and the dimension congruence to cohomology over $k$, restricting the deck action of $G slash J$ to $U$. Let $J$ decrease to the identity along a normal chain. $square.stroked.tiny$

== Sharpness

For rational coefficients take a torus wedged with a circle and map to $ZZ_p$ by the circle alone. The cover at depth $d$ contains $p^d$ tori, each contributing one to $b_2$, whose limit is zero.

For $FF_ell$ and a given $d$, lift the companion matrix of one irreducible factor of the $p^(d+1)$-st cyclotomic polynomial modulo $ell$ to an integral matrix. Realize it on the second homology of a bouquet of two-spheres by a self-map. Take its mapping torus with the projection onto $ZZ subset ZZ_p$. By the Wang sequence the second Betti number at depth $n$ is the nullity of the $p^n$-th power of the matrix minus the identity. It vanishes at $d$ and equals the factor degree at every greater depth.

For torsion take the mapping torus of the circle map of degree $A$, with the same projection. Suppose $c=v_p(A-1)>=1$, with $c>=2$ at two. Abelianization and lifting the exponent give
$ T_2(U_n)=t_n(A):=(A^(p^n)-1)/p^(n+c), quad
 t_(n+1)(A)/t_n(A)=((1+z)^p-1)/(p z), quad z=A^(p^n)-1. $
Here $T_2$ is the order of the prime-to-$p$ torsion in first integral homology by universal coefficients. Take $A=1+p$ for odd $p$ and $A=5$ at two. The ratio minus one has valuation $n+1$. At two it is $z/2$. For odd $p$ the linear term $(p-1)z/2$ dominates except at $p=3,n=0$, when the difference is $3+3=6$. Since the $t_n$ are units, successive differences have strictly increasing valuations, giving $v_p(t_d-tau_2)=d+1$.

= 3. A condition on transitive actions

Let $G$ be finitely generated and virtually pro-$p$. A discrete $G$-set $Omega$ is admissible if stabilizers are open and $Omega^H$ is finite for every open $H$. Its $p$-adic cardinality is the sum of its orbit sizes in $ZZ_p$ \[1, §4\]. Indeed only finitely many orbits have bounded size by finite generation and admissibility, and the prime-to-$p$ parts of their sizes are bounded by the index of an open normal pro-$p$ subgroup.

*Proposition.* For a sequence of open subgroups $H_i$, convergence of $|Omega^(H_i)|$ to the $p$-adic cardinality for every admissible $Omega$ is equivalent to the following condition. For each $m$ and all sufficiently large $i$,
$ |(G slash L)^(H_i)| equiv [G:L] mod p^m quad "for every open" L subset.eq G. quad "(1)" $
This condition suffices for approximation of both topological invariants.

_Proof._ Sum (1) over the orbits for sufficiency. Conversely, testing $G slash N$ for open normal $N$ shows $H_i -> 1$, since either all cosets or none are fixed. If (1) fails for some $m$, choose successive failures $(i_j,L_j)$ with strictly increasing indices $[G:L_j]$ divisible by $p^m$ and larger than every preceding $[G:H_(i_h)]$. Require also that $H_(i_j)$ fix each earlier action pointwise. This is possible since every bounded collection of indices yields only finitely many actions up to isomorphism, eventually fixed pointwise.

The disjoint union of the $G slash L_j$ is admissible, since an orbit with an $H$-fixed point has size at most $[G:H]$. At $i_j$ all later orbits have no fixed points and contribute zero modulo $p^m$ to the cardinality. The discrepancy on orbit $j$ contradicts convergence.

Finally (1) itself implies $H_i -> 1$, so eventually $H_i$ is pro-$p$. As in §2 use transfer from a normal cover inside $H_i$. Condition (1) applies to any finite action, in particular to torsion and to the underlying set of a cohomology space over $FF_ell$. Thus the difference of the two Betti numbers is divisible by $ord_(p^m)(ell)$. For rational Betti numbers choose a prime avoiding the finitely many exceptional characteristics of both covers, congruent to $1+p$ modulo $p^2$ for odd $p$ or to $5$ modulo eight for $p=2$, by Dirichlet's theorem. The order has valuation at least $m-2$ by lifting the exponent. Uniformity in $L$ allows the prime to depend on the covers. Passing to normal limits proves the assertion. $square.stroked.tiny$

= 4. Prescribing two limits in one tower

_Proof of Theorem 2._ Take the wedge of a torus and the mapping tori of §2 for the following degrees:
$ A=1+p^2(1+p) quad (p " odd"), quad A=49,81 quad (p=2). $
The limiting units $u_A=lim_n t_n(A)$ generate a dense subgroup of $1+p ZZ_p$. Indeed the ratio in §2 is one modulo $p^2$ for the odd choice and one modulo eight for both choices at two. Thus $u_A equiv 1+p mod p^2$ for odd $p$, while at two the residues are $3,5$ modulo eight. Lifting the exponent proves density, since the unit congruent to five generates $1+4 ZZ_2$ topologically.

Each mapping torus is aspherical by its infinite cyclic cover, a telescope of circles. Its group
$ B_A=⟨ x,t | t x t^(-1)=x^A ⟩ ≃ ZZ[1 slash A] ⋊ ZZ $
embeds in $ZZ_p ⋊ ZZ_p$ with action by $A^z$ for $z in ZZ_p$, hence is residually $p$. The wedge is aspherical and its fundamental group is residually $p$ by Gruenberg \[3\]. Let $G$ be its pro-$p$ completion.

For a subgroup of $p$-power index in $B_A$ projecting to $p^k ZZ$, its intersection with $ZZ[1 slash A]$ is $p^h ZZ[1 slash A]$ for some $h$, since the intersection has $p$-power index, say $p^h$, and the quotient by multiples of $p^h$ is cyclic of that order. Lifting a generator of the projection splits the extension, with action by $A^(p^k)$. The abelianization is therefore $ZZ ⊕ ZZ slash (A^(p^k)-1)ZZ$. The corresponding cover has second rational Betti number zero by Euler characteristic and contributes $t_k(A)$ to the torsion order.

For normal open $N$ there are $m_B=[G:N overline(B)]$ components above a wedge factor with group $B$, all isomorphic. These counts tend to infinity through powers of $p$, since a different factor surjects onto $ZZ$ and hence gives a dense map to $ZZ_p$ killing $B$. For a mapping torus, $k$ also tends to infinity by its own stable-letter projection. The cover is a graph of spaces with the components as vertex spaces and trivial edge groups. Their second Betti numbers add and their first homology torsion orders multiply. Thus the rational second Betti number is the torus count, tending to zero in $ZZ_p$. Each torsion contribution $t_k(A)^(m_(B_A))$ tends to one since $t_k(A)$ tends to a principal unit.

Fix $i>=1$. Choose $N_i$ open normal inside $H_(i-1)$, starting with $H_0=G$, and inside the $i$-th member of a descending neighbourhood base. Take it small enough that every $m_B>p^i$ and both $t_k(A),t_(k+1)(A)$ agree with $u_A$ modulo $p^i$. On $r_B$ of the components of each type choose a character onto $ZZ slash p ZZ$, using the stable-letter projection divided by $p^k$ for mapping tori. Use zero on the others. These choices extend independently by the free product decomposition of the covering group.

The character extends continuously to $N_i$. Indeed its kernel in the discrete covering group has index $p$ there. Its core in $Gamma$ still has $p$-power index, since the finitely many conjugates are normal of index $p$ in that same normal covering group. The resulting kernel $H_i$ in $N_i$ defines a cyclic cover of degree $p$. A component with zero character splits into $p$ copies, while a nonzero character gives one connected lift and increases $k$ by one for a mapping torus. Thus the new counts and torsion contributions are
$ e_B=p m_B-(p-1)r_B, quad
 t_k(A)^(p(m_B-r_B)) t_(k+1)(A)^(r_B) equiv u_A^(e_B) mod p^i. $
Taking $1<=r_B<=p^i$ gives every residue of $e_B$ modulo $p^i$. Both kinds of lifts occur, so $H_i$ is not normal in $G$. Choose the torus count and the unit exponents independently to attain the desired pair modulo $p^i$, since principal units raised to $p^i$ are one at this precision. This works even for targets varying with $i$.

Conversely, for any open $H$ transfer from a deeper normal cover gives $T_2(H) equiv 1 mod p$ by counting orbits of a finite $p$-group on the torsion upstairs and using the normal limit. This proves exactness. $square.stroked.tiny$

= References

\[1\] S. Kionke. #link("https://doi.org/10.1112/jlms.12326")[On $p$-adic limits of topological invariants]. _J. Lond. Math. Soc._ *102* (2020), 498–534.

\[2\] J. D. Dixon, M. P. F. du Sautoy, A. Mann and D. Segal. _Analytic pro-$p$ groups_. 2nd ed., Cambridge University Press, 1999.

\[3\] K. W. Gruenberg. Residual properties of infinite soluble groups. _Proc. London Math. Soc._ (3) *7* (1957), 29–62.
