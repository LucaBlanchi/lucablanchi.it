#show: paper.with(
  title: "Irreducibility and Autocorrelation of Biased Random Binary Polynomials",
  abstract: "Let P be a monic polynomial of degree n with constant term one and independent Bernoulli(p) coefficients at the interior positions. As v = np(1 − p) tends to infinity, the probability of reducibility over the rationals is 1/√(2πv) + (1 + √3)/(πv) + O(1/(v√v)). We give the corresponding expansion conditional on the number of ones when both symbol counts tend to infinity. We prove that the aperiodic autocorrelation determines the coefficients up to reversal except with probability at most C exp(−cv), uniformly in p. For p tending to zero with np/log n tending to infinity, the exceptional probability is exp(−(1 + o(1))np).",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let checks = (if sys.inputs.at("format", default: "pdf") == "html" { "" } else { "https://lucablanchi.it" }) + "/ai-math/checks/biased-random-binary-polynomials-proof.zip"

= 1. Introduction

Write $cal(B)_n$ for the set of polynomials
$ P = 1 + sum_(i=1)^(n-1) P_i X^i + X^n, quad P_i in {0,1}. $
Under $bb(P)_p$ the interior coefficients are independent with $bb(P)_p (P_i=1)=p$. Put
$ s=min(p,1-p), quad m=n s, quad v=n p(1-p). $
All logarithms are natural. We consider factorization over $bb(Q)$.

Kogler \[K, Theorem 1.1\] proved the conjecture of Odlyzko and Poonen \[OP\] that almost every member of $cal(B)_n$ is irreducible, with reducibility probability $sqrt(2/(pi n))+O(1/n)$. For more general fixed coefficient laws, Breuillard and Varjú \[BV\] obtained conditional irreducibility results under hypotheses on Dedekind zeta functions. Bary-Soroker, Koukoulopoulos and Kozma \[BKK, Theorem 2\] excluded factors of degree up to a positive proportion of $n$ with high probability for nondegenerate laws of finite support, conditional on a nonzero constant term.

*Theorem 1.* As $v arrow.r oo$, uniformly in $p=p_n$,
$ bb(P)_p (P " is reducible") = 1/sqrt(2 pi v) + frac(1+sqrt(3),pi v) + O(v^(-3\/2)). quad (1) $
The two terms come respectively from the root $-1$ and the three quadratic cyclotomic polynomials. Fixing the number of ones introduces congruence conditions on both terms (§5).

The condition $v arrow.r oo$ is also the exact threshold for the Galois group to be $S_n$ with high probability \[G, Theorem 1\]. The proof of (1) below uses no hypothesis on zeta functions.

For $F(0) != 0$ put $F^* = X^(deg F) F(X^(-1))$. The coefficient of $X^(n-k)$ in $P P^*$ is $sum_(i=0)^(n-k) P_i P_(i+k)$. Thus recovering the support from its multiset of differences amounts to excluding the event
$ cal(E)_n = {P in cal(B)_n : exists Q in cal(B)_n without {P,P^*}, quad Q Q^* = P P^*}. $

*Theorem 2.* There are absolute constants $c,C>0$ such that $bb(P)_p (cal(E)_n) lt.eq C exp(-c m)$ for all $n$ and $0<p<1$. If $p arrow.r 0$ and $frac(n p,log n) arrow.r oo$, then
$ log bb(P)_p (cal(E)_n) = -(1+o(1)) n p. $

For $p=1/2$, Kogler \[K, Theorem 1.3\] proved exponential decay even for equality modulo four, resolving the difference multiset conjecture of Filaseta and Kalogirou \[FK\]. Their lacunary theorem fixes the number of terms and samples the exponents in an interval. Here the degree is fixed in each sample and the expected number of terms may grow with it. For related reconstruction problems see Yuan and Wang \[YW\].

The uniform bound in \[K\] is $8(3/4)^floor((n-1)/4)$. Restriction to typical words transfers it to fixed biases satisfying $log 2-H(p)<(log(4/3))/4$, where $H(p)=-p log p-(1-p)log(1-p)$. For small $p$ even the entire typical set has smaller uniform measure than this bound. We count pairs directly, using the first two discrepancies to decide which coefficients to expose together. The gain at low density comes from a cubic term in the exponent of the weighted count (§2). At higher densities we encode one factor modulo two (§3).

