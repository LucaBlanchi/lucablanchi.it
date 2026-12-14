#show: paper.with(
  title: "Simple Ramification and Galois Groups of Random Polynomials",
  abstract: "Let F be a monic polynomial of degree n with fixed nonzero integer constant term and independent interior coefficients of common law μ on the integers. Let m be the smaller of the expected counts of two fixed distinct values among the interior coefficients. As m tends to infinity, some prime divides the discriminant exactly once with probability 1 − O(1/log m). The number of such primes up to a sufficiently small fixed power of m is asymptotically normal. The probability that the discriminant lies in any prescribed rational square class is O(1/log m). For Bernoulli coefficients and constant term one, the condition on m is necessary as well as sufficient for simple ramification with high probability.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let ff = $bb(F)_q$
#let ord = math.op("ord")
#let disc = math.op("disc")
#let gal = math.op("Gal")
#let prob = $bb(P)$
#let E = $bb(E)$

= 1. Introduction

Consider
$ F(X)=X^n+sum_(j=1)^(n-1) xi_j X^j+a_0, quad Delta=disc(F), $
where $a_0$ is a fixed nonzero integer and the $xi_j$ are independent with common law $mu$ on $ZZ$. When $F$ is separable, its Galois group over $QQ$ is contained in $A_n$ exactly when $Delta$ is a square. Thus even when one knows that the group contains $A_n$, it remains to exclude square discriminants.

Blachar, Breuillard and Kozma [1, Theorem 1.1] bounded the probability of a square by $O(1 slash log n)$ for bounded coefficients under the Rényi entropy condition $-log sum_a mu(a)^2>12$. Their proof finds a prime dividing the discriminant exactly once. We obtain such a prime for every fixed nondegenerate law, including the uniform law on ${0,1}$.

*Theorem 1.* Fix distinct integers $u,v$ and allow $mu=mu_n$ to vary. Put $s=min(mu(u),mu(v))$ and suppose $m=(n-1)s arrow.r infinity$.
For any $z arrow.r infinity$ with $z<=m^(1 slash 90)$ put
$ T_n=sum_(q<=z) bold(1)_(v_q (Delta)=1), $
where $q$ runs over primes and $v_q (0)=infinity$. Then
$ prob(T_n=0) + sup_(b in QQ^times) prob(Delta in b QQ^2) lt.double_(u,v,a_0) 1/(log z), quad "(1)" $
$ frac(T_n-log log z,sqrt(log log z)) arrow.r^d cal(N)(0,1). quad "(2)" $
Here $QQ^2$ includes zero. Except with probability $O_(u,v,a_0)(1 slash log z)$, $F$ is separable and inertia at some odd prime $q<=z$ acts on its roots by a single transposition.

Taking $z=m^(1 slash 100)$ gives an error of order $1 slash log m$ in (1). For a fixed nondegenerate law one may take $z=n^(1 slash 1000)$ and replace $log log z$ by $log log n$ in (2). For Bernoulli$(p_n)$ coefficients, $m arrow.r infinity$ is equivalent to $n p_n (1-p_n) arrow.r infinity$. When $a_0=1$ this condition is necessary for $prob(T_n>0) arrow.r 1$. If $m$ stays bounded along a subsequence, all interior bits agree with probability bounded away from zero. The absolute discriminants in the two cases are $n^n$ and $(n+1)^(n-1)$.

*Corollary 2.* If $a_0=1$ and the $xi_j$ are uniform on ${0,1}$, then
$ prob(gal(F slash QQ)=S_n)=1-O(1 slash log n). $
Here and below the event includes separability. We give the proof and extensions to biased coefficients in §5.

For $a_0=1$ and Bernoulli$(p_n)$ coefficients, [7, Theorem 1] combines a fixed-weight version of this sieve with a count of Galois orbits on pairs of roots to obtain $prob(gal(F slash QQ)=S_n) arrow.r 1$ if and only if $n p_n (1-p_n) arrow.r infinity$.

