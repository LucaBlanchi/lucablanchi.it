#show: paper.with(
  title: "Minimum Total Index of Normal Coverings of Symmetric and Alternating Groups",
  abstract: "We minimize the sum of the subgroup indices in a normal covering. For symmetric groups of sufficiently large odd degree and alternating groups of sufficiently large even degree, we determine the minimum and the unique minimizing family up to conjugacy. For symmetric groups of even degree we determine the order of the correction to the index of the two-block stabilizer. In alternating groups of odd degree the minimum is asymptotic to the least index of a proper subgroup containing a full cycle.",
  date: "2026-12-07",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
= 1. The minimum total index

A normal covering of a finite group $G$ is a family of proper subgroups whose conjugates cover $G$. Write $beta(G)$ for the minimum of the sum of their indices, with value $infinity$ if no covering exists. This sum is the degree of the action on the disjoint union of the coset spaces. Each element fixes a point and there is no common fixed point. For $G=A_n$ or $S_n$, $n>=5$, every such action is faithful: a nontrivial kernel would contain $A_n$, forcing every proper stabilizer to contain it, which is impossible in a covering.

The normal covering number minimizes the number of subgroup classes. Cycle partitions and the restrictions imposed by block systems play a central role in its study [1, 2]. The sum of the indices measures a different quantity. For instance, for a square-free monic integer polynomial with Galois group $G$ and no rational root, the indices of the root stabilizers, one per orbit, are the degrees of the irreducible factors. A root modulo almost every prime requires that these stabilizers form a normal covering, by Chebotarev [6, Proposition 2.2]. Thus $beta(G)$ bounds the total degree from below. For the factor-count problem and the additional local conditions at ramified primes, see [3].

In $S_n$ write $H_k$ for a $k$-set stabilizer and $W_b$ for the stabilizer of a partition into $b$ equal blocks, where $1<b<n$ divides $n$. In $A_n$ use their intersections with $A_n$. Both kinds of stabilizer in $S_n$ contain odd permutations, so their indices are unchanged on intersection and their $S_n$-conjugates give a single family of $A_n$-conjugates.

*Theorem 1.* For all sufficiently large $n$ the following hold.

(i) For odd $n$, $beta(S_n)=2^(n-1)+1$. The unique minimum covering consists of $A_n$ and the $H_k$ with $1<=k<n/2$.

(ii) For $n=2m$,
$ beta(A_n)= 1/2 binom(n,m) + sum_(1<=k<m, k " odd") binom(n,k). $
The unique minimum covering consists of $W_2$ and the indicated $H_k$ in $A_n$. In both statements uniqueness allows conjugating the subgroups individually and reordering them.

(iii) For even $n$,
$ beta(S_n)= 1/2 binom(n,n/2) + Theta(binom(n,floor(n/3))). $

(iv) For odd $n$, let $c_n$ be the least index in $A_n$ of a proper subgroup containing an $n$-cycle. Then $beta(A_n) / c_n -> 1$. For composite $n$ with least prime divisor $q$ we have $c_n=n! / (((n/q)!)^q q!)$. For primes $p$, $log c_p=p log p-p+O((log p)^2)$.

= 2. Subgroup indices

If an intransitive subgroup contains a permutation with two cycles of lengths $k,n-k$, its two orbits must be the cycle supports. It lies in $H_k$, has index at least $binom(n,k)$ and meets no other two-cycle type. Equality forces the full set stabilizer.

For a primitive subgroup of $S_n$ not containing $A_n$, Maróti's Corollary 1.1(ii) gives order less than $50 n^sqrt(n)$ [4]. In either ambient group the index consequently exceeds $2^n$ for large $n$. Every imprimitive transitive subgroup lies in some $W_b$, of index $I_b=n! / (((n/b)!)^b b!)$. We record two estimates:
$ I_b > 2^n quad (3<=b<=n/2), quad min_b I_b=I_q $
where the minimum is over proper block systems and $q$ is the least prime divisor of composite $n$.

Indeed, the logarithm of the denominator extends to the convex function $F(x)=x log Gamma(1+n/x)+log Gamma(1+x)$. Convexity follows from log-convexity of $Gamma$: the first summand is the perspective of the convex function $t mapsto log Gamma(1+t)$ (apply convexity with weights proportional to the two values of $x$). On $[3,n/2]$ it suffices to check the endpoints. By Stirling's formula, $log(n!)-F(3)=n log 3+O(log n)$ and $log(n!)-F(n/2)=(n/2)log n+O(n)$. On $[q,n/q]$ the larger endpoint value is $F(q)$: with $r=n/q$ the ratio of the two denominators is $(r!)^(q-1)/(q!)^(r-1)>=1$, since $(t!)^(1/(t-1))$ increases for integers $t>=2$ by $(t+1)^(t-1)>=t!$.

= 3. Exact minima

For odd $n$, the family in (i) covers: an odd permutation has at least two cycles and hence preserves a set of size between 1 and $(n-1)/2$. The total index is $2+sum_(k=1)^((n-1)/2) binom(n,k)=2^(n-1)+1$. In a covering of at most this cost, §2 excludes all transitive subgroups except $A_n$, since an odd degree admits no two-block system. The full cycle forces $A_n$. Each type $(k,n-k)$ is odd and forces a different intransitive subgroup of index at least $binom(n,k)$. Equality forces the listed stabilizers.

