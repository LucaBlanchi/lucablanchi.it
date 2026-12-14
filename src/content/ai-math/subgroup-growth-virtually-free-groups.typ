#show: paper.with(
  title: "Non-Holonomicity of Subgroup Growth in Virtually Free Groups",
  abstract: "Let G be a finitely generated virtually free group that is not virtually cyclic. The ordinary generating series counting subgroups of G by index is not D-finite, even when subgroups are counted up to conjugacy. Both conclusions hold also for free subgroups. This answers two questions of Ciobanu and Kolpakov on hypermaps. To count conjugacy classes we separate automorphisms of transitive actions by order. Those of sufficiently large order contribute a series of strictly smaller Gevrey order.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let gev = math.cal("G")
#let aut = math.op("Aut")
#let epi = math.op("Epi")
#let ord = math.op("ord")
#let cyc = math.upright("C")

= 1. Introduction

Write $s_n (G)$ for the number of subgroups of index $n$ in $G$ and $c_n (G)$ for the number of their conjugacy classes. A superscript $f$ restricts either count to free subgroups. A series is _D-finite_ if it satisfies a nonzero homogeneous linear differential equation over $CC(z)$.

*Theorem 1.* If $G$ is finitely generated and virtually free but not virtually cyclic, none of the sequences $s_n (G), c_n (G), s_n^f (G), c_n^f (G)$ satisfies a nontrivial linear recurrence with polynomial coefficients. Equivalently, none of their ordinary generating series is D-finite.

For $G=cyc_p ast cyc_q$, with $p,q >= 2$ and $p q >= 6$, Ciobanu and Kolpakov [1] identified the two free-subgroup series with those of rooted and unrooted $(p,q)$-hypermaps. They proved non-holonomicity in the rooted cases governed by a classical Riccati equation. Theorem 1 extends this to the higher Riccati equations [1, Question 5.6]. It also answers Question 6.8 on transcendence of the unrooted series. Transcendence alone follows from the zero radius of convergence (§4), whereas D-finite series can have factorial growth. The question of differential algebraicity [1, Question 6.9] remains open here. The rooted connected paving series of Bottinelli, Ciobanu and Kolpakov [2] is another special case.

The exponential generating series for labelled actions is D-finite. Its logarithm counts transitive actions with weight the reciprocal of the automorphism group order. To remove this weight we count actions with a distinguished automorphism and separate the contributions by order.

= 2. Logarithms and Gevrey order

For $sigma >= 0$ let $gev_sigma$ consist of the series $sum_n f_n z^n$ satisfying $abs(f_n) <= A B^n (n!)^sigma$ for some $A,B>0$. Write $K_sigma$ for its fraction field.

*Lemma 2.* Let $P in 1+z CC[[z]]$ be D-finite with $P in.not gev_sigma$. If $E in gev_sigma$, then $log P + E$ satisfies no nonzero homogeneous linear differential equation over $K_sigma$.

_Proof._ The ring $gev_sigma$ is closed under differentiation, integration and analytic composition at the constant terms. For composition, subtract the constant terms and majorize each input coefficient of degree $n$ after division by $(n!)^sigma$. The resulting majorants converge, and their composition with the absolute Taylor series majorizes the normalized output since $product_i n_i ! <= (sum_i n_i)!$. In particular units have Gevrey inverses. Division by $z$ preserves the bound when the constant term vanishes, so $K_sigma=gev_sigma [z^(-1)]$ is a differential field.

We claim that any $y in CC[[z]]$ algebraic over $K_sigma$ belongs to $gev_sigma$. Take a polynomial $Q(Y)$ over $gev_sigma$ with $Q(y)=0$ and $Q'(y) != 0$, using separability. Set $t=ord_z Q'(y)$ and write $y=y_0+z^N v$ with $N>t$ and $deg y_0<N$. The polynomial $z^(-N-t) Q(y_0+z^N V)$ has Gevrey coefficients. Indeed $Q(y_0)$ vanishes to order at least $N+t$ by expansion at $y$, $Q'(y_0)$ has order $t$, and terms of degree at least two carry $z^(2N)$ before division. Modulo $z$ the resulting equation is linear with nonzero slope. By the analytic implicit function theorem its root $v$ is an analytic function of the coefficient series near their constant terms. This proves the claim.

If $log P+E$ satisfied such an equation, its derivatives would span a finite-dimensional space over $K_sigma$. The same would hold for $u=P'/P$, since $E' in K_sigma$. Both $P$ and $u$ would then satisfy linear differential equations over $K_sigma$. By Singer [3, p. 762, following Proposition 5], $u$ is algebraic over $K_sigma$. Indeed $K_sigma$ and $CC((z))$ have the same constants $CC$. Hence $u in gev_sigma$ by the claim, and integration followed by exponentiation gives $P in gev_sigma$, a contradiction. $square.stroked.tiny$

