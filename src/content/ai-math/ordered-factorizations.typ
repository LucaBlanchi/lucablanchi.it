#show: paper.with(
  title: "The Maximal Order and Moments of Ordered Factorization Functions",
  abstract: "Let g(n) count ordered factorizations of n into integers greater than one, and let h(n) count those into primes. Write s for the solution of ζ(s) = 2 for g, or of P(s) = 1 for h, where P is the prime zeta function. For each function, the logarithm of its maximum up to x is s log x minus a term asymptotic to an explicit constant times the s-th root of log x divided by log log x. We evaluate both constants, confirming the conjecture of Deléglise, Hernane and Nicolas for g and answering Hernane’s question on the record values of h. For moments of fixed order b > 1/s, the same method gives the second-order coefficient as an integral involving Poisson mass functions.",
  date: "2026-12-11",
)
#set math.equation(numbering: none)

= Introduction
For $n gt.eq 2$, let $g (n)$ be the number of ordered factorizations of $n$ into integers greater than one, and let
$ h (n) = frac(Omega (n) !, product_p v_p (n) !) $
be the corresponding number when the factors must be prime. Here $v_p (n)$ denotes the exponent of $p$ in $n$ and $Omega (n) = sum_p v_p (n)$. We put $g (1) = h (1) = 1$. Write $P (s) = sum_p p^(-s)$ for the prime zeta function, and let $rho$ and $sigma$ be the unique real solutions in $(1 \, oo)$ of $zeta (rho) = 2$ and $P (sigma) = 1$, respectively. Both lie in $(1 \, 2)$, since $P (2) < zeta (2) - 1 < 1$ and both series diverge as $s arrow.b 1$.

Following earlier work of Hille, Erdős, Evans, and Klazar and Luca \[4\], Deléglise, Hernane and Nicolas \[1, Theorem 3\] obtained positive constants $c_1 \, c_2$ such that
$ c_1 frac((log x)^(1\/rho), log log x) lt.eq rho log x - log max_(n lt.eq x) g (n) lt.eq c_2 frac((log x)^(1\/rho), log log x) quad "(1)" $
for sufficiently large $x$. Deléglise, Hernane and Nicolas ask whether the normalized second term converges along the record values of $g$. Lebowitz-Lockard states the conjecture for the maximum over all $n lt.eq x$ \[5, p.~584\]. For ordered factorizations into primes, Hernane and Nicolas \[3\] established analogous bounds with $sigma$ in place of $rho$; the corresponding question for the record values of $h$ appears in Hernane’s thesis \[2, §2.7, Problem 1\]. Lebowitz-Lockard \[5, Theorems 1.2--1.3 and §8\] also obtained bounds for the moments of both functions, with distinct constants in the correction terms for the ranges considered here.

For $s > 1$ and $x > e$, set
$ T_s (x) = frac((log x)^(1\/s), log log x) . $


*Theorem 1.* As $x arrow.r oo$,
$ log max_(n lt.eq x) g (n) & = rho log x - (C_g + o (1)) T_rho (x) \,\
log max_(n lt.eq x) h (n) & = sigma log x - (C_h + o (1)) T_sigma (x) \, $
where
$ C_g & = - frac(rho^2 zeta (1\/rho), (-zeta' (rho)\/2)^(1\/rho)) approx 5.768107664 \,\
C_h & = - frac(sigma^2 zeta (1\/sigma), (-P' (sigma))^(1\/sigma)) approx 3.899861775 . $


In particular, the second formula gives the conjectured asymptotic along the $h$-champions, i.e. integers $N$ for which $h (n) < h (N)$ for every $n < N$.

The same argument determines the moment constants. For $0 < b < oo$ we use $norm(u)_b = (sum_j \| u (j) \|^b)^(1\/b)$, also when $b < 1$, and write $norm(u)_oo = sup_j \| u (j) \|$. Let $pi_lambda$ be the Poisson probability mass function of mean $lambda$ and put
$ D_b (s) = - integral_0^oo log norm(pi_lambda)_b thin frac(d lambda, lambda^(1 + 1\/s)) quad (b > 1\/s) . quad "(2)" $
The integral converges for the stated range, including $b = oo$, as shown below.