Now let $n=2m$. A permutation belongs to a conjugate of $W_2$ precisely when it preserves a union of cycles of size $m$ or all its cycles have even length. In the latter case one alternates the two block colors around every cycle. Conversely, interchanging the blocks forces even cycle lengths. In an even degree the number of odd cycles is even. If there are any, either one has odd length below $m$ or there are just two cycles of length $m$. This proves coverage in (ii), including split classes by the conjugacy observation in §1.

Its cost is less than $2^(n-1)$ for large $n$: the odd terms below the middle sum to at most $2^(n-2)$ and $binom(n,m)=o(2^n)$. Hence each transitive member of a minimum covering lies in a two-block stabilizer. Such a member misses every type $(k,n-k)$ for odd $k<m$. Each of these types therefore requires its own intransitive subgroup, of index at least $binom(n,k)$. None of these subgroups can meet type $(m,m)$. Covering that type costs at least $binom(n,m)/2$, with equality only at $W_2$, since an intransitive subgroup costs at least $binom(n,m)$. This proves (ii) and uniqueness.

= 4. The remaining degrees

For (iii), $W_2$, $A_n$, and the $H_k$ with $k<=n/3$ cover $S_n$: every odd permutation other than a full cycle has at least three cycles. The extra cost over $I_2$ is $O(binom(n,floor(n/3)))$, since successive binomial coefficients below $n/3$ decrease by a factor at most $1/2$ when read backwards. In particular the entire cost is below $2^n$ for large $n$. A full cycle forces a transitive subgroup and hence, by §2 and odd parity, one inside $W_2$, costing at least $I_2$. To force a second subgroup, choose one of the following odd types:
$ cases((2r-1,2r,2r+1) & n=6r, (2r,2r+1,2r+1) & n=6r+2, (2r+1,2r+1,2r+2) & n=6r+4). $
For large $r$ the parts are all below $n/2$, no pair sums to $n/2$, and at least one part is odd. Hence the type misses both $W_2$ and $A_n$. It forces an intransitive subgroup with a smallest orbit of size between the least part and $n/2$. Its index is at least the binomial coefficient at the least part, which is within one of $floor(n/3)$ and gives the asserted order.

Finally, a covering in odd degree must meet the full cycles. For composite $n$, $W_q$ contains a full cycle (use residue classes modulo $q$ along the cycle), and its intersection with $A_n$ meets both split classes by odd conjugation inside $W_q$. Its order before intersection exceeds the primitive bound of §2 for large $n$: writing $r=n/q>=sqrt(n)$ gives $log((r!)^q q!)>=n log r-n$. Thus $c_n=I_q$ by the imprimitive minimum. For prime $p$, any subgroup containing a full cycle meets both split classes: on the residues modulo $p$ multiplication by a generator of the units is an odd permutation and normalizes the cycle subgroup of translations. The subgroup is primitive. Jones's Theorem 1.2 with no fixed points [5] puts a proper subgroup of $A_p$ of this kind in the affine or projective semilinear cases, apart from finitely many exceptions. In the affine case its order is at most $p(p-1)$. In the projective case $p=(t^d-1)/(t-1)$ gives $d=O(log p)$ and $t^(d-1)<=p$, so even the full semilinear group has order at most $t^(d^2)log_2(t)=p^(O(log p))$. Stirling's formula yields the stated estimate for $log c_p$.

In both cases one subgroup of index $c_n$ covers all full cycles. Every other even permutation of odd degree has at least three cycles, so the $H_k$ with $k<=n/3$ suffice at extra cost $O(binom(n,floor(n/3)))=o(2^n)$. Since $c_n>2^n$ for large odd $n$ by the preceding estimates, this proves (iv).

= References

\[1\] D. Bubboloni, C. E. Praeger and P. Spiga. #link("https://www.sciencedirect.com/science/article/pii/S0021869313002871")[Normal coverings and pairwise generation of finite alternating and symmetric groups]. Journal of Algebra (2013).

\[2\] S. Eberhard and C. Mellon. #link("https://doi.org/10.1112/blms.70154")[Normal covering numbers for $S_n$ and $A_n$ and additive combinatorics]. Bulletin of the London Mathematical Society (2025).

\[3\] D. Bubboloni and J. Sonn. #link("https://arxiv.org/abs/1507.08593")[Intersective $S_n$ polynomials with few irreducible factors]. arXiv:1507.08593.

\[4\] A. Maróti. #link("https://www.renyi.hu/~maroti/primitive.pdf")[On the orders of primitive groups]. Journal of Algebra 258 (2002), 631–640.

\[5\] G. A. Jones. #link("https://arxiv.org/abs/1209.5169")[Primitive permutation groups containing a cycle]. Bulletin of the Australian Mathematical Society 89 (2014), 159–165.

\[6\] C. Elsholtz, B. Klahn and M. Technau. #link("https://arxiv.org/abs/2206.13466")[On polynomials with roots modulo almost all primes]. Acta Arithmetica 205 (2022).
