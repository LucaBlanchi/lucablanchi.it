#show: paper.with(
  title: "Minimum Total Index of Normal Coverings of Alternating Groups of Odd Degree",
  abstract: "For the alternating group of odd composite degree at least 15, we determine the unique normal covering minimizing the sum of the subgroup indices. The least prime divisor specifies the block stabilizer. We determine exactly which set stabilizers must accompany it. The value in degrees congruent to 3 modulo 18 already follows from the ordinary covering theorem of Fumagalli, Garonzi and Gheri. In prime degree greater than 36 we determine the exact additional cost of covering the elements other than full cycles. At nonprojective primes a covering of minimum total index also minimizes the number of subgroup classes in degrees congruent to 2 modulo 3 and requires one extra class in degrees congruent to 1 modulo 3.",
  date: "2026-12-07",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
= 1. Minimum total index and minimum cardinality

A normal covering of a finite group $G$ is a family of proper subgroups whose conjugates cover $G$. Write $beta(G)$ for the minimum of the sum of their indices, with value $infinity$ if no covering exists. This sum is the degree of the action on the disjoint union of the coset spaces. Each element fixes a point and there is no common fixed point. For $G=A_n$ or $S_n$, $n>=5$, every such action is faithful: a nontrivial kernel would contain $A_n$, forcing every proper stabilizer to contain it, which is impossible in a covering.

Write $gamma(G)$ for the minimum number of subgroup classes in a normal covering [1, 2]. The ordinary covering number $sigma(G)$ counts individual subgroups. Since a subgroup has at most its index many conjugates, $sigma(G)<=beta(G)$. For $n equiv 3 mod 18$, $n>=21$, the value of $beta(A_n)$ follows from the ordinary minimum and the covering of Fumagalli, Garonzi and Gheri [7, Theorem 2]. Their work also identifies the role of the least prime divisor in odd composite degree [7, §3.1]. Theorem 1 determines which set stabilizers must accompany the block stabilizer throughout the odd composite range.

In $S_n$ write $H_k$ for a $k$-set stabilizer and $W_b$ for the stabilizer of a partition into $b$ equal blocks, where $1<b<n$ divides $n$. In $A_n$ use their intersections with $A_n$. Both kinds of stabilizer in $S_n$ contain odd permutations, so their indices are unchanged on intersection and their $S_n$-conjugates give a single family of $A_n$-conjugates. Throughout, uniqueness is up to conjugating the subgroups individually and reordering them.

*Theorem 1 (odd composite degree).* Let $n>=15$ be odd and composite, $q$ its least prime divisor and $r=n/q$. Set
$ s=cases(floor(n/3) & q>3, r-2 & q=3 " and " r equiv 1 mod 3, r-1 & q=3 " and " r equiv.not 1 mod 3). $
Then
$ beta(A_n)= n! / ((r!)^q q!) + sum_(k=1)^s binom(n,k). $
The unique minimum covering consists of $W_q$ and $H_1,...,H_s$ in $A_n$. The remaining odd composite degree has $beta(A_9)=285$.

*Theorem 2 (prime degree).* For every prime $p>36$, put $t=floor(p/3)$ and let $c_p$ be the least index of a proper subgroup of $A_p$ containing a full cycle. Then
$ beta(A_p) = c_p + sum_(k=1)^t binom(p,k). $
The minimum coverings consist precisely of one such subgroup of index $c_p$ and one conjugate of each $H_1,...,H_t$ in $A_p$.

A prime $p$ is a projective degree if $p=(u^d-1)/(u-1)$ for some prime power $u$ and $d>=2$. These degrees have density zero among the primes [2, Remark 4.4].

*Corollary 3.* At a nonprojective prime $p>36$, every covering of $A_p$ of minimum total index has minimum cardinality if $p equiv 2 mod 3$, and has exactly one more class than the minimum if $p equiv 1 mod 3$.

Indeed, Theorem 2 gives $floor(p/3)+1$ classes, while Eberhard and Mellon [2, Proposition 4.3] give $gamma(A_p)=floor((p+1)/3)$.