*Reduction to two events.* We recall the argument of \[K, §§2–3\]. If $P=A B$ with monic integral factors of positive degree, both have constant term one since neither has a positive root. Put $Q=A^* B$. Then $Q(1)=P(1)$ and $Q Q^*=P P^*$. Comparing middle coefficients gives $sum_i Q_i (Q_i-1)=0$, so $Q$ is binary. If $Q=P$ or $P^*$, a factor is reciprocal and divides $P^*$.

Conversely, given a nontrivial companion $Q$, write $P=A B$, $Q=C B$ with $B=gcd(P,Q)$. Then $A A^*=C C^*$ and $gcd(A,C)=1$, so $C=A^*$ by divisibility and equality of degrees. Neither factor is reciprocal. Replacing $Q$ by $Q^*$ if necessary, we may take $deg A lt.eq n/2$.


= 2. A weighted count of pairs

For either choice of a symbol let $k(P)$ count its interior occurrences. A pair in this section consists of $P$ and a nontrivial companion $Q$. In particular $k(P)=k(Q)$.

*Proposition 3.* For $0<u lt.eq 1/7$,
$ sum_((P,Q)) u^(2k(P)) lt.eq C n^2 u^4 exp(frac(9 n u^3,2)). $

== 2.1. Order of exposure

Take reversals of differences in ambient degree $n$. Write
$ D=P-Q, quad E=P-Q^*, quad K=D+D^*=E+E^*. $
Expanding the product and using $Q Q^*=P P^*$ gives
$ P K=D E. quad (2) $

Put $r=floor((n-1)/2)$. At distance $i$ from the ends write $(a,b,c,d)=(P_i,P_(n-i),Q_i,Q_(n-i))$. As long as the preceding quadruples have four equal entries each, comparison of the coefficients at $i$ in the reciprocal products gives $a+b=c+d$. Thus the first mixed pair of $P$, at distance $j$, meets a mixed pair of $Q$. Such a $j lt.eq r$ exists since otherwise $P(1)=Q(1)$ fixes even the possible middle bit. Reverse $Q$ if needed so that $D$ starts at $j$ and $E$ at $h>j$. By (2), $K$ starts at $j+h$ with coefficient $D_j E_h=plus.minus 1$. Hence $E^*$ starts at $h$ with coefficient $-E_h$, forcing $h lt.eq r$.

Fix $j,h,D_j,E_h$ and any middle bits. After reading through $j$ we know $E$ through $h$ and $K$ through $j+h$. At step $i=j+1,dots,r$ put $ell=i+h-j$ and $t=i+h$. We know $E$ through $ell-1$ and $K$ through $t-1$. Read the quadruple at $i$ and, if $ell lt.eq r$, just the difference $E_ell$ at the later position. Equation (2) gives
$ K_t = E_h D_i + D_j E_ell + Z_i, quad
 Z_i = sum_(a=j+1)^(i-1) D_a E_(t-a) - sum_(a=1)^(i-j) P_a K_(t-a). quad (3) $
Both sums are known before the choices. In particular $ell<t$, so $K_ell$ already restricts $E_ell$.

When $t>r$, the target $K_t$ is prescribed by reflection or by the middle bits. When also $ell>r$, either $E_ell$ is a middle difference or $E_ell=K_(n-ell)-E_(n-ell)$ with $n-ell<ell$. In this case (3) fixes $D_i$.

== 2.2. The local inequalities

Use the designated symbol as one when assigning weights. Complementing the four bits changes the signs of $k=a+b-c-d$, $e=a-d$ and $f=a-c$ together. We allow either sign in (3). Give a quadruple weight $M=W_(a+b)W_(c+d)$ with $W=(1,U,V)$ positive. Let $cal(R)(k,e)$ list the pairs $(f,M)$ with these $k,e$, retaining multiplicity, and put $I(k)={e:cal(R)(k,e) != emptyset}$.

