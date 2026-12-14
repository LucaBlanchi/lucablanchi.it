#show: paper.with(
  title: "Galois Groups of Random Binary Polynomials at the Sparsity Threshold",
  abstract: "Let P be a monic polynomial of degree n with constant term one and independent Bernoulli(p) coefficients at the remaining positions. Its Galois group over the rationals is Sₙ with probability tending to one if and only if v = np(1 − p) tends to infinity. As v tends to infinity, the probability of failure is O(1/log v). This estimate also holds for a uniformly chosen set of k interior ones, with p = k/(n − 1). We count Galois orbits on pairs of roots using Bourgain’s exponential sum estimate and the extended Riemann hypothesis for Dedekind zeta functions. A sieve for simple ramification supplies a transposition.",
  date: "2026-12-14",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let Prb = $bb(P)$
#let Ex = $bb(E)$
#let gal = math.op("Gal")
#let ord = math.op("ord")
#let li = math.op("Li")
#let ff = $bb(F)_q$
#let ind = $bold(1)$

= 1. The threshold

Let $N=n-1$ and
$ P(X)=1+sum_(j=1)^N xi_j X^j+X^n, quad xi_j in {0,1}. $
Write $G=gal(P slash QQ)$ in its action on the roots. The event $G=S_n$ includes separability.

*Theorem 1.* If the $xi_j$ are independent with $Prb(xi_j=1)=p=p_n$, then
$ Prb(G=S_n) -> 1 quad arrow.l.r.double quad v=n p(1-p) -> infinity. $
As $v -> infinity$ we have $Prb(G != S_n) lt.double 1 slash log v$, with an absolute implied constant. This bound also holds for a uniform word of weight $k$ with $p=k slash N$.

If $v$ stays bounded along a subsequence, the more likely symbol fills every interior position with probability bounded away from zero in the independent model. Both $1+X^n$ and $1+X+...+X^n$ have abelian splitting fields. This proves necessity.

We prove the upper bound at fixed weight. Put $h=min(k,N-k)$, so $h asymp v$, and call the less frequent symbol rare, breaking ties arbitrarily. In the independent model, both symbol counts exceed half their expectations except with probability $O(e^(-c v))$. Conditioning on the weight therefore gives the stated bound.

== Previous work

Kogler [K] proved the Odlyzko–Poonen conjecture on irreducibility for $p=1 slash 2$. For a fixed number of terms, Schinzel’s theorem, as presented by Filaseta and Kalogirou [FK], gives irreducibility of the noncyclotomic part for almost all choices of the exponents, including the leading exponent. Here the degree is prescribed and $h$ may grow arbitrarily slowly.

Breuillard and Varjú [BV, Theorem 2] obtained the alternating group as a subgroup on the irreducible noncyclotomic part under the extended Riemann hypothesis (ERH). Their theorem allows the law to vary. For Bernoulli coefficients one may take their parameter $tau=p(1-p)$, giving the range $v>=C n^(3 slash 4)$ for a sufficiently large $C$. Their exponential error in this range survives conditioning on the weight at its mean.

Blachar, Breuillard and Kozma [BBK] sought a prime dividing the discriminant exactly once and bounded the probability of a square discriminant for fixed laws of Rényi entropy of order two greater than 12. The simple ramification estimate in [B] applies to independent Bernoulli coefficients for $v>=n^epsilon$ with fixed $epsilon>0$. The difficulty for smaller $v$ is to exclude large repeated factors modulo a prime without losing a factor depending on $n$. In §4 we leave just two exponents free in different residue classes.

== Proof of Theorem 1

For $a=1,2$ let $R_a$ be the number of $G$-orbits on ordered $a$-tuples of distinct roots in which no entry and no quotient of two different entries is a root of unity. We prove
$ Ex R_a <= 1+O(n^(-2)) quad (a=1,2) quad "(1)" $
in §2. Sections 3 and 4 give, respectively, irreducibility with no cyclotomic factor except with probability $O(h^(-1 slash 2))$, and a transposition except with probability $O(1 slash log h)$. Also $P$ is even with probability at most $2^(-k)$, since at most half the interior positions are even.