For a fixed Galois extension $L/QQ$ with group $S_n$ or $A_n$ ($n>=5$), $beta(G)$ is exactly the least degree of a monic square-free integer polynomial with splitting field $L$, no rational root, and a root modulo almost every prime. Indeed, the root stabilizers, one per orbit, form a normal covering by Chebotarev [6, Proposition 2.2], and their indices sum to the degree. Conversely, for each subgroup in a minimum covering take the minimal polynomial of an integral primitive element of its fixed field, translating the generators by integers to make the factors distinct. The product has the stated root properties, and its splitting field is $L$ because the coset action is faithful. For the factor-count problem and the additional local conditions at ramified primes, see [3].

= 2. Proof in odd composite degree

Write $n=q r$ as in Theorem 1, first with $n>=15$. The full cycles belong to $W_q$ up to conjugacy: use residue classes modulo $q$ along a cycle. The odd permutations normalizing $W_q$ in §1 ensure that its intersection with $A_n$ meets both split classes.

*The block subgroup is forced.* Write $I_b=n! / (((n/b)!)^b b!)$ for the index of $W_b$. Then $I_q$ exceeds $2^n$. Indeed $I_q/2^(q r)$ increases with $r>=3$ at fixed $q>=3$, since the ratio for consecutive $r$ is at least $(q r/(2(r+1)))^q>1$. For $q=3$ start at $r=5$. For $q>=5$ start at $r=3$: the ratio of successive indices at $r=3$ as $q$ grows is $(3q+1)(3q+2)/2>8$, and the inequality holds at $q=5$.

Any other block number $b>q$ has $I_b>=2I_q$. To see this let $D_b=n! / I_b$. The function $F(x)=x log Gamma(1+n/x)+log Gamma(1+x)$ extends $log D_b$ and is convex: the first term is the perspective of the convex function $y mapsto log Gamma(1+y)$, and the second is convex as well. For $r>q$ the endpoint ratio satisfies
$ D_q/D_r=(r!)^(q-1)/(q!)^(r-1)= product_(j=q+1)^r (j^(q-1))/(q!) >= 2^(r-q). $
Each factor is at least two by comparing its numerator to $2 times 3 times dots times q$. Convexity now gives $F(q)-F(b)>=(b-q)log 2$. For $r=q$ there is no competing block number.

A primitive proper subgroup of $A_n$ also has index greater than $2I_q$: by Maróti’s bound $|M|<50 n^sqrt(n)$ for a primitive subgroup $M$ not containing $A_n$ [4, Corollary 1.1(ii)], it suffices that $(r!)^q q!>200 n^sqrt(n)$. For $n>=81$, its logarithm is at least $n log r-n>=(n/4)log n$, since $r>=sqrt(n)$ and $log n>4$. This exceeds $sqrt(n)log n+log 200$. For the odd composite integers from 15 to 79 direct integer comparison gives even $(r!)^q q!>200 n^ceil(sqrt(n))$.

A non-full even permutation has at least three cycles. Thus $W_q$ and the $H_k$ up to $t=floor(n/3)$ already cover at cost less than $2I_q$. Every member of a minimum covering is maximal, since enlargement reduces its index. Hence covering a full cycle forces $W_q$. The remaining budget excludes any further transitive subgroup, since each costs at least $I_q$.

*The three-cycle types.* For a permutation with three cycle lengths, membership in a conjugate of $W_q$ is equivalent to one of the following conditions:
- $q$ divides every length;
- $r$ divides every length;
- one length is $i r$ and $q-i$ divides each other length.

Indeed an orbit of $h$ blocks contains a collection of cycles of total length $h r$, each divisible by $h$. Conversely, in each cycle of such a collection color successive points cyclically with $h$ colors. Each color occurs $r$ times in the collection, giving the required blocks. Partitioning the three cycles among one, three or two block orbits gives the list (compare [2, Lemma 3.1]).

For $q=3$, an even permutation with all cycle lengths at least $r$ is either a full cycle or has type $(r,r,r)$. If $r equiv 1 mod 3$, the only further even types having every part at least $r-1$ are $(r-1,r,r+1)$ and $(r-1,r-1,r+2)$. In the first the parts beside $r$ are even; in the second all are divisible by three. Thus the proposed family covers in all cases.

