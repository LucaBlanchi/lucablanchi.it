#show: paper.with(
  title: "Simple Ramification and Galois Groups of Random Polynomials",
  abstract: "Let F be a random monic integer polynomial of degree n with fixed nonzero constant term and independent interior coefficients of the same nondegenerate law. With probability 1 − O(1/log n), some prime divides the discriminant exactly once. The probability that the discriminant lies in any prescribed rational square class is O(1/log n), uniformly in the class. No support or moment condition is needed. The estimates extend to Bernoulli coefficients when both symbols occur at least nᵋ times in expectation, for fixed ε > 0. For uniform binary coefficients and constant term one, the Galois group is Sₙ with probability 1 − O(1/log n).",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let ff = $bb(F)_q$
#let disc = math.op("disc")
#let gal = math.op("Gal")
#let prob = $bb(P)$
#let E = $bb(E)$

= 1. Introduction

Consider
$ F(X)=X^n+sum_(j=1)^(n-1) xi_j X^j+a_0, quad Delta=disc(F), $
where $a_0$ is a fixed nonzero integer and the $xi_j$ are independent with common law $mu$ on $ZZ$. When $F$ is separable, its Galois group over $QQ$ is contained in $A_n$ exactly when $Delta$ is a square. Thus even when one knows that the group contains $A_n$, it remains to exclude square discriminants.

Blachar, Breuillard and Kozma [1, Theorem 1.1] bounded the probability of a square by $O(1 slash log n)$ for bounded coefficients under the Rényi entropy condition $-log sum_a mu(a)^2>12$. Their proof finds a prime dividing the discriminant exactly once. We obtain such a prime for every fixed nondegenerate law, including the uniform law on ${0,1}$.

*Theorem 1.* Suppose $mu$ is fixed and is not a point mass. Put $z=n^(1 slash 1000)$ and
$ T_n=sum_(q<=z) bold(1)_(v_q (Delta)=1), $
where $q$ runs over primes and $v_q (0)=infinity$. Then
$ prob(T_n=0) + sup_(b in QQ^times) prob(Delta in b QQ^2) lt.double_(mu,a_0) 1/(log n), quad "(1)" $
$ frac(T_n-log log n,sqrt(log log n)) arrow.r^d cal(N)(0,1). quad "(2)" $
Here $QQ^2$ includes zero. With probability $1-O_(mu,a_0) (1 slash log n)$ the polynomial is separable and an inertia group at an odd prime $q<=z$ acts on its roots by a single transposition.

More generally, fix $0<epsilon<1$, $kappa>0$ and distinct integers $u,v$. The same conclusions hold with $z=n^(epsilon slash 100)$, uniformly for laws $mu=mu_n$ satisfying
$ s:=mu_n (u) mu_n (v)>=kappa n^(-1+epsilon). quad "(3)" $
The implied constants may depend on $epsilon,kappa,u,v,a_0$. In particular this covers Bernoulli$(p_n)$ coefficients with $min(p_n,1-p_n)>=n^(-1+epsilon)$.

*Corollary 2.* If $a_0=1$ and the $xi_j$ are uniform on ${0,1}$, then
$ prob(gal(F slash QQ)=S_n)=1-O(1 slash log n). $
Here and below the event includes separability. We give the proof and extensions to biased coefficients in §5.

For $a_0=1$ and Bernoulli$(p_n)$ coefficients, [7, Theorem 1] combines a refinement of the sieve below with a count of Galois orbits on pairs of roots to obtain $prob(gal(F slash QQ)=S_n) arrow.r 1$ if and only if $n p_n(1-p_n) arrow.r infinity$.

A double root modulo $q$ is useful only if we can rule out other repeated factors. We use Bazlov’s conditioning on the derivative [2, §3, Lemmas 3.2 and 3.5], an instance of the characteristic-$q$ method of Poonen [3, Lemma 2.6]. Once the derivative is fixed there are at most $n$ candidates. Keeping the dependence on the number of independent blocks in the Fourier estimate lets us discard degrees above $C log n$ even under (3). For the remaining factors we sieve simultaneously at several primes. If a double root fails to give simple ramification because of another multiplicity, we sieve above the largest prime where such a degeneracy occurs.

= 2. Local estimates

It suffices to prove the assertion under (3). For fixed $mu$ choose two atoms, take $epsilon=1 slash 10$ and decrease $kappa$ if necessary. We use only primes $q<=z$ not dividing $2a_0(u-v)$, called admissible below. The omitted primes change $T_n$ by a bounded amount. All estimates are for sufficiently large $n$.

