#show: paper.with(
  title: "Coloring Equivalence of Finite Alexander Quandles and a Counterexample to the Duality Conjecture",
  abstract: "Two finite connected Alexander quandles A and B give the same number of colorings of every knot if and only if A ⊕ A† and B ⊕ B† are isomorphic as Alexander modules, where † denotes Pontryagin duality with the inverse action. We give a quandle of order 81 and a knot of genus three for which the quandle and its dual give different counts, disproving a conjecture of Clark, Elhamdadi, Saito and Yeatman. No smaller connected Alexander quandle has this property.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let col = math.op("Col")
#let hom = math.op("Hom")
#let inj = math.op("Inj")
#let verifier = {
  let file = "verify_alexander_colorings.py"
  let path = "/ai-math/checks/" + file
  if sys.inputs.at("format", default: "pdf") == "html" {
    html.elem("a", attrs: (href: path, download: file))[Download the Python verifier]
  } else {
    link("https://lucablanchi.it" + path)[Python verifier]
  }
}

= 1. Coloring equivalence

An Alexander quandle is an abelian group $A$ with an automorphism $T$ and operation $x ast y=T x+(1-T)y$. We take $A$ finite. Connectedness is equivalent to invertibility of $1-T$, which we assume throughout. We regard $A$ as a module over $Lambda=ZZ[t,t^(-1)]$ with $t$ acting by $T$. In the connected case quandle isomorphism is equivalent to module isomorphism [1].

Write $A approx B$ if $col_A (K)=col_B (K)$ for every oriented knot $K$, where $col_A (K)$ counts colorings by $A$. The dual quandle $A^*$ has action $T^(-1)$. Coloring by $A^*$ amounts to coloring the mirror image by $A$. Clark, Elhamdadi, Saito and Yeatman [2, Conjecture 5.2] conjectured that $A approx A^*$ and proved this for simple Alexander quandles of prime power order and their products.

A different duality governs coloring equivalence. Put $A^∨=hom_ZZ (A,QQ slash ZZ)$ with $t$ acting by $chi arrow.r.bar chi compose T$, and put $A^†=(A^*)^∨$.

*Theorem 1.* For finite connected Alexander quandles,
$ A approx B quad <==> quad A ⊕ A^† ≃ B ⊕ B^† quad "as" Lambda"-modules." $

*Theorem 2.* The least order of a finite connected Alexander quandle $A$ with $A ≉ A^*$ is $81$. A knot of genus three suffices at this order.

The transpose in a Seifert presentation accounts for the adjoint in Theorem 1. Conversely, by varying just one block of a Seifert matrix we can count homomorphisms from every finite module into $A ⊕ A^†$.

= 2. Recovering the module

Set $r=(1-t)^(-1)$ on the modules under consideration. Both $r$ and $1-r$ act invertibly, and $t=1-r^(-1)$, so the $ZZ[r]$-module structure determines the $Lambda$-module. On $A^*$ the action of $r$ becomes $1-r$, and on $A^∨$ it becomes the adjoint action.

For a polynomial matrix $P$ over $ZZ[r]$ let $k_A (P)$ denote the size of its kernel on column vectors over $A$. For square $P$ the kernel and cokernel have the same order. Dualizing the cokernel gives
$ k_A (P)= k_(A^∨) (P^⊤). quad "(1)" $

Let $V$ be a Seifert matrix for $K$, with the convention that the rows of $t V-V^⊤$ present the first homology of the infinite cyclic cover. The Alexander coloring module is obtained by applying $hom_Lambda (-,A)$ to the diagram module [3, Corollary 6]. For a knot the latter splits as the first homology of the cover plus one free summand. Indeed, the cellular boundary in degree one has image $(t-1)Lambda ≃ Lambda$, so the sequence from the cokernel of the second boundary onto this image splits. Multiplying the presentation by $-r$ gives
$ col_A (K)=abs(A) k_A (P_V), quad P_V (r)=V-r(V-V^⊤). quad "(2)" $
Since $P_V (1-r)=P_V (r)^⊤$, (1) gives $k_A (P_V)=k_(A^†) (P_V)$. Thus $col_(A ⊕ A^†) (K)=col_A (K)^2$, proving sufficiency.

For necessity take any integral $n times n$ matrix $X$. The matrix
$ V_X=mat(0,X; X^⊤-I,0) quad "gives" quad
 P_(V_X) (r)=mat(0,X-r I;X^⊤-(1-r)I,0). $
As $det(V_X-V_X^⊤)=1$, it is a Seifert matrix of a knot $K_X$ [4, Introduction]. By (1) and (2),
$ frac(col_A (K_X),abs(A))=k_(A ⊕ A^†) (X-r I). quad "(3)" $

