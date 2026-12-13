#show: paper.with(
  title: "The Derived Sets of Addition Chain Defects",
  abstract: "The defect of a positive integer n is the length of a shortest addition chain for n minus log₂ n. For both ordinary and star chains, we show that translating the closure of the defect set by one gives precisely its set of accumulation points. We deduce Altman’s conjecture that the defects below each positive integer k have order type ωᵏ. This last assertion holds for every admissible family of addition chains.",
  date: "2026-12-13",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let closure(body) = if sys.inputs.at("format", default: "pdf") == "html" {
  $op("cl")(#body)$
} else {
  math.overline(body)
}
#let st = math.upright("st")

= 1. Defects and their limits

An addition chain for $n$ is a sequence $1=a_0,dots,a_r=n$ in which each $a_i$ for $i>0$ is a sum of two earlier terms, possibly equal. In a star chain one summand must be $a_(i-1)$. Fix either class of chains. Write $ell(n)$ for the minimum length $r$ and put
$ delta(n) = ell(n) - log_2 n, quad D = \{delta(n):n gt.eq 1\}. $
Call $n$ stable if $ell(2^h n)=ell(n)+h$ for every integer $h gt.eq 0$. Let $D_(st)$ be the set of defects of stable integers.

Altman [1] proved that $D$ and $D_(st)$ are well ordered of order type $omega^omega$. For integer complexity, Altman and Arias de Reyna [2] showed that the accumulation points of the defect set form a translate of its closure. They asked whether addition chains have the same property. Write $S'$ for the set of accumulation points of $S subset.eq RR$.

*Theorem 1.* For ordinary addition chains and for star chains,
$ closure(D) = closure(D_(st)) = D_(st) + ZZ_(gt.eq 0), \
  D' = D'_(st) = closure(D) + 1. $

Arias de Reyna [3, p. 2 and Remark 1] observed that addition chains yield a compact set $K$ satisfying $2K'=K$. Theorem 1 proves this identity for $K=\{0\} union \{2^(-x): x in closure(D)\}$.

We use a bound on the number of steps other than doublings, familiar from the enumerations of Flammenkamp and Clift [4, §2]. Masierak [4] shortens gaps between endpoints of doubling runs to bound the shift at which minimum lengths stabilize. We keep the indices fixed within each chain and remove summands whose normalized contributions tend to zero.

= 2. Deleting summands

Let $E$ consist of all $r-log_2 a_r$ for strictly increasing chains in the chosen class. Star chains are increasing. For ordinary chains, sorting the distinct values at most equal to the endpoint preserves all required sums and never increases the length.

The sequence $delta(2^h n)$ is nonnegative and nonincreasing, with integer drops. Its eventual value $delta_(st)(n)$ is the least element of $E$ congruent to $delta(n)$ modulo one. Indeed, endpoints with congruent defects differ by a power of two, so their sequences of minimum defects have a common tail. Conversely, appending $2n,3n,4n$ to a chain for $n$ raises its defect by one, even for star chains. Hence
$ E = D_(st) + ZZ_(gt.eq 0). $

*Lemma.* $E'=E+1$.

_Proof._ Given a chain for $n$ of defect $d$, double $k$ times and add $n$. The resulting chain for $n(2^k+1)$ has defect
$ c_k = d+1-log_2(1+2^(-k)). $
These values increase strictly to $d+1$.

Conversely, let distinct chain defects tend to $x$ and bound them above by $R$.

Put $u_i=2^(-i)a_i$ and $e_i=log_2(u_(i-1) slash u_i)$. Then $1=u_0 gt.eq dots.c gt.eq u_r gt.eq 2^(-R)$ and $sum_i e_i lt.eq R$. Whenever $a_i != 2a_(i-1)$ we have $i gt.eq 2$ and
$ a_i lt.eq a_(i-1)+a_(i-2) lt.eq 3a_(i-2), $
so $e_(i-1)+e_i gt.eq log_2(4 slash 3)$. Each $e_i$ is counted at most twice. Passing to a subsequence, we may therefore fix the number $b$ of steps other than doublings.

The $u_i$ are constant along each run of doublings. Write $U_0=1,U_1,dots,U_b$ for their successive values. At the $t$th step other than a doubling, say $a_i=a_j+a_h$, we have
$ U_t = 2^(-(i-j)) U_p + 2^(-(i-h)) U_q, quad p,q<t, $
where $u_j=U_p$ and $u_h=U_q$. Pass to a subsequence on which the run indices $p,q$ in all $b$ equations are fixed and each distance $i-j,i-h$ is constant or tends to infinity. The equations give limits for all $U_t$ by induction. Both distances in one equation cannot diverge, since $U_t gt.eq 2^(-R)$. At least one of the $2b$ distances diverges, since otherwise $U_b$ and hence the defect would be constant.

Choose any one chain in this subsequence, of length $r$. Wherever a distance diverges, replace the addition by a copy of the other operand. Keep the original operand indices, including those referring to copies, and recompute all later values. After normalization by $2^(-i)$ each copy contributes exactly the surviving term of the limiting equation. Doublings preserve normalized values, so induction gives an integer endpoint $N$ with
$ 2^(-r) N = lim U_b = 2^(-x). $

Now remove the $m gt.eq 1$ copies, redirecting references to their sources. In the ordinary case sort the distinct values at most $N$ as above. In the star case the preceding term survives because its distance is one. Each copy thus repeats the preceding value, so deleting the copies leaves a star chain. In either case $ell(N) lt.eq r-m$. As $E+1 subset.eq E$,
$ x = delta(N) + (r-ell(N)) in E+1. $
This proves the lemma. $square.stroked.tiny$

*Corollary 2.* If $n$ is stable, then for all sufficiently large $k$ the integer $n(2^k+1)$ is stable and has length $ell(n)+k+1$.

_Proof._ Take $d=delta(n)$ in the construction of $c_k$. The stable defect of $n(2^k+1)$ is $c_k-t_k$ for a nonnegative integer $t_k$. If infinitely many $t_k$ were positive, some fixed $t gt.eq 1$ would recur infinitely often since $t_k lt.eq c_k$. Then $d+1-t in E'=E+1$, contradicting the minimality of $d$ in its class modulo one. Thus eventually $t_k=0$. The minimum defect lies between the stable defect and $c_k$, so both equal $c_k$. $square.stroked.tiny$

_Proof of Theorem 1._ The lemma makes $E$ closed. By Corollary 2, $D_(st)+1 subset.eq closure(D_(st))$. Taking closures and iterating gives $E subset.eq closure(D_(st))$. Now $D_(st) subset.eq D subset.eq E$, and taking the closure does not change the accumulation points. $square.stroked.tiny$

= 3. Initial segments

A family $A$ is admissible [1, Definition 1.8] if its minimum lengths satisfy $ell_A(2n) lt.eq ell_A(n)+1$ and $ell_A(n) lt.eq floor(log_2 n)+nu_2(n)-1$, where $nu_2(n)$ counts the ones in the binary expansion. Define $D^A$ and $D^A_(st)$ using $ell_A$.

*Theorem 3.* For every admissible family and integer $k gt.eq 1$, both $D^A ∩ [0,k]$ and $D^A_(st) ∩ [0,k]$ have order type $omega^k$.

_Proof._ Take $E$ for ordinary chains. Every $A$-defect differs from the ordinary defect by a nonnegative integer, so $D^A subset.eq E$. The lemma gives $E^((k))=E+k subset.eq [k,infinity)$, where the superscript denotes repeated derivation.

A bounded well-ordered set of order type at least $omega^k$ has the supremum of its first $omega^k$ elements in its $k$th derived set. For $k=1$ this is immediate. For $k>1$ split these elements into consecutive blocks of type $omega^(k-1)$ and apply induction to their strictly increasing suprema. Hence for $s<k$ the part of $D^A$ up to $s$ has order type less than $omega^k$. No positive integer is a defect, since only powers of two can have integral defect and admissibility gives them defect zero. Thus the order type up to $k$ cannot exceed $omega^k$, as the next element would lie below $k$. Altman [1, Theorem 6.4] gives the matching lower bound even for stable defects. $square.stroked.tiny$

This proves Altman’s Conjecture 8.1 and answers his Question 8.2. Indeed the supremum of the first $omega^k$ defects is exactly $k$ in both cases.

For ordinary or star chains, put $F=closure(D)$. It has order type $omega^omega$, since it contains $D$ and each bounded part is a finite union of translates of bounded parts of $D_(st)$. With the one-based indexing of [2], the formula $F^((j))=F+j$ reads
$ F(omega^j alpha)=F(alpha)+j quad (1 lt.eq alpha < omega^omega, j gt.eq 0). $
Indeed, in a closed well-ordered set the limit points occur at the nonzero limit ordinals, and iteration gives the nonzero multiples of $omega^j$. This proves the closure form of [2, Conjecture A.4]. The right side in the arXiv version uses $D(alpha)$, but already $j=0$ requires the closure there as well.

= References

\[1\] H. Altman. #link("https://doi.org/10.1016/j.tcs.2017.12.002")[Internal structure of addition chains: Well-ordering]. _Theoret. Comput. Sci._ *721* (2018), 54–69.

\[2\] H. Altman and J. Arias de Reyna. #link("https://doi.org/10.1142/S1793042126500697")[Integer complexity: Stability and self-similarity]. _Int. J. Number Theory_ *22* (2026). #link("https://arxiv.org/pdf/2111.00671#page=38")[Appendix A].

\[3\] J. Arias de Reyna. #link("https://math.colgate.edu/~integers/y21/y21.pdf#page=2")[Arithmetical self-similar compact sets]. _Integers_ *24* (2024), A21.

\[4\] P. Masierak. #link("https://arxiv.org/abs/2611.37265")[Effective stabilization of shortest addition chains under repeated doubling]. arXiv:2611.37265 (2026).