Choose positive weights
$ g(0,0)=1, quad g(0,plus.minus 1)=y, quad g(plus.minus 1,e)=z, quad g(plus.minus 2,e)=w, $
$ phi(0)=1, quad phi(plus.minus 1)=x, quad phi(plus.minus 2)=tau, quad phi(k)=0 " for " abs(k)>2, $
with $x,tau lt.eq 1$. Suppose $T gt.eq 1+V^2$ and
$ sum_((f,M) in cal(R)(k,e)) sum_(a in I(L)) M g(L,a) phi(Z+alpha f+beta a)
 lt.eq T g(k,e) phi(L), quad (4) $
$ sum_((f,M) in cal(R)(k,e): f=f_0) M lt.eq T g(k,e). quad (5) $
Here $abs(L) lt.eq 2$, $alpha,beta in {-1,1}$ and $Z,f_0$ are integers.

*Lemma 4.* For fixed $j,h$ the sum of the products of the $r$ quadruple weights is at most $C U^2 y T^r$.

_Proof._ Before $j$ the total weight per step is $1+V^2$, and at $j$ it is at most $4U^2$. The orientations, signs and middle bits cost an absolute factor. At step $i>j$ replace $M$ by
$ frac(M,g(K_i,E_i)) dot frac(g(K_ell,E_ell),phi(K_ell)) dot phi(K_t), $
omitting the second factor if $ell>r$ and the third if $t>r$. For $t lt.eq r$, (4) bounds the sum at each prefix by $T$. Here $L=K_ell$, $f=D_i$ and $a=E_ell$ in the original coordinates. Each future difference is chosen once, irrespective of how many quadruples realize it. For $ell lt.eq r<t$ use (4) with the prescribed target subtracted from $Z_i$, since $phi$ majorizes the indicator of zero. For $ell>r$ use (5).

Every numerator $g$ cancels when its index is read. The uncancelled denominators $g$ have indices $j+1,dots,h$ and product $y$. Every numerator $phi$ cancels since the indices $j+h+1,dots,r$ lie in $h+1,dots,r$. Remaining denominators $phi$ are at most one. Thus the original product is at most $y$ times the modified product, proving the bound.

== 2.3. Sparse coefficients

_Proof of Proposition 3._ Take $U=z=u$, $V=y=w=tau=u^2$, $x=2u$ and $T=1+9u^3$. Group $M/g(k,e)$ by $f$. The lists of nonzero masses, up to order, are
$ (1+u^4,u^2,u^2), quad (1,u^2), quad (1) $
for $k=e=0$, $abs(k)=1$ and all remaining rows, respectively. The lists of $g(L,a)/phi(L)$ for $abs(L)=0,1,2$ are $(1,u^2,u^2)$, $(1/2,1/2)$ and $(1)$. Replace the average of two contributions by the larger. If the two principal masses miss zero in (4), the normalized sum is at most $2u+(1+u^2)^4-1<1$. Otherwise changing just one index misses zero, giving at most
$ 1+u^4+8u^3+4u^7+4u^4 lt.eq 1+9u^3. $
The largest single mass gives (5). The omitted middle weights are at most one. Summing Lemma 4 over $j,h$ proves the proposition.

For $s lt.eq 0.02$ designate the rarer symbol and $u^2=s/(1-s)$. Multiplication by $(1-s)^(n-1)$ gives
$ bb(P)_p (cal(E)_n) lt.eq C m^2 exp(-m+frac(9 n u^3,2)) lt.eq C m^2 exp(-m/3), $
since $9u(1+u^2)/2 lt.eq 2/3$. For $p arrow.r 0$ the correction $n u^3$ is $o(n p)$. For the reverse bound set
$ A=1+X+X^3, quad B=1+X^4+X^(n-3). $
For $n gt.eq 12$ the three translates in each of $A B,A^* B$ are disjoint and neither factor is reciprocal. Thus $A B in cal(E)_n$ and its probability is $p^7 (1-p)^(n-8)$. If $frac(n p,log n) arrow.r oo$, then $abs(log p) lt.eq log n=o(n p)$ eventually. This proves the logarithmic equivalent in Theorem 2.