= 3. Permutation actions

Let $cal(F)$ be the family of all finite-index subgroups or of the free ones. Call a finite $G$-set admissible if all point stabilizers belong to the chosen family. For $d >= 1$ let $h_(d,n)$ count actions of $G times cyc_d$ on $n$ labelled points whose restriction to $G$ is admissible and whose restriction to $cyc_d$ is free. Put $F_d (z)=sum_(n>=0) h_(d,n) z^n slash n!$.

*Lemma 3.* Each $F_d$ is D-finite.

_Proof._ Write $G$ as the fundamental group of a finite connected graph of finite groups. Taking the direct product of each vertex and edge group with $cyc_d$, with identity maps on that factor, gives a graph of groups for $G times cyc_d$. We use the enumeration by vertex action types of Schlage-Puchta [4, §2].

In the free-subgroup case the original vertex groups must act freely. This is equivalent to admissibility because finite vertex stabilizers intersect a free subgroup trivially, and a subgroup acting freely on the Bass–Serre tree is free. Freeness on $cyc_d$ can also be tested at each vertex. Thus at each vertex we have a finite list of allowed transitive types.

For a finite group $L$, an $L$-set with $m_T$ orbits of each transitive type $T$ has automorphism group of order $product_T m_T ! a_T^(m_T)$, where $a_T=abs(aut_L (T))$. Fix vertex actions up to isomorphism, all of size $n$, whose restrictions agree up to isomorphism at the two ends of each edge. Write $A_v,A_e$ for the vertex and edge automorphism orders. The contribution to $h_(d,n) slash n!$ is
$ frac(product_e A_e,product_v A_v), quad "(1)" $
with each unoriented edge counted once. There are $n! slash A_v$ choices at a root. Along a spanning tree the number of choices at a new vertex inducing the prescribed labelled edge action is $A_e slash A_v$, by orbit-stabilizer. Each remaining stable letter has $A_e$ choices of intertwining bijection.

We realize the sum of (1) as a diagonal. Give each vertex a variable $x_v$. For each edge $e$ and transitive edge type $U$, introduce three variables $u_(e U),v_(e U),w_(e U)$. The first two mark the two ends separately, even for a loop. For an allowed type $T$ at vertex $v$, form a monomial $M_(v T)$ starting with $x_v^(abs(T))$. At every incident end include its marker for each $U$ raised to the multiplicity of $U$ in the restriction of $T$ to that edge.

Take the product of the following factors, one per vertex type and one per edge type respectively, suppressing the edge subscripts on $u,v,w$:
$ exp(M_(v T) slash a_T), quad
  frac(sum_(m>=0) m! a_U^m w^m,1-u v w). $
Extract the coefficient with every exponent equal to $n$. The vertex factors enforce the sizes and contribute $1 slash product_v A_v$. For a term $w^m (u v w)^j$ of an edge factor we need $m+j=n$, forcing both vertex restrictions to supply exactly $m$ copies of $U$. Conversely every compatible multiplicity has $m <= n$ and determines $j$ uniquely. The weight $m! a_U^m$ thus gives precisely the required edge factor.

The product is D-finite in all its variables. The exponential factors have polynomial logarithmic derivatives, and the univariate factorial series has a first-order coefficient recurrence. Lipshitz’s diagonal theorem [5] now gives the result. $square.stroked.tiny$

= 4. Transitive actions and conjugacy classes

Write $a_n,b_n$ for the subgroup and conjugacy-class counts in $cal(F)$, with ordinary series $S,C$. For a transitive admissible $G$-set $X$ put $A(X)=aut_G (X)$ and define
$ B_d (z)=sum_([X]) frac(abs(\{tau in A(X): ord(tau)=d\}),abs(A(X))) z^abs(X). $
An equivariant automorphism fixing one point fixes them all. Thus $A(X)$ acts freely, so $d$ divides $abs(X)$ whenever the numerator is nonzero. Each $X$ gives $abs(X) slash abs(A(X))$ distinct point stabilizers. Hence
$ C=sum_(d>=1) B_d, quad S=z B'_1. quad "(2)" $

The exponential formula for labelled actions gives
$ log F_d (z)=sum_(j divides d) frac(1,j) B_(d slash j) (z^j). quad "(3)" $
Indeed, in a transitive $(G times cyc_d)$-set the cyclic factor permutes the $G$-orbits transitively. Their number $j$ divides $d$. On one orbit $X$ the $j$th power of a fixed generator acts as some $tau in A(X)$ of order $d slash j$, since $cyc_d$ acts freely. Conversely take $j$ copies of $X$ and cycle them, applying $tau$ on the last step. This recovers the action up to isomorphism, and $tau$ is determined up to conjugacy in $A(X)$. An automorphism can send the first copy to any of the $j$ copies and there choose any element of the centralizer of $tau$. Its values elsewhere are then forced. Summing reciprocal automorphism orders over conjugacy classes of $tau$ gives (3).