Suppose $P$ is irreducible, noncyclotomic and not even, and $G$ contains a transposition. Partition the roots by declaring $alpha tilde.op beta$ if $alpha slash beta$ is a root of unity. The classes have equal size by transitivity. A single class would put every root on the unit circle, by the constant term, contradicting Kronecker’s theorem.

If the classes have size at least two, a transposition $tau in G$ must interchange two roots in the same class, since otherwise it fixes another member of the first class. Some conjugate of $tau$ acts within a different class. It fixes the quotient of the two interchanged roots. All conjugates act alike on the roots of unity of the splitting field, whose automorphism group is abelian. Thus $tau$ fixes this quotient and also inverts it. The quotient is $-1$. Transitivity now gives the opposite of every root, forcing $P$ to be even.

Consequently $R_2$ counts all orbits on ordered pairs of distinct roots on this event $A$. A doubly transitive group containing a transposition contains every transposition. Hence
$ Ex R_2 >= Prb(A)+Prb(A ∩ {G != S_n}). $
By (1), $Prb(G != S_n)<=2 Prb(A^c)+O(n^(-2))$, as required. $square.stroked.tiny$

= 2. Counting orbits

Put $Y=n^20$. For a prime $q in [Y,2Y]$ call a tuple $u in (ff^times)^a$ admissible if all its entries and all $u_i slash u_j$ for $i != j$ have multiplicative order greater than $n$. Let $Z_a(q)$ count admissible tuples of zeros of $P$ modulo $q$.

*Lemma 2.* For each admissible tuple, uniformly for $h$ sufficiently large,
$ Prb(P(u_i)=0 " for all " i)=q^(-a)+O(n^(-60)). $

_Proof._ The random part of $P$ is, up to sign, a sum of monomials at a uniform $h$-subset of the interior positions. Absorb the sign into a nonzero frequency $b in ff^a$ and set
$ z_j=e_q(sum_(i=1)^a b_i u_i^j), quad e_q(x)=exp(2 pi i x slash q). $
Omitting zero coordinates of $b$, Bourgain’s incomplete sum estimate [Bo, Theorem 3.2] gives
$ abs(sum_(j=1)^N z_j)<= N n^(-eta) $
for some absolute $0<eta<1 slash 2$. Indeed $N$ and the orders in conditions (17) and (18) of [Bo] exceed $q^(1 slash 50)$.

For $h<=sqrt(N)$ fix an integer $r>61 slash eta$ and take $h>=r$. Expose the first $h-r$ positions in a random ordering of the subset. Among the $M>=N-sqrt(N)$ remaining sites the mean of $z_j$ is still $O(n^(-eta))$. Let $s_i$ be the sum of their $i$th powers and $A_l$ the mean product over $l$ distinct sites, with $A_0=1$. Newton’s identities give
$ l binom(M,l) A_l=sum_(i=1)^l (-1)^(i-1) s_i binom(M,l-i) A_(l-i). $
After division the coefficient of $A_(l-1)$ is $O(n^(-eta))$ and those of $A_(l-i)$ for $i>=2$ are $O_r(n^(1-i))$. Since $i-1>=i eta$ for $i>=2$, induction gives $A_l=O_r(n^(-l eta))$ up to $l=r$. This bounds the conditional Fourier coefficient in modulus by $O(n^(-61))$.

For $h>sqrt(N)$ choose sites independently with probability $t=h slash N$ and condition on their count. For every real $theta$,
$ product_(j=1)^N abs(1-t+t e^(i theta) z_j)
 <= exp(-t(1-t)(N-Re(e^(i theta) sum_(j=1)^N z_j))) <= e^(-c h). $