The assumption $n p arrow.r oo$ alone would not suffice here. If all three-term sums in the support $S$ of $P$ are distinct up to permutation, including repetitions, any interior point $x$ of a companion satisfies $x=b-a$ and $n-x=d-c$ for $a,b,c,d in S$. Then $b+d+0=n+a+c$ forces $x$ or $n-x$ to lie in $S$. The two orientations cannot mix, since for interior $x,y in S$ a difference $x-(n-y)=a-b$ would give $x+y+b=n+a+0$. Equal cardinalities now give only the two trivial companions. After cancelling common terms, a nontrivial equality of triple sums must involve interior sites. With $j$ distinct such sites it has $O(n^(j-1))$ choices, since one site is determined. Hence $bb(P)_p (cal(E)_n) lt.eq (1+n p)^6 slash n$, ruling out the equivalent for $n p=log log n$.


= 3. Densities bounded away from zero

We need two counting facts. First, a nonzero integral polynomial of degree $O(n)$ and Mahler measure $n^(O(1))$ has $exp(o(n))$ monic divisors. Indeed, put $A_n=(frac(log n,log log n))^3$. By Dobrowolski's theorem \[D\], every monic noncyclotomic irreducible $J != X$ of degree $O(n)$ satisfies $log M(J) gt.eq c/A_n$, where $M$ denotes Mahler measure. For bounded degrees use Kronecker's theorem and finiteness at bounded degree and height. Thus there are $O(A_n log n)$ such factors with multiplicity. There are $O(n^(2\/3))$ possible cyclotomic factors of degree at most $n^(1\/3)$ since $k lt.eq 2phi.alt(k)^2$, and the larger ones have total multiplicity $O(n^(2\/3))$. Each multiplicity has $O(n)$ choices, including that of $X$.

Second, fix $epsilon>0$ and $s gt.eq 0.015$. Call a word typical if on every interior interval its count of the rarer symbol differs from expectation by at most $epsilon n$, and the same holds for each of the four patterns among the first $a$ opposite pairs for every $a lt.eq r$. Hoeffding's inequality and a union bound give exponentially small failure probability. This holds simultaneously for $P$ and all its companions. Indeed each companion $Q$ has the same probability as $P$, and $Q Q^*$ has Mahler measure at most $n+1$ by the Euclidean norm bound. Hence each atypical $Q$ accounts for at most $exp(o(n))$ choices of $P$. Below, errors $O(epsilon n+1)$ have absolute implied constants. A typical word has log probability $-n H(s)+O(epsilon n+1)$, and an interval of length $l$ has at most $exp(l H(s)+O(epsilon n+1))$ typical realizations.

== 3.1. Intermediate densities

The log weight of a typical pair in Lemma 4 is $r b(s)+O(epsilon n+1)$, where
$ b(s)=4s(1-s)log U+2s^2 log V. $
The lemma therefore gives exponential decay if
$ log T - b(s) - 2H(s) lt.eq -0.003. quad (6) $
Indeed the log probability is at most $r(log T-b(s))-n H(s)+O(epsilon n+log n)$, and we take $epsilon$ small enough.

The table in the Appendix gives six rational choices of $(U,V,y,z,w,x,tau,T)$ covering $[0.015,0.129]$. For each, one checks (4) on the sixteen quadruples with $abs(Z) lt.eq 4$ (otherwise the sum vanishes), and (5) for $abs(f_0) lt.eq 1$. The second derivative in (6) is $8 log U-4 log V+2/(s(1-s))>0$, so it suffices to check both endpoints. All logarithms in §§3.1–3.3 can be bounded by reducing to $1 lt.eq a lt.eq 2$ and using, for $z=(a-1)/(a+1)$,
$ 0 lt.eq log a - 2 sum_(j=0)^30 z^(2j+1)/(2j+1) lt.eq frac(2 z^63,63(1-z^2)). $

== 3.2. Encoding a factor

*Proposition 5.* Uniformly for $0.129 lt.eq s lt.eq 1/2$, the probability that $P$ has a nonreciprocal monic integral factor of degree at most $n/2$ is exponentially small.

_Proof._ Write $P=A B$, $Q=A^* B$, where $A != A^*$, $d=deg A lt.eq n/2$ and $e=n-d$. We allow $Q=P^*$. Put
$ R=floor((d-1)/2), quad M=floor((e-1)/2). $
Suppose first that $d gt.eq gamma n$ for fixed $gamma>0$. We adapt the two-ended division in \[K, §2\]. Suppose the first $R$ opposite pairs of $P$ and $Q$ together admit at most $exp(R b_0+O(epsilon n+1))$ typical choices.