For an $N$th root of unity $omega != 1$ with $gcd(N,u-v)=1$, we have
$ abs(E omega^(xi_j)) <= exp(-c s slash N^2). quad "(4)" $
Indeed, on expanding the squared modulus, the two ordered pairs of atoms $(u,v)$ and $(v,u)$ alone give a deficit at least $2s(1-Re(omega^(u-v))) gt.double s slash N^2$. Throughout, $c$ denotes a positive absolute constant which may decrease.

== Large repeated factors

*Lemma 3.* For a sufficiently large absolute $C$ and $D=ceil(C log n)$, the probability that $F$ modulo an admissible $q$ has a repeated irreducible factor of degree greater than $D$ is $O(n^(-20))$.

_Proof._ Put $m=floor((n-1) slash q)$. In $ff[X]$ write
$ F=A+sum_(j=1)^m xi_(q j) X^(q j). $
The leading term stays in $A$ even if $q divides n$. Condition on the coefficients in $A$, so that $F'=A'$. The probability that $A'=0$ is at most $(1-s)^(n-1-m)$, since each random coefficient with index prime to $q$ must vanish modulo $q$, and the two atoms are distinct modulo $q$.

Otherwise every repeated irreducible divides $A'$. For any one of these candidates other than $X$, take a root $alpha$ of degree $d$ and put $beta=alpha^q$. The condition $F(alpha)=0$ prescribes a value for $sum_(j=1)^m xi_(q j) beta^j$. Every $d$ consecutive powers of $beta$ form a basis over $ff$, since $beta != 0$ has degree $d$. If $d>m$, all $m$ residues are prescribed and the probability is at most $(1-s)^m$.

For $d<=m$ use $k=floor(m slash d)$ disjoint blocks of length $d$. For an additive character $chi$ of $bb(F)_(q^d)$ let $B_i (chi)$ be the product of $abs(E chi(xi_(q j) beta^j))$ over block $i$. Fourier inversion and Hölder bound every point probability by
$ q^(-d) sum_chi product_(i=1)^k B_i (chi)
 <= q^(-d) product_(i=1)^k (sum_chi B_i (chi)^k)^(1 slash k)
 <= (frac(1+(q-1) exp(-c s k slash q^2),q))^d. $
Indeed the values of $chi$ on a block run through all $d$-tuples of $q$th roots of unity, so (4) applies coordinate by coordinate. Since $k>=m slash (2d)$, the last expression is at most
$ exp(-c min(d,s m slash q^2)) <= exp(-c min(d,n s slash q^3)). $
Here we used $1-exp(-x) gt.double min(x,1)$ for $x>=0$. Now $n s slash q^3 >= kappa n^(97 epsilon slash 100)$. Summing over at most $n$ candidates proves the lemma on choosing $C$ large enough. $square.stroked.tiny$

== Simultaneous reduction

*Lemma 4.* Let $R$ be a product, over distinct admissible primes, of rings
$ (ZZ slash q^(e_q) ZZ)[X] slash (M_q), $
where $e_q in {1,2}$ and $M_q$ is monic with unit constant term. Suppose $N=product_q q^(e_q)<=z^18$ and $L=max_q deg M_q<=2z$, with all degrees positive. For every subset $C subset.eq R$,
$ prob(F mod R in C)=(1+O_A (n^(-A))) abs(C) slash abs(R) $
for any fixed $A>0$, uniformly in the rings and the subset.

_Proof._ Each block of $L$ consecutive powers of $X$ generates the additive group of $R$. This holds in each component since $X$ is a unit, and the Chinese remainder theorem combines the coefficients. Every nontrivial character is therefore nontrivial on at least one power per block. By (4), independence and Fourier inversion, the relative error is at most
$ abs(R) exp(-c s floor((n-1) slash L) slash N^2). $
Indeed each nonconstant Fourier term has at most this exponential factor in modulus. Now $log abs(R)<=L log N lt.double z log z$, while $n s slash (L N^2) gt.double kappa n^(63 epsilon slash 100)$. This proves the claim. $square.stroked.tiny$

= 3. Sieving for simple ramification