To isolate a double root we must exclude large repeated factors. Conditioning on the derivative as in Bazlov [2, §3] and Poonen [3, Lemma 2.6] leaves up to $n$ candidates. When $m$ grows slowly, we instead reserve two random positions as in [7, Lemma 6]. The multiplicative order of a root controls how many positions can produce a repeated factor.

= 2. Local estimates

In the proof use only primes $q<=z$ not dividing $2a_0 (u-v)$, called admissible. For an $N$th root of unity $omega != 1$ with $gcd(N,u-v)=1$,
$ abs(E omega^(xi_j)) <= exp(-c s slash N^2). quad "(3)" $
Indeed, reserving mass $s$ at each of $u,v$ gives the bound $1-2s+s abs(1+omega^(u-v))$. Throughout, $c$ denotes a positive absolute constant which may decrease.

== Large repeated factors

*Lemma 3.* Put $D=floor(z^6)$. At each admissible prime $q$, the probability of a repeated irreducible factor of degree greater than $D$ modulo $q$ is $O(z^(-3))$.

_Proof._ Work modulo $q$. Choose a most frequent residue $a$ under $mu$, of mass at least $1 slash q$, and a different residue $b$ of mass at least $s$ from $u,v$. Reveal all coefficients except those congruent to $a$ or $b$ at interior exponents congruent to 0 or 1 modulo $q$. Reveal the counts of $a,b$ separately in each of these two classes. Except with probability $O(exp(-c n slash q^2)+exp(-c m slash q))$, each class contains $gt.double n slash q^2$ copies of $a$ and at least one $b$, by binomial concentration.

Within each class the remaining arrangements are uniform and independent across classes. Reveal all but the last occurrence of $b$ in a random ordering of its positions in each class. Conditionally,
$ F=A+(b-a)(X^i+X^j), quad i equiv 0, quad j equiv 1 mod q, $
where $A$ is fixed and $i,j$ are independent, each uniform on $gt.double n slash q^2$ sites. If $alpha$ is a repeated root of multiplicative order $t$, the equations $F(alpha)=alpha F'(alpha)=0$ determine both $alpha^j$ and $alpha^i$, since $(b-a)alpha^j=-alpha A'(alpha)$.

For $t<=n slash q$ each site has at most $1+n slash (q t)$ possible positions since $gcd(q,t)=1$. Thus a specified factor costs $O(q^2 slash t^2)$. There are $phi(t) slash ord_t (q)$ irreducibles of order $t>1$ coprime to $q$, of degree $ord_t (q)$. In a degree interval $(x,2x]$ all these orders divide $B=product_(l<=2x)(q^l-1)$. Their contribution is
$ lt.double q^2/x sum_(t divides B) 1/t lt.double (q^2 log(2x log q))/x, quad "(4)" $
by $sigma(B) slash B lt.double log log(3B)$ for the sum of divisors. Summing over $x=D,2D,4D,...$ costs $O(q^2 log(2D log q) slash D)$.

For $t>n slash q$ fix $j$. The derivative is independent of $i$ and nonzero since the class 1 contains both residues. It has at most $n slash D$ distinct irreducible factors of degree greater than $D$. For each, the spacing $q t>n$ leaves at most one possible $i$. This costs $O(q^2 slash D)$ in all. The claim follows from $q<=z$ and $m>=z^90$. $square.stroked.tiny$

== Simultaneous reduction

*Lemma 4.* Let $R$ be a product, over distinct admissible primes, of rings
$ (ZZ slash q^(e_q) ZZ)[X] slash (M_q), $
where $e_q in {1,2}$ and $M_q$ is monic with unit constant term. Suppose $N=product_q q^(e_q)<=z^18$ and $L=max_q deg M_q<=2z^6$, with all degrees positive. For every subset $C subset.eq R$,
$ prob(F mod R in C)=(1+O_A (m^(-A))) abs(C) slash abs(R) $
for any fixed $A>0$, uniformly in the rings and the subset.