Suppose $A approx B$. The unknot gives $abs(A)=abs(B)$. Hence $C=A ⊕ A^†$ and $E=B ⊕ B^†$ have the same order and the same kernel counts for every $X-r I$.

Let $H(r)$ be a square polynomial matrix. Choose $m$ such that $r^m$ acts as the identity on both modules. Adding $r^j (r^m-1)I$ for large $j$ gives a monic matrix polynomial $L(r)=r^d I+sum_(i=0)^(d-1) r^i L_i$ with the same action as $H$. Its integral block companion matrix
$ X_L=mat(0,I,,;dots.v,,dots.down,;0,,,I;-L_0,-L_1,dots.c,-L_(d-1)) $
satisfies $op("ker")(X_L-r I) ≃ op("ker") L(r)$ on either module. The first $d-1$ block rows force the coordinates to be $y,r y,dots,r^(d-1)y$ and the last imposes $L(r)y=0$. Thus $k_C (H)=k_E (H)$. Padding by zero rows or columns extends this to rectangular matrices, since a zero column multiplies both counts by the same factor.

Every finite $ZZ[r]$-module $F$ is finitely presented. Applying the kernel equality to a presentation gives $abs(hom(F,C))=abs(hom(F,E))$. Grouping homomorphisms by their kernels gives
$ abs(hom(F,C))=sum_(U lt.eq F) abs(inj(F slash U,C)), $
where $U$ runs over submodules. Induction on $abs(F)$ gives equality of the injection counts as well. Taking $F=C$ gives an injection into $E$, necessarily an isomorphism. This proves Theorem 1. $square.stroked.tiny$

By Krull–Schmidt, coloring equivalence is determined exactly by the total multiplicity of the indecomposable summands in each orbit of $†$. In particular, if $A$ is indecomposable as a module, then $A approx A^*$ precisely when $A ≃ A^*$ or $A ≃ A^∨$.

= 3. A quandle of order 81

On $A=ZZ slash 27 ⊕ ZZ slash 3$ put $S(a,b)=(9b,0)$ and let $r$ act by $R=2I+S$. Since $S^2=0$, both $R$ and $I-R$ are invertible. Take $T=I-R^(-1)$ and use the knot $K_X$ of §2 with
$ X=2I+N, quad N=mat(0,1,0;0,0,3;0,0,0). $
Put $D=3I+S$. The two blocks for $A$ are $N-S I$ and $N^⊤+D I$. For $A^*$ they are $N+D I$ and $N^⊤-S I$.

Write $x_i=(a_i,b_i)$. The equations for $N-S I$ give $x_2=S x_1$, $3x_3=0$ and $S x_3=0$, leaving $x_1$ arbitrary and three choices for $x_3$. For $N^⊤-S I$ they give $x_1=S x_2$ and $S x_3=3x_2$, or $a_2 equiv 3 b_3 mod 9$. Thus
$ k_A (N-S I)=3^5, quad k_A (N^⊤-S I)=3^6. $

Now $D(a,b)=(3a+9b,0)$ and $D^2 (a,b)=(9a,0)$. For $N+D I$ the equations are $x_2=-D x_1$, $3x_3=D^2 x_1$ and $D x_3=0$. They give $a_3 equiv 3a_1 mod 9$ and $b_3 equiv -a_1 mod 3$, hence three choices of $x_3$ for each $x_1$. For $N^⊤+D I$ we have $x_1=-D x_2$, $D^2 x_2=0$ and $D x_3=-3x_2$. There are $27$ choices of $x_2$ and nine of $x_3$ for each. Both kernels have order $3^5$. Consequently
$ col_A (K_X)=3^14, quad col_(A^*) (K_X)=3^15. $
The realizing surface has genus three. Since $V_X$ is nonsingular, $det(t V_X-V_X^⊤)$ has breadth six, so the knot has genus exactly three.

= 4. Minimality

Coloring counts multiply under direct sums. By primary decomposition it suffices to show that each admissible primary summand of order less than $81$ is isomorphic to its adjoint $A^∨$ or to $A^*$. Either suffices by Theorem 1.

Cyclic groups are self-adjoint under the usual product pairing. For elementary abelian groups use similarity to the transpose over a field. For odd primes the only remaining possibility is $ZZ slash 9 ⊕ ZZ slash 3$.

