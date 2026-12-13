#show: paper.with(
  title: "Joint Distributions of Pairs of Words Do Not Determine a Finite Group",
  abstract: "For independent uniform elements x and y of a finite group, the joint distribution of x, y and xy determines the multiplication table. We show that even the joint distributions of all pairs of words evaluated on the same random inputs need not determine the group. We construct arbitrarily large families of non-isomorphic groups of class two and exponent p for which a single identification of the underlying sets preserves every such distribution. We give an explicit pair of order 3¹⁰.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let field = $bb(F)_p$
#let GL = math.op("GL")
#let verifier = {
  let file = "verify_word_pairs.py"
  let path = "/ai-math/checks/" + file
  if sys.inputs.at("format", default: "pdf") == "html" {
    html.elem("a", attrs: (href: path, download: file))[Download the Python verifier]
  } else {
    link("https://lucablanchi.it" + path)[Python verifier]
  }
}

= 1. How many words suffice?

Let $w_1,dots,w_k$ belong to the free group $F_s$. For a finite group $G$, write $mu_(bold(w),G)$ for the joint distribution of
$ (w_1(bold(g)),dots,w_k(bold(g))), $
where $bold(g)$ is uniform on $G^s$. Say that $G$ and $H$ have the same $k$-word distributions if there is a bijection $Phi:G -> H$ such that
$ (Phi^(times k))_* mu_(bold(w),G) = mu_(bold(w),H) $
for every $s gt.eq 1$ and every $bold(w) in F_s^k$. The same bijection must work for all words.

Cocke and Ho [1] asked how much of a finite group one can recover from the distributions of individual words. Levy [2] computed the fibre sizes of word maps on groups of class two and exponent $p$. Lewis and Wilson [3] constructed large families of non-isomorphic groups with identical character tables. For a different use of joint distributions, Singh [4] studies tuples in a free group by varying the finite target group.

Three words suffice to recover $G$. For independent uniform $x,y$, the support of the distribution of $(x,y,x y)$ is the graph of multiplication, so any bijection preserving it is an isomorphism. The following theorem shows that three is best possible.

*Theorem 1.* Fix an odd integer $n gt.eq 7$. As $p$ tends to infinity through odd primes, there are at least
$ (1-o(1)) p^((n^2-3n-16) slash 2) $
pairwise non-isomorphic groups of order $p^(n+3)$ with the same two-word distributions. Each has class two and exponent $p$, and its centre equals its derived subgroup and has order $p^3$.

The proof uses three-dimensional spaces of alternating forms. Each pair of independent forms spans a pencil of the same type. This accounts for pairs of words taking values in the centre. For the other pairs we must also match the radicals of all the forms by one permutation of the underlying vector space.

= 2. Pencils of alternating forms

Let $p$ be odd, $V=field^n$ with $n=2r+1 gt.eq 7$, and $W=field^3$. For an alternating map $beta: V times V -> W$ put $A_lambda=lambda compose beta$ for $lambda in W^*$. Let $K$ be an algebraic closure of $field$. We first consider maps satisfying
$ op("rank") A_lambda = n-1 quad "for every nonzero" lambda in W^* ⊗ K, quad "(1)" $
where the forms are extended to $K$.

*Lemma 2.* A proportion $1-O_n(p^(-1))$ of all alternating maps satisfies (1).

_Proof._ Put $N=binom(n,2)$. The locus of alternating forms of corank at least three has dimension $N-3$. Indeed, choosing a three-dimensional subspace of the radical and a form on the quotient gives
$ 3(n-3)+binom(n-3,2)=N-3 $
parameters, and the subspace is unique for forms of corank three.

For fixed $[lambda] in bb(P)(W^*)$ the evaluation $beta arrow.r.bar A_lambda$ is surjective. Thus the incidence variety of pairs $(beta,[lambda])$ with $op("rank") A_lambda lt.eq n-3$ has dimension $3N-3+2=3N-1$. Its projection to the space of maps is closed by projectivity. To see the point bound uniformly in $p$, form this projection over $ZZ[1/2]$ using the submaximal Pfaffians. Its closed image is proper on the generic fibre by the dimension count, so some nonzero integral polynomial vanishes on the image. For all sufficiently large $p$ its reduction is nonzero and has $O_n(p^(3N-1))$ zeros. $square.stroked.tiny$

*Lemma 3.* Let $A,B$ be alternating forms on $V$. If every combination $s A+t B$ with $(s,t) != (0,0)$ over the algebraic closure has corank one, the ordered pair is unique up to simultaneous congruence over $field$. Its two radicals are distinct.

