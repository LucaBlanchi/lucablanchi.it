#show: paper.with(
  title: "Minimum Total Index of Normal Coverings of Symmetric and Alternating Groups",
  abstract: "We minimize the sum of the subgroup indices in a normal covering. We determine the minimum for symmetric and alternating groups of all sufficiently large degrees and classify the minimizing families. For alternating groups of odd composite degree at least 15 the unique minimum uses a block system with as few blocks as possible and an initial interval of set stabilizers; the endpoint depends on the degree modulo nine. In prime degree greater than 36 we give the exact cost beyond that of covering the full cycles. For almost all primes this also determines when a covering of minimum total index has minimum cardinality.",
  date: "2026-12-07",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
= 1. The minimum total index

A normal covering of a finite group $G$ is a family of proper subgroups whose conjugates cover $G$. Write $beta(G)$ for the minimum of the sum of their indices, with value $infinity$ if no covering exists. This sum is the degree of the action on the disjoint union of the coset spaces. Each element fixes a point and there is no common fixed point. For $G=A_n$ or $S_n$, $n>=5$, every such action is faithful: a nontrivial kernel would contain $A_n$, forcing every proper stabilizer to contain it, which is impossible in a covering.

The normal covering number minimizes the number of subgroup classes. Cycle partitions and the restrictions imposed by block systems play a central role in its study [1, 2]. The sum of the indices measures a different quantity. For a fixed Galois extension $L/QQ$ with group $S_n$ or $A_n$ ($n>=5$), $beta(G)$ is exactly the least degree of a monic square-free integer polynomial with splitting field $L$, no rational root, and a root modulo almost every prime. Indeed, the root stabilizers, one per orbit, form a normal covering by Chebotarev [6, Proposition 2.2], and their indices sum to the degree. Conversely, for each subgroup in a minimum covering take the minimal polynomial of an integral primitive element of its fixed field, translating the generators by integers to make the factors distinct. The product has the stated root properties, and its splitting field is $L$ because the coset action is faithful. For the factor-count problem and the additional local conditions at ramified primes, see [3].

In $S_n$ write $H_k$ for a $k$-set stabilizer and $W_b$ for the stabilizer of a partition into $b$ equal blocks, where $1<b<n$ divides $n$. In $A_n$ use their intersections with $A_n$. Both kinds of stabilizer in $S_n$ contain odd permutations, so their indices are unchanged on intersection and their $S_n$-conjugates give a single family of $A_n$-conjugates.

*Theorem 1.* Parts (i)–(iii) hold for all sufficiently large degrees of the indicated parity. The ranges in (iv) and (v) are explicit.

(i) For odd $n$, $beta(S_n)=2^(n-1)+1$. The unique minimum covering consists of $A_n$ and the $H_k$ with $1<=k<n/2$.

(ii) For $n=2m$,
$ beta(A_n)= 1/2 binom(n,m) + sum_(1<=k<m, k " odd") binom(n,k). $
The unique minimum covering consists of $W_2$ and the indicated $H_k$ in $A_n$. In both statements uniqueness allows conjugating the subgroups individually and reordering them.

(iii) For even $n$, put $t=floor(n/3)$. Let $K$ consist of the integers from $1$ to $t$, omitting $t$ if $n equiv 0 mod 6$ and omitting $t-1$ if $n equiv 4 mod 6$. Then
$ beta(S_n)= 1/2 binom(n,n/2) + 2 + sum_(k in K) binom(n,k). $
The unique minimum covering consists of $W_2$, $A_n$, and the $H_k$ for $k in K$, up to individual conjugacy and reordering.

(iv) Let $n>=15$ be odd and composite, $q$ its least prime divisor and $r=n/q$. Set
$ s=cases(floor(n/3) & q>3, r-2 & q=3 " and " r equiv 1 mod 3, r-1 & q=3 " and " r equiv.not 1 mod 3). $
Then
$ beta(A_n)= n! / ((r!)^q q!) + sum_(k=1)^s binom(n,k). $
Up to conjugacy and reordering the unique minimum covering consists of $W_q$ and $H_1,...,H_s$ in $A_n$. The remaining odd composite degree has $beta(A_9)=285$.

