#show: paper.with(
  title: "Word Probabilities and Joint Distributions on Finite\u{a0}Groups",
  abstract: "For each positive integer r, we characterize the information contained in the probabilities that r words evaluated on the same random inputs all equal the identity. These probabilities determine, and are determined by, the multiplicities of the quotients admitting a faithful complex representation with at most r irreducible constituents. Each additional equation distinguishes some groups that all smaller systems fail to distinguish. The full joint distributions of triples of words determine every finite group. We construct arbitrarily large families of non-isomorphic groups of class two and exponent p with identical joint distributions for every pair of words.",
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

= 1. Equations and distributions

Let $F_s$ be the free group on $s$ generators. For $bold(w)=(w_1,dots,w_r) in F_s^r$ and a uniform $bold(g) in G^s$, write
$ P_(G)(bold(w))=Pr[w_1(bold(g))=dots=w_(r)(bold(g))=1]. $
How much of a finite group $G$ can one recover from these probabilities? We fix the number $r>=1$ of equations and allow any number of variables. Each probability comes with its ordered tuple of words.

Write $q_(G)(Q)$ for the number of normal subgroups of $G$ with quotient isomorphic to $Q$. Let $cal(Q)_r$ consist of the finite groups admitting a faithful complex representation that is a sum of at most $r$ irreducibles.

*Theorem A.* For finite groups $G,H$, the following are equivalent.
+ $P_(G)(bold(w))=P_(H)(bold(w))$ for every $s$ and every $bold(w) in F_s^r$.
+ $q_(G)(Q)=q_(H)(Q)$ for every $Q in cal(Q)_r$.

For groups of the same order $N$, it suffices to test $s<=tau(N)-1$, where $tau(N)$ counts the positive divisors of $N$.

The value $P_(G)(x_1,1,dots,1)$ gives $1/abs(G)$. Thus if $G in cal(Q)_r$, the probabilities determine $G$ up to isomorphism by taking $Q=G$. We show in §2 that for every $r$ there are groups distinguished by $r+1$ equations but by no system of $r$ equations.

Now retain the full joint law of $bold(w)(bold(g))$. Say that $G,H$ have the same $r$-word distributions if a single bijection $Phi:G -> H$, applied in every coordinate, carries each such law on $G^r$ to the corresponding law on $H^r$. Three words suffice to recover any group, since the support of $(x,y,x y)$ is the graph of multiplication. Two do not suffice.

*Theorem B.* Fix an odd integer $n>=7$. As the prime $p$ tends to infinity, there are at least
$ (1-o(1)) p^((n^2-3n-16) slash 2) $
pairwise non-isomorphic groups of order $p^(n+3)$ with the same two-word distributions. Each has class two and exponent $p$, and its centre equals its derived subgroup and has order $p^3$.

The dimension three is sharp. For groups of class two and exponent $p$ with derived subgroup of dimension at most two, the order and the probabilities for pairs of products of commutators suffice (§3). In Theorem B every pair of independent scalar forms of the commutator map spans a pencil of the same type. To handle words with nonzero linear parts we also match all the radical lines by one permutation.

Cocke and Ho [1, §4] asked what can be recovered from the set of distributions of individual words in a fixed number of variables. Here the words are labelled and share their inputs. Levy [2] computed fibres of individual words for groups of class two and exponent $p$. Lewis and Wilson [3] constructed large families with identical character tables. Singh [4] studies joint measures with the tuple fixed and the finite target varying.

= 2. Which quotients do the probabilities determine?

#let irr = math.op("Irr")
#let ker = math.op("ker")
#let gen = math.op("gen")
For a finite group $Q$ let $D_(r)(Q)$ consist of the ordered tuples $bold(chi) in irr(Q)^r$ with $inter.big_i ker chi_i=1$. Put
$ c_(r)(Q)=sum_(bold(chi) in D_(r)(Q)) product_i chi_(i)(1)^2. $
This is positive precisely on $cal(Q)_r$, since we may pad a tuple with trivial characters.

_Proof of Theorem A._ Let $N=abs(G)$. The regular character identity gives
$ bold(1)_(x=1)=frac(1,N) sum_(chi in irr(G)) chi(1) chi(x). $
Multiply $r$ copies and group the tuples by their common kernel $L$. They are the inflations of the tuples in $D_(r)(G/L)$. A uniform input projects to a uniform input in $G/L$, so
$ N^r P_(G)(bold(w))=sum_Q q_(G)(Q) sum_(bold(chi) in D_(r)(Q))
 bb(E)_(bold(x) in Q^s) product_i chi_(i)(1) chi_(i)(w_(i)(bold(x))), $