Fourier inversion in the count and division by the binomial mass at its mean cost a factor $O(sqrt(h))$. Thus every nontrivial Fourier coefficient is $O(n^(-60))$. Normalized inversion on $ff^a$ proves the lemma. $square.stroked.tiny$

*Lemma 3.* For each fixed polynomial $P$, the average of $Z_a(q)$ over primes in $[Y,2Y]$ is at least $(1-O(n^(-2)))R_a$.

_Proof._ We follow [BV, §4, Propositions 16 and 19], excluding primes at which an order becomes small. For a representative $alpha$ of an orbit counted by $R_a$, put $K=QQ(alpha_1,...,alpha_a)$ and $d=[K:QQ]<=n^2$. Every conjugate of each entry has modulus at most 2. For pairs, $alpha_1+j alpha_2$ generates $K$ for some integer $0<=j<=d^2$, since each pair of distinct embeddings excludes at most one $j$. Its polynomial discriminant gives $log abs(D_K) lt.double d^2 log n$ for the field discriminant. The same bound holds for singles.

This is the only use of ERH. By [OAI], all zeros of the Dedekind zeta function of $K$ in the open critical strip have real part $1 slash 2$. Applying Lagarias and Odlyzko [LO, Theorem 1.1] to the trivial extension $K slash K$, we count prime ideals of residue degree one over this interval with main term $li(2Y)-li(Y)$ and error
$ O(sqrt(Y) log Y (log abs(D_K)+d log Y)). $
Indeed ideals of higher residue degree cost at most $d sqrt(2Y)$. Taking $K=QQ$ gives the corresponding count of rational primes.

Discard primes dividing the discriminant of the monic squarefree part of $P$ or the absolute norm from $K$ of any of
$ alpha_i^m-1, quad alpha_1^m-alpha_2^m " (for pairs)", quad 1<=m<=n. $
These integers are nonzero. The logarithm of their absolute product, including the discriminant, is $O(n^2+d n^2)$ by the root bound. Each discarded prime costs at most $d$ ideals. Since $sqrt(Y)=n^10$, the total error per orbit divided by the number of rational primes is $O(n^(-2))$.

Fix one prime of the splitting field above each rational prime, common to all orbits. Each degree-one ideal of $K$ above a retained prime is induced by some embedding of $K$ into the splitting field followed by this reduction, by transitivity on primes. Its tuple reduces into $ff^a$ and is admissible by the norm exclusions. Distinct ideals require distinct embeddings, and distinct conjugate tuples, even from different orbits, remain distinct by the discriminant exclusion. Summing proves the claim. $square.stroked.tiny$

By Lemma 2, $Ex Z_a(q)<=1+O(q^a n^(-60))<=1+O(n^(-20))$. Averaging and applying Lemma 3 proves (1).

= 3. Irreducibility

*Proposition 4.* Except with probability $O(h^(-1 slash 2))$, $P$ is irreducible and noncyclotomic.

_Proof._ The variable $R_1$ counts distinct noncyclotomic irreducible factors. If $R_1=0$ then $P$ is reciprocal, since $P(1)>0$. Matching disjoint pairs of mirror positions under independent sampling and conditioning on the weight gives
$ Prb(R_1=0) lt.double sqrt(h) (1-2p(1-p))^floor(N slash 2) lt.double e^(-c h). $
By (1), $Prb(R_1>=2)<=Ex R_1-1+Prb(R_1=0) lt.double n^(-2)+e^(-c h)$. A proper power in $ZZ[X]$ is impossible, since the exponent would divide the first nonzero coefficient after the constant term. It remains to bound the probability of a cyclotomic factor.