(v) For every prime $p>36$, put $t=floor(p/3)$ and let $c_p$ be the least index of a proper subgroup of $A_p$ containing a full cycle. Then
$ beta(A_p) = c_p + sum_(k=1)^t binom(p,k). $
The minimum coverings consist precisely of one such subgroup of index $c_p$ and one conjugate of each $H_1,...,H_t$ in $A_p$. Except at projective degrees, $c_p=(p-2)!$; the finite list determining it in all cases is given in §6.

The ordinary covering number $sigma(G)$ counts individual subgroups whose union is $G$. It satisfies $sigma(G)<=beta(G)$: a subgroup has at most its index many conjugates. For maximal subgroups of a nonabelian simple group the two numbers being charged per conjugacy class coincide, since each subgroup is self-normalizing; the ordinary problem also permits partial conjugacy classes. In particular (iv) for $n equiv 3 mod 18$ already follows in value from Fumagalli, Garonzi and Gheri's stronger ordinary covering theorem and their covering construction [7, Theorem 2]. The same distinction applies to Maróti's ordinary covering results in odd symmetric degree and in alternating degree congruent to two modulo four [8], and to Swartz's theorem in symmetric degree divisible by six [9]. In the symmetric constructions the normal subgroup $A_n$ contributes one ordinary component and has index two.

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

= 4. Symmetric groups of even degree

Put $m=n/2$ and $s=max K$. The proposed family covers all even permutations and all full cycles. An odd permutation with at least five cycles has a part of size at most $n/5$, hence in $K$ for large $n$. For a permutation with exactly three cycles, counting fixed points as cycles, the least part is at most $t$. If $n=3t$ and the least part is the omitted $t$, all three parts are even. If $n=3t+1$ and the least part is the omitted $t-1$, either a part equals $t$ or the type is $(t-1,t-1,t+3)$ or $(t-1,t+1,t+1)$. Both latter types have only even parts. Thus $W_2$ covers every outstanding type by the criterion in §3.

We first restrict which subgroups can occur at this cost. The cost in addition to $I_2$ is less than $binom(n,s+1)$. Indeed $n>=3s+1$, so by the ratios of consecutive terms,
$ sum_(k=0)^s binom(n,k) <= binom(n,s) (2s+2)/(s+2), quad
  binom(n,s+1) >= binom(n,s) (2s+1)/(s+1). $
The difference between the right sides (second minus first) exceeds one for large $s$. Also $I_2+binom(n,s+1)<2^n$ for large $n$, since both binomial coefficients are at most the central one, which is $o(2^n)$.

Every member of a minimum covering is maximal: enlarging a proper subgroup to a maximal one reduces its index and preserves coverage. By §2 the only possible transitive maximal members at this cost are $A_n$ and conjugates of $W_2$. The full cycle is odd and forces $W_2$. The remaining budget excludes every intransitive maximal subgroup $H_j$ with $s<j<=m$, by the strict binomial bound above. A type $(j,n-j)$ with odd $s<j<m$ now forces $A_n$: its unequal odd parts exclude $W_2$ and its only proper invariant subset sizes are $j,n-j$.

It remains to force each $H_k$ with $k in K$. Let $a$ be the least odd integer greater than $s$ and put $b=n-k-a$. For $n=6r,6r+2,6r+4$, respectively, the pairs $(s,a)$ are $(2r-1,2r+1)$, $(2r,2r+1)$ and $(2r+1,2r+3)$. Thus $b>s$ except when $n=6r+4$ and $k=s$, treated below. If $b=m$, replace $(a,b)$ by $(a+2,b-2)$. Both parts still exceed $s$ and neither equals $m$ for large $n$. The type $(k,a,b)$ is odd, has an odd part, and has no subset of parts summing to $m$: for three parts this would require one part to equal $m$. It therefore misses $A_n$ and $W_2$. Its only nonempty subset sum at most $s$ is $k$, forcing $H_k$. In the exceptional case the type $(s,s,s+1)$ has the same properties. This proves (iii), including uniqueness.

= 5. Alternating groups of odd composite degree

Write $n=q r$ as in (iv), first with $n>=15$. The full cycles belong to $W_q$ up to conjugacy: use residue classes modulo $q$ along a cycle. The odd permutations normalizing $W_q$ in §1 ensure that its intersection with $A_n$ meets both split classes.

