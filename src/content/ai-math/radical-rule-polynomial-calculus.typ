#show: paper.with(
  title: "Sharp Degree Bounds for Eliminating the Radical Rule in Polynomial Calculus",
  abstract: "Over every field of characteristic zero, we construct quadratic systems on N Boolean variables that admit degree-two refutations using the radical rule but require degree Ω(√N) in ordinary polynomial calculus. This answers a question of Part, Thapen and Tzameret. The same systems require exp(Ω(√N)) monomials in polynomial calculus resolution. In characteristic p > 0, the optimal degree for simulating a degree-d refutation is the larger of d and p⌊d/2⌋. Both lower bounds use a substitution by sums of disjoint Boolean monomials that preserves all polynomial calculus consequences up to a degree threshold.",
  date: "2026-12-11",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let bools = math.op("Bool")
#let ml = math.op("ml")
#let deg = math.op("deg")

= 1. Refutations with the radical rule

The radical rule infers $P=0$ from $P^2=0$. Part, Thapen and Tzameret showed that in characteristic zero, even with Boolean axioms, polynomial calculus can require degree linear in the number of variables to derive a linear equation from its square. They asked whether bounded-degree simulation is nevertheless possible for _refutations_ \[1, §2.3\]. A refutation need only reach a contradiction and may bypass the linear equation altogether.

For a polynomial system $F$ over a field $K$, write $d(F)$ and $d_(r) (F)$ for its least refutation degrees in polynomial calculus (PC) and in PC with the radical rule. Let $D_(K) (d)$ be the supremum of $d(F)$ over unsatisfiable systems containing the Boolean axioms and satisfying $d_(r) (F) lt.eq d$.

*Theorem 1.* For every $d gt.eq 2$,
$ D_K (d) = cases(infinity & "in characteristic zero", max(d,p floor(d/2)) & "in characteristic " p>0). $

Here is the family witnessing the separation. On $m$ disjoint blocks of $L$ Boolean variables put $S_i=sum_(j=1)^L x_(i j)$. Let $F_(m,L)$ consist of the Boolean axioms and
$ S_i^2=0 quad (1 lt.eq i lt.eq m), quad sum_(i=1)^m S_i-1=0. $

*Theorem 2.* In characteristic zero, for $m gt.eq 3$ and $L gt.eq 2 ceil(m/2)$,
$ d(F_(m,L))=ceil(m/2)+1, quad d_(r) (F_(m,L))=2. $
For even $m gt.eq 4$ and $L=2m$, every PC refutation has at least $2^(m/2)$ monomials in total, and every polynomial calculus resolution (PCR) refutation has at least $(4/3)^(m/2)$. With the radical rule, $O(m^3)$ monomials suffice.

The rule, also called the square root rule, appears in the formula-based systems of Grigoriev and Hirsch \[2\]. Alekseev studied bit-size lower bounds over the rationals with extension variables \[3\]. Alekseev and Hirsch showed that extended PC augmented by the extended Binary Value Principle can simulate the square root rule \[4\]. Here the proof lines are expanded polynomials in the original variables. Hakoniemi, Limaye and Tzameret use substitution to lift functional lower bounds for restricted Ideal Proof Systems \[6\]. Our substitution theorem transfers degree bounds through dynamic PC inferences. For these lines the positive-characteristic simulation was already known \[1, Proposition 12\]. Theorem 1 gives its optimal degree.

*Conventions.* A PC line is an input polynomial, zero, a linear combination of earlier lines, or an earlier line times a variable. A refutation ends in $1$. Degree is the maximum total degree of a line _before_ Boolean reduction. Size counts nonzero monomials summed over lines. Write $F tack.r_D H$ for derivability in PC up to degree $D$, and $bools(x)=\{x_j^2-x_j\}_j$. From a derived line $P$ one can derive $R P$ in degree $deg R+deg P$ by treating the monomials of $R$ separately. Passing between $P$ and its multilinear representative $ml(P)$ costs degree at most $max(2,deg P)$ in the presence of the Boolean axioms: their difference is a sum of monomial multiples of these axioms of degree at most $deg P$. With axioms $y_i^2=0$ one may instead delete all monomials divisible by a square, with the same degree bound.

