#show: paper.with(
  title: "Polynomial–Factorial Equations and Gaps Between Complementary Divisors",
  abstract: "Let P be an integer polynomial of degree at least two. We show that P(x) = s n! has O((log N)³) integer solutions with 1 ≤ n ≤ N and 1 ≤ |s| ≤ n, counting all multipliers together. If P does not split over the rationals, the bound is O(log N). The two divisors of n! bracketing its square root differ by more than exp(½ n log log n) for almost all n. For the threshold exp(cn), with c fixed and positive, there are only O((log N)³) exceptions up to N. We use the larger sieve with prime powers, independently of the abc conjecture.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let rad = math.op("rad")

= 1. Introduction

The Brocard–Ramanujan equation $n!+1=x^2$ has the known solutions $n=4,5,7$. For a fixed polynomial $P in ZZ[X]$ of degree $d>=2$, Berend and Osgood [1] proved that the integers $n$ for which $P(x)=n!$ is soluble have density zero. Berend and Harmse [2] proved finiteness for several classes of polynomials, including the irreducible ones. For fixed $s in ZZ without \{0\}$, Bui, Pratt and Zaharescu [3, Theorem 1.1] bounded the number of indices $n<=N$ with $P(x)=s n!$ by $O_(P,s)(N^(33 slash 34))$.

*Theorem 1.* For $P$ as above and $N>=2$, the number of triples $(n,x,s) in ZZ^3$ satisfying
$ P(x)=s n!, quad 1<=n<=N, quad 1<=abs(s)<=n $
is $O_(P)((log N)^3)$. If $P$ does not split over $QQ$, it is $O_(P)(log N)$.

The same argument applies to a question of Erdős about the difference $g(n)$ between the consecutive divisors of $n!$ on either side of $sqrt(n!)$. Equivalently, $g(n)$ is the least positive $b$ with $n! = a(a+b)$ for a positive integer $a$. Berend and Harmse [4, Theorems 3 and 4] proved that $g(n)$ tends to infinity in density and is at least $sqrt(n)$ infinitely often.

*Theorem 2.* Fix integers $0=c_1<c_2<dots<c_d$, $d>=2$. Count indices $2<=n<=N$ for which
$ n! = product_(k=1)^d (a+c_k b), quad a,b in ZZ_(>0), quad b<=exp(n H(n) slash d). $
With constants depending on the $c_k$, the following bounds hold as $N$ tends to infinity.
+ For any constant $H>0$ the count is $O_(H)((log N)^3)$.
+ For $H(n)=log log log n$ the count is at most $(log N)^(3+o(1))$.
+ For $H(n)=log log n$ the count is $N^(o(1))$.

In the last two cases take $n>=16$. Thus $g(n)>exp(frac(1,2)n log log n)$ for almost all $n$.

Luca [5] deduced finiteness for $P(x)=n!$ from $a b c$. The $a b c$ inequality (see the preprint [6]) also implies finiteness in Theorem 1. Indeed, after an integral affine change $Y=A x+B$ eliminating the term of degree $d-1$, we have $Y^d+R(Y)=D s n!$ for fixed nonzero integers $A,D$ and $deg R<=d-2$. For $Y R(Y)!=0$, divide by $q=gcd(Y^d,R(Y))$. The radical of the resulting triple is at most $abs(Y R(Y)) abs(s) exp(O(n)) slash q$, so $a b c$ gives
$ abs(Y)^d slash q lt.double_epsilon (abs(Y)^(d-1) exp(O(n)) slash q)^(1+epsilon). $
For $epsilon<1 slash (d-1)$ this contradicts $log abs(Y) = (1+o(1)) n log n slash d$ for large $n$. If $R=0$, see the end of §2.