*The block subgroup is forced.* Its index $I_q$ exceeds $2^n$. Indeed $I_q/2^(q r)$ increases with $r>=3$ at fixed $q>=3$, since the ratio for consecutive $r$ is at least $(q r/(2(r+1)))^q>1$. For $q=3$ start at $r=5$. For $q>=5$ start at $r=3$: the ratio of successive indices at $r=3$ as $q$ grows is $(3q+1)(3q+2)/2>8$, and the inequality holds at $q=5$.

Any other block number $b>q$ has $I_b>=2I_q$. To see this let $D_b=n! / I_b$. For $r>q$ the endpoint ratio from §2 satisfies
$ D_q/D_r=(r!)^(q-1)/(q!)^(r-1)= product_(j=q+1)^r (j^(q-1))/(q!) >= 2^(r-q). $
Each factor is at least two by comparing its numerator to $2 times 3 times dots times q$. Convexity of $F$ in §2 now gives $F(q)-F(b)>=(b-q)log 2$. For $r=q$ there is no competing block number.

A primitive proper subgroup of $A_n$ also has index greater than $2I_q$: by Maróti it suffices that $(r!)^q q!>200 n^sqrt(n)$. For $n>=81$, its logarithm is at least $n log r-n>=(n/4)log n$, since $r>=sqrt(n)$ and $log n>4$. This exceeds $sqrt(n)log n+log 200$. For the odd composite integers from 15 to 79 direct integer comparison gives even $(r!)^q q!>200 n^ceil(sqrt(n))$.

A non-full even permutation has at least three cycles. Thus $W_q$ and the $H_k$ up to $t=floor(n/3)$ already cover at cost less than $2I_q$. By maximality of every minimum member, covering a full cycle forces $W_q$. The remaining budget excludes any further transitive subgroup, since each costs at least $I_q$.

*The three-cycle types.* For a permutation with three cycle lengths, membership in a conjugate of $W_q$ is equivalent to one of the following conditions:
- $q$ divides every length;
- $r$ divides every length;
- one length is $i r$ and $q-i$ divides each other length.

Indeed an orbit of $h$ blocks contains a collection of cycles of total length $h r$, each divisible by $h$. Conversely, in each cycle of such a collection color successive points cyclically with $h$ colors. Each color occurs $r$ times in the collection, giving the required blocks. Partitioning the three cycles among one, three or two block orbits gives the list (compare [2, Lemma 3.1]).

For $q=3$, a type with all parts at least $r$ is either a full cycle or $(r,r,r)$. If $r equiv 1 mod 3$, the only further even types having every part at least $r-1$ are $(r-1,r,r+1)$ and $(r-1,r-1,r+2)$. In the first the parts beside $r$ are even; in the second all are divisible by three. Thus the proposed family covers in all cases. With $s$ as in (iv), $n>=3s+1$, so the binomial inequalities of §4 give $sum_(k=1)^s binom(n,k)<binom(n,s+1)$. Once $W_q$ is paid for, the only affordable maximal intransitive subgroups are therefore the $H_k$ with $k<=s$.

We force each of these by finding three parts outside $W_q$ with $k$ the only positive subset sum at most $s$. For $q=3$ and $k<=r-3$ use $(k,r+d,2r-k-d)$, taking $d$ in $\{1,2\}$ with $3$ not dividing $r+d$. The larger parts lie strictly between $r$ and $2r$. For $k=r-2$ take $(r-2,r,r+2)$: the parts beside $r$ are odd. If $k=r-1$ is required, use $(r-1,r-1,r+2)$; the condition $r equiv.not 1 mod 3$ rules out divisibility of all three parts by three. The criterion above excludes each type.

Suppose $q>=5$, so $s=t$. First take $r>45$. For $k<=t-12$ choose $a$ among $t+1,...,t+12$ and put $b=n-k-a>t$. Exclude choices with $r$ dividing $a$ or $b$ (at most two). If $q$ divides $k$, exclude multiples of $q$ for $a$ (at most three). If $r$ divides $k$, exclude multiples of $q-k/r$ for $a$ (at most three, since $q-k/r>=2q/3>=10/3$). Some choice remains. Applying the criterion to $(k,a,b)$ proves the assertion.