= 2. Substitution by sums of Boolean monomials

*Lemma 3.* In the graded algebra $A_n=K[z_1,dots.c,z_n] slash (z_1^2,dots.c,z_n^2)$ put $s=sum_i z_i$. Multiplication by $s$ is injective from degree $k$ to degree $k+1$ if $n gt.eq 2k+1$ and the characteristic is zero or greater than $k+1$.

*Proof.* Write $c_I$ for the coefficient of the squarefree monomial indexed by a $k$-set $I$ in a kernel vector. For every $(k+1)$-set $J$ one has $sum_(i in J)c_(J without \{i\})=0$. The case $k=0$ follows at once. Fix distinct $a,b$ and subtract the equations for $T union \{a\}$ and $T union \{b\}$ for each $k$-set $T$ disjoint from them. The differences $c_(I union \{a\})-c_(I union \{b\})$, indexed by $(k-1)$-sets in the remaining $n-2$ indices, form a kernel vector there. Induction applies since $n-2 gt.eq 2(k-1)+1$. Exchanging one index therefore leaves a coefficient unchanged. All coefficients equal some $c$, and $(k+1)c=0$ forces $c=0$. $square.stroked.tiny$

For $t,L gt.eq 1$ and $a_i in K$ substitute
$ y_i mapsto S_i=a_i+sum_(j=1)^L product_(b=1)^t x_(i j b), $
using distinct variables throughout. Sums of Boolean variables occur in the subset-sum degree bound of Impagliazzo, Pudlák and Sgall \[5, Lemma 5.2\]. We need to recover the consequences of several substituted polynomials after arbitrary PC inferences.

*Theorem 4.* Let $D gt.eq 2$, $L gt.eq 2D$ and $b_0=floor(D/t)$. Suppose that $K$ has characteristic zero or characteristic greater than $b_0$. For every finite system $F subset K[y_1,dots.c,y_m]$ and every $H$ of degree at most $b_0$,
$ F tack.r_(b_0) H quad <==> quad F(S) union bools(x) tack.r_D H(S). $

*Proof.* Substitution takes a proof on the left to one on the right: multiplication by $y_i$ becomes multiplication by $S_i$, implemented monomial by monomial. This direction holds for all $L$ and all characteristics.

For the converse, begin with one block, in the Boolean quotient $B$ filtered by multilinear degree. Its associated graded algebra $A$ has the squarefree monomial basis and relations $x_(j b)^2=0$: an overlap in a product lowers its multilinear degree. The leading term of $S$ in this algebra is $u=sum_j product_b x_(j b)$. We first show that $u:A_k -> A_(k+t)$ is injective for $k+t lt.eq D$.

Group the squarefree monomials by their partially occupied groups, recording the nonempty proper subset of variables used from each. On a component with $q$ such groups, multiplication by $u$ fills one empty group. Every summand from an occupied group vanishes. Identifying a full group with a single square-zero variable makes this the map of Lemma 3 on $L-q$ variables. If $f$ groups are full, $q+t f lt.eq k$, so $q+2f lt.eq 2k<L$ and $f+1 lt.eq floor(D/t)$. The lemma applies at degree $f$.

Choose a basis $cal(H)_e$ of a homogeneous complement to $u A_(e-t)$ in $A_e$, taking the image to be zero for $e<t$ and $cal(H)_0=\{1\}$. By injectivity and induction on degree, the elements $u^j h$ with $h in cal(H)_e$ and $e+t j lt.eq D$ form a graded basis through degree $D$. Lift $h$ to its multilinear representative in $B$. Each $S^j h$ has leading term $u^j h$, so these lifts are a filtered basis through degree $D$, for every shift $a$. Taking tensor products over the disjoint blocks and truncating by total degree gives the unique expansion
$ P=sum_h h q_h (S), quad deg h+t deg q_h lt.eq deg P $
for every nonzero Boolean class of multilinear degree at most $D$. Here $h$ runs over products of the chosen lifts; the bound is for nonzero coefficients. For the zero class every coefficient is zero.