*Theorem 2.* Put $mu_g = - zeta' (rho)\/2$ and $mu_h = - P' (sigma)$. For every fixed finite $b > 1\/rho$,
$ log sum_(n lt.eq x) g (n)^b = b rho log x - (frac(b D_b (rho), mu_g^(1\/rho)) + o (1)) T_rho (x) . $
For every fixed finite $b > 1\/sigma$,
$ log sum_(n lt.eq x) h (n)^b = b sigma log x - (frac(b D_b (sigma), mu_h^(1\/sigma)) + o (1)) T_sigma (x) . $


The coefficient $D_b (s)$ is positive for $b > 1$, negative for $b < 1$, and zero for $b = 1$. The first moments ($b = 1$) are classical; their inclusion here is only for uniformity. The new moment assertions concern $b eq.not 1$.

The idea of the proof is to replace the factorization counts by probability mass functions whose prime valuations are independent. The leading correction term comes from primes of size comparable to $(log x)^(1\/s)$. Changing the exponent of $2$ imposes the constraint $n lt.eq x$ at a cost of $o(T_s (x))$ on the logarithmic scale.

= Product distributions
For an integer $k gt.eq 1$ and $s > 1$, consider two probability mass functions on the positive integers. Let $Q_(k \, s)^g$ be the law of the product of $k$ independent integers with common mass function $n^(-s)\/zeta (s)$. Let $Q_(k \, s)^h$ be the law of $product_p p^(Y_p)$, where the $Y_p$ are independent Poisson variables of means $k p^(-s)$. The latter product is almost surely finite since $sum_p k p^(-s) < oo$. The Euler product for $zeta (s)$ gives
$ Q_(k \, s)^g (n) & = zeta (s)^(-k) n^(-s) product_p binom(k + v_p (n) - 1, v_p (n)) \, quad upright("(3)")\
Q_(k \, s)^h (n) & = e^(-k P (s)) n^(-s) product_p frac(k^(v_p (n)), v_p (n) !) . quad upright("(4)") $
For $k = 0$ take both distributions to be the unit mass at $1$.

The identity $g (n) = 1 / 2 sum_(k gt.eq 0) 2^(-k) tau_k (n)$, where $tau_k$ is the $k$-fold divisor function, is \[1, (1.4)\] in the preprint version (arXiv:math/0702222). It yields
$ g (n) = n^rho / 2 sum_(k gt.eq 0) Q_(k \, rho)^g (n) . quad "(5)" $
For $h$, if $m = Omega (n)$, then
$ n^sigma Q_(k \, sigma)^h (n) = e^(-k) frac(k^m, m !) h (n) . quad "(6)" $
Thus $n^sigma Q_(k \, sigma)^h (n) lt.eq h (n)$ for every $k$, and taking $k = m$ recovers $h (n)$ to within a factor $O (sqrt(m + 1))$ by Stirling's formula.

We use a single notation for these two cases in the proof. Let $u = g$ or $h$, put $s_0 = rho$ or $sigma$ respectively, and write
$ A (s) = cases(delim: "{", log zeta (s) \, & u = g \,, P (s) \, & u = h \,) quad mu = - A' (s_0) > 0 . $
Suppress the superscript on $Q_(k \, s)^u$. Equations (5) and (6) give, with an absolute constant $C$,
$ 1 / 2 n^(s_0) Q_(k \, s_0) (n) lt.eq u (n) lt.eq C sum_(j gt.eq 0) sqrt(j + 1) thin n^(s_0) Q_(j \, s_0) (n) quad (k gt.eq 0) . quad "(7)" $
The particular polynomial factor in the upper bound will not affect the asymptotics. From (3)--(4) we also have the change of parameter identity
$ n^(s_0) Q_(k \, s_0) (n) = e^(k (A (s) - A (s_0))) n^s Q_(k \, s) (n) . quad "(8)" $