For Theorem 2 put $h=gcd(a,b)$. Applying the inequality to $a/h+c_2 b/h=(a+c_2 b)/h$ and using $rad(n!)=exp(O(n))$ gives
$ (n!)^(1 slash d) lt.double a+c_2 b lt.double_epsilon h (exp(O(n)) b/h)^(1+epsilon), $
since $a+c_d b <= (c_d/c_2)(a+c_2 b)$. This forces $b>=(n!)^(1 slash d-o(1))$. Our aim is to obtain quantitative bounds directly by Gallagher’s larger sieve [7]. On a short interval starting at $T$, the full prime powers in $T!$ supply the main term. Fixing a common root at a few small primes gives the surplus needed to bound the number of solutions.

= 2. Polynomial values divisible by a factorial

Suppose first that $P$ has at least two distinct roots. We prove a slightly more general estimate. For fixed $C>0$, count distinct integers $x$ for which some $1<=n<=N$ satisfies
$ n! divides P(x), quad 0<abs(P(x))<=n! exp(C n). quad "(1)" $
The bounds of Theorem 1 hold with constants also depending on $C$. This suffices since the intervals $[n!,n dot n!]$ are disjoint.

Write $v_p$ for the valuation normalized by $v_(p)(p)=1$. Let $alpha_(p,j)$ be the distinct roots of $P$ in $ZZ_p$, of multiplicities $m_(p,j)$, and put $M_p=sum_j m_(p,j)$. If any $M_p=0$, compactness bounds $v_(p)(P(x))$ on $ZZ_p$, hence also $n$ in (1). Assume otherwise.

For large $T$ put $L=log(T!)$, $L_p=v_(p)(T!)$. For each $p<=T$ and each $x$ with $T! divides P(x)$ we can choose a root such that
$ v_(p)(x-alpha_(p,j)) >= L_p slash m_(p,j)-C_p, $
where the nonnegative constants $C_p$ depend only on $P$ and vanish outside a finite set. Indeed, away from primes dividing the content, leading coefficients, discriminants or pairwise resultants of the distinct primitive irreducible factors, a root modulo $p$ lifts uniquely in its factor and all other factors are units. At each exceptional prime take disjoint neighbourhoods of the roots on which the corresponding quotient $P(X) slash (X-alpha_(p,j))^(m_(p,j))$ has constant valuation. On the compact complement the valuation of $P$ is bounded, whereas $L_p$ tends to infinity.

Consider $r>=1$ distinct $x_i$ satisfying (1) with $T<=n_i<=U<=2T$. Put $V=product_(i<j) abs(x_i-x_j)$ and $Delta=log(U! slash T!)$. Since $abs(x_i) lt.double_P abs(P(x_i))^(1 slash d)$,
$ log V <= binom(r,2) (L+Delta+C U)/d + O_(P)(r^2). $
At $p$, if $r_j$ points choose the $j$th root, Cauchy’s inequality gives
$ sum_j binom(r_j,2) slash m_(p,j) >= r^2/(2 M_p) - r/2. $
We may omit unused roots from $M_p$. Two points choosing root $j$ have difference of valuation at least $L_p slash m_(p,j)-C_p$. Summing over primes gives
$ log V >= r^2/(2d) L - r/2 L+ r^2/2 D-O_(P)(r^2), quad
 D=sum_(p<=T) L_p log p (1/M_p-1/d). $
Consequently
$ r D <= (1-1/d)L + (r-1)/d (Delta+C U)+O_(P)(r). quad "(2)" $

Partition the points by their chosen roots at all primes in a fixed finite set $S$. In each class the selected root at each $p in S$ has multiplicity at most $d-1$, so we may take $M_p<=d-1$. By Legendre’s formula,
$ D >= T/(d(d-1)) sum_(p in S) (log p)/(p-1) - O_(S)(log T). $
Choose $S$ so the coefficient of $T$ exceeds $(2C+3)/d$, using divergence of the sum. For $U=T+floor(T slash log T)$ we have $Delta<=2T$ for large $T$. Thus (2) gives $r lt.double_(P,C) log T$ per class. There are at most $d^abs(S)$ classes. Covering each dyadic interval by $O(log T)$ such intervals and summing proves the cubic logarithmic bound.