_Proof._ Each block of $L$ consecutive powers of $X$ generates the additive group of $R$. This holds in each component since $X$ is a unit, and the Chinese remainder theorem combines the coefficients. Every nontrivial character is therefore nontrivial on at least one power per block. By (3), independence and Fourier inversion, the relative error is at most
$ abs(R) exp(-c s floor((n-1) slash L) slash N^2). $
Indeed each nonconstant Fourier term has at most this exponential factor in modulus. Now $log abs(R)<=L log N lt.double z^6 log z$, while $m slash (L N^2) gt.double m^(1-42 slash 90)$. This proves the claim. $square.stroked.tiny$

= 3. Sieving for simple ramification

For each admissible $q$ let $B_q$ be the event that modulo $q$ there is a repeated nonlinear irreducible factor, a triple root, or two distinct repeated roots in $ff$. Apart from the exceptional event of Lemma 3, this is a union of divisibility conditions with moduli
$ h^2, quad (X-a)^3, quad (X-a)^2 (X-b)^2, $
where $h$ is monic irreducible of degree $2<=d<=D$ and $a,b in ff^times$ are distinct. All degrees are at most $2z^6$ for large $z$. The sum of the probabilities under uniform reduction is at most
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
$ E[bold(1)_C Y_d Y_e]=w bold(1)_(d=e) h(d)+O_A (w m^(-A)). $
Indeed the combined modulus is at most $z^2 (d e)^2<=z^18$, and summing the pointwise errors over outcomes in $C$ gives the factor $w$. Squaring the sum bounds the left side of (6) by
$ w (H+O_A (R^2 m^(-A))) slash H^2. $

To estimate $H$, select each sieving prime independently with probability $g(q)$ and let $V$ be their product. Then
$ H=prob(V<=R) product_(t<q<=z) (1-g(q))^(-1). $
By Mertens’ estimates, $E log V<=log z+O(1)$ and the product is bounded below by a positive constant times $log z slash log(2t)$. Markov’s inequality gives $prob(V<=R)>=1 slash 2$ for large $z$, proving (6).

Call $q$ bad if $B_q$ occurs. If no $E_q$ occurs at a good prime, either there is no bad prime or there is a largest $q$ with $B_q$ and no success above it. Apply (6) first with $t=1$, then with $t=q$ to each condition in (5). By Lemma 3 the total probability is
$ lt.double 1/(log z)+sum_(q<=z) (frac(log(2q),q^2 log z)+z^(-3)) lt.double 1/(log z). $
Taking $E_q=A_q$ proves the assertion about inertia and bounds $prob(T_n=0)$. For a given $b in QQ^times$, take $A_q$ when $v_q (b)$ is even and $A'_q$ when it is odd. Either success outside $B_q$ rules out $Delta in b QQ^2$, proving (1).

= 4. The number of primes

Put $y=z^(1 slash log log z)$ and sum $bold(1)_(A_q)$ over admissible $q<=y$ to obtain $S$. For each fixed $k$, any $k$ terms involve a modulus at most $y^(2k)<=z^18$ eventually. By Lemma 4 the first $k$ raw moments of $S$ differ from those of the independent uniform model by $O_k (y^k m^(-2))$.

In that model the mean and variance are both $log log y+O(1)$ by Mertens’ theorem. Each cumulant of fixed order $j>=3$ is $O_j (log log y)$, since the cumulant of a Bernoulli variable is a polynomial in its mean with zero constant term. Thus after centering and scaling as in (2) all moments converge to the standard normal moments, since $log log y=log log z-log log log z$. The comparison transfers this convergence to $S$.

The expected number of $B_q$ is bounded by (5) and Lemma 3. The expected number of $A_q$ with $y<q<=z$ is $O(log log log z)$ by Lemma 4. Including the finitely many omitted primes gives $E abs(T_n-S)=O(log log log z)$. The method of moments and Markov’s inequality now give (2).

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