Work over $bb(F)_2$. In addition to these pairs specify $A_(R+1),dots,A_(d-1)$. The top $R$ interior coefficients of $P$ determine the top $R$ of $B$ by division, since the top $R$ of $A$ are among the specified bits. The top of $Q$ then gives $A_1,dots,A_R$ in order. With $A$ known, the bottom of $Q$ gives $B_1,dots,B_R$. Continue these divisions using the next $M-R$ bits from the top of $P$ and the bottom of $Q$. At most one middle bit of $B$ remains. The product modulo two determines the binary word $P$.

Multiplying the number of descriptions by the maximum typical mass bounds the log probability for this degree by
$ R b_0+(d-1-R)log 2+2(M-R)H(s)-n H(s)+O(epsilon n+1) $
$ = d/2 (b_0+log 2-4H(s))+O(epsilon n+1). $
We show that the coefficient in parentheses is uniformly negative.

== 3.3. Counting the first R pairs

For $s gt.eq 0.2$ give each quadruple the square root of the product of the four Bernoulli probabilities. At each step $a+b-c-d'$ is prescribed by the earlier entries, by comparison in $P P^*=Q Q^*$. Grouping by the two sums, the weight at any shift is bounded by the squared norm of $(1-s,2sqrt(s(1-s)),s)$ by Cauchy–Schwarz. This is $1+2s(1-s)$. Each typical prefix has log weight $-2R H(s)+O(epsilon n+1)$, so take
$ b_0=2H(s)+log(1+2s(1-s)). $
Now $2H(s)-log(2+4s(1-s))$ is positive at $0.2$ and nondecreasing up to $1/2$, since $log((1-s)/s) gt.eq 1-2s$.

For $0.129 lt.eq s lt.eq 0.2$ the first mixed pair has index $j lt.eq epsilon n$ except with probability $(1-2s(1-s))^floor(epsilon n)$. Take $epsilon<gamma/4$. For counting only, orient $Q$ as in §2.1, recording whether it was reversed. Since $E$ vanishes through $j$ and $K$ through $2j$, (2) gives $K_(i+j)=D_j E_i+Z$ for $i>j$, with $Z$ known from previous quadruples. This holds even if $E=0$. Thus the choice at $i$ constrains the sum difference $j$ steps later.

Use the weights of §2.2 with $U=sqrt(0.095)$, $V=sqrt(0.017)$. Put $psi(0)=1$ and $psi(k)=x=0.378$ otherwise. For $i>j$ multiply the weight by $psi(K_(i+j))/psi(K_i)$, omitting the numerator when $i+j>R$. The product of ratios is at least one by cancellation. For $i+j lt.eq R$, grouping by $a-d'$ gives the following upper bounds at $abs(K_i)=0,1,2$ respectively:
$ 1+V^2+2U^2 (1+x), quad frac(U(1+V)(1+x),x), quad V/x. $
Each is at most $1.279$. The first and last $j$ steps cost $O(j)$ in the logarithm. Thus $b_0=log(1.279)-b(s)$ suffices. Convexity and the two endpoint evaluations give $b_0+log 2-4H(s)< -0.0019$.

== 3.4. Small factors

For $d<gamma n$ we use a variant of the argument in \[L, §2.5\]. Fix a candidate for $A$ modulo two. Read the actual independent pairs $(P_i,P_(n-i))$ for $1 lt.eq i lt.eq M$. From each end divide by $A$ modulo two, then multiply by $A^*$ to predict the corresponding bits of $Q$. This defines the predictions on every word, whether or not $A$ lifts to a divisor. The two ends use disjoint bits since $2M < e$. On each side the predicted bit is the new bit plus a known bit modulo two, since both endpoint coefficients of $A$ are one.

For a genuine factor the coefficient at $i$ in $P P^*=Q Q^*$ requires
$ P_i+P_(n-i)-Q_i-Q_(n-i) = sum_(a=1)^(i-1) (Q_a Q_(n-i+a)-P_a P_(n-i+a)). $
The right side is fixed by the past. Call the step active if some choice of the two new bits fails this test. Activity is decided before the draw. At an active step the conditional probability of failure is at least $eta=0.129^2$. If $N_i$ counts active steps through $i$, the indicator of survival through $i$ times $(1-eta)^(-N_i)$ is a supermartingale. Thus the probability of survival with at least $alpha n$ active steps, summed over the candidates at degree $d$, is at most $2^d (1-eta)^(alpha n)$.