where $Q$ runs over isomorphism types. Taking all words trivial gives $N^r=sum_Q q_(G)(Q)c_(r)(Q)$. This proves sufficiency, including recovery of the order.

For the converse fix groups of common order $N$. For each $s$ let $U_s$ be the quotient of $F_s$ by the intersection of the kernels of all homomorphisms to $G$ or $H$. This is a finite group. Regard $P_G$ as a function on $U_s^r$. For each input tuple, evaluation gives an epimorphism $pi:U_s -> K$ onto the subgroup $K<=G$ it generates. Its contribution to $N^s P_G$ is
$ product_i bold(1)_(pi(w_i)=1)
=frac(1,abs(K)^r) sum_(bold(chi) in irr(K)^r)
  product_i chi_(i)(1) (chi_i compose pi)(w_i). $

Each outer tensor product of the inflated characters is an irreducible character of the direct product $U_s^r$. Its factors $theta_i=chi_i compose pi$ are uniquely determined. In the character expansion of $N^s P_G$, retain the terms for which
$ U_s slash (inter.big_i ker theta_i) ≅ Q $
and evaluate their sum at the identity. The intersection is taken in $U_s$, using the common domain of the factors. By uniqueness of the expansion the resulting number $M_(s)(Q)$ is the same for $G$ and $H$ whenever their probabilities agree in $s$ variables.

Let $gen_(s)(K)$ count ordered generating $s$-tuples of $K$. For each epimorphism above, the selected tuples have common kernel in $K$ with quotient $Q$. Each such kernel contributes $c_(r)(Q)/abs(K)^r$. Hence
$ M_(s)(Q)=c_(r)(Q) sum_(K<=G) gen_(s)(K) frac(q_(K)(Q),abs(K)^r). $
Since $abs(K)^s=sum_(J<=K) gen_(s)(J)$, subtraction over proper subgroups expresses $gen_(s)(K)$ as $abs(K)^s$ plus a linear combination of $d^s$ for proper divisors $d$ of $abs(K)$, with coefficients independent of $s$. Thus
$ M_(s)(Q)=sum_(d divides N) a_d d^s, quad a_N=c_(r)(Q) q_(G)(Q) slash N^r. $
The value at $s=0$ is one for the trivial quotient and zero otherwise, by the empty tuple. The Vandermonde matrix on the divisors of $N$ is invertible, so $s=0,dots,tau(N)-1$ determine $a_N$. This proves necessity whenever $c_(r)(Q)>0$. $square.stroked.tiny$

== The number of equations

By the theorem of Žmudʹ [6, Theorem 2.24], $Q in cal(Q)_r$ precisely when its socle is generated as a normal subgroup by at most $r$ elements. For a finite $p$-group the socle consists of the central elements of order dividing $p$, since every nontrivial normal subgroup meets the centre. Thus the criterion is that the centre have rank at most $r$.

*Corollary 1.* For every $r>=1$ there are two finite groups with equal probabilities for all systems of $r$ equations and unequal probabilities for some system of $r+1$ equations.

_Proof._ Put $m=r+1$. For a sufficiently large prime $p$, take two non-isomorphic groups from [7, Theorem 2 and §4, (4)]. Their centres are elementary abelian of rank $m$ and their proper quotients agree with multiplicities. Such a pair exists since the lower bound there is asymptotic to $p^(m-1)/m$ for fixed $m$ as $p$ grows. Neither group belongs to $cal(Q)_r$, so their counts agree on that class. Both belong to $cal(Q)_(r+1)$, and neither is a quotient of the other. Apply Theorem A. $square.stroked.tiny$

= 3. Products of commutators

Let $p$ be odd. For a finite group $G$ of class at most two and exponent $p$, put $V=G slash Z(G)$ and $W=G'$. The commutator induces an alternating map $beta: V times V -> W$ over $field$ whose values span $W$ and whose radical is zero.

*Proposition 2.* Among such groups with $dim W<=r$ and $dim V<=s$, the order and the probabilities of systems of $r$ products of commutators in $s$ variables determine the group up to isomorphism.

_Proof._ For an array $B=(b_(i j))_(i<j)$ over $field$, take the word
$ w_B=product_(i<j) [x_i,x_j]^(b_(i j)). $
Choose a uniform linear map $T:field^s -> V$ and independent uniform $lambda_1,dots,lambda_r in W^*$, independently of $T$. Write $A_lambda=lambda compose beta$. For a nontrivial additive character $psi$ of $field$, orthogonality gives
$ P_(G)(w_(B_1),dots,w_(B_r)) =
bb(E) psi (sum_(a=1)^r sum_(i<j) (B_a)_(i j) (T^* A_(lambda_a))(e_i,e_j)), $
since the images of the standard basis vectors are independent and uniform. Varying the arrays gives every Fourier coefficient of the law of the tuple of pulled-back forms.