We next establish the estimates for the prime coordinates that are needed to deal with the product distribution and the constraint on $n$.

#strong[Lemma 1.] Fix $1 < s < 2$ and $0 < b lt.eq oo$ with $b s > 1$ (with the usual interpretation at $b = oo$). Let $r = r_(k \, p)$ be either the Poisson mass function of mean $lambda = k p^(-s)$, or the negative binomial mass function
$ r (j) = binom(k + j - 1, j) (1 - q)^k q^j \, quad q = p^(-s) \, quad lambda = k q . $
Write $m$ for its mean. Uniformly in $k gt.eq 1$ and $p$,
$ \| log norm(r)_b \| lt.double_(b \, s) cases(delim: "{", lambda^(min (1 \, b)) \, & 0 < lambda lt.eq 1 \,, 1 + log lambda \, & lambda gt.eq 1 \,) quad "(9)" $
where $min (1 \, oo) = 1$. For finite $b$, let $V$ have mass function $r (j)^b\/sum_i r (i)^b$. Then
$ bb(E) \| V - m \| lt.double_(b \, s) cases(delim: "{", lambda^(min (1 \, b)) \, & 0 < lambda lt.eq 1 \,, sqrt(lambda) \, & lambda gt.eq 1 .) quad "(10)" $
For $b = oo$, the same estimate holds when $V$ is a mode of $r$.

_Proof._ For $lambda lt.eq 1$, $r (0) = 1 + O_s (lambda)$ is bounded away from zero, and $r (1) lt.double_s lambda$. For $j gt.eq 1$, the successive probability ratio is $lambda\/(j + 1)$ in the Poisson case and $(lambda + q j)\/(j + 1)$ in the negative binomial case. Both are bounded by a fixed constant less than one, since $q lt.eq 2^(-s)$. Consequently
$ sum_(j gt.eq 1) (j + 1) r (j)^b lt.double_(b \, s) lambda^b $
for finite $b$, which proves both estimates as $m lt.double_s lambda$. The mode can be taken to be zero for $lambda lt.eq 1$ (including the possible tie).

For $lambda gt.eq 1$, both distributions satisfy the uniform bound
$ r (j) lt.double_s lambda^(-1\/2) exp (-c_s min {frac((j - m)^2, lambda) \, thin \| j - m \|}) . quad "(11)" $
Here is a derivation. The centered log moment generating function is $O_s (lambda t^2)$ for $\| t \| lt.eq t_0 (s)$: this follows by differentiating $lambda (e^t - 1)$ or $k log ((1 - q)\/(1 - q e^t))$ twice. Chernoff's inequality therefore gives the exponential factor in (11) as a tail bound. A uniform bound $sup_j r (j) lt.double_s lambda^(-1\/2)$ follows from Fourier inversion: the characteristic functions have moduli $e^(-lambda (1 - cos t))$ and
$ (1 + frac(2 q (1 - cos t), (1 - q)^2))^(-k\/2) \, $
respectively, both bounded by $exp (-c_s lambda t^2)$ on $\[ - pi \, pi \]$. Split the variable into the sum of two independent variables with comparable parameters (split $k$ into its two integer halves in the negative binomial case). In the convolution at $j$, at least one summand differs from its mean by at least $\| j - m \|\/2$. Apply the tail bound to that summand and the supremum bound to the other, proving (11). The negative binomial case $k = 1$ cannot have $lambda gt.eq 1$.