If $P$ does not split, some element of its Galois group moves a root. By Chebotarev, the primes with Frobenius in its conjugacy class have positive density and, apart from finitely many exceptions, $M_p<d$. Without partitioning, partial summation gives
$ D gt.double_P T sum_(p<=sqrt(T), M_p<d) (log p)/p gt.double_P T log T, $
since $L_p>=floor(T/p)$. Taking $U=T+floor(eta T)$ with $eta>0$ sufficiently small in (2) gives $r lt.double_(P,C) 1$. This proves the logarithmic bound.

Finally, if $P$ has only one distinct root, write $P(X)=u(v X+w)^d$ with $u in QQ^times$ and $v,w in ZZ$. For large $n$ every prime in $(n/2,n]$ has valuation one in $n!$ and zero in $u$, so must divide $s$. The prime number theorem supplies two such primes, whose product exceeds $n$. This finishes Theorem 1.

= 3. Complementary divisors

Take one factorization for each admissible index in $[T,U]$, with $U=T+floor(T slash log T)$, and set $M=exp(U H(U) slash d)$. We may keep at least half the indices with the ratios $a_i slash b_i$ distinct. Indeed, equality of two ratios for $n_i<n_j$ makes $n_j! slash n_i!$ a rational $d$th power, hence an integer $d$th power. By Erdős and Selfridge [8] this requires $n_j=n_i+1$.

For any subset of $r$ retained indices put
$ D_(i j)=a_i b_j-a_j b_i, quad V=product_(i<j) abs(D_(i j)). $
Since $a_i^d<=U!$ and $b_i<=M$, we have
$ 0<=log V<=binom(r,2) ((L+Delta)/d+log M). quad "(3)" $

== The local estimate

For a fixed $p<=T$ we separate the contribution of the common divisors before counting pairs. Put $h_i=gcd(a_i,b_i)$ and $(u_i,v_i)=(a_i,b_i) slash h_i$, and write
$ t_i=min(v_p (h_i),L_p/d), quad z_i=L_p-d t_i. $
Choose $k_i$ maximizing $v_p (u_i+c_k v_i)$. For $ell!=k_i$ the valuation of $u_i+c_ell v_i$ is at most $v_p (c_ell-c_(k_i))$, since a common divisor of the two primitive factors divides $c_ell-c_(k_i)$. Thus
$ v_p (u_i+c_(k_i)v_i)>=z_i-C_p, quad C_p=sum_(k<ell) v_p (c_ell-c_k). $
Indeed, the product of the primitive factors has valuation at least $z_i$. For $k_i=k_j=k$, write the primitive determinant as $(u_i+c_k v_i)v_j-(u_j+c_k v_j)v_i$. Restoring $h_i h_j$ gives in all cases
$ v_p (D_(i j))>=t_i+t_j+bold(1)_(k_i=k_j) min(z_i,z_j)-C_p. quad "(4)" $

We first need a bound independent of the $h_i$. For $0<=x<=L_p$ put $m(x)=abs({i:z_i>=x})$. Among these indices at least $(m(x)^2 slash d-m(x))/2$ pairs have equal labels. Each pair with equal labels contributes $min(z_i,z_j)$ to the integral of the pair count. Since $m^2>=2r m-r^2$ and $integral_0^(L_p) m(x) dif x=r L_p-d sum_i t_i$, (4) gives
$ sum_(i<j) v_p (D_(i j)) >=
 frac(r^2 slash d-r,2)L_p + (d/2-1)sum_i t_i - binom(r,2) C_p. quad "(5)" $
The coefficient of $sum_i t_i$ is nonnegative, even for $d=2$ where it vanishes.

== Small primes

Fix $2<=y<=T$ and an integer $J>=2$. At each prime $p<=y$ partition the indices by $k_i$ and by the location of $t_i$ in $J$ equal subintervals of $[0,L_p/d]$, assigning endpoints consistently. There are at most $(d J)^(pi(y))$ classes in all, where $pi(y)$ counts primes.