In its support the largest dimension of the span of the forms is $dim W$, and the largest codimension of their common radical is $dim V$. Indeed the span is an image of a subspace of $W^*$ and the common radical contains $ker T$. Both bounds are attained together when $T$ is onto and the $lambda_a$ span $W^*$. Conversely, simultaneous equality forces these two conditions. The common radical is then $ker T$. Pass to the quotient by it and choose a basis of the span of the resulting forms. These are the coordinate forms of $beta$ up to changes of basis.

The order gives $dim Z(G)$. On $V ⊕ Z(G)$ the group law can be written
$ (v,z)(u,y)=(v+u,z+y+frac(1,2) beta(v,u)). $
Indeed, lift a basis of $V$ to $G$ and adjoin a basis of its centre containing a basis of $W$. Their orders and commutators give a presentation, since collecting the generators in a fixed order gives at most $abs(G)$ elements. The displayed group satisfies the same relations and has that order. $square.stroked.tiny$

*Corollary 3.* For odd primes $p$ and primes $e>3$ with $p^(e-3)>e$, there are non-isomorphic groups of order $p^(2e+2)$ distinguished by two equations in products of commutators in $2e$ variables, but by no system of equations in fewer variables.

_Proof._ Wilson [8, Theorem 1.5] gives such a pair with identical multisets of proper subgroups, obtained by factoring the Heisenberg group over $bb(F)_(p^e)$ by central subgroups of index $p^2$ in its centre. Each noncentral element of the Heisenberg group has commutators filling the centre, by the determinant formula on $bb(F)_(p^e)^2$. Thus in either quotient $Z(G)=G'$ has dimension two and $dim V=2e$. Apply Proposition 2. Fewer than $2e$ elements generate a proper subgroup. Counting solutions that generate each such subgroup gives the same total for the two groups. $square.stroked.tiny$


= 4. Pencils of alternating forms

Let $p$ be odd, $V=field^n$ with $n=2r+1 gt.eq 7$, and $W=field^3$. For an alternating map $beta: V times V -> W$ put $A_lambda=lambda compose beta$ for $lambda in W^*$. Let $K$ be an algebraic closure of $field$. We first consider maps satisfying
$ op("rank") A_lambda = n-1 quad "for every nonzero" lambda in W^* ⊗ K, quad "(1)" $
where the forms are extended to $K$.

*Lemma 4.* A proportion $1-O_(n)(p^(-1))$ of all alternating maps satisfies (1).

_Proof._ Put $N=binom(n,2)$. The locus of alternating forms of corank at least three has dimension $N-3$. Indeed, choosing a three-dimensional subspace of the radical and a form on the quotient gives
$ 3(n-3)+binom(n-3,2)=N-3 $
parameters, and the subspace is unique for forms of corank three.

For fixed $[lambda] in bb(P)(W^*)$ the evaluation $beta arrow.r.bar A_lambda$ is surjective. Thus the incidence variety of pairs $(beta,[lambda])$ with $op("rank") A_lambda lt.eq n-3$ has dimension $3N-3+2=3N-1$. Its projection to the space of maps is closed by projectivity. To see the point bound uniformly in $p$, form this projection over $ZZ[1/2]$ using the submaximal Pfaffians. Its closed image is proper on the generic fibre by the dimension count, so some nonzero integral polynomial vanishes on the image. For all sufficiently large $p$ its reduction is nonzero and has $O_(n)(p^(3N-1))$ zeros. $square.stroked.tiny$

*Lemma 5.* Let $A,B$ be alternating forms on $V$. If every combination $s A+t B$ with $(s,t) != (0,0)$ over the algebraic closure has corank one, the ordered pair is unique up to simultaneous congruence over $field$. Its two radicals are distinct.

_Proof._ The pair is indecomposable under simultaneous congruence. Indeed, any nontrivial orthogonal decomposition has an odd-dimensional summand, contributing at least one to the corank everywhere. Every other summand would have to be nonsingular everywhere, which is impossible since its determinant is homogeneous of positive degree in two variables.