In a degree-$D$ proof on the right we claim that every coefficient $q_h(y)$ of every line is derivable on the left. Boolean axioms give zero. A nonzero axiom $G(S)$ has ordinary polynomial degree exactly $t deg G$: the top forms in the separate blocks are algebraically independent, as one sees by specialization to one free variable per block, setting the other factors of its first group to one and the other groups to zero. Thus $deg G lt.eq b_0$, and its expansion is $G$ at $h=1$. Linear combinations follow by uniqueness.

Suppose a nonzero polynomial line $P$ is multiplied by $x=x_(i j b)$. Its ordinary degree is at most $D-1$, even if its Boolean reduction has smaller degree. For each $h$ occurring in its expansion write
$ x h=sum_(h') h' a_(h,h') (S), quad deg h'+t deg a_(h,h') lt.eq deg h+1. $
The coefficient of $h'$ in $x P$ is $sum_h q_h a_(h,h')$: each product already satisfies
$ deg h'+t deg(q_h a_(h,h')) lt.eq deg h+t deg q_h+1 lt.eq D. $
Thus there is no reduction of an out-of-range basis term in this multiplication. For each $h$ the induction hypothesis supplies a degree-$b_0$ derivation of $q_h$. Append multiplications by the monomials of $a_(h,h')$ to the derived line; their degrees are at most $deg q_h+deg a_(h,h') lt.eq b_0$. Summing gives the new coefficient, including when cancellations lower the result's degree. Finally $H(S)$ has coefficient $H$ at $h=1$. $square.stroked.tiny$

The strict characteristic hypothesis matters. In characteristic $p$, with zero shift, $S^p-S$ reduces to zero by the Boolean axioms in degree $p t$. The corresponding $y^p-y$ cannot be derived from an empty system in the ordinary polynomial ring.

= 3. The square-zero system

Let $G_m=\{y_1^2,dots.c,y_m^2,s-1\}$ with $s=sum_i y_i$. Work modulo the squares, in $A_m$ as in Lemma 3.

*Lemma 5.* If $m gt.eq 2d-1$, $d gt.eq 1$ and the characteristic is zero or greater than $d$, then $G_m$ has no degree-$d$ refutation.

*Proof.* For nonzero $q$ of degree at most $d-1$, Lemma 3 on its highest homogeneous part gives $deg((s-1)q)=deg q+1$. Every degree-$d$ proof line has image $(s-1)q$ with $deg q lt.eq d-1$ (allowing $q=0$). This holds for axioms and linear combinations. A line to be multiplied has degree at most $d-1$, so for a nonzero image its multiplier $q$ has degree at most $d-2$. Multiplication therefore preserves the bound. The constant $1$ has no such representation. $square.stroked.tiny$

*Proposition 6.* In characteristic zero, $d(G_m)=ceil(m/2)+1$ for $m gt.eq 2$.

*Proof.* Lemma 5 gives the lower bound. Let $k=floor(m/2)$ and let $q$ be a product of $k$ differences $y_a-y_b$ on disjoint pairs. In the quotient $(y_a+y_b)(y_a-y_b)=0$. For $m=2k$ this yields $s q=0$, so multiplying the input $s-1$ by $q$ derives $q$ in degree $k+1$. For $m=2k+1$, let $c$ be the unused index. The same step gives $(y_c-1)q$; multiplication by $y_c$ gives $-y_c q$, and hence we obtain $q$ in degree $k+2$.

Descend on the number of pairs. For a product $r$ on $j<k$ pairs and any distinct unused $a,b$, the preceding stage gives $(y_a-y_b)r$. Multiplying by $y_a$ gives $-y_a y_b r$. Now derive $(s-1)y_a r$: the paired contributions cancel, and all unused contributions to $s y_a r$ vanish by the squares and the lines just derived. This gives $y_a r$ for each unused $a$. Deriving $(s-1)r$ then gives $r$ up to sign. All these steps cost at most $j+2$ in degree. At $j=0$ they give $1$. $square.stroked.tiny$