The variance is $≍_s lambda$, so Chebyshev's inequality gives an interval of length $O_s (sqrt(lambda))$ about $m$ carrying at least half the mass. For $b gt.eq 1$, convexity on that interval gives a lower bound for $sum_j r (j)^b$; for $b < 1$, use $sup_j r (j) lt.double_s lambda^(-1\/2)$ and $sum_j r (j) = 1$. Combining these lower bounds with (11) yields
$ sum_j r (j)^b ≍_(b \, s) lambda^((1 - b)\/2) \, quad sum_j \| j - m \| r (j)^b lt.double_(b \, s) lambda^((2 - b)\/2) . $
This proves the assertions for finite $b$. For $b = oo$ the peak bound and Chebyshev give $sup r ≍_s lambda^(-1\/2)$, while the successive probability ratios show that a mode differs from the mean by $O_s (1)$. $square.stroked.tiny$

#strong[Lemma 2.] For either product distribution, fixed $1 < s < 2$ and $1\/s < b lt.eq oo$,
$ log norm(Q_(k \, s))_b = - (D_b (s) + o (1)) frac(k^(1\/s), log k) quad (k arrow.r oo) . quad "(12)" $
In addition, under the probability mass function proportional to $Q_(k \, s) (n)^b$ for finite $b$, or at a coordinatewise mode for $b = oo$,
$ bb(E) sum_p \| v_p (n) - m_p \| log p lt.double_(b \, s) k^(1\/s) \, quad "(13)" $
where $m_p$ is the original mean of the $p$-coordinate.

_Proof._ Independence gives
$ - log norm(Q_(k \, s))_b = - sum_p log norm(r_(k \, p))_b . quad "(14)" $
For finite $b$, this follows first for products over finitely many primes, then by taking limits; the tail product converges by (9) and $s min (1 \, b) > 1$. Equivalently, one can sum over integers supported on the first finitely many primes, keeping the zero-coordinate probabilities at the remaining primes. For $b = oo$, only finitely many coordinates have a nonzero mode, so the product of the peaks is attained.

Set $y = k^(1\/s)$. On $epsilon y lt.eq p lt.eq R y$ with $0 < epsilon < 1 < R$ fixed, the negative binomial masses converge uniformly to Poisson masses of mean $k p^(-s)$ as $k arrow.r oo$. This holds also for their $ell^b$ norms: the successive ratios give uniformly geometric tails beyond a sufficiently large index, and each of the finitely many remaining terms converges uniformly. For the Poisson case no approximation is needed. Write $F_b (lambda) = - log norm(pi_lambda)_b$. The prime number theorem now gives
$ frac(log y, y) sum_(epsilon y lt.eq p lt.eq R y) - log norm(r_(k \, p))_b arrow.r integral_epsilon^R F_b (t^(-s)) thin d t . $
By (9), the large-prime tail is bounded in absolute value by
$ O_(b \, s) (k^eta sum_(p > R y) p^(-s eta)) lt.double_(b \, s) R^(1 - s eta) frac(y, log y) \, quad eta = min (1 \, b) . $
For $p < epsilon y$, the summand is $O_(b \, s) (1 + log (y\/p))$. The primes $p lt.eq sqrt(y)$ contribute $O (sqrt(y) log y) = o (y\/log y)$; partial summation using $pi (t) lt.double t\/log t$ on the remaining interval gives $O_(b \, s) (epsilon (1 + \| log epsilon \|) y\/log y)$. The same bounds ensure convergence of the defining integral. Letting $epsilon arrow.b 0$ and $R arrow.r oo$, and substituting $lambda = t^(-s)$, we obtain (12); indeed $log y = (log k)\/s$ and $d t = - s^(-1) lambda^(-1 - 1\/s) d lambda$.

For finite $b$, the normalized powers of the masses are again a product distribution. To see that it is supported on finite prime products, use the small-parameter estimate in the proof of Lemma~1, which bounds the sum of the probabilities of nonzero coordinates. For the deviation estimate, apply (10) and sum with weight $log p$. The two parts of the sum are bounded by
$ sqrt(k) sum_(p lt.eq y) p^(-s\/2) log p quad upright("and") quad k^eta sum_(p > y) p^(-s eta) log p . $
Both are $O_(b \, s) (y)$ by partial summation using $sum_(p lt.eq t) log p lt.double t$, since $s\/2 < 1 < s eta$. This also proves the assertion for coordinatewise modes. $square.stroked.tiny$