For $t-12<k<=t$ use $a=floor((n-k)/2)$ and $b=n-k-a$. If all three lengths are divisible by $q$, replace $(a,b)$ by $(a-1,b+1)$. All lengths are within 13 of $n/3$, whose distance from a multiple of $r$ is $r/3>15$ because $3$ does not divide $q$. Thus no part is a multiple of $r$. The adjustment preserves the required subset sums: before adjustment $a>=t$, with equality only if $k=t$; if adjustment is needed then $a=b$ and $a>=t+2$. Indeed $a=b=t+1$ would give $k=t-1$ or $t$, and a prime $q>=5$ cannot divide both $k$ and $t+1$. The three lengths now fail every block criterion. For $r<=45$ the same witnesses can be found by a finite search: for each admissible pair $(q,r)$ and each $k<=t$, try $k<=a<=floor((n-k)/2)$ with $b=n-k-a$, rejecting the three block criteria and any subset sum in $[1,t]$ different from $k$. All 80 pairs admit a witness for every $k$. These witnesses force the entire proposed family, proving uniqueness.

*Degree nine.* A three-block stabilizer has index 280. By Jones [5], every primitive subgroup containing a full cycle lies, up to relabeling, in $M=upright("PΓL")_2(8)$ of index 120 in $A_9$. This group meets exactly one split class of full cycles: enumerating its 1512 permutations gives 504 full cycles, all of the same class. The class is detected by the parity of the list obtained by following the cycle from a fixed point of departure. Thus covering both classes costs at least 240. Two copies of $M$ interchanged by odd conjugation attain this and also cover $(3,3,3)$ by cubing a full cycle. Adding $H_1,H_2$ covers the remaining types for a total of 285. At this cost the residual budget is at most 45. Types $(1,3,5)$ and $(2,2,5)$ cannot lie in an imprimitive subgroup by the block criterion, or in a proper primitive subgroup because a power is a single 5-cycle fixing four points [5, Corollary 1.3]. They force $H_1$ and $H_2$, respectively, at costs 9 and 36. This proves equality. For comparison the ordinary covering number of $A_9$ was determined in [10].

#let check-path = "/ai-math/checks/odd-composite-coverings.py"
#let finite-checks = if sys.inputs.at("format", default: "pdf") == "html" {
  html.elem("a", attrs: (href: check-path, download: "odd-composite-coverings.py"), [finite checks for this section])
} else {
  link("https://lucablanchi.it" + check-path, [finite checks for this section])
}
The #finite-checks use Python 3 and integer arithmetic. For degree nine the enumeration uses fractional linear transformations over the field of eight elements composed with its three field automorphisms.

= 6. Alternating groups of prime degree

Take $n=p>36$ prime. Every subgroup containing a $p$-cycle meets both split classes: on the residues modulo $p$, multiplication by a generator of the units normalizes the group of translations and is an odd permutation. Every other even permutation has at least three cycles, so the right side of (v) is an upper bound. After covering a full cycle, at most $sum_(k=1)^t binom(p,k)<binom(p,t+1)$ is available in a minimum covering. The inequality follows from the two binomial bounds in §4 with $s=t$, since $p>=3t+1$. Every intransitive member of a minimum covering must therefore be an $H_j$ with $j<=t$, up to conjugacy: it is maximal and its smaller orbit costs $binom(p,j)$.

For each $1<=k<=t$ we exhibit a type $(k,a,b)$ that forces $H_k$. Take $a=floor((p-k)/2)$ and $b=p-k-a$, except that for $k=1$ take $a=(p-3)/2$ and $b=(p+1)/2$. The parts are ordered. For $k<t$ both larger parts exceed $t$; for $k=t$ both are at least $t$. Thus the only nonempty subset sum at most $t$ is $k$. A permutation of this type is even and its parts have gcd one because their sum is prime. In prime degree every transitive subgroup is primitive. By Eberhard and Mellon's classification of types with three cycles [2, Lemma 3.2], a type with these properties in a proper transitive subgroup of $A_p$ must be $(1,(p-1)/2,(p-1)/2)$ or have ordered parts $(x,y,(u-1)x y)$ for a prime power $u$. The affine type is excluded by the unequal larger parts when $k=1$. In the projective case the largest part is a multiple of the middle part. Here $0<=b-a<=2<a$, so this is possible only if $b=a$ and $(u-1)k=1$, which would require $k=1$. The unequal parts chosen for $k=1$ exclude this too. Hence every listed $H_k$ is necessary. Their cost exhausts the upper bound once one full-cycle subgroup is counted, proving the formula and the characterization.