= 4. Degree and size in characteristic zero

*Proof of Theorem 2.* Put $D=ceil(m/2)$. With $t=1$ and zero shifts, Theorem 4 and Lemma 5 exclude a degree-$D$ refutation of $F_(m,L)$. Substituting in Proposition 6 gives the matching upper bound. With the radical rule, infer each $S_i$ from $S_i^2$, sum and subtract the last input. This costs $O(m L^2+m^2 L)$ monomials. In degree one the only usable nonzero input is the consistent linear equation. This proves the degree claims and yields $D_(K) (2)=infinity$ in characteristic zero.

For size, write $m=2k gt.eq 4$ and take $L=2m$. In each block choose $m$ variables uniformly to remain free, independently across blocks. Set the others to zero. A monomial on $s$ distinct variables survives with probability at most $2^(-s)$: within each block the probability of retaining any prescribed $r$ variables is at most $2^(-r)$. If a PC proof had fewer than $2^k$ monomials in total, some restriction would kill every monomial with support at least $k$. After multilinearization every surviving line would have degree at most $k-1$. Each multiplication could be performed before multilinearization in degree at most $k$; restricted axioms have degree at most two. This would refute $F_(m,m)$ in degree $k$, contrary to the degree bound.

PCR also uses complement variables $overline(x)$ and the equations $x+overline(x)-1=0$. Keep the same random free set $W$ and assign each remaining variable an independent fair bit, assigning its complement consistently. The restricted sums now have scalar shifts. For a monomial on a set $J$ of $s$ underlying variables (either literal), conditional on $W$ the survival probability is at most $2^(-abs(J without W))$. Averaging gives
$ Pr("survival") lt.eq 2^(-s) sum_(I subset.eq J) Pr(I subset.eq W) lt.eq 2^(-s) sum_(I subset.eq J) 2^(-abs(I))=(3/4)^s. $
With fewer than $(4/3)^k$ monomials we can kill all monomials on at least $k$ variables. Substitute $overline(x)=1-x$ and multilinearize. The lines now have degree at most $k-1$; a multiplication by $1-x$ uses the line and its product by $x$ in degree at most $k$. Complement axioms reduce to zero, including any Boolean axioms for their variables. This would give a degree-$k$ PC refutation of the shifted system, excluded by Theorem 4 and Lemma 5 for every choice of shifts. $square.stroked.tiny$

= 5. The optimal bound in positive characteristic

*Proof of Theorem 1 in characteristic $p$.* Set $t=floor(d/2)$. Given a radical premise $P^2$, we have $deg P lt.eq t$. Multiply by $P^(p-2)$ to derive $P^p$, then multilinearize. If $Q=ml(P)$, the result is $Q$ with its coefficients raised to the $p$th power: the monomials are idempotent on Boolean inputs. Repeating the operation of taking a $p$th power of a derived line and multilinearizing keeps all degrees at most $p t$.

For any coefficient vector $v in K^n$, write $v^([p])$ for entrywise Frobenius. If $v != 0$, let $r$ be the first index for which $v,dots.c,v^([p^r])$ are dependent. The $r$ vectors from $v^([p])$ through $v^([p^r])$ are independent: Frobenius raises each minor of the preceding $r$ vectors to its $p$th power. They therefore span $v$. Applied to the coefficients of $Q$, this gives $Q$ by linear combination of the derived lines, over any field of characteristic $p$. Boolean reduction recovers $P$. Replacing every radical step costs degree at most $max(d,p t)$.