By Bovdi, Gerasimova, Salim and Sergeichuk [5, Lemma 1], over the ground field we may arrange that each row of each matrix has at most one nonzero entry, equal to $plus.minus 1$. Draw an edge for each such pair of opposite entries, coloured by the matrix. Each colour is a matching of size $r$. The graph is connected by indecomposability, so its $2r$ edges on $2r+1$ vertices form a path with alternating colours. Start at the end incident to the first colour and change signs of successive basis vectors to make all forward entries one. This gives a common normal form. The radicals are the lines at opposite ends. $square.stroked.tiny$

= 5. Joint distributions

Give $V ⊕ W$ the group law
$ (v,z)(v',z')=(v+v', z+z'+frac(1,2) beta(v,v')). $
Write $G_beta$ for this group. Its commutator is $(0,beta(v,v'))$. In this section we need (1) only on the scalar extensions of two-dimensional subspaces of $W^*$ defined over $field$. Call this the pencil condition.

Under this condition the values of $beta$ span $W$, since no nonzero functional annihilates them. By Lemma 5 the radical lines $R_lambda=op("ker") A_lambda$ indexed by $[lambda] in bb(P)(W^*)$ are pairwise distinct. Hence $Z(G_beta)=[G_beta,G_beta]=W$, and the group has class two and exponent $p$.

Given two such maps $beta,beta'$, extend the matching $R_lambda arrow.r.bar R'_lambda$ to a permutation of all lines in $V$. Choose a linear isomorphism on each matched pair and fix zero. The resulting bijection $f:V -> V$ satisfies
$ f(a v)=a f(v), quad f(R_lambda)=R'_lambda. quad "(2)" $

*Proposition 6.* The bijection $Phi(v,z)=(f(v),z)$ from $G_beta$ to $G_(beta')$ preserves the joint distribution of every pair of words.

_Proof._ By the group law, every word on inputs $(v_i,z_i)$ has the form
$ (a dot bold(v), a dot bold(z)+Q_(B)(bold(v))), quad
  Q_(B)(bold(v))=sum_(i<j) b_(i j) beta(v_i,v_j), $
where $a=(a_i)$ and $B=(b_(i j))_(i<j)$ depend only on the word and $p$. Write $c,D$ for the coefficients of the second word.

_Independent linear parts._ If $a,c$ are independent, the two $V$-coordinates are uniform on $V^2$. Conditional on $bold(v)$ the central coordinates are uniform on $W^2$ by surjectivity of $bold(z) arrow.r.bar (a dot bold(z),c dot bold(z))$. The pair is uniform on the square of the group.

_Both linear parts zero._ Fix a nontrivial additive character $psi$ of $field$. The Fourier coefficient at $(lambda,mu) in (W^*)^2$ is
$ bb(E)_(bold(v)) psi (sum_(i<j) (b_(i j) A_(lambda)(v_i,v_j) + d_(i j) A_(mu)(v_i,v_j))). $
For independent $lambda,mu$, Lemma 5 gives a simultaneous congruence between $(A_lambda,A_mu)$ and $(A'_lambda,A'_mu)$. For dependent functionals the same follows from the rank classification of a single alternating form, including the zero pair. Changing all $v_i$ by this congruence identifies the two expectations. Fourier inversion gives equality on $W^2$, since $Phi$ fixes $W$ pointwise.

_Linear parts of rank one._ Interchange the words if necessary so that $a != 0$ and $c=t a$. An invertible linear change in the input indices, applied to both $bold(v)$ and $bold(z)$, makes $a=(1,0,dots,0)$. Bilinearity and alternation preserve the form of the quadratic terms. Renaming their coefficients, the outputs are
$ (v_1,Z), quad (t v_1,t Z+Y), quad Z=z_1+Q_(B)(bold(v)), quad Y=Q_(D)(bold(v))-t Q_(B)(bold(v)). $
Conditional on $v_1=v$, the variable $Z$ is uniform and independent of $Y$, since $z_1$ is uniform and independent of $bold(v)$.

For each nonzero $lambda$, there is an isometry from $A_lambda$ to $A'_lambda$ taking $v$ to $f(v)$. Indeed, (2) matches the three orbits of the isometry group, namely zero, the nonzero radical vectors and the complement of the radical. To see transitivity on the last set, choose a symplectic complement to the radical. Its symplectic group is transitive on nonzero vectors, and adding any linear map from the complement to the radical preserves the form.

Apply this isometry to $v_2,dots,v_s$ in the conditional expectation of $psi(lambda(Y))$. This gives the corresponding coefficient for $beta'$ conditional on $v_1=f(v)$. The isometry may depend on $lambda$, but the conditioning vector $f(v)$ is fixed. Fourier inversion identifies the conditional laws of $Y$. Since $f(t v)=t f(v)$, the asserted equality follows. $square.stroked.tiny$

= 6. Counting groups

_Proof of Theorem B._ An isomorphism induces linear maps on the centre and on the quotient by the centre. Preservation of commutators puts the two alternating maps in the same orbit under $GL(V) times GL(W)$ acting by
$ ((P,T) dot beta)(u,v)=T beta(P^(-1)u,P^(-1)v). $
The pairs $(a I_V,a^2 I_W)$ with $a in field^times$ act trivially. Each orbit therefore has size at most
$ frac(abs(GL(V)) abs(GL(W)),p-1)=(1+O_(n)(p^(-1))) p^(n^2+8). $
By Lemma 4 there are $(1-O_(n)(p^(-1))) p^(3 binom(n,2))$ maps satisfying (1). Dividing by the orbit bound gives the claimed exponent $3 binom(n,2)-n^2-8=(n^2-3n-16) slash 2$. Proposition 6 identifies all the distributions with those of any one member of the family. $square.stroked.tiny$

= 7. Two groups of order 59,049

Take $V=bb(F)_3^7$. Let $E_(i j)$ have entries $1,-1$ at $(i,j),(j,i)$ and zeros elsewhere. Put
$ A=E_(1 5)+E_(2 6)+E_(3 7), quad B=E_(1 4)+E_(2 5)+E_(3 6). $
The strictly upper triangular entries of the alternating matrices $C_1,C_2$, in lexicographic order of $(i,j)$, are

#align(center)[
  $C_1$ #h(1em) `200022110222020200001` \
  $C_2$ #h(1em) `210202020212012222200`
]

For each triple $(A,B,C_i)$ take the map with these coordinate matrices. At all thirteen points $[x:y:z] in bb(P)^2(bb(F)_3)$ the matrix $x A+y B+z C_i$ has rank six. On each of the thirteen projective lines the four corresponding radical lines span a space of dimension four.

These checks imply the pencil condition. On a given line the seven signed submaximal Pfaffians are binary cubics. Their vector spans the radical at each rational point, by Pfaffian expansion. A rank drop over the algebraic closure would give a common linear factor. After division the vector of quadratics has only three coefficient vectors, so the four radicals would span a space of dimension at most three, a contradiction.

An isomorphism would carry the thirteen radical lines of one group to those of the other by a linear change of coordinates. Among the 1,093 hyperplanes in $V$, two contain ten of the first group’s lines. No hyperplane contains more than nine of the second group’s lines. Thus the groups are non-isomorphic, while Proposition 6 applies to both.

#verifier. The script enumerates the projective points, checks the ranks and spans, and counts the hyperplane intersections using only the Python standard library.

= References

\[1\] W. Cocke and M.-C. Ho. #link("https://doi.org/10.1016/j.jalgebra.2018.10.022")[The probability distribution of word maps on finite groups]. _J. Algebra_ *518* (2019), 440–452.

\[2\] M. Levy. #link("https://arxiv.org/abs/1602.04093")[Enumerating fibres of commutator words over $p$-groups]. arXiv:1602.04093 (2016).

\[3\] M. L. Lewis and J. B. Wilson. #link("https://doi.org/10.1515/gcc-2012-0008")[Isomorphism in expanding families of indistinguishable groups]. _Groups Complex. Cryptol._ *4* (2012), 73–110.

\[4\] S. Singh. #link("https://arxiv.org/pdf/2602.12815")[Subgroup measures and profinite rigidity in free groups]. arXiv:2602.12815 (2026).

\[5\] V. A. Bovdi, T. G. Gerasimova, M. A. Salim and V. V. Sergeichuk. #link("https://doi.org/10.1016/j.laa.2017.12.013")[Reduction of a pair of skew-symmetric matrices to its canonical form under congruence]. _Linear Algebra Appl._ *543* (2018), 17–30.

\[6\] B. Steinberg. #link("https://arxiv.org/abs/2201.09129")[Extensions of theorems of Gaschütz, Žmudʹ and Rhodes on faithful representations]. arXiv:2201.09129 (2022).

\[7\] L. Blanchi. #link("https://lucablanchi.it/ai-math/finite-homomorphism-tests-subgroup-profiles")[Finite homomorphism tests and subgroup profiles of abelian-by-finite groups]. Preprint (2026).

\[8\] J. B. Wilson. #link("https://theoryofcomputing.org/articles/v015a019/")[The threshold for subgroup profiles to agree is logarithmic]. _Theory Comput._ *15* (2019), no. 19, 1–25.