= Passage to the size constraint
We prove both theorems together, allowing $1\/s_0 < b lt.eq oo$. Set $L = log x$, $a = 1\/s_0$ and $U_b (x) = norm(u bold(1)_(n lt.eq x))_b$. We shall show that
$ log U_b (x) = s_0 L - (frac(D_b (s_0), mu^a) + o (1)) frac(L^a, log L) . quad "(15)" $
All parameters other than $x$ are fixed.

#emph[Upper bound.] Let $r = min (1 \, b)$, with $r = 1$ for $b = oo$. For nonnegative sequences $w_j$, the triangle inequality if $b gt.eq 1$, and subadditivity of the $b$-th power otherwise, give
$ norm(sum_j w_j)_b^r lt.eq sum_j norm(w_j)_b^r . $
Use the upper bound in (7). For $k$ in the interval
$ (1 - epsilon) L\/mu lt.eq k lt.eq (1 + epsilon) L\/mu \, $
we bound $norm(n^(s_0) Q_(k \, s_0) (n) bold(1)_(n lt.eq x))_b$ by $x^(s_0) norm(Q_(k \, s_0))_b$ and apply Lemma~2. There are $O (L)$ terms, and the polynomial factors in (7) contribute $O (log L)$ to the logarithm of their norm bound. Uniformly on the interval, $k^a\/log k = (1 + O (epsilon) + o (1)) mu^(-a) L^a\/log L$.

