#show: paper.with(
  title: "Logarithmic Lower Bounds for Permutation Stability of Solvable Baumslag–Solitar Groups",
  abstract: "The solvable Baumslag–Solitar groups BS(1, q) are stable in permutations. For every integer q with |q| ≥ 2, we prove that the stability rate of the standard presentation is at least (log |q|/4 − o(1))/log(1/δ) as the defect δ tends to zero. In particular, these groups are not polynomially stable, answering a question of Becker, Lubotzky and Mosheiff. We construct permutations for which the defect of the defining relation decays exponentially in n, yet a commutator of length 4n + 4 moves a proportion of points bounded away from zero. Among pairs with defining-relation defect at most δ and nonempty reduced null words, the supremum of the word defect divided by word length is asymptotic to log |q|/(4 log(1/δ)).",
  date: "2026-12-11",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let sr = math.op("SR")
#let area = math.op("Area")

= 1. Stability of the defining relation

Fix an integer $q$ with $Q=abs(q) gt.eq 2$. The group
$ G_q = chevron.l a,t ∣ t a t^(-1)=a^q chevron.r $
is stable in permutations by a theorem of Becker, Lubotzky and Thom \[1\]. Thus if permutations $A,T$ of a finite nonempty set $X$ satisfy $T A=A^q T$ at all but a small fraction of points, one can correct the relation by changing the permutations on a small fraction of $X$. How small can the correction be?

Write $d(P,R)=abs(\{x in X:P x != R x\})/abs(X)$ for normalized Hamming distance and $delta(A,T)=d(T A,A^q T)$. Measure the cost of a correction $(C,S)$ by $d(A,C)+d(T,S)$. Let $sr_(q) (delta)$ be the supremum, over all $X$ and pairs with $delta(A,T) lt.eq delta$, of the least cost of a correction satisfying $S C=C^q S$. All logarithms are natural.

*Theorem 1.* For the standard presentation of $G_q$,
$ liminf_(delta arrow.b 0) log(1/delta) sr_(q) (delta) gt.eq (log Q)/4. $

In particular, no power of $delta$ bounds the stability rate from above. This answers the second part of Problem 1.31 of Becker, Lubotzky and Mosheiff \[2\]. Polynomial stability is invariant under change of finite presentation \[3, Proposition 1.11\]. The question here concerns testing a fixed system of relations. Bradford's Question 5.1 allows the relations tested to vary with the required accuracy \[4\].

If a reduced word $w$ represents the identity in $G_q$, then $w(C,S)=1$ for every exact solution. Replacing the letters one at a time and using bi-invariance gives
$ d(w(A,T),1) lt.eq abs(w) (d(A,C)+d(T,S)). $
Write $W_(q) (delta)$ for the supremum of $d(w(A,T),1)/abs(w)$ over nonempty reduced null words and pairs of local defect at most $delta$. Thus $W_q lt.eq sr_q$.

*Theorem 2.* As $delta arrow.b 0$,
$ W_(q) (delta) ∼ (log Q)/(4 log(1/delta)). $

The lower bound comes from the commutator $w_n=[t^n a t^(-n),a]$, where $[u,v]=u v u^(-1)v^(-1)$. It is trivial in $G_q$ since $t^n a t^(-n)=a^(q^n)$. We make its defect nearly one at length $4n+4$. An area estimate gives the matching upper bound for $W_q$. The argument does not give the corresponding upper bound for $sr_q$.

= 2. Permutations with small local defect

Suppose first that $q gt.eq 2$. For $n gt.eq 4$ put $N=q^n$, $M=q^(n-1)$ and identify $X=ZZ slash N ZZ$ with the integers from $0$ to $N-1$. Define, modulo $N$,
$ A(x)=x+1, quad T(x)=q x+(M+1) floor(x/M). $
In base $q$, with the least significant digit first, $T$ is the invertible linear map on $(ZZ slash q ZZ)^n$ given by
$ T e_j=e_(j+1) quad (0 lt.eq j<n-1), quad T e_(n-1)=e_0+e_(n-1). $
Vector addition below is digitwise modulo $q$, whereas $A$ increments with carries. Within each block of $M$ integers, $T(x+1)=T(x)+q$. At the last point of each block, including $N-1$, the equality fails. Hence $delta(A,T)=q^(1-n)$.

*Lemma.* The commutator $w_n$ moves at least a fraction $q^(-3)$ of $X$.