For $n>=3s+1$, the ratios of consecutive binomial coefficients give
$ sum_(k=0)^s binom(n,k) <= binom(n,s) (2s+2)/(s+2), quad
  binom(n,s+1) >= binom(n,s) (2s+1)/(s+1). $
The second right-hand side exceeds the first by $binom(n,s) s/((s+1)(s+2))$, which grows without bound with $s$. With $s$ as in Theorem 1, $n>=3s+1$, so these bounds give $sum_(k=1)^s binom(n,k)<binom(n,s+1)$. Once $W_q$ is paid for, the only affordable maximal intransitive subgroups are therefore the $H_k$ with $k<=s$.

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

= 3. Proof in prime degree

Take $n=p>36$ prime. Every subgroup containing a $p$-cycle meets both split classes: on the residues modulo $p$, multiplication by a generator of the units normalizes the group of translations and is an odd permutation. Every other even permutation has at least three cycles, so the right side of Theorem 2 is an upper bound. After covering a full cycle, at most $sum_(k=1)^t binom(p,k)<binom(p,t+1)$ is available in a minimum covering. The inequality follows from the two binomial bounds in §2 with $s=t$, since $p>=3t+1$. Every intransitive member of a minimum covering must therefore be an $H_j$ with $j<=t$, up to conjugacy: it is maximal and its smaller orbit costs $binom(p,j)$.

For each $1<=k<=t$ we exhibit a type $(k,a,b)$ that forces $H_k$. Take $a=floor((p-k)/2)$ and $b=p-k-a$, except that for $k=1$ take $a=(p-3)/2$ and $b=(p+1)/2$. The parts are ordered. For $k<t$ both larger parts exceed $t$; for $k=t$ both are at least $t$. Thus the only nonempty subset sum at most $t$ is $k$. A permutation of this type is even and its parts have gcd one because their sum is prime. In prime degree every transitive subgroup is primitive. By Eberhard and Mellon's classification of types with three cycles [2, Lemma 3.2], a type with these properties in a proper transitive subgroup of $A_p$ must be $(1,(p-1)/2,(p-1)/2)$ or have ordered parts $(x,y,(u-1)x y)$ for a prime power $u$. The affine type is excluded by the unequal larger parts when $k=1$. In the projective case the largest part is a multiple of the middle part. Here $0<=b-a<=2<a$, so this is possible only if $b=a$ and $(u-1)k=1$, which would require $k=1$. The unequal parts chosen for $k=1$ exclude this too. Hence every listed $H_k$ is necessary. Their cost exhausts the upper bound once one full-cycle subgroup is counted, proving the formula and the characterization.

To compute $c_p$, Jones's Theorem 1.2 [5] gives the list of overgroups of a full cycle, up to containment and relabeling. At $p>36$ take the affine group $upright("AGL")_1(p)$ and all projective semilinear groups $upright("PΓL")_d(u)$ in their point actions for which $p=(u^d-1)/(u-1)$, $d>=2$ and $u$ is a prime power. Intersect each with $A_p$ and take the least index. All entries contain a full cycle (a translation or a Singer cycle). If the projective list is empty, the affine intersection has order $p(p-1)/2$ by the odd multiplier above, giving $c_p=(p-2)!$. At projective degrees, $u^(d-1)<=p$ and $d=O(log p)$ bound each semilinear group order by $u^(d^2)log_2(u)=p^(O(log p))$. Thus in either case $log c_p=p log p-p+O((log p)^2)$.

= 4. Symmetric groups and alternating groups of even degree

For completeness we give the minimizing families in the remaining degrees. All statements in this section hold for sufficiently large $n$. Maróti [8] determined the ordinary minimum for $S_n$ in odd degree and $A_n$ in degree congruent to two modulo four. Swartz [9, Theorem 1.1] determined it for $S_n$ in degree divisible by six, including uniqueness among coverings by maximal subgroups. In those symmetric cases the ordinary minimum is one below the total index: $A_n$ contributes one subgroup and has index two.

The index of a primitive subgroup not containing $A_n$ exceeds $2^n$ for large $n$ by [4]. The same holds for $W_b$ with $3<=b<=n/2$: by convexity of $F$ in §2 it suffices to check the endpoints. Stirling’s formula gives $log(n!)-F(3)=n log 3+O(log n)$ and $log(n!)-F(n/2)=(n/2)log n+O(n)$. An intransitive subgroup meeting a type $(k,n-k)$ lies in the stabilizer of its cycle supports and meets no other two-cycle type.