For each admissible $q$ let $B_q$ be the event that modulo $q$ there is a repeated nonlinear irreducible factor, a triple root, or two distinct repeated roots in $ff$. Apart from the exceptional event of Lemma 3, this is a union of divisibility conditions with moduli
$ h^2, quad (X-a)^3, quad (X-a)^2 (X-b)^2, $
where $h$ is monic irreducible of degree $2<=d<=D$ and $a,b in ff^times$ are distinct. All degrees are at most $2z$ for large $n$. The sum of the probabilities under uniform reduction is at most
$ sum_(d=2)^D q^d q^(-2d)+q q^(-3)+q^2 q^(-4) lt.double q^(-2). quad "(5)" $
By Lemma 4 this also bounds $prob(B_q)$ up to a constant.

Consider two events determined by reduction in
$ R_q = (ZZ slash q^2 ZZ)[X] slash (product_(a=1)^(q-1) (X-a)^2). $
Let $A_q$ mean that some $1<=a<q$ satisfies
$ F(a) equiv F'(a) equiv 0 mod q, quad F(a) equiv.not 0 mod q^2. $
Let $A'_q$ mean that $F(1) equiv 0 mod q$ and there is no repeated linear factor modulo $q$. Under uniform reduction the pairs $(F(a),F'(a))$ are independent and uniform modulo $q^2$ by the Chinese remainder theorem. The respective probabilities are
$ 1-(1-frac(q-1,q^3))^(q-1), quad 1/q (1-1/q) (1-1/q^2)^(q-2). $
Both are $1 slash q+O(q^(-2))$ and at most $1 slash 2$.

Outside $B_q$, $A'_q$ implies $v_q (Delta)=0$, and $A_q$ is equivalent to $v_q (Delta)=1$. Indeed, unless the reduction is squarefree, its unique double root $a$ lifts by Hensel factorization to a monic quadratic factor $G$ over $ZZ_q$ with
$ G(a+Y)=Y^2+b Y+c, quad q divides b, quad q divides c. $
The other factor has unit discriminant and unit resultant with $G$. Thus $v_q (Delta)=v_q (b^2-4c)$ and $v_q (c)=v_q (F(a))$. Since $q$ is odd, the first valuation is one exactly when the second is one. In that case the quadratic splits over a ramified quadratic extension and the remaining roots lie in an unramified extension. Inertia therefore acts by a single transposition.

== A sieve bound with one local condition

Choose $E_q$ from $A_q,A'_q$ separately at each prime, and write $g(q)$ for its uniform probability. Fix $1<=t<=z$. Let $C$ be one of the individual divisibility conditions in (5) at an admissible prime at most $t$, or the sure event, and let $w$ be its uniform probability. We claim that
$ prob(C " and no " E_q " for " t<q<=z) lt.double w frac(log(2t),log z). quad "(6)" $
Only admissible primes enter this sieve.

Put $R=z^4$. For squarefree $d<=R$ supported on the sieving primes define
$ X_q=bold(1)_(E_q), quad Y_d=product_(q divides d) frac(g(q)-X_q,1-g(q)), quad h(d)=product_(q divides d) frac(g(q),1-g(q)), quad H=sum_d h(d). $
In the independent uniform model the $Y_d$ are orthogonal with squared norms $h(d)$, including $Y_1=1$. On the event of no success, $sum_d Y_d=H$. Since $abs(Y_d)<=1$, Lemma 4 gives
$ E[bold(1)_C Y_d Y_e]=w bold(1)_(d=e) h(d)+O_A (w n^(-A)). $
Indeed the combined modulus is at most $z^2 (d e)^2<=z^18$, and summing the pointwise errors over outcomes in $C$ gives the factor $w$. Squaring the sum bounds the left side of (6) by
$ w (H+O_A (R^2 n^(-A))) slash H^2. $

To estimate $H$, select each sieving prime independently with probability $g(q)$ and let $V$ be their product. Then
$ H=prob(V<=R) product_(t<q<=z) (1-g(q))^(-1). $
By Mertens’ estimates, $E log V<=log z+O(1)$ and the product is bounded below by a positive constant times $log z slash log(2t)$. Markov’s inequality gives $prob(V<=R)>=1 slash 2$ for large $n$, proving (6).

Call $q$ bad if $B_q$ occurs. If no $E_q$ occurs at a good prime, either there is no bad prime or there is a largest $q$ with $B_q$ and no success above it. Apply (6) first with $t=1$, then with $t=q$ to each condition in (5). By Lemma 3 the total probability is
$ lt.double 1/(log z)+sum_(q<=z) (frac(log(2q),q^2 log z)+n^(-20)) lt.double 1/(log n). $
Taking $E_q=A_q$ proves the assertion about inertia and bounds $prob(T_n=0)$. For a given $b in QQ^times$, take $A_q$ when $v_q (b)$ is even and $A'_q$ when it is odd. Either success outside $B_q$ rules out $Delta in b QQ^2$, proving (1).