*Proof.* Set $U=T^n$ and $B=U A U^(-1)$. Applying $T^j$ to $U e_0=e_0+e_(n-1)$ gives
$ U e_j=e_0+dots.c+e_j+e_(n-1) quad (0 lt.eq j<n). $
Consequently $U^(-1)e_0=e_0+e_(n-2)-e_(n-1)$. For $x=U y$ we have $x_0=sum_j y_j$ and $x_0-x_1=y_0$. Impose
$ y_0=q-2, quad y_1=0, quad x_0=0. $
The sum condition determines one remaining digit, giving $q^(n-3)$ choices. At these points $B x=x+U e_0$ since incrementing $y$ produces no carry. Also $A x=x+e_0$, so $U^(-1) A x=y+e_0+e_(n-2)-e_(n-1)$ has first two digits $q-1,0$. Incrementing it gives
$ B A x=x+e_0+U(e_0+e_1). $
For $q gt.eq 3$, incrementing $B x$ produces no carry and $A B x=x+U e_0+e_0$, which differs from $B A x$ by $U e_1$ up to sign. For $q=2$ we have $x_1=0$. Incrementing $B x$ then carries once, so $A B x-B A x=e_1-U e_1=-e_0-e_(n-1) != 0$. Thus $d([B,A],1)=d(B A,A B) gt.eq q^(-3)$. $square.stroked.tiny$

For $q=-Q$, take the positive-parameter construction on $X$ and put
$ hat(A)(x,s)=(A^s x,s), quad hat(T)(x,s)=(T x,-s) $
on $X times \{1,-1\}$. On the two copies the defining relation compares $T A^s$ with $A^(s Q)T$, whose distances agree for $s=plus.minus 1$ by bi-invariance. For even $n$, $hat(T)^n$ preserves each copy. The two commutators are $[B,A]$ and $[B^(-1),A^(-1)]$, which are conjugate. We thus have local defect $Q^(1-n)$ and commutator defect at least $Q^(-3)$ for either sign of $q$.

*Proof of the lower bounds.* Take the diagonal action on the Cartesian power $X^k$ of the resulting set. If a permutation fixes a fraction $f$ of the original set, it fixes a fraction $f^k$ of the power. The local defect is therefore at most $k Q^(1-n)$, while the defect of $w_n$ is at least $1-(1-Q^(-3))^k$. For fixed $k$, choose the least even $n gt.eq 4$ with $k Q^(1-n) lt.eq delta$. Then $n=log(1/delta)/log Q+O_(Q,k)(1)$ and
$ W_(q) (delta) gt.eq (1-(1-Q^(-3))^k)/(4n+4). $
Multiply by $log(1/delta)$, take the lower limit as $delta arrow.b 0$, and then let $k$ tend to infinity. This gives the lower bound in Theorem 2 and hence Theorem 1. $square.stroked.tiny$

The same estimate holds if the correcting permutations act on a larger set and disagreements are counted only on $X$, with denominator $abs(X)$. Along a word in the original permutations each prefix permutes $X$. An inverse letter has as many disagreements on $X$ as its forward letter, since the original permutation bijects their agreement sets. A union bound along the word thus gives the same correction inequality as in §1, even if adding points costs nothing. For the Sample and Substitute tester of \[2\], the examples at distance at least $epsilon$ can have local defect at most $exp(-c_q/epsilon)$, by Theorem 1 with $0<c_q<(log Q)/4$. Detecting a violation with fixed positive probability then requires at least order $exp(c_q/epsilon)$ independent samples.

= 3. Area of null words

Write $area_(q) (w)$ for the least number of conjugates of the defining relator or its inverse whose product is $w$ in the free group. By bi-invariance, a pair with local defect at most $delta$ satisfies $d(w(A,T),1) lt.eq delta area_(q) (w)$.

*Lemma.* If $w$ is a null word of length $L$ containing $p$ letters $t^(plus.minus 1)$, then $area_(q) (w) lt.eq L^2 Q^(p/4)$.

*Proof.* Read $w$ as a path in height, with $t$ an up-step, $t^(-1)$ a down-step and horizontal letters $a^(plus.minus 1)$. The path closes since the exponent sum of $t$ vanishes. Start at its minimum by cyclically permuting $w$, which preserves area. Match vertical steps as balanced parentheses and eliminate matched pairs from the inside out. A pair $t v t^(-1)$ starting at height $h$ has interior $v$ reducing to $a^K$. Replacing $t a^K t^(-1)$ by $a^(q K)$ costs at most $abs(K)$ relators.