Let $r$ be the size of a finite generating set of $G$. Choose a free subgroup of index $k$ and rank $q>=2$. Then
$ a_n <= n (n!)^(r-1), quad a_(k m) >= (m!)^(q-1). $
For the first bound there are at most $(n!)^r$ transitive actions, with $(n-1)!$ for each stabilizer of point one. For the second, send the first free generator to an $m$-cycle and the rest to arbitrary permutations. All resulting subgroups are free. Since $a_n slash n <= b_n <= a_n$, both series have radius zero and are transcendental. Put
$ mu=op("lim sup", limits: #true)_(n -> infinity) frac(log(1+a_n),n log n), quad 0 < (q-1) slash k <= mu <= r-1. $
For $eta>mu$ all $B_d$ belong to $gev_eta$ by coefficientwise comparison with $S$. On the other hand $B_1=log F_1$ and $[z^n] F_1 >= a_n slash n$, so $F_1 in.not gev_sigma$ for $sigma<mu$. If $S=z (log F_1)'$ were D-finite, so would be its integral after division by $z$, contrary to Lemma 2 with $sigma=0$.

For the conjugacy classes we use Mednykh’s formula [6, Theorem 1], keeping track of the kernel in the free-subgroup case. For $n=m d$,
$ [z^n] B_d=frac(1,n) sum_([G:K]=m) abs(epi_(cal(F)) (K,cyc_d)), quad "(4)" $
where we count only epimorphisms with kernel in $cal(F)$. Indeed each actual subgroup $H$ of index $n$ contributes the elements of order $d$ in $N_G (H) slash H$. Such an element specifies the inverse image $K$ of its cyclic subgroup and the isomorphism $K slash H -> cyc_d$ sending it to a fixed generator. This is reversible. Each class contributes $n slash abs(A(X))$ actual subgroups, proving (4).

By Schreier’s bound $K$ has at most $1+(r-1)m$ generators. Applying the upper bound for all index-$m$ subgroups gives
$ [z^n] B_d <= frac(m(m!)^(r-1) d^(1+(r-1)m),n)
 <= n^((r-1)n slash d). $
Consequently $sum_(d>D) B_d in gev_((r-1) slash (D+1))$ by Stirling’s formula, since at most $n$ terms contribute in degree $n$.

Finally sum (3) for $d<=D$. By (2),
$ C=log P_D+E_D, quad P_D=product_(d=1)^D F_d, $
$ E_D=sum_(d>D) B_d - sum_(d<=D) sum_(j divides d, j>1) frac(1,j) B_(d slash j) (z^j). $
Choose $mu<eta<2mu$ and $D$ so large that $(r-1) slash (D+1)<mu$. Substitution of $z^j$ takes $gev_eta$ into $gev_(eta slash j)$ since $(m!)^j <= (j m)!$. Thus $E_D in gev_sigma$ for $sigma=max(eta slash 2,(r-1) slash (D+1))<mu$. By Lemma 3 the product $P_D$ is D-finite. Its coefficients dominate those of $F_1$ since all factors have nonnegative coefficients and constant term one. Hence $P_D in.not gev_sigma$, and Lemma 2 excludes D-finiteness of $C$. $square.stroked.tiny$

= References

\[1\] L. Ciobanu and A. Kolpakov. #link("https://doi.org/10.1016/j.disc.2019.01.014")[Free subgroups of free products and combinatorial hypermaps]. _Discrete Math._ *342* (2019), 1415–1433.

\[2\] R. Bottinelli, L. Ciobanu and A. Kolpakov. #link("https://doi.org/10.1007/s00229-021-01321-7")[Three-dimensional maps and subgroup growth]. _Manuscripta Math._ *168* (2022), 549–570.

\[3\] M. F. Singer. #link("https://singer.math.ncsu.edu/papers/alg_rel_tams.pdf#page=11")[Algebraic relations among solutions of linear differential equations]. _Trans. Amer. Math. Soc._ *295* (1986), 753–763.

\[4\] J.-C. Schlage-Puchta. #link("https://doi.org/10.1007/s11856-010-0044-7")[The subgroup growth spectrum of virtually free groups]. _Israel J. Math._ *177* (2010), 229–251.

\[5\] L. Lipshitz. #link("https://doi.org/10.1016/0021-8693(88)90166-4")[The diagonal of a D-finite power series is D-finite]. _J. Algebra_ *113* (1988), 373–378.

\[6\] A. Mednykh. #link("https://doi.org/10.1016/j.jalgebra.2008.06.006")[Counting conjugacy classes of subgroups in a finitely generated group]. _J. Algebra_ *320* (2008), 2209–2217.