*Odd-degree symmetric groups.* The unique minimum consists of $A_n$ and all $H_k$ for $1<=k<n/2$, of total index $2^(n-1)+1$. Every odd permutation has at least two cycles and hence fixes a set of one of these sizes. At this cost the full cycle forces $A_n$, since no two-block system exists. Each odd type $(k,n-k)$ then forces its own set stabilizer.

*Even-degree alternating groups.* For $n=2m$ the unique minimum consists of $W_2$ and the $H_k$ with odd $k<m$, of total index $binom(n,m)/2+sum_(1<=k<m,k " odd") binom(n,k)$. A permutation preserves two equal blocks as a system exactly when some cycle lengths sum to $m$ or all lengths are even: in the latter case one alternates the blocks along each cycle. If there are odd lengths, there are at least two, so one is below $m$ unless the type is $(m,m)$. This proves coverage. The cost is below $2^n$ for large $n$, hence every transitive member lies in a two-block stabilizer. Each type $(k,n-k)$ for odd $k<m$ misses $W_2$ and forces a distinct intransitive member of index at least $binom(n,k)$. None meets $(m,m)$, which costs at least $binom(n,m)/2$, with equality only at $W_2$.

*Even-degree symmetric groups.* For even $n$, put $t=floor(n/3)$. Let $K$ consist of the integers from $1$ to $t$, omitting $t$ if $n equiv 0 mod 6$ and omitting $t-1$ if $n equiv 4 mod 6$. Then
$ beta(S_n)= 1/2 binom(n,n/2) + 2 + sum_(k in K) binom(n,k). $
The unique minimum covering consists of $W_2$, $A_n$, and the $H_k$ for $k in K$.

Put $m=n/2$ and $s=max K$. The proposed family covers all even permutations and all full cycles. An odd permutation with at least five cycles has a part of size at most $n/5$, hence in $K$ for large $n$. For a permutation with exactly three cycles, counting fixed points as cycles, the least part is at most $t$. If $n=3t$ and the least part is the omitted $t$, all three parts are even. If $n=3t+1$ and the least part is the omitted $t-1$, either a part equals $t$ or the type is $(t-1,t-1,t+3)$ or $(t-1,t+1,t+1)$. Both latter types have only even parts. Thus $W_2$ covers every outstanding type by the two-block criterion above.

We first restrict which subgroups can occur at this cost. The cost in addition to $I_2$ is less than $binom(n,s+1)$. This follows from $n>=3s+1$ and the binomial estimates in §2. Also $I_2+binom(n,s+1)<2^n$ for large $n$, since both binomial coefficients are at most the central one, which is $o(2^n)$.

By the index bounds above the only possible transitive maximal members at this cost are $A_n$ and conjugates of $W_2$. The full cycle is odd and forces $W_2$. The remaining budget excludes every intransitive maximal subgroup $H_j$ with $s<j<=m$, by the strict binomial bound above. A type $(j,n-j)$ with odd $s<j<m$ now forces $A_n$: its unequal odd parts exclude $W_2$ and its only proper invariant subset sizes are $j,n-j$.

It remains to force each $H_k$ with $k in K$. Let $a$ be the least odd integer greater than $s$ and put $b=n-k-a$. For $n=6r,6r+2,6r+4$, respectively, the pairs $(s,a)$ are $(2r-1,2r+1)$, $(2r,2r+1)$ and $(2r+1,2r+3)$. Thus $b>s$ except when $n=6r+4$ and $k=s$, treated below. If $b=m$, replace $(a,b)$ by $(a+2,b-2)$. Both parts still exceed $s$ and neither equals $m$ for large $n$. The type $(k,a,b)$ is odd, has an odd part, and has no subset of parts summing to $m$: for three parts this would require one part to equal $m$. It therefore misses $A_n$ and $W_2$. Its only nonempty subset sum at most $s$ is $k$, forcing $H_k$. In the exceptional case the type $(s,s,s+1)$ has the same properties. This proves uniqueness.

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
