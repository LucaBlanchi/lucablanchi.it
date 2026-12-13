#show: paper.with(
  title: "The Largest Equivalence Classes of Tropical Matrix Identities",
  abstract: "Two words are equivalent if they agree under every substitution of upper triangular 2 × 2 tropical matrices for their letters. Among words with m copies each of a and b, let M(m) be the largest equivalence class size and D(m) the largest in the generalised Catalan family. Johnson and Tran conjectured that D(m) = M(m) for every m ≥ 5. We prove that D(m)/M(m) tends to zero.",
  date: "2026-12-13",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let conv = math.op("conv")
#let pr = math.op("Pr")

= 1. The conjecture

Let $W_m$ consist of the words with $m$ occurrences each of $a$ and $b$. Write $u tilde.op v$ if $u=v$ holds under every substitution of upper triangular $2 times 2$ tropical matrices for $a$ and $b$. Equivalently, $u=v$ is an identity of the bicyclic monoid [2].

Johnson and Tran [2, Conjecture 6.9] conjectured that for every $m gt.eq 5$ a largest class in $W_m$ is one of the generalised Catalan classes
$ C(r,k) = [a b^k (a b)^r a^k b] $
with $r+k+1=m$ and $r,k gt.eq 2$. Their enumeration verified this up to $m=12$. Let $M(m)$ be the largest class size in $W_m$ and $D(m)$ the largest among the $abs(C(r,k))$ above.

*Theorem.* For some absolute constants $c,C>0$ and all sufficiently large $m$,
$ c frac((log m)^2,log log m) lt.eq log frac(4^m,M(m)) lt.eq C (log m)^2. $
By contrast, $log (4^m slash D(m)) = Theta(m^(1/3))$. Thus $D(m) slash M(m) -> 0$.

Draw a word $w$ as a path from $(0,0)$ to $(m,m)$ with unit steps east for $a$ and north for $b$. Let $A(w)$ and $B(w)$ be the convex hulls of the starting points of the east and north steps, respectively. By Johnson and Tran [2, Theorem 2.4],
$ u tilde.op v quad <==> quad (A(u), B(u)) = (A(v), B(v)). $
We first count how many pairs of polygons suffice to account for half the words. To bound a single class from above we need only the hull of the whole path.

= 2. Bounds for the largest class

*Counting pairs of polygons.* Write a uniform random word in $W_m$ as
$ w = b^(G_0) a b^(G_1) a dots.c a b^(G_m). $
The gaps form a uniform weak composition of $m$ into $m+1$ parts and hence are exchangeable. After translation, $A(w)$ is the hull of the points $(j,G_1 + dots.c + G_j)$ for $0 lt.eq j lt.eq m-1$.

For a walk with $N$ exchangeable increments and no ties between averages of disjoint nonempty subsets, the number of faces of its convex minorant has the law of the number of cycles of a uniform permutation of $N$ letters [1, Theorem 1]. Its mean is the harmonic number $H_N$. With ties the mean is at most $H_N$. Indeed, add independent uniform noise on $[-epsilon,epsilon]$ to each increment. Each strict vertex persists for sufficiently small $epsilon$. The same bound holds for the concave majorant.

Counting the common endpoints only once and using symmetry between the letters, the expected total number of vertices of $A(w)$ and $B(w)$ is at most $4H_(m-1)$. At least half the words thus have at most $K=ceil(8H_(m-1))$ vertices in total. Listing the vertices in $[0,m]^2$ gives at most $(K+1)^2 (m+1)^(2K)$ such pairs. By the pigeonhole principle,
$ M(m) gt.eq frac(binom(2m,m),2(K+1)^2 (m+1)^(2K)). $
As $K=O(log m)$, Stirling’s formula gives $log(4^m slash M(m))=O((log m)^2)$.

*The full path hull.* All words in a class have the same hull $conv(A(w) union B(w) union \{(m,m)\})$. Under $(x,y) arrow.r.bar (x+y,x-y)$ the steps become $(1,plus.minus 1)$. Each word has probability $4^(-m)$ in the unconditioned walk of length $2m$. Thus $M(m) slash 4^m$ is bounded above by the largest probability in the following lemma with $n=2m$.