Let $H_i,H_o$ be the maximum heights on this arc and its complement in the original path. Under the affine action $a:x mapsto x+1$, $t:x mapsto q x$, a horizontal letter $a^epsilon$ at height $j$ contributes $epsilon q^j$ to the total translation. The contributions inside the pair sum to $q^(h+1)K$, giving $abs(K) lt.eq L Q^(H_i-h-1)$. The total translation vanishes, so the complementary arc gives the same bound with $H_o$. Both arcs start and end at $h$. Together they use at least $2(H_i-h)+2(H_o-h)$ vertical steps, whence $min(H_i,H_o)-h lt.eq p/4$. Each pair costs at most $L Q^(p/4)$ and there are at most $L/2$ pairs. The remaining horizontal word has zero translation and cancels freely. $square.stroked.tiny$

*Proof of the upper bound in Theorem 2.* Put $H=log(1/delta)$. For a nonempty reduced null word,
$ d(w(A,T),1)/L lt.eq min(L Q^(L/4) delta, 1/L). $
Fix $0<theta<1$. For $L lt.eq 4(1-theta)H/log Q$ the first term is $O_(Q) (H exp(-theta H))=o(1/H)$. For greater lengths the second is at most $(log Q)/(4(1-theta)H)$. Taking the supremum and then letting $theta arrow.b 0$ proves the assertion. $square.stroked.tiny$

The estimate also gives the exponential rate of the Dehn function $Delta_(q) (L)$ of this presentation. Indeed, §2 gives $area_(q) (w_n) gt.eq Q^(n-4)$ for even $n$, by dividing the commutator defect by the local defect. Since these lengths $4n+4$ have bounded gaps, monotonicity and the lemma give $lim_(L -> infinity) log(Delta_(q) (L))/L=(log Q)/4$.

= 4. Rank and Schatten metrics

The same permutations give a lower bound of order $1/log(1/delta)$ for the correction cost in the normalized rank metric on invertible matrices over any field and in each normalized Schatten $p$-norm on unitary matrices, $1 lt.eq p < infinity$.

Indeed, for permutation matrices $P,R$ with Hamming distance $d$, their normalized rank distance lies between $d/2$ and $d$: a cycle of length $ell$ of the relative permutation contributes rank $ell-1$ over every field. For normalized Schatten norms, $norm(P-R)_2^2=2d$ and $norm(P-R)_p^p lt.eq 2^p d$, since each singular value is at most two. If $p gt.eq 2$, the normalized $p$-norm dominates the normalized $2$-norm. For $p lt.eq 2$, $norm(P-R)_p^p gt.eq 2^(p-2) norm(P-R)_2^2$. Thus the local defect still decays exponentially in $n$ and the commutator defect stays bounded below. Bi-invariance gives the word inequality of §1 against every exact matrix solution. Choosing the least even $n$ for which the exponential upper bound is at most $delta$ gives the claim. Qualitative Hilbert–Schmidt stability follows from Levit and Vigdorovich \[5, Corollary D(3)\] and extends to finite $p$ by uniform equivalence of the normalized Schatten metrics on unitaries.

= References

\[1\] O. Becker, A. Lubotzky and A. Thom. #link("https://doi.org/10.1215/00127094-2019-0024")[Stability and invariant random subgroups]. _Duke Math. J._ 168 (2019), 2207–2234.

\[2\] O. Becker, A. Lubotzky and J. Mosheiff. #link("https://arxiv.org/abs/2011.05234v1")[Stability and testability: equations in permutations], arXiv:2011.05234v1 (2020). Revised as _Testability of relations between permutations_, FOCS 2021, 286–297.

\[3\] O. Becker and J. Mosheiff. #link("https://doi.org/10.1093/imrn/rnaa017")[Abelian groups are polynomially stable]. _Int. Math. Res. Not. IMRN_ 2021, 15574–15632.

\[4\] H. Bradford. #link("https://arxiv.org/abs/2604.14903")[Groups with arbitrarily poor permutation stability], arXiv:2604.14903 (2026).

\[5\] A. Levit and I. Vigdorovich. #link("https://doi.org/10.1007/s00208-023-02718-3")[Characters of solvable groups, Hilbert–Schmidt stability and dense periodic measures]. _Math. Ann._ 389 (2024), 3181–3229.
