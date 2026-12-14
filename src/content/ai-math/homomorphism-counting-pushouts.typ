#show: paper.with(
  title: "Homomorphism Counting in Locally Finite Categories with Pushouts",
  abstract: "In a locally finite category with pushouts, the functions counting morphisms into pairwise non-isomorphic objects are linearly independent over the rationals. This removes the proper factorisation system hypothesis from the categorical Lovász theorem of Dawar, Jakl and Reggio. The proof counts extensions of morphisms and needs only pushouts of pairs of non-monomorphisms.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let C = math.cal("C")
#let D = math.cal("D")
#let F = math.cal("F")
#let aut = math.op("Aut")
#let id = math.op("id")
#let colim = math.op("colim", limits: true)

= 1. The counting theorem

A category $C$ is _locally finite_ if each hom-set is finite. Put $h_A (X)=abs(C(X,A))$. The category is _right-combinatorial_ if $h_A=h_B$ implies $A ≅ B$.

*Theorem 1.* Let $C$ be locally finite with pushouts. For pairwise non-isomorphic objects $A_1,dots.c,A_n$, the functions $h_(A_1),dots.c,h_(A_n)$ are linearly independent over $QQ$. In particular, $C$ is right-combinatorial.

Dually, pullbacks suffice for linear independence of the functions $abs(C(A,-))$.

Following Lovász [1] and Pultr [2], Dawar, Jakl and Reggio [3, Theorem 5] proved right-combinatoriality under a proper factorisation system and pushouts. Reggio [4, Theorem 4.3] replaced pushouts by well-foundedness of quotients. Ceres, Costoya and Viruel [5, Theorem A] obtained linear independence under epi–mono factorisation and well-foundedness assumptions.

Fujino and Matsumoto [6, Theorem 2.11] use inclusion–exclusion on selected epimorphisms. Along an epimorphism a map extends in at most one way. For arbitrary arrows the number of extensions still multiplies under pushouts.

*Theorem 2.* Let $C$ be locally finite. For each $X$ suppose there is a class $F_X$ of arrows with domain $X$, none having a left inverse. Suppose every non-monomorphism out of $X$ factors through a member of $F_X$, and every finite nonempty list in $F_X$, allowing repetitions, has a pushout. Then the conclusion of Theorem 1 holds.

The pushout of a list is its colimit, with one copy of the codomain per entry. For Theorem 1 take all non-monomorphisms. Iterating binary pushouts of such pairs suffices since the induced arrow from $X$ remains non-monic. The selected epimorphisms in [6, Theorem 2.11] also work, since repeating an epimorphism does not change the pushout.

_Proof of Theorem 2._ Suppose $sum_i c_i h_(A_i)=0$ is a nontrivial relation. Discard zero terms. Order the isomorphism classes by existence of a monomorphism. This is a partial order since every monic endomorphism is invertible by finiteness of the endomorphism monoid. Choose $X=A_j$ maximal among the given objects. The only monomorphisms from $X$ into this family are its automorphisms.

For $u:X -> A_i$ and $f:X -> Y$ put $chi_u (f)=abs(\{g:Y -> A_i ∣ g f=u\})$.
These counts are multiplicative for coproducts in $X ↓ C$. Indeed, if $q:X -> P$ is the pushout arrow for $f_1,dots.c,f_k$, the universal property gives $chi_u (q)=product_l chi_u (f_l)$. Summing over $u$ counts each map $P -> A_i$ once. Hence
$ sum_i c_i sum_(u:X -> A_i) product_(l=1)^k chi_u (f_l) = sum_i c_i h_(A_i)(P) = 0. $
The empty product gives the same identity with $P=X$.

Let $U$ be the finite set of non-monomorphisms from $X$ into the family. For each $v in U$ choose $f_v in F_X$ through which $v$ factors. Thus $chi_v (f_v)>0$, whereas $chi_u (f_v)=0$ for every automorphism $u$ of $X$, since such a factorisation would give $f_v$ a left inverse. Expanding the product gives
$ 0 = sum_i c_i sum_(u:X -> A_i) product_(v in U) (1-frac(chi_u (f_v),chi_v (f_v))) = c_j abs(aut(X)). $
Indeed, for $u in U$ the factor indexed by $u$ vanishes. This contradicts $c_j != 0$. $square.stroked.tiny$

= 2. An example without epi–mono factorisations

Let $D$ have objects $a,b,x_1,x_2,dots.c$ and generators $s_i,t_i:x_i ⇉ a$ and $f:a -> b$, subject only to $f s_i=f t_i$. Let $C$ be the full subcategory of finitely presentable presheaves of sets on $D$, and write $y$ for the Yoneda embedding.

Finite colimits in $C$ are computed pointwise, since filtered colimits of sets commute with finite limits. Every presheaf is a filtered colimit of finite colimits of representables, so every finitely presentable one is a retract of such a finite colimit. Hence it is pointwise finite as $D$ is locally finite. By Yoneda, maps from any finite colimit of representables into a pointwise finite presheaf form a finite set. Passing to retracts gives local finiteness of $C$.

Let $I$ be the pointwise image of $y(f)$. For finite $J subset.eq NN_(>0)$ let $Q_J$ be the quotient of $y(a)$ identifying $s_i$ and $t_i$ for $i in J$. Each $Q_J$ is a coequaliser of maps between finite coproducts of representables and $I=colim_J Q_J$ in presheaves. Yet there is no map $I -> Q_J$. Its component at $a$ would be forced, and naturality at $s_i,t_i$ for $i in.not J$ would identify two distinct elements of $Q_J(x_i)$. Thus $id_I$ cannot factor through any stage and $I$ is not finitely presentable.

Monomorphisms in $C$ are pointwise injective by Yoneda. Epimorphisms are pointwise surjective, since otherwise the two coprojections in the pushout of an epimorphism along itself would differ. Any epi–mono factorisation of $y(f)$ would therefore have middle object isomorphic to $I$, which is impossible.

Nor can finitely many proper epimorphisms out of $y(a)$ cover all its non-monomorphisms as in [6]. Each quotient $y(a) -> Q_(\{i\})$ identifies just one pair of elements. Any proper epimorphism through which it factors must therefore be that same quotient up to isomorphism.

= References

\[1\] L. Lovász. Operations with structures. _Acta Math. Acad. Sci. Hungar._ *18* (1967), 321–328.

\[2\] A. Pultr. #link("https://acta.bibl.u-szeged.hu/14440/1/math_035_155-160.pdf")[Isomorphism types of objects in categories determined by numbers of morphisms]. _Acta Sci. Math. (Szeged)_ *35* (1973), 155–160.

\[3\] A. Dawar, T. Jakl and L. Reggio. #link("https://arxiv.org/abs/2105.03274")[Lovász-type theorems and game comonads]. _LICS_ (2021), 1–13.

\[4\] L. Reggio. #link("https://doi.org/10.1016/j.aim.2022.108712")[Polyadic sets and homomorphism counting]. _Adv. Math._ *410* (2022), 108712.

\[5\] A. Ceres, C. Costoya and A. Viruel. #link("https://arxiv.org/abs/2506.01501")[Hom-counting functions, combinatorial categories and related problems]. arXiv:2506.01501 (2025).

\[6\] S. Fujino and M. Matsumoto. #link("https://arxiv.org/abs/2206.01994")[Lovász's hom-counting theorem by inclusion-exclusion principle]. arXiv:2206.01994 (2022).