_Proof._ The pair is indecomposable under simultaneous congruence. Indeed, any nontrivial orthogonal decomposition has an odd-dimensional summand, contributing at least one to the corank everywhere. Every other summand would have to be nonsingular everywhere, which is impossible since its determinant is homogeneous of positive degree in two variables.

By Bovdi, Gerasimova, Salim and Sergeichuk [5, Lemma 1], over the ground field we may arrange that each row of each matrix has at most one nonzero entry, equal to $plus.minus 1$. Draw an edge for each such pair of opposite entries, coloured by the matrix. Each colour is a matching of size $r$. The graph is connected by indecomposability, so its $2r$ edges on $2r+1$ vertices form a path with alternating colours. Start at the end incident to the first colour and change signs of successive basis vectors to make all forward entries one. This gives a common normal form. The radicals are the lines at opposite ends. $square.stroked.tiny$

= 3. Joint distributions

Give $V ⊕ W$ the group law
$ (v,z)(v',z')=(v+v', z+z'+frac(1,2) beta(v,v')). $
Write $G_beta$ for this group. Its commutator is $(0,beta(v,v'))$. In this section we need (1) only on the scalar extensions of two-dimensional subspaces of $W^*$ defined over $field$. Call this the pencil condition.

Under this condition the values of $beta$ span $W$, since no nonzero functional annihilates them. By Lemma 3 the radical lines $R_lambda=op("ker") A_lambda$ indexed by $[lambda] in bb(P)(W^*)$ are pairwise distinct. Hence $Z(G_beta)=[G_beta,G_beta]=W$, and the group has class two and exponent $p$.

Given two such maps $beta,beta'$, extend the matching $R_lambda arrow.r.bar R'_lambda$ to a permutation of all lines in $V$. Choose a linear isomorphism on each matched pair and fix zero. The resulting bijection $f:V -> V$ satisfies
$ f(a v)=a f(v), quad f(R_lambda)=R'_lambda. quad "(2)" $

*Proposition 4.* The bijection $Phi(v,z)=(f(v),z)$ from $G_beta$ to $G_(beta')$ preserves the joint distribution of every pair of words.

_Proof._ By the group law, every word on inputs $(v_i,z_i)$ has the form
$ (a dot bold(v), a dot bold(z)+Q_(B)(bold(v))), quad
  Q_(B)(bold(v))=sum_(i<j) b_(i j) beta(v_i,v_j), $
where $a=(a_i)$ and $B=(b_(i j))_(i<j)$ depend only on the word and $p$. Write $c,D$ for the coefficients of the second word.

_Independent linear parts._ If $a,c$ are independent, the two $V$-coordinates are uniform on $V^2$. Conditional on $bold(v)$ the central coordinates are uniform on $W^2$ by surjectivity of $bold(z) arrow.r.bar (a dot bold(z),c dot bold(z))$. The pair is uniform on the square of the group.

_Both linear parts zero._ Fix a nontrivial additive character $psi$ of $field$. The Fourier coefficient at $(lambda,mu) in (W^*)^2$ is
$ bb(E)_(bold(v)) psi (sum_(i<j) (b_(i j) A_(lambda)(v_i,v_j) + d_(i j) A_(mu)(v_i,v_j))). $
For independent $lambda,mu$, Lemma 3 gives a simultaneous congruence between $(A_lambda,A_mu)$ and $(A'_lambda,A'_mu)$. For dependent functionals the same follows from the rank classification of a single alternating form, including the zero pair. Changing all $v_i$ by this congruence identifies the two expectations. Fourier inversion gives equality on $W^2$, since $Phi$ fixes $W$ pointwise.

_Linear parts of rank one._ Interchange the words if necessary so that $a != 0$ and $c=t a$. An invertible linear change in the input indices, applied to both $bold(v)$ and $bold(z)$, makes $a=(1,0,dots,0)$. Bilinearity and alternation preserve the form of the quadratic terms. Renaming their coefficients, the outputs are
$ (v_1,Z), quad (t v_1,t Z+Y), quad Z=z_1+Q_(B)(bold(v)), quad Y=Q_(D)(bold(v))-t Q_(B)(bold(v)). $
Conditional on $v_1=v$, the variable $Z$ is uniform and independent of $Y$, since $z_1$ is uniform and independent of $bold(v)$.

For each nonzero $lambda$, there is an isometry from $A_lambda$ to $A'_lambda$ taking $v$ to $f(v)$. Indeed, (2) matches the three orbits of the isometry group, namely zero, the nonzero radical vectors and the complement of the radical. To see transitivity on the last set, choose a symplectic complement to the radical. Its symplectic group is transitive on nonzero vectors, and adding any linear map from the complement to the radical preserves the form.

Apply this isometry to $v_2,dots,v_s$ in the conditional expectation of $psi(lambda(Y))$. This gives the corresponding coefficient for $beta'$ conditional on $v_1=f(v)$. The isometry may depend on $lambda$, but the conditioning vector $f(v)$ is fixed. Fourier inversion identifies the conditional laws of $Y$. Since $f(t v)=t f(v)$, the asserted equality follows. $square.stroked.tiny$

= 4. Counting groups

_Proof of Theorem 1._ An isomorphism induces linear maps on the centre and on the quotient by the centre. Preservation of commutators puts the two alternating maps in the same orbit under $GL(V) times GL(W)$ acting by
$ ((P,T) dot beta)(u,v)=T beta(P^(-1)u,P^(-1)v). $
The pairs $(a I_V,a^2 I_W)$ with $a in field^times$ act trivially. Each orbit therefore has size at most
$ frac(abs(GL(V)) abs(GL(W)),p-1)=(1+O_n(p^(-1))) p^(n^2+8). $
By Lemma 2 there are $(1-O_n(p^(-1))) p^(3 binom(n,2))$ maps satisfying (1). Dividing by the orbit bound gives the claimed exponent $3 binom(n,2)-n^2-8=(n^2-3n-16) slash 2$. Proposition 4 identifies all the distributions with those of any one member of the family. $square.stroked.tiny$

= 5. Two groups of order 59,049

Take $V=bb(F)_3^7$. Let $E_(i j)$ have entries $1,-1$ at $(i,j),(j,i)$ and zeros elsewhere. Put
$ A=E_(1 5)+E_(2 6)+E_(3 7), quad B=E_(1 4)+E_(2 5)+E_(3 6). $
The strictly upper triangular entries of the alternating matrices $C_1,C_2$, in lexicographic order of $(i,j)$, are

#align(center)[
  $C_1$ #h(1em) `200022110222020200001` \
  $C_2$ #h(1em) `210202020212012222200`
]

For each triple $(A,B,C_i)$ take the map with these coordinate matrices. At all thirteen points $[x:y:z] in bb(P)^2(bb(F)_3)$ the matrix $x A+y B+z C_i$ has rank six. On each of the thirteen projective lines the four corresponding radical lines span a space of dimension four.

These checks imply the pencil condition. On a given line the seven signed submaximal Pfaffians are binary cubics. Their vector spans the radical at each rational point, by Pfaffian expansion. A rank drop over the algebraic closure would give a common linear factor. After division the vector of quadratics has only three coefficient vectors, so the four radicals would span a space of dimension at most three, a contradiction.

An isomorphism would carry the thirteen radical lines of one group to those of the other by a linear change of coordinates. Among the 1,093 hyperplanes in $V$, two contain ten of the first group’s lines. No hyperplane contains more than nine of the second group’s lines. Thus the groups are non-isomorphic, while Proposition 4 applies to both.

#verifier. The script enumerates the projective points, checks the ranks and spans, and counts the hyperplane intersections using only the Python standard library.

= References

\[1\] W. Cocke and M.-C. Ho. #link("https://doi.org/10.1016/j.jalgebra.2018.10.022")[The probability distribution of word maps on finite groups]. _J. Algebra_ *518* (2019), 440–452.

\[2\] M. Levy. #link("https://arxiv.org/abs/1602.04093")[Enumerating fibres of commutator words over $p$-groups]. arXiv:1602.04093 (2016).

\[3\] M. L. Lewis and J. B. Wilson. #link("https://doi.org/10.1515/gcc-2012-0008")[Isomorphism in expanding families of indistinguishable groups]. _Groups Complex. Cryptol._ *4* (2012), 73–110.

\[4\] S. Singh. #link("https://arxiv.org/pdf/2602.12815")[Subgroup measures and profinite rigidity in free groups]. arXiv:2602.12815 (2026).

\[5\] V. A. Bovdi, T. G. Gerasimova, M. A. Salim and V. V. Sergeichuk. #link("https://doi.org/10.1016/j.laa.2017.12.013")[Reduction of a pair of skew-symmetric matrices to its canonical form under congruence]. _Linear Algebra Appl._ *543* (2018), 17–30.