To compute $c_p$, Jones's Theorem 1.2 [5] gives the list of overgroups of a full cycle, up to containment and relabeling. At $p>36$ take the affine group $upright("AGL")_1(p)$ and all projective semilinear groups $upright("PΓL")_d(u)$ in their point actions for which $p=(u^d-1)/(u-1)$, $d>=2$ and $u$ is a prime power. Intersect each with $A_p$ and take the least index. All entries contain a full cycle (a translation or a Singer cycle). If the projective list is empty, the affine intersection has order $p(p-1)/2$ by the odd multiplier above, giving $c_p=(p-2)!$. The projective exceptions have density zero among the primes [2, Remark 4.4]. Even there, $u^(d-1)<=p$ and $d=O(log p)$ give semilinear group order at most $u^(d^2)log_2(u)=p^(O(log p))$, so $log c_p=p log p-p+O((log p)^2)$ by Stirling.

There is a distinction even between the optimal families for the two objectives. At nonprojective primes $p>36$, Eberhard and Mellon [2, Proposition 4.3] give the minimum number of components as $floor((p+1)/3)$. Every covering of minimum total index has $t+1$ components. It therefore also minimizes cardinality for $p equiv 2 mod 3$, whereas for $p equiv 1 mod 3$ the two minima cannot be attained by the same covering.

= References

\[1\] D. Bubboloni, C. E. Praeger and P. Spiga. #link("https://www.sciencedirect.com/science/article/pii/S0021869313002871")[Normal coverings and pairwise generation of finite alternating and symmetric groups]. Journal of Algebra (2013).

\[2\] S. Eberhard and C. Mellon. #link("https://doi.org/10.1112/blms.70154")[Normal covering numbers for $S_n$ and $A_n$ and additive combinatorics]. Bulletin of the London Mathematical Society (2025).

\[3\] D. Bubboloni and J. Sonn. #link("https://arxiv.org/abs/1507.08593")[Intersective $S_n$ polynomials with few irreducible factors]. arXiv:1507.08593.

\[4\] A. Maróti. #link("https://www.renyi.hu/~maroti/primitive.pdf")[On the orders of primitive groups]. Journal of Algebra 258 (2002), 631–640.

\[5\] G. A. Jones. #link("https://arxiv.org/abs/1209.5169")[Primitive permutation groups containing a cycle]. Bulletin of the Australian Mathematical Society 89 (2014), 159–165.

\[6\] C. Elsholtz, B. Klahn and M. Technau. #link("https://arxiv.org/abs/2206.13466")[On polynomials with roots modulo almost all primes]. Acta Arithmetica 205 (2022).


\[7\] F. Fumagalli, M. Garonzi and P. Gheri. #link("https://doi.org/10.1016/j.jcta.2024.105870")[On the maximal number of elements pairwise generating the finite alternating group]. Journal of Combinatorial Theory, Series A 205 (2024), 105870.

\[8\] A. Maróti. #link("https://www.renyi.hu/~maroti/cover3.pdf")[Covering the symmetric groups with proper subgroups]. Journal of Combinatorial Theory, Series A 110 (2005), 97–111.

\[9\] E. Swartz. #link("https://arxiv.org/abs/1410.7524")[On the covering number of symmetric groups having degree divisible by six]. Discrete Mathematics 339 (2016).

\[10\] M. Epstein, S. S. Magliveras and D. Nikolova-Popova. #link("https://combinatorialpress.com/jcmcc-articles/volume-101/the-covering-numbers-of-mathbba_9-and-mathbba_11/")[The covering numbers of $A_9$ and $A_11$]. Journal of Combinatorial Mathematics and Combinatorial Computing 101 (2017), 23–36.