= 4. The number of primes

Put $y=n^(1 slash log log n)$ and sum $bold(1)_(A_q)$ over admissible $q<=y$ to obtain $S$. For each fixed $k$, any $k$ terms involve a modulus at most $y^(2k)<=z^18$ eventually. By Lemma 4 the first $k$ raw moments of $S$ differ from those of the independent uniform model by $O_k (y^k n^(-2))$.

In that model the mean and variance are both $log log y+O(1)$ by Mertens’ theorem. Each cumulant of fixed order $j>=3$ is $O_j (log log y)$, since the cumulant of a Bernoulli variable is a polynomial in its mean with zero constant term. Thus after centering and scaling as in (2) all moments converge to the standard normal moments, since $log log y=log log n-log log log n$. The comparison transfers this convergence to $S$.

The expected number of $B_q$ is bounded by (5) and Lemma 3. The expected number of $A_q$ with $y<q<=z$ is $O(log log log n)$ by Lemma 4. Including the finitely many omitted primes gives $E abs(T_n-S)=O(log log log n)$. The method of moments and Markov’s inequality now give (2).

= 5. Binary coefficients

Take $a_0=1$ and fix $prob(xi_j=1)=p=1-prob(xi_j=0)$. For $p=1 slash 2$, Kogler [5, Theorem 1.1] gives irreducibility with probability $1-O(n^(-1 slash 2))$. For other fixed $0<p<1$ we use [6, Theorem 1] for the same estimate with a constant depending on $p$.

Suppose first that $1-1 slash sqrt(2)<p<1 slash sqrt(2)$. In the notation of Bary-Soroker, Koukoulopoulos and Kozma [4, Proposition 2.3], take $P=2$, $s=1$ and choose $gamma>1 slash 2$ so close to $1 slash 2$ that
$ 1+abs(1-2p)<2^(1-gamma). $
The left side is the sum of the absolute Fourier coefficients modulo two for each interior coefficient. The strict inequality absorbs the factor $1-n^(-1 slash 10)$ in the hypothesis for large $n$. The proposition gives $Delta_2 (n; gamma n+n^0.88) lt.double exp(-n^0.1)$ for their discrepancy. This controls the discrepancy up to $n slash 2+n^(lambda_0+delta)$ in [4, Proposition 2.4] by taking $0<delta<1-lambda_0$ sufficiently small. The even mass $1-p$ is eventually below $1-1 slash (log n)^2$. Hence the probability of irreducibility with Galois group other than $A_n$ or $S_n$ is $O_p (n^(-c))$ for some $c>0$. Theorem 1 excludes $A_n$ except with probability $O_p (1 slash log n)$, proving Corollary 2 throughout this interval.

For prime $n$ the conclusion holds for every fixed $0<p<1$. A transitive group of prime degree is primitive. Given a transposition, join the two letters interchanged by each of its conjugates. The connected components form a block system, so the graph is connected and its edge transpositions generate $S_n$.

= References

\[1\] G. Blachar, E. Breuillard and G. Kozma. #link("https://arxiv.org/abs/2609.40123")[Galois groups of random polynomials of large degree]. arXiv:2609.40123 (2026).

\[2\] N. Bazlov. #link("https://arxiv.org/abs/2608.17892")[Squarefree polynomials with missing digits]. arXiv:2608.17892 (2026).

\[3\] B. Poonen. #link("https://doi.org/10.4007/annals.2004.160.1099")[Bertini theorems over finite fields]. _Ann. of Math._ (2) *160* (2004), 1099–1127.

\[4\] L. Bary-Soroker, D. Koukoulopoulos and G. Kozma. #link("https://arxiv.org/abs/2007.14567")[Irreducibility of random polynomials: general measures]. _Invent. Math._ *233* (2023), 1041–1120.

\[5\] C. Kogler. #link("https://arxiv.org/abs/2609.26771v2")[The Odlyzko–Poonen conjecture on irreducibility of random polynomials]. arXiv:2609.26771 (2026).

\[6\] L. Blanchi. #link("https://lucablanchi.it/ai-math/biased-random-binary-polynomials.html")[Irreducibility and autocorrelation of biased random binary polynomials]. Preprint (2026).

\[7\] L. Blanchi. #link("https://lucablanchi.it/ai-math/galois-groups-random-binary-polynomials.html")[Galois groups of random binary polynomials at the sparsity threshold]. Preprint (2026).