At an inactive step each bit agrees with its prediction. Indeed the two differences are functions of separate bits and their sum is constant on all four choices. A flip would give the two values $-1,1$. Hence for a genuine factorization with fewer than $alpha n$ active steps,
$ Q-P=(A^*-A)B != 0 $
has at most $n-1-2M+2alpha n lt.eq d+2alpha n+1$ nonzero coefficients. For $sigma=gamma+2alpha$ small there are at most $exp(O(sigma log(1/sigma))n+o(n))$ such ternary polynomials by the binomial bound. Each gives $exp(o(n))$ possible monic divisors $B$ by the first counting fact. For fixed $B$ the top $d$ interior coefficients of $P$ determine the integral quotient by division. The remaining $e-1$ bits are prescribed, of probability at most $(1-0.129)^(e-1)$.

Choose $alpha$ small, then $gamma$ small enough for both estimates, then $epsilon$ small relative to $gamma$. Summing over degrees proves Proposition 5. Together with §1, §2.3 and §3.1 this proves Theorem 2.


= 4. Common factors

*Lemma 6.* As $v arrow.r oo$, the probability that $P$ and $P^*$ share a noncyclotomic irreducible factor is $O_B (m^(-B))$ for every fixed $B>0$.

_Proof._ Suppose first that $m lt.eq (log n)^6$. Condition on the weight and expose all but one of the minority positions in random order. With no minority positions $P$ is a product of cyclotomic polynomials. Otherwise $P=A+epsilon X^j$ with $epsilon in {plus.minus 1}$ and $j$ uniform on at least $(n-1)/2$ sites. Any common factor divides
$ A A^* - X^n, $
since $A equiv -epsilon X^j$ and $A^* equiv -epsilon X^(n-j)$ modulo that factor. This fixed monic polynomial of degree $2n$ has polynomially bounded Mahler measure by its coefficient norm. By §3 it has $O((log n)^4)$ noncyclotomic irreducible factors. Each can divide $P$ for at most one $j$, since two choices would force a root of unity. Thus the probability is $O((log n)^4 slash n)=O_B (m^(-B))$.

For $m>(log n)^6$ follow \[K, Proposition 3.2\]. Put $T=(log n)^4$. For each prime $T<q lt.eq 2T$ at least $n/(5T)$ interior pairs $i,n-i$ with $i<n/2$ satisfy $2i equiv n mod q$. Each is mixed independently with probability $2p(1-p) gt.eq s$. Except with probability $O(T exp(-c m/T))$, each prime has at least $m/(10T)$ such mixed pairs.

Now condition on $S=P+P^*$, which determines the mixed pairs and is divisible by every common factor. For each monic noncyclotomic irreducible $J$ dividing $S$, choose $q$ by \[K, Lemma 3.3\]. The orientations of the mixed pairs are conditionally independent fair bits. Fix all except those indicated for $q$. At most one assignment can give $J divides P$, since subtraction would yield a nonzero ternary multiple of $J$ supported on one residue class modulo $q$, contrary to that lemma. Summing over at most $n$ factors costs $O(n exp(-c m/T))$, sufficient since $m/T>(log n)^2$. $square.stroked.tiny$

= 5. Cyclotomic factors

*Theorem 7.* Let $bb(P)^((k))$ be the uniform law with exactly $k$ interior ones. Put $p=k/(n-1)$ and $I_b=bold(1)_(b divides k+2)$. As $v arrow.r oo$,
$ bb(P)^((k))(P " is reducible") = frac(2 I_2,sqrt(2 pi v)) + frac(2 I_2+(sqrt(3)/2)(3 I_3+1),pi v) + O(v^(-3\/2)). $

_Proof of Theorems 1 and 7._ By §1, Theorem 2 and Lemma 6, we need only count cyclotomic divisors. Conditioning on the number of interior ones costs a factor $O(sqrt(v))$ since the binomial mass at its mean is $(2 pi v)^(-1\/2)(1+O(1/v))$ by Stirling's formula.

== 5.1. Truncation