Within one class of size $r$, (4) now gives for $p<=y$
$ v_p (D_(i j))>=L_p-frac(d-2,2)(t_i+t_j)-d/2 abs(t_i-t_j)-C_p
>= (1-1/(2J)) L_p-frac(d-2,2)(t_i+t_j)-C_p. $
Put $A=sum_(p<=y) L_p log p$. For each $i$, $sum_(p<=y) t_i log p<=log h_i<=log M$, since $h_i$ divides $b_i$. Summing this last pair bound for $p<=y$ and (5) for $y<p<=T$, using $sum_p C_p log p=O(1)$, yields
$ log V >= frac(r^2 slash d-r,2)(L-A)
 + binom(r,2) ((1-1/(2J))A-(d-2)log M-O(1)). $
For $r>=2$, comparison with (3) gives
$ (r-1) ((1-1/d-1/(2J)) A-(d-1)log M-Delta/d-O(1))
 <= (1-1/d)(L-A). quad "(6)" $

By Legendre’s formula and Mertens’ estimate,
$ A=T sum_(p<=y) (log p)/(p-1)+O(pi(y) log T)
 =T(log y+O(1))+O(pi(y) log T). $
For constant $H$, take $J=2$ and then $y$ sufficiently large and fixed. As $Delta<=2T$, the expression in parentheses in (6) is then at least $T$.

For either growing $H$, put $z=exp(H(T))$, so $z=log log T$ or $log T$, and choose
$ y=z sqrt(log z), quad J=ceil(log y). $
Now $A=T(H(T)+frac(1,2)log H(T)+O(1))$, $A slash J=O(T)$ and $d log M=T H(T)+O(T)$. The parentheses in (6) are therefore
$ frac(d-1,2d) T log H(T)+O(T), $
again at least $T$ for large $T$. The logarithm of the number of classes is $O(y log log y slash log y)=o(z)$.

Thus $r=O(log T)$ in all three cases. There are $O((log N)^2)$ short intervals up to $N$, with respectively $O_(H)(1)$, $(log N)^(o(1))$ and $N^(o(1))$ classes per interval. This proves Theorem 2. $square.stroked.tiny$

= References

\[1\] D. Berend and C. F. Osgood. #link("https://www.sciencedirect.com/science/article/pii/0022314X9290020P")[On the equation $P(x)=n!$ and a question of Erdős]. _J. Number Theory_ *42* (1992), 189–193.

\[2\] D. Berend and J. E. Harmse. #link("https://doi.org/10.1090/S0002-9947-05-03780-3")[On polynomial-factorial Diophantine equations]. _Trans. Amer. Math. Soc._ *358* (2006), 1741–1779.

\[3\] H. M. Bui, K. Pratt and A. Zaharescu. #link("https://doi.org/10.1016/j.aim.2023.109021")[Power savings for counting solutions to polynomial-factorial equations]. _Adv. Math._ *422* (2023), 109021.

\[4\] D. Berend and J. E. Harmse. #link("https://doi.org/10.5802/aif.1348")[Gaps between consecutive divisors of factorials]. _Ann. Inst. Fourier_ *43* (1993), 569–583.

\[5\] F. Luca. #link("https://web.math.pmf.unizg.hr/glasnik/vol_37/no2_04.html")[The Diophantine equation $P(x)=n!$ and a result of M. Overholt]. _Glas. Mat._ *37* (2002), 269–273.

\[6\] OpenAI. #link("https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/paper.pdf")[The abc conjecture]. Preprint, 11 December 2026.

\[7\] P. X. Gallagher. #link("https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/18/0/97714/a-larger-sieve")[A larger sieve]. _Acta Arith._ *18* (1971), 77–81.

\[8\] P. Erdős and J. L. Selfridge. #link("https://www.renyi.hu/~p_erdos/1975-46.pdf")[The product of consecutive integers is never a power]. _Illinois J. Math._ *19* (1975), 292–301.