For sharpness take $m=2p-2$. Lemma 5 excludes degree $p-1$ for $G_m$. Use the substitution of Theorem 4 with monomials of degree $t$, zero shifts and $L gt.eq 2(p t-1)$. The substituted system has a radical refutation of degree $2t$. If $p t-1 gt.eq 2$, Theorem 4 with $D=p t-1$ excludes a PC refutation of that degree since $floor(D/t)=p-1$. Finally $D_(K) (d) gt.eq d$ in any characteristic: take the Boolean axioms and $M,M-1$, where $M$ is the product of $d$ distinct variables. Subtracting gives $1$, and every proof must use one of the two degree-$d$ inputs. This also covers $p t=2$. $square.stroked.tiny$

= 6. The cost of individual radical steps

If a degree-$d$ refutation uses $r$ radical steps with conclusions $P_1,dots.c,P_r$, there is an ordinary refutation of degree at most $d+sum_i deg P_i$. Indeed, multiply the suffix after the last radical step by $P_r$. Its initial line $P_r$ becomes the available premise $P_r^2$, and each earlier line used by the suffix can be multiplied by $P_r$ by ordinary inferences. The multiplied suffix ends in $P_r$. Replay the original suffix and iterate backwards, omitting zero conclusions. In particular Theorem 2 forces $d+r floor(d/2) gt.eq ceil(m/2)+1$.

There is also a size cost. For a proof of size $S$ with input degrees at most $Delta$, every original line has degree at most $Delta+S$. Multiplying a line by a radical conclusion with $M$ monomials and degree $e$ costs at most $O(M(e+M+1))$ times the size of the line, by forming the monomial multiples and adding them successively. In the multiplied suffix each internal inference can then be replayed directly, with at most $M$ times its original line size. Earlier radical conclusions remain unchanged. Thus $r$ eliminations give PC size at most $S(C(S+Delta+2)^2)^r$ for an absolute $C$. On $F_(m,2m)$ every polynomial-size radical refutation consequently uses $Omega(m/log m)$ radical steps, even with unrestricted degree.

For comparison, the static Nullstellensatz degree on $F_(m,L)$ is $m+1$ in characteristic zero when $L gt.eq 2m$. Modulo the squares, a static identity for $G_m$ must multiply $s-1$ by its unique inverse $-(1+s+dots.c+s^m)$, whose degree is $m$ since $s^m=m! y_1 dots.c y_m$. The geometric sum also gives an identity of degree $m+1$, since each term of $s^(m+1)$ is divisible by a square. Substitution preserves this upper bound. A static identity of degree at most $m$ after substitution would, upon Boolean reduction and extraction of the $h=1$ coefficient from §2, give one of the same degree for $G_m$: in each summand the multiplier degree plus the input degree is at most $m$, so coefficient extraction commutes with multiplication by that input.

= References

\[1\] F. Part, N. Thapen and I. Tzameret. #link("https://doi.org/10.1016/j.apal.2024.103496")[First-order reasoning and efficient semi-algebraic proofs]. _Annals of Pure and Applied Logic_ 176 (2025), 103496.

\[2\] D. Grigoriev and E. A. Hirsch. #link("https://doi.org/10.1016/S0304-3975(02)00446-2")[Algebraic proof systems over formulas]. _Theoretical Computer Science_ 303 (2003), 83–102.

\[3\] Y. Alekseev. #link("https://arxiv.org/abs/2010.05660")[A lower bound for polynomial calculus with extension rule]. arXiv:2010.05660 (2020).

\[4\] Y. Alekseev and E. A. Hirsch. #link("https://eccc.weizmann.ac.il/report/2022/176/")[The power of the Binary Value Principle]. ECCC TR22-176 (2022).

\[5\] R. Impagliazzo, P. Pudlák and J. Sgall. #link("https://doi.org/10.1007/s000370050024")[Lower bounds for the polynomial calculus and the Gröbner basis algorithm]. _Computational Complexity_ 8 (1999), 127–144.

\[6\] T. Hakoniemi, N. Limaye and I. Tzameret. #link("https://doi.org/10.1145/3618260.3649616")[Functional lower bounds in algebraic proofs: symmetry, lifting, and barriers]. STOC (2024), 1396–1404.