We show that the probability of a cyclotomic factor of degree at least four is $O(v^(-2))$ under the independent law. This suffices even after conditioning. For $4 lt.eq d=phi.alt(j) lt.eq c_1 m$ partition the interior sites into $B=floor((n-1)/d)$ full blocks of length $d$ and a remainder. Each block gives an integral basis modulo $Phi_j$ since $X$ is a unit. In Fourier inversion on the $d$-torus discard the remainder and apply Hölder with exponent $B$ to the blocks. A unimodular change of variables in each gives
$ bb(P)_p (Phi_j divides P) lt.eq (integral_0^1 abs(1-p+p e^(2 pi i t))^B dif t)^d lt.eq (C sqrt(d/m))^d, $
using $abs(1-p+p e^(2 pi i t))^B lt.eq exp(-B s sin^2 (pi t))$. Choose $c_1$ so the base is at most $1/2$. Extract four powers and sum the remaining geometric bound with multiplicity at most $2d^2$.

For $c_1 m<d lt.eq n$ condition on the weight. Both counts are at least eight except with probability $O(exp(-c m))$. As in \[G, proof of Proposition 4\], reserve eight random minority sites. Their powers of a primitive $j$th root must have a prescribed sum. Subtract a fixed solution and partition the sixteen signed terms into minimal vanishing sums. By Mann’s theorem \[M\], within each part all ratios have order dividing the product of primes up to sixteen. Parts meeting the fixed solution thus give boundedly many residues per variable. Each other part has at least two variables and needs one free site. This leaves at most four free sites, each remaining site having $O(1+n/j)$ choices. Dividing by the number of ordered samples gives $O(min(j,n)^(-4))$. Summing over $c_1 m < j lt.eq 2n^2$ costs $O(m^(-3)+n^(-2))$.

More generally the same argument gives $O_a (v^(-a\/2))$ for degrees at least any fixed integer $a gt.eq 1$. Extract $a$ powers in the first range and reserve $2a+4$ sites in the second, giving $O_a (min(j,n)^(-a-2))$ per order on the good count event.

Since $P(1)>0$ and no totient equals three, only orders $2,3,4,6$ remain.

== 5.2. The lattice at fixed weight

Let $F$ be any nonempty product of distinct factors from these four. Write $w_j$ for the coordinates of $X^j$ modulo $F$ in the power basis. Over a period $l$ equal to the least common multiple of the orders, these vectors sum to zero and generate $bb(Z)^d$. Put $C_F=frac(1,l)sum_(j=1)^l w_j w_j^sans(T)$. To track the count as well use $(1,w_j)$. Their period average of outer products is $op("diag")(1,C_F)$ and their lattice is
$ Lambda = {(a,R) in bb(Z) times bb(Z)^d : a equiv R(1) mod abs(F(1))}, $
identifying $R$ with its polynomial of degree less than $d$. Indeed every polynomial with remainder $R$ is $R+F G$ with $G(1)$ arbitrary, and one period suffices since $F divides X^l-1$. The joint target $(k,-(1+X^n) mod F)$ is admissible exactly when $abs(F(1)) divides k+2$.

In either calculation use a basis of the generated lattice. Denote the resulting vectors by $b_j$ in dimension $D$ and their period average of outer products by $C$. Condition on the incomplete period. An admissible target for the remaining sum differs from its mean by $O_F (1)$ since the remainder coordinates have period sum zero and the prescribed count is $(n-1)p$. On $[-pi,pi]^D$ the characteristic function of one period has modulus at most
$ exp(-2p(1-p) sum_(j=1)^l sin^2 (frac(⟨t,b_j⟩,2))). $
The sum dominates $c_F abs(t)^2$ by lattice generation and positive definiteness at zero. After $t=y/sqrt(v)$ the integrand is dominated by a Gaussian. On $abs(y) lt.eq v^(1\/12)$ its expansion is
$ e^(-y^sans(T) C y \/ 2) (1+i v^(-1\/2) B(y)+O_F (v^(-1)(abs(y)^2+abs(y)^4+abs(y)^6))), $
where $B$ is a real odd polynomial of degree at most three with bounded coefficients. Indeed derivatives of orders two through four of $log(1-p+p e^(i t))$ are $O(p(1-p))$ near zero uniformly in $p$, and the missing bounded number of terms affects the quadratic term by $O_F (abs(y)^2/v)$. The odd term integrates to zero. Fourier inversion gives $(2 pi v)^(-D\/2)(det C)^(-1\/2)(1+O_F (1/v))$.