For the remaining $k$, use (8) with $s = s_0 - delta$ below the interval and $s = s_0 + delta$ above it. Here $delta > 0$ is sufficiently small depending on $epsilon$, and chosen so that $1 < s < 2$ and $b s > 1$. Taylor's formula and $A' (s_0) = - mu$ give
$ (s - s_0) L + k (A (s) - A (s_0)) lt.eq - c_epsilon (L + k) $
with $c_epsilon > 0$ on the corresponding range. Thus
$ norm(n^(s_0) Q_(k \, s_0) (n) bold(1)_(n lt.eq x))_b lt.eq x^(s_0) e^(-c_epsilon (L + k)) norm(Q_(k \, s))_b . $
By (12), $log norm(Q_(k \, s))_b = o (k)$; for bounded $k$ the norms are finite by (9). Summing the resulting geometric bound, including the polynomial factors, shows that the contribution of the remaining $k$ is $O (x^(s_0) e^(-c'_epsilon L))$ to the norm. This is negligible. Taking $epsilon arrow.b 0$ gives the upper bound in (15), irrespective of the sign of $D_b (s_0)$. $square.stroked.tiny$

#emph[Lower bound.] Choose $k = floor.l L\/mu floor.r$ and write $Q = Q_(k \, s_0)$. In the original product distribution the means $m_p$ satisfy $sum_p m_p log p = mu k$, with $m_2 ≍ k$. For finite $b$, put $Z = sum_n Q (n)^b$ and consider the probability measure with masses $Q (n)^b\/Z$. By (13) and Markov's inequality, there is a constant $B$ such that the set
$ E = {n : med sum_p \| v_p (n) - m_p \| log p lt.eq B k^a} $
carries at least half of this measure. In particular, for $n in E$,
$ \| log n - L \| lt.double k^a \, quad \| v_2 (n) - m_2 \| lt.double k^a . $
For each such $n$, write $n = 2^j v$ with $v$ odd and replace $j$ by
$ j' = floor(frac(L - log v, log 2)) . $
Since $j ≍ k$ and $\| j' - j \| lt.double k^a = o (k)$, this is a nonnegative integer for large $x$. The resulting $n' = 2^(j') v$ satisfies $x\/2 < n' lt.eq x$, and both exponents are within $O (k^a)$ of $m_2$.

The change in probability is confined to the $2$-coordinate. The ratios of successive masses at that coordinate are $k p^(-s_0)\/(j + 1)$ in the Poisson case and $p^(-s_0) (k + j)\/(j + 1)$ in the negative binomial case, with $p = 2$. For all indices within $O (k^a)$ of the mean, the logarithms of these ratios are $O (k^(a - 1) + k^(-1))$. Therefore, uniformly for $n in E$,
$ Q (n') gt.eq Q (n) exp (-O (k^(2 a - 1) + 1)) . quad "(16)" $
Every image has at most $O (k^a + 1)$ preimages in $E$, since the odd part is unchanged and $j$ is restricted to an interval of length $O (k^a)$. Summing (16) to the power $b$ gives
$ sum_(x\/2 < n' lt.eq x) Q (n')^b gt.eq Z exp (-O_(b \, s_0) (k^(2 a - 1) + log k + 1)) . $
For $b = oo$, take $n$ to be a coordinatewise mode. The same deviation bound (13) holds, so a single application of the construction and (16) gives the corresponding supremum bound. In either case,
$ log norm(Q bold(1)_(x\/2 < n lt.eq x))_b gt.eq log norm(Q)_b - O_(b \, s_0) (k^(2 a - 1) + log k + 1) . $
As $a < 1$, the error is $o (k^a\/log k)$. The lower inequality of (7) on $x\/2 < n lt.eq x$ and (12) now yield the lower bound in (15). $square.stroked.tiny$

Equation (15) for finite $b$ is Theorem~2. For $b = oo$ it remains only to evaluate the integral (2). A mode of the Poisson distribution is $floor.l lambda floor.r$, so
$ F_oo (lambda) = lambda - floor.l lambda floor.r log lambda + log (floor.l lambda floor.r !) . $
This is continuous, with derivative ${ lambda }\/lambda$ off the integers. Writing $a = 1\/s$, integration by parts is justified by $F_oo (lambda) = lambda$ near zero and $F_oo (lambda) = O (1 + log lambda)$ at infinity. It gives
$ D_oo (s) = 1 / a integral_0^oo { lambda } lambda^(-1 - a) thin d lambda = - frac(zeta (a), a^2) . $
The last equality follows from the continuation formula
$ zeta (a) = frac(a, a - 1) - a integral_1^oo { t } t^(-1 - a) thin d t quad (0 < a < 1) \, $
and evaluation of the integral on $(0 \, 1)$. Substitution in (15) proves Theorem~1.

= References

\[1\] M. Deléglise, M.-O. Hernane and J.-L. Nicolas. #link("https://doi.org/10.1016/j.jnt.2007.07.003")[Grandes valeurs et nombres champions de la fonction arithmétique de Kalmár]. _J. Number Theory_ *128* (2008), 1676–1716. #link("https://arxiv.org/abs/math/0702222")[Preprint].

\[2\] M.-O. Hernane. #link("https://dspace.usthb.dz/server/api/core/bitstreams/ed3a6c85-7bb7-42c0-9f86-659a89758425/content")[_Méthodes asymptotiques en analyse et théorie des nombres_]. Thèse de doctorat d’État, Université des Sciences et de la Technologie Houari Boumediene, Alger, 2005, §2.7.

\[3\] M.-O. Hernane and J.-L. Nicolas. #link("https://doi.org/10.1007/s11139-007-9028-6")[Grandes valeurs du nombre de factorisations d’un entier en produit ordonné de facteurs premiers]. _Ramanujan J._ *14* (2007), 277–304.

\[4\] M. Klazar and F. Luca. #link("https://arxiv.org/abs/math/0505352")[On the maximal order of numbers in the “factorisatio numerorum” problem]. _J. Number Theory_ *124* (2007), 470–490.

\[5\] N. Lebowitz-Lockard. #link("https://doi.org/10.5802/jtnb.1170")[The distribution of numbers with many ordered factorizations]. _J. Théor. Nombres Bordeaux_ *33* (2021), 583–606.