*Lemma.* Let $(S_j)_(j=0)^n$ be a simple symmetric random walk starting at zero. Put $Q_n=conv\{(j,S_j): 0 lt.eq j lt.eq n\}$. For all sufficiently large $n$, uniformly over convex polygons $Q$, possibly degenerate,
$ pr (Q_n = Q)
  lt.eq exp(-c frac((log n)^2,log log n)) $
with an absolute constant $c>0$.

_Proof._ Put $L=log n$ and $R=ceil(L^4)$. We may assume $Q$ is the hull of a possible walk. Every vertex must then be visited. If some vertex $(j,y)$ has $abs(y)>L sqrt(j)$, the probability of visiting it is at most $2 exp(-L^2/2)$. We may therefore assume that $abs(y) lt.eq L sqrt(j)$ at every vertex, including the origin.

Take $t_i=ceil(sqrt(n)) (4R^2)^i$ for integers $i gt.eq 0$ with $R t_i lt.eq n$. There are $J=Theta(L slash log L)$ disjoint intervals $I_i=[t_i slash R,R t_i]$.

Suppose first that no vertex has time coordinate in some $I_i$, and write $t=t_i$. At each vertex $(j,y)$, either $j<t slash R$ or $j>R t$, so
$ abs(y) lt.eq L sqrt(t slash R) + L j slash sqrt(R t). $
Both linear inequalities hold throughout $Q$ by convexity. Thus for $t lt.eq j lt.eq 2t$ the walk must satisfy
$ abs(S_j) lt.eq 3L sqrt(t slash R) lt.eq 3 sqrt(t) slash L. $
Sample at times $t+h,t+2h,dots$ up to $2t$, with $h=ceil(A t slash L^2)$. Since $max_x pr(S_h=x) lt.eq C_0 slash sqrt(h)$ by the central binomial estimate, the conditional probability of landing in the strip given the past is at most
$ (6 sqrt(t) slash L + 1) C_0 slash sqrt(h) lt.eq 1/2 $
for a sufficiently large absolute $A$. Since $t gt.eq sqrt(n)$, there are $floor(t slash h)=Omega(L^2)$ samples. Multiplying the conditional bounds gives a probability of at most $exp(-Omega(L^2))$.

Otherwise choose one vertex of $Q$ in each interval. Successive time gaps, including the first gap from zero, are at least $sqrt(n) slash R$. By independence of the increments, the probability of visiting all these vertices is at most
$ (C_0 sqrt(R) n^(-1/4))^J = exp(-Omega(L^2 slash log L)). $
This proves the lemma. $square.stroked.tiny$

= 3. The generalised Catalan family

By [2, Example 4.12], $abs(C(r,k))$ counts Dyck paths of length $2r$ and height at most $k$. This is the $(0,0)$ entry of the $2r$th power of the adjacency matrix of the path on $\{0,dots,k\}$. Put $theta=pi slash (k+2)$ and $lambda=2 cos theta$. Keeping the leading eigenvector for the lower bound and using the spectral radius for the upper bound gives
$ frac(2 sin^2 theta,k+2) lambda^(2r) lt.eq abs(C(r,k)) lt.eq lambda^(2r). $
Since $cos theta lt.eq exp(-theta^2 slash 2)$,
$ log frac(4^m,abs(C(r,k))) gt.eq (k+1) log 4 + frac(pi^2 r,(k+2)^2). $
For $k gt.eq m^(1/3)$ the first term suffices. Otherwise $r gt.eq m slash 2$ for large $m$ and the second term is $Omega(m^(1/3))$. Taking $k=floor(m^(1/3))$ in the spectral lower bound and using $-log cos theta=O(theta^2)$ gives the matching order. $square.stroked.tiny$

= References

\[1\] J. Abramson, J. Pitman, N. Ross and G. Uribe Bravo. #link("https://doi.org/10.1214/ECP.v16-1648")[Convex minorants of random walks and Lévy processes]. _Electron. Commun. Probab._ *16* (2011), 423–434.

\[2\] M. Johnson and N. M. Tran. #link("https://doi.org/10.1016/j.jalgebra.2019.03.024")[Geometry and algorithms for upper triangular tropical matrix identities]. _J. Algebra_ *530* (2019), 470–507.