Write $d=phi(m)<=n$ for $m>1$. We have $m<=2d^2$ by the product formula for $phi$. First suppose $d<=c_0 h$, with $c_0$ a sufficiently small constant. Before conditioning, the requirements $P(1)=k+2$ and $Phi_m divides P$ prescribe at most one integral remainder modulo $(X-1)Phi_m$, by the Chinese remainder theorem over $QQ$. Put $D=d+1$. Any $D$ consecutive powers of $X$ form an integral basis in this quotient since $X$ is a unit. In Fourier inversion on the $D$-torus, discard the incomplete block and apply Hölder’s inequality to the $b=floor(N slash D)$ blocks with exponent $b$. Changing coordinates in each block bounds the probability by
$ (integral_0^1 abs(1-p+p e^(2 pi i x))^b dif x)^D <= (C sqrt(D slash h))^D, $
using $abs(1-p+p e^(2 pi i x))^b<=exp(-c b p(1-p) x^2)$ for $abs(x)<=1 slash 2$ and periodicity. Conditioning costs $O(sqrt(h))$. Choose $c_0$ so the base is at most $1 slash 2$. Keeping two powers of the base gives $O(D 2^(-D) slash sqrt(h))$ per order, summable since at most $2d^2$ orders have totient $d$.

For $d>c_0 h$ expose all but eight rare positions as in Lemma 2. At least $N slash 2$ sites remain. For a primitive $m$th root $zeta$, the eight powers of $zeta$ must have a prescribed sum. Subtract a fixed solution if one exists and partition the sixteen signed terms into minimal vanishing sums. By Mann’s theorem [M], within each part the order of every quotient divides the product of the primes up to sixteen. In a part meeting the fixed solution each variable therefore has boundedly many possible residues modulo $m$. In any other part choose one site freely. There are at most four such parts, each containing at least two variables.

Each constrained site has $O(1+n slash m)$ choices. There are only boundedly many partitions, so division by the number of ordered samples gives $O(min(m,n)^(-4))$. Summing over $c_0 h<m<=2n^2$ costs $O(h^(-3)+n^(-2))$. $square.stroked.tiny$

= 4. A transposition

*Proposition 5.* With probability $1-O(1 slash log h)$ some prime $5<=q<=z=h^(1 slash 100)$ divides the discriminant of $P$ exactly once, and inertia at $q$ acts by a transposition.

Put $D=floor(z^6)$. We first bound the probability of a repeated factor of degree greater than $D$. For smaller degrees we adapt the sieve of [B, §§2–3]. As $P(1)=k+2$ is fixed, we test for double roots away from 1 and keep the derivative at 1 as a separate coordinate.

== Large repeated factors

*Lemma 6.* For a prime $5<=q<=z$, the probability that $P$ modulo $q$ has a repeated irreducible factor of degree greater than $D$ is
$ lt.double e^(-c h slash q)+q slash D+log(2D log q) slash D. $

_Proof._ Reveal the rare counts among interior exponents congruent to 0 and 1 modulo $q$, and all coefficients outside these two classes. Each class has size $asymp n slash q$. By hypergeometric concentration, except with probability $O(e^(-c h slash q))$, each count is positive and at most three quarters of its class size. The two subsets are conditionally independent and uniform. In each, expose all but the last site in a random ordering. We have
$ P=A+epsilon(X^i+X^j), quad i equiv 0, quad j equiv 1 mod q, quad epsilon in {plus.minus 1}, $
where $A$ is fixed and $i,j$ are independent, each uniform on a set of size $gt.double n slash q$.

If $alpha$ is a repeated root of multiplicative order $t$, vanishing of $P$ and $X P'$ gives
$ alpha^j=-epsilon alpha A'(alpha), quad alpha^i=-epsilon A(alpha)-alpha^j. $
For $t<=n slash q$ these two conditions cost $O(t^(-2))$, since $gcd(q,t)=1$ and each site has at most $1+n slash (q t)$ choices. For $t>1$ there are $phi(t) slash ord_t(q)$ irreducibles of order $t$, each of degree $ord_t(q)$. If this degree lies in $(x,2x]$ then $t$ divides $B=product_(a<=2x)(q^a-1)$. The contribution from this interval is
$ lt.double 1/x sum_(t divides B) 1/t = sigma(B)/(x B) lt.double (log(2x log q))/x, $
by the classical bound $sigma(B) slash B lt.double log log(3B)$ for the sum of divisors. Sum over $x=D,2D,4D,...$.