For $p=2$ write $A=⨁_j (ZZ slash 2^j)^(m_j)$. On $A slash 2A$ the matrix of $R$ is block triangular, since maps from shorter cyclic factors to longer ones have even image. Neither zero nor one is an eigenvalue of any diagonal block. Thus each nonzero $m_j$ is at least two. The only mixed case is $(ZZ slash 4)^2 ⊕ (ZZ slash 2)^2$.

In the remaining homocyclic cases the rank is two or three. The characteristic polynomial modulo two has no linear factor and is therefore irreducible. A cyclic basis modulo two lifts to a basis over $ZZ slash 2^j$. Identifying $A$ with $(ZZ slash 2^j)[z] slash (h)$ for the monic characteristic polynomial $h$ of $R$, pair two elements by the coefficient of $z^(deg h-1)$ in their product, divided by $2^j$ modulo one. The pairing is perfect by its unit anti-diagonal before division, and multiplication by $z$ is self-adjoint.

*The mixed cases.* For order $27$ put $O=ZZ slash 9$ and $alpha=2$. For order $64$ put
$ O=(ZZ slash 4)[zeta] slash (zeta^2+zeta+1), quad alpha=zeta. $
To see why this ring acts, note that both diagonal blocks modulo two have order three. Hence $(R^3-I)^2=0$ modulo two and $R^6-I$ maps $A$ into $2A$. Writing $J=R^6-I$, we have $2J=J^2=0$, so $R^12=I$. Put $U=R^4$. Then $U^3=I$ and $U-I$ is invertible since $U$ has the same diagonal blocks as $R$ modulo two, whence $U^2+U+I=0$. Let $zeta$ act by $U$. This makes $R$ linear over $O$.

In both cases let $k=O slash p O$. We have $A ≃ O ⊕ k$ over $O$. Indeed, $p A$ and $A[p] slash p A$ each have dimension one over $k$. Choose $e$ with $p e != 0$ and $f in A[p]$ outside $p A$. Then $O e ≃ O$, its elements killed by $p$ form $p A$, and $k f$ is a complement. On both one-dimensional spaces $R$ acts by the residue of $alpha$, since for $p=2$ its fourth power acts by $zeta$ and fourth powers fix $bb(F)_4$, while for $p=3$ the only allowed residue is two. Thus
$ R=mat(alpha+p a,p b;c,alpha_0), quad a,b,c in k, $
where $alpha_0$ denotes the residue and multiplication by $p$ uses any lift.

Pair $(x,y)$ with $(x',y')$ by applying $ell: O -> ZZ slash p^2$ to $x x'+p y y'$ and dividing by $p^2$ modulo one. Take $ell$ to be the identity for $p=3$ and the coefficient of $zeta$ for $p=2$. The latter product pairing has matrix $mat(0,1;1,-1)$ in the basis $1,zeta$, hence is perfect, also after reduction. The adjoint interchanges $b,c$. If both vanish or both are nonzero, a diagonal change of basis suffices to identify $R$ with its adjoint.

If exactly one is nonzero, scale it to one by a diagonal change of basis. For $b != 0$ conjugating by a lower shear with entry $u in k$ changes $a$ to $a-b u$. For $c != 0$ an upper shear with entry $p u$ changes $a$ to $a+u c$. All other entries stay fixed. Thus only the diagonal residue and the position of the nonzero entry matter. For $p=3$, $I-R$ has the same residue and pattern. For $p=2$, apply the ring automorphism $zeta arrow.r.bar zeta^2$ to both coordinates of $O ⊕ k$. This additive change of basis conjugates $I-R$ to a matrix with the original residue, since $1-zeta^2=zeta$ modulo two. Hence $A ≃ A^*$ in both cases. $square.stroked.tiny$

#verifier. It computes the counts from $t V_X-V_X^⊤$ and checks every admissible operator on the two mixed groups using only the standard library.

= References

\[1\] S. Nelson. #link("https://arxiv.org/abs/math/0202281")[Classification of finite Alexander quandles]. _Topology Proc._ *27* (2003), 245–258.

\[2\] W. E. Clark, M. Elhamdadi, M. Saito and T. Yeatman. #link("https://doi.org/10.1142/S0218216514500357")[Quandle colorings of knots and applications]. _J. Knot Theory Ramifications_ *23* (2014), 1450035.

\[3\] L. Traldi. #link("https://doi.org/10.1142/S0218216518500761")[Multivariate Alexander colorings]. _J. Knot Theory Ramifications_ *27* (2018), 1850076.

\[4\] S. Friedl. #link("https://doi.org/10.1142/S0218216509007622")[Realizations of Seifert matrices by hyperbolic knots]. _J. Knot Theory Ramifications_ *18* (2009), 1471–1474.