In the joint case the basis change divides the determinant by $abs(F(1))^2$. Dividing by the binomial mass yields
$ bb(P)_p (F divides P) = frac(1+O_F (1/v),(2 pi v)^(d\/2) sqrt(det C_F)), quad
 bb(P)^((k))(F divides P) = frac(abs(F(1)) I_(abs(F(1))) (1+O_F (1/v)),(2 pi v)^(d\/2) sqrt(det C_F)). $
Intersections have degree at least three, so contribute $O(v^(-3\/2))$ under either law. In order $2,3,4,6$, the values $Phi_j (1)$ are $2,3,2,1$ and the determinants $det C_(Phi_j)$ are $1,1/3,1/4,1/3$ by the power bases. Summation gives both formulas.

= Appendix. Parameters for §3.1

The endpoints are in thousandths. Divide the entries from $U$ through $tau$ by $10^7$ and the last column by $10^6$. The #link(checks)[verification script and instructions] cover (4)–(6) and the prefix estimates in §3.3.

#{
  set text(size: 10pt)
  let params = table(columns: 9, align: right, stroke: none, inset: 3pt,
    table.header([$1000s$], [$U$], [$V$], [$y$], [$z$], [$w$], [$x$], [$tau$], [$T$]),
    [15–35], [1752970], [218650], [302680], [1735733], [220000], [2122244], [219721], [1028276],
    [35–65], [2288558], [458653], [505101], [2240719], [498843], [2891241], [484687], [1067207],
    [65–95], [2711372], [631956], [691368], [2615797], [766936], [3488490], [731644], [1114624],
    [95–115], [2997107], [858550], [825212], [2865643], [1001256], [3905695], [940623], [1158694],
    [115–124], [3159006], [1000493], [902819], [2994660], [1138835], [4135125], [1059712], [1187883],
    [124–129], [3248899], [1074317], [946778], [3074515], [963625], [4258071], [891726], [1204762],
  )
  if sys.inputs.at("format", default: "pdf") == "html" { html.elem("figure", params) } else { align(center, params) }
}

= References

\[BKK\] L. Bary-Soroker, D. Koukoulopoulos and G. Kozma, #link("https://arxiv.org/abs/2007.14567")[Irreducibility of random polynomials: general measures], _Invent. Math._ *233* (2023), 1041–1120.

\[BV\] E. Breuillard and P. P. Varjú, Irreducibility of random polynomials of large degree, _Acta Math._ *223* (2019), 195–249.

\[D\] E. Dobrowolski, On a question of Lehmer and the number of irreducible factors of a polynomial, _Acta Arith._ *34* (1979), 391–401.

\[FK\] M. Filaseta and A. Kalogirou, #link("https://arxiv.org/abs/2508.12242")[On the irreducibility of the non-cyclotomic part of most 0,1-polynomials with few terms], _Integers_ *26A* (2026), A10.

\[G\] L. Blanchi, #link("https://lucablanchi.it/ai-math/galois-groups-random-binary-polynomials.html")[Galois groups of random binary polynomials at the sparsity threshold], preprint (2026).

\[K\] C. Kogler, #link("https://arxiv.org/abs/2609.26771v2")[The Odlyzko–Poonen conjecture on irreducibility of random polynomials], arXiv:2609.26771v2 (2026).

\[L\] L. Blanchi, #link("https://lucablanchi.it/ai-math/irreducibility-random-littlewood-polynomials.html")[Irreducibility of random Littlewood polynomials], preprint (2026).

\[M\] H. B. Mann, #link("https://doi.org/10.1112/S0025579300005210")[On linear relations between roots of unity], _Mathematika_ *12* (1965), 107–117.

\[OP\] A. M. Odlyzko and B. Poonen, Zeros of polynomials with 0, 1 coefficients, _Enseign. Math._ (2) *39* (1993), 317–348.

\[YW\] Z. Yuan and H. Wang, #link("https://doi.org/10.1080/17415977.2017.1336551")[Phase retrieval for sparse binary signal: uniqueness and algorithm], _Inverse Probl. Sci. Eng._ *26* (2018), 641–656.