For $t>n slash q$ fix $j$. Following the derivative argument of Bazlov [Ba, §3], observe that $P'$ modulo $q$ is independent of $i$ and nonzero since class 1 contains a one. It has at most $n slash D$ distinct irreducible factors of degree greater than $D$. For each, the spacing $q t>n$ leaves at most one possible $i$. This costs $O(q slash D)$. $square.stroked.tiny$

== Joint residues at small primes

*Lemma 7.* For a set of primes $5<=q<=z$ let $U=product_q q^2<=z^18$. Let $M_q$ be monic over $ZZ slash q^2 ZZ$ of degree at most $L<=4z^6$, with $M_q(0)$ and $M_q(1)$ units. The joint law of
$ (P mod M_q, P'(1) mod q)_q $
has pointwise relative error $O_A(h^(-A))$ from uniformity for every fixed $A>0$.

_Proof._ Let $w_j$ be the vector contributed by $X^j$. Any $L+1$ successive differences $w_(j+1)-w_j$ generate the additive target. In the component at $q$ a linear combination starting at $j=s$ gives $((X-1) X^s B mod M_q,B(1) mod q)$ with $deg B<=L$. Prescribe $B$ modulo $M_q$ and at 1 by the Chinese remainder theorem, using the invertibility of $X$ and $X-1$ modulo $M_q$. Combine the coefficients across primes by the same theorem.

For a nontrivial character write $chi(w_j)=e^(2 pi i u_j)$ and let $norm(x)$ denote distance to the nearest integer. In each block some difference has $norm(u_(j+1)-u_j)>=1 slash U$. For every count twist $theta$,
$ sum_(j=1)^N norm(u_j+theta)^2 >= 1/4 sum_(j=1)^(N-1) norm(u_(j+1)-u_j)^2 gt.double N/((L+1)U^2). $
The Bernoulli product estimate and conditioning as in Lemma 2, followed by summation over nontrivial characters, give relative error at most
$ C sqrt(h) U^(L+1) exp(-c h/((L+1) U^2)). $
Here $(L+1) log U lt.double h^0.06 log h$ whereas $h slash ((L+1)U^2) gt.double h^0.58$. $square.stroked.tiny$

== Proof of Proposition 5

By Lemma 6 the probability of a large repeated factor at any test prime is $O(z^(-3))$. Let $E_q$ require $P'(1) != 0 mod q$ and some $a in ff without {0,1}$ with
$ P(a) equiv P'(a) equiv 0 mod q, quad P(a) equiv.not 0 mod q^2. $
The latter condition is independent of the lift of $a$. Under uniform residues, using $M_q=product_(a != 0,1)(X-a)^2$ over $ZZ slash q^2 ZZ$, the pairs of values and derivatives are independent and uniform. Thus the model probability is
$ g_q=(1-1/q) lr([1-(1-q^(-2)(1-1/q))^(q-2)])=1/q+O(q^(-2)). $

At $q$ we count as bad events the occurrence of a triple root at a prescribed point away from 0 and 1, double roots at two prescribed distinct such points, or a prescribed repeated monic irreducible of degree 2 through $D$. Their model probabilities sum to
$ O(q q^(-3)+q^2 q^(-4)+sum_(j=2)^D q^j q^(-2j))=O(q^(-2)). $
Each is a residue condition of degree at most $2D+4$, lifting the relevant modulus arbitrarily to a monic polynomial modulo $q^2$.

In the absence of these events and large repeated factors, $E_q$ gives exactly one double root. Hensel factorization separates a monic quadratic from the squarefree remainder over the $q$-adic integers. After translation by $a$ the quadratic has linear coefficient divisible by $q$ and constant term of valuation one. Its discriminant has valuation one since $q$ is odd. The resultant with the remainder is a unit. The remainder splits over an unramified extension while the quadratic is ramified, so inertia interchanges just two roots.

Fix one bad event $C$ at a prime $t$ with model probability $w$, or take $t=1$ and $C$ certain with $w=1$. For squarefree $d<=z^4$ supported on test primes $q>t$ put
$ Y_d=product_(q divides d) (g_q-ind_(E_q))/(1-g_q), quad b_d=product_(q divides d) g_q/(1-g_q), quad H=sum_d b_d. $
Under independent uniform residues the $Y_d$ are orthogonal with squared norms $b_d$. For any two indices $d,e$ the combined modulus is at most $z^2(d e)^2<=z^18$. Since $abs(Y_d)<=1$, Lemma 7 gives
$ Ex[ind_C Y_d Y_e]=w (ind_(d=e) b_d+O_A(h^(-A))). $
The factor $w$ in the error follows by summing the pointwise relative error only over $C$. If no test above $t$ succeeds, then $sum_d Y_d=H$. Squaring and summing over at most $z^8$ pairs gives
$ Prb(C " and no success above " t) lt.double w slash H. $

Without the cutoff on $d$ the sum is $product_(q>t)(1-g_q)^(-1)$ over the test primes, of order $log z slash log(2t)$ by Mertens’ theorem. Normalizing these weights amounts to selecting primes independently with probabilities $g_q$. The expected logarithm of their product is at most $log z+O(1)$, so at least half the mass lies below $z^4$ by Markov’s inequality.

Outside the large-factor exception, failure entails either no success or no success above the largest prime where a bad event occurs. Summing the last probability bound gives
$ lt.double (1+sum_(5<=q<=z) q^(-2) log(2q))/(log z) lt.double 1/(log h). quad square.stroked.tiny $

= References

\[B\] L. Blanchi. #link("https://lucablanchi.it/ai-math/simple-ramification-random-polynomials.html")[Simple ramification and Galois groups of random polynomials]. Preprint (2026).

\[Ba\] N. Bazlov. #link("https://arxiv.org/abs/2608.17892")[Squarefree polynomials with missing digits]. arXiv:2608.17892 (2026).

\[BBK\] G. Blachar, E. Breuillard and G. Kozma. #link("https://arxiv.org/abs/2609.40123")[Galois groups of random polynomials of large degree]. arXiv:2609.40123 (2026).

\[Bo\] J. Bourgain. #link("https://doi.org/10.1016/j.crma.2004.06.013")[Mordell type exponential sum estimates in fields of prime order]. _C. R. Math. Acad. Sci. Paris_ *339* (2004), 321–325.

\[BV\] E. Breuillard and P. P. Varjú. #link("https://arxiv.org/abs/1810.13360")[Irreducibility of random polynomials of large degree]. _Acta Math._ *223* (2019), 195–249.

\[FK\] M. Filaseta and A. Kalogirou. #link("https://arxiv.org/abs/2508.12242")[On the irreducibility of the non-cyclotomic part of most 0,1-polynomials with few terms]. _Integers_ *26A* (2026), A10.

\[K\] C. Kogler. #link("https://arxiv.org/abs/2609.26771v2")[The Odlyzko–Poonen conjecture on irreducibility of random polynomials]. arXiv:2609.26771v2 (2026).

\[LO\] J. C. Lagarias and A. M. Odlyzko. Effective versions of the Chebotarev density theorem. In _Algebraic Number Fields_ (A. Fröhlich, ed.), Academic Press, 1977, 409–464.

\[M\] H. B. Mann. #link("https://doi.org/10.1112/S0025579300005210")[On linear relations between roots of unity]. _Mathematika_ *12* (1965), 107–117.

\[OAI\] OpenAI. #link("https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Main.lean")[The extended Riemann hypothesis for Dedekind zeta functions]. Lean 4 formalization, theorem #raw("dedekindZeta_criticalLine"), 12 December 2026.
