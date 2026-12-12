#show: paper.with(
  title: "Irreducibility of Random Littlewood Polynomials",
  abstract: "We prove unconditionally that a random Littlewood polynomial of degree n is irreducible over the rationals with probability tending to one. Except with probability O(exp(−cn/(log n)⁴)), it has exactly one noncyclotomic irreducible factor, counted with multiplicity. We determine how divisibility of n + 1 by 2 and 3 enters the first two terms of the reducibility probability, and give the leading term when n + 1 is odd with a fixed least prime divisor. Answering a question of Katz, Rahman and Ward, we show that the aperiodic autocorrelations of a random sign sequence determine it up to reversal and overall sign except with exponentially small probability, even among integer sequences of the same length.",
  date: "2026-12-11",
  formalization: "full",
  formalization-scope: "Theorems 1.1 and 1.3, Corollary 1.2, and their intermediate estimates, including autocorrelation uniqueness for integer sequences.",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let numbered(n, body) = {
  set math.equation(numbering: (..) => [(#n)])
  body
}

= 1. Introduction

Let

$ cal(L)_n = {x^n + sum_(j = 0)^(n - 1) p_j x^j : p_j in { - 1 \, 1 }} \, $

and let $P_n$ be uniform on $cal(L)_n$. It has long been conjectured that

$ lim_(n arrow.r oo) bb(P) \( P_n upright(" is irreducible over ") bb(Q) \) = 1 . $

Breuillard and Varjú \[BV19\] established this under the Riemann hypothesis for Dedekind zeta functions. Bary-Soroker, Koukoulopoulos and Kozma \[BKK23\] proved unconditionally that the probability of irreducibility is bounded away from zero and that, with probability tending to one, $P_n$ has no nonconstant factor of degree at most $theta n$ for some absolute $theta > 0$. Bary-Soroker, Hokken, Kozma and Poonen \[BHKP25\] proved that its limit superior is one.

Kogler \[Kog26\] proved the Odlyzko--Poonen conjecture for random polynomials with coefficients in ${ 0 \, 1 }$ and both endpoint coefficients equal to one. The argument bounds the probability of a second polynomial with the same reciprocal product. For a binary polynomial $P$ and an integral polynomial $Q = sum q_j x^j$ with $Q Q^* = P P^*$ and $Q \( 1 \) = P \( 1 \)$, the squared Euclidean norm and the sum of the coefficients agree, so the sum of the nonnegative integers $q_j \( q_j - 1 \)$ vanishes. For sign coefficients this argument is unavailable. We instead use the Euclidean norm to control the number of coefficients outside ${ - 1 \, 1 }$ and apply congruences modulo eight to the remaining coefficients. When one factor has small degree, we also count integral divisors of polynomials with few nonzero coefficients.

#strong[Theorem 1.1.] There exist absolute constants $c \, C > 0$ such that, for $n gt.eq 2$, with probability at least

$ 1 - C exp (- frac(c n, \( log n \)^4)) \, $

$P_n$ is a product $Phi I$, where $Phi$ is a product of cyclotomic polynomials and $I$ is monic, irreducible and noncyclotomic. In addition, if $Phi_n$ denotes the product of all cyclotomic factors of $P_n$, counted with multiplicity, then

$ bb(P) \( deg Phi_n gt.eq L \) lt.eq C e^(- c L) quad \( 1 lt.eq L lt.eq n \) . $

The dependence of the probability of reducibility on the degree is particularly pronounced for Littlewood polynomials, as their reduction modulo two is deterministic. The following formula describes the first two orders of this probability.

#strong[Corollary 1.2.] Put $N = n + 1$. As $n arrow.r oo$,

$ bb(P) \( P_n upright(" is reducible") \) =  2 sqrt(frac(2, pi N)) thin upright(bold(1))_(2 divides N) + frac(4 sqrt(3), pi N) thin upright(bold(1))_(3 divides N) + O \( N^(- 3 \/ 2) \) . $

If $N$ is odd, the error is $O \( N^(- 2) \)$. More generally, for each fixed odd prime $ell$, as $N$ tends to infinity through odd integers with least prime divisor $ell$,

$ bb(P) \( P_(N - 1) upright(" is reducible") \) tilde.op 2 / sqrt(ell) (frac(2 ell, pi N))^(\( ell - 1 \) \/ 2) . $

In particular, $P_n$ is irreducible with probability tending to one along the full sequence of degrees.

For a polynomial $F$ of degree $h$ with nonzero constant coefficient, write

$ F^* \( x \) = x^h F \( x^(- 1) \) . $

If $F$ is monic and $F \( 0 \) in { - 1 \, 1 }$, put $F^dagger = F \( 0 \) F^*$. Thus $F^dagger$ is also monic, has the same constant coefficient as $F$, and $\( F G \)^dagger = F^dagger G^dagger$ for monic $F \, G$ with constant coefficients in ${ - 1 \, 1 }$.

The main result of the paper is the following estimate, which also gives a uniqueness theorem for aperiodic autocorrelations of random sign sequences.

#strong[Theorem 1.3.] There exist absolute constants $c \, C > 0$ such that

$ bb(P) \( exists Q in bb(Z) \[ x \] upright(" monic of degree ") n : Q Q^* = P_n P_n^* \, med Q in.not { P_n \, P_n^dagger } \) lt.eq C e^(- c n) . $

Here the coefficients of $Q$ are arbitrary integers, not necessarily signs. In terms of autocorrelations, Theorem 1.3 says that the aperiodic autocorrelations of a uniformly random sign sequence of length $n + 1$ determine it among all integral sequences of the same length, up to reversal and an overall sign, outside an event of exponentially small probability. Indeed, equality of autocorrelations implies equality of reciprocal products, and the autocorrelation at lag $n$ forces both endpoint coefficients of any integral competitor to have absolute value one. In particular this answers Open Problem 1.8 of Katz, Rahman and Ward \[KRW\], who ask whether the fraction of sign sequences with a nontrivial sign competitor tends to zero.

The passage from factorization to equality of reciprocal products goes back to Ljunggren \[Lju60\] and Filaseta \[Fil99\]. In §§2.4–2.5 we adapt Kogler's argument of revealing coefficients from opposite ends of a factor \[Kog26, proof of Proposition 2.1\], using congruences modulo eight to account for integer competitors whose coefficients need not be signs. The new estimate is Theorem 1.3 for sign coefficients. The deduction of Theorem 1.1 then uses an adaptation of the reciprocal-factor estimate in \[Kog26, Proposition 3.2\].

*Formal verification.* Theorems 1.1 and 1.3, Corollary 1.2, and the quantitative estimates used in their proofs have been formalized in Lean 4. The formalization also includes the autocorrelation uniqueness statement for integer sequences. Source code and a correspondence between the mathematical statements and their formal counterparts are provided in the supplementary material.

= 2. Equality of reciprocal products
Throughout this section, $P$ is uniform on $cal(L)_n$. For a polynomial $F = sum f_j x^j$, write $parallel F parallel_2^2 = sum_j \| f_j \|^2$, and write $overline(F)$ for its reduction modulo two. Constants implicit in $O$ and $lt.double$ in this section are absolute.

== 2.1. Two counting estimates
For a fixed monic integral polynomial $H$ of degree $h lt.eq n$,

#numbered("2.1")[
$ bb(P) \( H divides P \) lt.eq 2^(- h) . $
]

Indeed, after fixing the coefficients at indices $h \, dots.h \, n$, the negative of the remainder of their sum modulo $H$ is the only possible polynomial of degree less than $h$ that completes $P$ to a multiple of $H$ (cf.~\[BV19, Lemma 39\]).

We will use two elementary consequences of factor counts. First, every polynomial of degree $n$ over $bb(F)_2$ has at most $exp \( O \( n \/ log n \) \)$ monic divisors. To see this, separate its irreducible factors into those of degree at most $floor.l \( log_2 n \) \/ 2 floor.r$ and those of larger degree. There are $O \( sqrt(n) \)$ possible irreducibles of the first kind, each with multiplicity at most $n$. The sum of the multiplicities of factors of the second kind is $O \( n \/ log n \)$. The stated bound follows.

Second, uniformly over nonzero $D in bb(Z) \[ x \]$ of degree at most $n$ with $parallel D parallel_2 lt.eq 2 sqrt(n + 1)$, the number of its monic integral divisors is $exp \( o \( n \) \)$. For this, let $M \( D \)$ denote the Mahler measure. Jensen's inequality and Parseval's identity give $M \( D \) lt.eq parallel D parallel_2$. By Dobrowolski's theorem \[Dob79\], every monic noncyclotomic irreducible factor of degree at most $n$, other than $x$, has logarithmic Mahler measure $gt.double \( log n \)^(- 3)$. By multiplicativity of Mahler measure, there are $O \( \( log n \)^4 \)$ such factors, counted with multiplicity. Their contributions to the number of divisors are bounded by $exp \( O \( \( log n \)^4 \) \)$.

For the cyclotomic factors of $D$, take $L = floor.l n^(1 \/ 3) floor.r$. The inequality $phi \( k \) gt.eq sqrt(k \/ 2)$ shows that only $O \( L^2 \)$ cyclotomic polynomials have degree at most $L$. Each has multiplicity at most $n$. The sum of the multiplicities of the remaining cyclotomic factors is at most $n \/ L$. Including the factor $x$ gives a total bound of $exp \( O \( n^(2 \/ 3) log n + \( log n \)^4 \) \)$. This proves the assertion. The same count, with total degree $h$ in place of $n$, shows that the number of monic products of cyclotomic polynomials of degree $h$ is $exp \( o \( h \) \)$: for factors of degree greater than $h^(1 \/ 3)$, one now chooses at most $h^(2 \/ 3)$ factors from the $O \( h^2 \)$ cyclotomic polynomials of degree at most $h$.

The second divisor bound will be used in the following form.

#strong[Lemma 2.1.] There exist absolute constants $sigma \, c > 0$ such that the probability that some nonzero $D in bb(Z) \[ x \]$ satisfies

$ deg D lt.eq n \, quad parallel D parallel_2 lt.eq 2 sqrt(n + 1) \, quad \# { j : D_j eq.not 0 } lt.eq sigma n $

and has a monic divisor $H$ of degree at least $n \/ 2$ that also divides $P$ is $O \( e^(- c n) \)$.

#emph[Proof.] If $D$ has $s$ nonzero coefficients, then $sum_j \| D_j \| lt.eq 2 sqrt(\( n + 1 \) s)$. Choosing their positions, signs and positive magnitudes gives at most

$ sum_(1 lt.eq s lt.eq sigma n) binom(n + 1, s) 2^s binom(floor.l 2 sqrt(\( n + 1 \) s) floor.r, s) lt.eq exp \( O \( sigma log \( 1 \/ sigma \) n \) + o \( n \) \) $

possibilities for $D$, for fixed sufficiently small $sigma > 0$. Each has $exp \( o \( n \) \)$ monic divisors by the preceding estimate, and each eligible divisor divides $P$ with probability at most $2^(- n \/ 2)$ by (2.1). A union bound proves the lemma on choosing $sigma$ small enough. $square.stroked.tiny$

== 2.2. Factorizations modulo four
Suppose $P = A B$, where $A \, B in bb(Z) \[ x \]$ are monic with positive degrees $d \, e$, respectively, and $d + e = n$. The polynomial

$ Q = A B^dagger $

satisfies

#numbered("2.2")[
$ Q Q^* = P P^* \, quad Q \( 0 \) = P \( 0 \) \, quad parallel Q parallel_2^2 = n + 1 . $
]

Also,

#numbered("2.3")[
$ Q = P arrow.l.r.double B = B^dagger \, quad Q = P^dagger arrow.l.r.double A = A^dagger . $
]

Replacing $Q$ by $Q^dagger$ interchanges the roles of the factors, so it suffices to study $1 lt.eq d lt.eq e$.

All members of $cal(L)_n$ have the same reduction

$ J = 1 + x + dots.h.c + x^n in bb(F)_2 \[ x \] . $

Fix a monic factorization $J = a b$ with $deg a = d$ and $deg b = e$. Both factors have constant coefficient one. Sample independently and uniformly monic lifts $A \, B$ of $a \, b$ over $bb(Z) \/ 4 bb(Z)$, of degrees $d \, e$. There are $2^n$ such pairs. Their product specifies a unique $P in cal(L)_n$, since each coefficient of the product is odd and $1$ and $- 1$ represent the two odd residues modulo four.

This map from pairs to Littlewood polynomials need not be injective. Nevertheless, for any set of lift pairs the fraction of $cal(L)_n$ in its image is at most the fraction of pairs in that set. We will apply this observation to necessary conditions on lifts of actual integral factorizations. In this sampling argument, $Q med mod med 4$ is always defined by $A B^dagger med mod med 4$; the existence of an integral lift satisfying (2.2) is not presumed.

Let $E$ be the number of zero coefficients of $a b^*$ over $bb(F)_2$, among indices $0 \, dots.h \, n$. This number depends only on $a \, b$. Any integral $Q$ as in (2.2) has exactly $E$ even coefficients. Its norm gives

#numbered("2.4")[
$ \# { j : Q_j equiv 2 med \( mod med 4 \) } lt.eq E \/ 4 \, quad \# { j : Q_j in.not { - 1 \, 1 } } lt.eq 9 E \/ 8 . $
]

For the first inequality, the odd coefficients already contribute at least $n + 1 - E$ to the squared norm, and every coefficient congruent to two modulo four contributes at least four. For the second, each odd coefficient outside ${ - 1 \, 1 }$ contributes at least eight more than the minimum of one.

== 2.3. Many even coefficients
The transformation $B arrow.r.bar B^dagger$ is a bijection from the monic lifts of $b$ modulo four to those of $b^*$. Write $g = gcd \( a \, b^* \)$ and $t = deg g$. As $A \, B$ range independently over their lifts, the random part of $Q med mod med 4$, after subtracting a fixed lift of $a b^*$ and dividing by two, is uniform on a translate of the image of

$ \( alpha \, beta \) arrow.r.bar b^* alpha + a beta \, quad deg alpha < d \, quad deg beta < e \, $

over $bb(F)_2$. This image is $g bb(F)_2 \[ x \]_(< n - t)$. Indeed, it is contained in that space and its kernel has dimension $t$, as is seen by dividing $a \, b^*$ by their greatest common divisor.

Since $g$ is monic with constant coefficient one, the projections onto the first and onto the last $n - t$ coefficients (within indices $0 \, dots.h \, n - 1$) are both bijective: multiplication by $g$ gives triangular systems with diagonal entries one. Each of these two blocks of coefficients therefore consists of independent fair bits, although the blocks need not be independent of one another. As $t lt.eq n \/ 2$, we can partition the indices $0 \, dots.h \, n - 1$ into two blocks, each contained in one of these sets of coefficients. Let $E_i$ be the number of even positions of $Q$ in block $i$, and let $X_i$ count those whose coefficient is two modulo four. Thus $X_i$ has the binomial distribution with parameters $E_i \, 1 \/ 2$, although the two variables need not be independent. The leading coefficient of $Q$ is one, so $E_1 + E_2 = E$.

If $X_1 + X_2 lt.eq E \/ 4$, then $X_i lt.eq E_i \/ 2 - E \/ 8$ for at least one $i$. Hoeffding's inequality gives

#numbered("2.5")[
$ bb(P) \( X_1 + X_2 lt.eq E \/ 4 \) lt.eq 2 e^(- E \/ 32) . $
]

Consequently, for any fixed $delta > 0$, whenever $E gt.eq delta n$ the fraction of lift pairs that can arise from an integral factorization is $O \( e^(- delta n \/ 32) \)$.

== 2.4. Congruences at opposite ends of the factors
Now suppose $E < delta n$, where $delta$ will be chosen sufficiently small. Put $eta = 9 delta \/ 8$. By (2.4), an integral $Q$ as in (2.2) has at most $eta n$ coefficients outside ${ - 1 \, 1 }$.

Fix a set $T subset.eq { 0 \, dots.h \, n }$ with $\| T \| lt.eq eta n$ and prescribe a residue modulo eight for each coefficient $Q_j$ with $j in T$. We count lift pairs compatible with an integral $Q$ having these prescribed residues and with $Q_j in { - 1 \, 1 }$ for $j in.not T$. The prescription is fixed before sampling the lifts; no conditioning on its validity is used. It suffices to consider sets $T$ containing every even position of $a b^*$. The total number of prescriptions is at most

#numbered("2.6")[
$ sum_(k lt.eq eta n) binom(n + 1, k) 8^k lt.eq exp \( n \[ H \( eta \) + eta log 8 + o \( 1 \) \] \) \, $
]

where $H \( u \) = - u log u - \( 1 - u \) log \( 1 - u \)$ and $0 < eta < 1 \/ 2$.

For any monic $F$ with $F \( 0 \) in { - 1 \, 1 }$ write $F_L = F \( 0 \) F$ and $F_H = F^*$. These polynomials have constant coefficient one. For the integral factorization under consideration,

$ P_L = A_L B_L \, quad P_H = A_H B_H \, quad Q_L = A_L B_H \, quad Q_H = A_H B_L . $

In particular, $P_L P_H = Q_L Q_H$. Comparing coefficients of $x^j$, for $j gt.eq 1$, gives

#numbered("2.7")[
$ \[ P_L \]_j + \[ P_H \]_j - \[ Q_L \]_j - \[ Q_H \]_j = K_j \, $
]

where $\[ F \]_j$ denotes the coefficient of $x^j$ in $F$, and

$ K_j = sum_(i = 1)^(j - 1) \( \[ Q_L \]_i \[ Q_H \]_(j - i) - \[ P_L \]_i \[ P_H \]_(j - i) \) . $

Fix the constant signs of both factors. For each lift, interpret every odd residue outside $T$ as its unique sign modulo four, and use the prescribed residues on $T$. For $Q_L$ and $Q_H$ apply the same normalization and reversal to these values. The right side of (2.7) modulo eight then depends only on the prescription and the coefficients revealed through step $j-1$. These rules define tests on the full sample space of lifts. Every compatible integral factorization passes them. Call $j$ exceptional if $j in T$ or $n-j in T$. At most $abs(T)$ of the disjoint pairs below the midpoint are exceptional.

First consider $d gt.eq alpha n$, for some fixed $alpha > 0$. Reveal the coefficients of $A$ and $B$ simultaneously from both ends, stopping at $m = floor.l \( d - 1 \) \/ 2 floor.r$. At step $j lt.eq m$ there are four fresh independent fair bits $u \, v \, w \, z$, corresponding to the coefficients of $A_L \, A_H \, B_L \, B_H$ at index $j$. For a nonexceptional $j$, the four coefficients on the left of (2.7) are signs. Their bits modulo four are affine functions of the fresh bits, with linear part

$ \( u \, v \, w \, z \) arrow.r.bar \( u + w \, v + z \, u + z \, v + w \) . $

The image is the even-parity subspace of $bb(F)_2^4$. Thus the four signs are uniform on one of the two parity classes. The difference of their two pairwise sums, modulo eight, has maximum atom at most $3 \/ 4$: in the even class its multiplicities among the eight quadruples are six at zero and two at four, while in the odd class there are four at each of two and minus two.

It follows that, conditional on the preceding steps, (2.7) holds at each nonexceptional step with probability at most $3 \/ 4$. We impose no condition at exceptional steps. For a fixed prescription the fraction of lift pairs satisfying all these necessary conditions is at most

#numbered("2.8")[
$ \( 3 \/ 4 \)^(m - \| T \|) . $
]

After summing over (2.6), this is exponentially small for $eta$ sufficiently small in terms of $alpha$.

== 2.5. A factor of small degree
It remains to consider $d < alpha n$, with $E < delta n$. Fix the entire lift of $A$ modulo four, as well as $B \( 0 \)$. Reveal $B$ from its two ends up to $m = floor.l \( e - 1 \) \/ 2 floor.r$. At each step $j lt.eq m$ there are two fresh independent fair bits, one in each of $B_L \, B_H$. The coefficients at indices $j$ and $e - j$ of $B$ are distinct throughout this range, and multiplication by the fixed constant sign $B \( 0 \)$ preserves their uniform distributions modulo four.

At a nonexceptional step the two signs $\[ P_L \]_j \, \[ Q_H \]_j$ both change sign when the bit in $B_L$ is flipped, whereas the other two signs in (2.7) do not change. Similarly, flipping the bit in $B_H$ changes the signs $\[ P_H \]_j \, \[ Q_L \]_j$ and leaves the other two unchanged. These observations follow from the product formulae above, since all four factors have constant coefficient one.

Call a nonexceptional index $j$ active if

$ \[ P_L \]_j eq.not \[ Q_H \]_j quad upright("or") quad \[ P_H \]_j eq.not \[ Q_L \]_j . $

Whether an index is active is determined by the previously revealed bits, since flipping a fresh bit simultaneously changes both signs in its pair. At an active step, the left side of (2.7) changes by four modulo eight when a suitable fresh bit is flipped. Hence (2.7) holds with conditional probability at most $1 \/ 2$.

For a fixed prescription and fixed $A med mod med 4 \, B \( 0 \)$, the probability that all nonexceptional equations (2.7) hold and at least $r$ indices are active is at most $2^(- r)$. To justify the bound for a random set of active indices, let $R_j$ count active indices through step $j$, and let $Z_j$ be the indicator that the equations imposed through that step hold. The conditional expectation of $Z_j 2^(R_j)$ given the previous steps is at most $Z_(j - 1) 2^(R_(j - 1))$. The bound follows on taking expectations at the final step. It is uniform in $A med mod med 4 \, B \( 0 \)$ and therefore also holds without fixing them.

Summing over the prescriptions in (2.6), we obtain an exponentially small bound for the event that some prescription satisfies all imposed congruences and has at least $r=ceil.l tau n ceil.r$ active indices, provided $eta$ is sufficiently small in terms of $tau>0$.

Suppose instead that an actual integral factorization gives fewer than $r$ active steps, and $Q in.not { P \, P^dagger }$. At any nonexceptional inactive step, the defining equalities of inactivity imply

$ Q_j = \( P^dagger \)_j \, quad Q_(n - j) = \( P^dagger \)_(n - j) . $

At these indices the prescribed signs equal the actual integral coefficients. Indeed, $Q \( 0 \) = P \( 0 \)$, $\[ P_L \]_j = P \( 0 \) P_j$ and $\[ Q_H \]_j = Q_(n - j)$, and the other equality is similar. Thus the polynomial

$ D = Q - P^dagger = \( A - A^dagger \) B^dagger $

is nonzero, has degree at most $n$ and, by (2.2), has $parallel D parallel_2 lt.eq 2 sqrt(n + 1)$. Its support has size at most

$ n + 1 - 2m + 2 abs(T) + 2r lt.eq (alpha + 2eta + 2tau)n + 5. $

Although $B^dagger$ need not divide $P$, reversing the last displayed factorization of $D$ shows that the polynomial

$ tilde(D) \( x \) = x^n D \( x^(- 1) \) $

is divisible by $B$. Here the reversal is taken with the ambient degree $n = d + e$, so it respects the displayed product even if $D$ has degree less than $n$. The polynomial $tilde(D)$ is nonzero and has the same norm and support size as $D$. Since $B divides P$ and $e gt.eq n \/ 2$, Lemma 2.1 bounds the probability of this event by $O \( e^(- c n) \)$, once $alpha + 2 eta + 2 tau < sigma$.

== 2.6. Proof of Theorem 1.3
Fix $sigma$ as in Lemma 2.1. Choose $alpha \, tau > 0$ with $alpha + 2 tau < sigma \/ 2$, and then choose $delta > 0$ so small that $eta = 9 delta \/ 8$ satisfies $alpha + 2 tau + 2 eta < sigma$ and

$ H \( eta \) + eta log 8 < min { \( alpha \/ 2 - eta \) log \( 4 \/ 3 \) \, med tau log 2 } . $

For each $J=a b$, (2.5) treats the case of many even positions. Otherwise (2.6) and (2.8) treat $d gt.eq alpha n$. For $d<alpha n$, §2.5 gives the same exponential bound for compatible lifts with at least $r$ active steps. In each case the fraction of polynomials in the image is at most the fraction of lifts counted. There are $exp(o(n))$ choices for $a$, so the union still has probability $O(exp(-c n))$. The remaining integral factorizations with fewer than $r$ active steps all belong to the single event of Lemma 2.1.

We have therefore proved the desired estimate for nontrivial polynomials of the form $Q = A B^dagger$. To see that this suffices, let $Q$ be monic of degree $n$ satisfying $Q Q^* = P P^*$. The leading coefficient of this identity gives $Q \( 0 \) = P \( 0 \) in { - 1 \, 1 }$. Let $A$ be the monic greatest common divisor of $P$ and $Q$ in $bb(Z) \[ x \]$, and write $P = A B$ and $Q = A C$. Cancelling $A A^*$ gives $B B^* = C C^*$. Since $B \, C$ are coprime and have the same degree, $B$ divides $C^*$ and hence $C = B^dagger$. If either $A$ or $B$ has degree zero, then $Q$ is $P^dagger$ or $P$, respectively. Otherwise the preceding estimate applies, possibly after replacing $Q$ by $Q^dagger$ to arrange $d lt.eq e$. Enlarging the constant to cover finitely many small degrees completes the proof. $square.stroked.tiny$

= 3. Reciprocal factors and the noncyclotomic part
A monic integral polynomial with constant coefficient $plus.minus 1$ will be called reciprocal here if $F = F^dagger$. This includes the usual reciprocal and antireciprocal polynomials. We need the following variant of \[Kog26, Proposition 3.2\].

#strong[Lemma 3.1.] The probability that $P$ has a reciprocal divisor with at least one noncyclotomic irreducible factor is $O \( exp \( - c n \/ \( log n \)^4 \) \)$, for an absolute $c > 0$.

#emph[Proof.] We use the separation lemma in \[Kog26, Lemma 3.3\], based on \[BV19, Lemmas 26 and 40\] and Dobrowolski's bound. For sufficiently large $n$, put $T_0 = \( log n \)^4$. For each monic irreducible noncyclotomic $F eq.not x$ of degree at most $n$, there exists a prime $q in \( T_0 \, 2 T_0 \]$ such that no nonzero polynomial of degree at most $n$, supported on a single residue class modulo $q$ and with coefficients in ${ - 1 \, 0 \, 1 }$, is divisible by $F$.

Write $s = P \( 0 \)$ and $S = P + P^dagger$. Every reciprocal divisor of $P$ divides $S$, which has degree $n$ and leading coefficient two. Conditional on $s$ and $S$, the pairs $\( p_i \, p_(n - i) \)$ for $1 lt.eq i lt.eq floor.l \( n - 1 \) \/ 2 floor.r$ are independent. If $p_i + s p_(n - i) = 0$, the pair has two equiprobable possibilities; otherwise it is determined. Before conditioning on $S$, the indicators of these two-choice pairs are independent fair bits conditional on $s$.

For each prime $q in \( T_0 \, 2 T_0 \]$, consider the pairs whose index $i$ satisfies $2 i equiv n med \( mod med q \)$. Both indices of such a pair lie in the same residue class modulo $q$. There are $gt.double n \/ T_0$ such pairs for each $q$. A binomial lower-tail bound and a union bound over $q$ show that, except on an event of probability $O \( exp \( - c n \/ T_0 \) \)$, every such prime has at least $c' n \/ T_0$ pairs with two choices. This event is determined by $s \, S$.

Fix $s \, S$ on this event. There are at most $n$ monic irreducible divisors of $S$. For each noncyclotomic such divisor $F eq.not x$, choose $q$ from the separation lemma. Fix all signs except for the two-choice pairs with $2 i equiv n med \( mod med q \)$. At most one assignment of these pairs can make $P$ divisible by $F$: otherwise the difference of two distinct assignments, divided by two, would be a nonzero polynomial divisible by $F$, with coefficients in ${ - 1 \, 0 \, 1 }$ and supported on a single residue class modulo $q$. This contradicts the separation lemma.

The conditional probability of divisibility by $F$ is therefore at most $2^(- c' n \/ T_0)$. Summing over the at most $n$ possible irreducible factors of $S$ and including the exceptional event proves the lemma. $square.stroked.tiny$

#emph[Proof of Theorem 1.1.] Let $P = Phi I$, where $Phi$ is the product of all cyclotomic factors, with multiplicity. By Theorem 1.3 and Lemma 3.1, outside a set of probability $O \( exp \( - c n \/ \( log n \)^4 \) \)$, the polynomial $P$ admits no nontrivial $Q$ of Theorem 1.3 and no reciprocal divisor that contains a noncyclotomic factor.

On this event, if $I$ were a product $A B$ of two nonconstant monic polynomials, neither $A$ nor $Phi B$ could be reciprocal. Applying (2.3) to $P = A \( Phi B \)$ would give a nontrivial polynomial with the same reciprocal product, a contradiction. Hence $I$ is either irreducible or one.

As observed in Section 2.1, there are $exp \( o \( h \) \)$ products of cyclotomic polynomials of degree $h$. By (2.1) the probability that any such product of degree at least $L$ divides $P$ is at most

$ sum_(h = L)^n exp \( o \( h \) \) 2^(- h) lt.eq C e^(- c L) \, $

uniformly for $1 lt.eq L lt.eq n$. Taking $L = n$ also excludes $I = 1$ with exponentially small probability. This proves both assertions. $square.stroked.tiny$

= 4. The probability of reducibility
We first record that, for each fixed positive integer $r$,

#numbered("4.1")[
$ bb(P) \( exists k : Phi_k divides P \, med phi \( k \) gt.eq r \) = O_r \( n^(- r \/ 2) \) \, $
]

where $Phi_k$ denotes the $k$th cyclotomic polynomial. This is the estimate obtained in \[BV19, Section 9.2\] from Lemmas 39 and 45, before applying their conditional irreducibility theorem. We apply it to independent fair signs, randomizing the leading sign without changing divisibility. Together with Theorem 1.1 it reduces the probability of reducibility, to any fixed polynomial order of accuracy, to finitely many cyclotomic divisibility events. A cyclotomic polynomial of degree $n$ cannot itself make $P$ reducible, but this distinction contributes at most an exponentially small error by the last estimate in the proof of Theorem 1.1.

We also use the following elementary bound for intersections. If $F$ is a fixed product of distinct cyclotomic polynomials of total degree $h$, then $bb(P) \( F divides P \) = O_F \( n^(- h \/ 2) \)$. Indeed, choose a fixed $k$ with $F divides x^k - 1$, and reduce $P$ modulo $x^k - 1$. Its coefficients are independent sums of signs in residue classes modulo $k$, each having maximum atom $O_k \( n^(- 1 \/ 2) \)$. Conditioning on the coefficients at indices at least $h$, divisibility by $F$ determines the remaining $h$ coefficients. We may again take every coefficient of $P$ to be an independent fair sign, since normalization of the leading sign does not affect divisibility.

Put $N = n + 1$. The reductions modulo two of the cyclotomic polynomials of degree at most two, and the identity $overline(P) = \( x^N - 1 \) \/ \( x - 1 \)$, show that

$ upright("factor") & upright("necessary condition")\
Phi_1 \, Phi_2 & 2 divides N\
Phi_4 & 4 divides N\
Phi_3 \, Phi_6 & 3 divides N . $

For $N$ even, Stirling's formula gives

#numbered("4.2")[
$ bb(P) \( P \( 1 \) = 0 \) = bb(P) \( P \( - 1 \) = 0 \) = 2^(- N) binom(N, N \/ 2) = sqrt(frac(2, pi N)) + O \( N^(- 3 \/ 2) \) . $
]

The joint event $P \( 1 \) = P \( - 1 \) = 0$ requires the sums of signs at even and odd indices separately to vanish. When $4 divides N$, its probability is $\[ 2^(- N \/ 2) binom(N \/ 2, N \/ 4) \]^2$; when $N equiv 2 med \( mod med 4 \)$ it is impossible. The event $Phi_4 divides P$ has exactly the same probability: evaluating at $i$ gives an alternating sum of the signs at even indices and another at odd indices, with the same respective distributions. The contribution of $Phi_4$ therefore cancels the intersection term for $Phi_1$ and $Phi_2$ in inclusion--exclusion to the order in question.

For an odd prime $ell divides N$, set $m = N \/ ell$. Let $S_0 \, dots.h \, S_(ell - 1)$ be the independent sums of the $m$ signs in the respective residue classes modulo $ell$. Then $Phi_ell divides P$ if and only if $S_0 = dots.h.c = S_(ell - 1)$, so, writing $b_m \( t \) = bb(P) \( S_0 = t \)$,

$ bb(P) \( Phi_ell divides P \) = sum_t b_m \( t \)^ell . $

Stirling's formula and the Gaussian sum on the lattice of spacing two give, for fixed $ell$,

#numbered("4.3")[
$ sum_t b_m \( t \)^ell = 1 / sqrt(ell) (frac(2, pi m))^(\( ell - 1 \) \/ 2) \( 1 + O_ell \( m^(- 1) \) \) . $
]

Here one may use the uniform estimate $b_m \( t \) = sqrt(2 \/ \( pi m \)) e^(- t^2 \/ \( 2 m \)) \( 1 + O \( m^(- 1) \( 1 + \| t \|^4 \/ m^2 \) \) \)$ for $t equiv m med \( mod med 2 \)$ and $\| t \| lt.eq m^(1 \/ 2 + 1 \/ 16)$; the remaining terms have exponentially small total by a binomial tail bound. The Gaussian sum differs from its integral divided by two by an exponentially small error, by Poisson summation. The same probability holds for $Phi_(2 ell)$ by replacing $x$ with $- x$.

Taking $ell = 3$ in (4.3) gives $2 sqrt(3) \/ \( pi N \) + O \( N^(- 2) \)$ for each of $Phi_3 \, Phi_6$, when $3 divides N$. All intersections among distinct events for the factors of degree at most two, other than the intersection of the two linear factors already considered, have total degree at least three. They contribute $O \( N^(- 3 \/ 2) \)$, and $O \( N^(- 2) \)$ when $N$ is odd. All other cyclotomic factors have degree at least four and contribute $O \( N^(- 2) \)$ by (4.1). Combining these facts with (4.2) proves the first assertion of Corollary 1.2.

Finally suppose $N$ is odd with least prime divisor $ell$. The polynomial $overline(P)$ is squarefree and not divisible by $x - 1$. If $k = 2^a u$ with $u$ odd, the reduction of $Phi_k$ modulo two is $overline(Phi_u)$ for $a = 0 \, 1$ and $overline(Phi_u)^(thin 2^(a - 1))$ for $a gt.eq 2$. For $Phi_k$ to divide $P$ we must therefore have $a lt.eq 1$ and $u > 1$ dividing $N$. The least possible degree is $ell - 1$, attained only by $k = ell \, 2 ell$; every other possible degree is at least $ell + 1$. By (4.1), all other cyclotomic factors have total probability $O_ell \( N^(- \( ell + 1 \) \/ 2) \)$. The intersection of the events for $Phi_ell$ and $Phi_(2 ell)$ has probability $O_ell \( N^(- \( ell - 1 \)) \)$ by the intersection bound. Formula (4.3) now yields the claimed asymptotic equivalent. $square.stroked.tiny$

= 5. Formal verification

The #link("https://lucablanchi.it/ai-math/checks/irreducibility-random-littlewood-polynomials-lean.zip")[Lean supplement] contains the proof sources, a statement correspondence, and instructions for reproducing the verification. It uses Mathlib and reuses the Odlyzko--Poonen library maintained by Kogler \[KogLean\]. The Lean version and all dependency revisions are fixed in the archive.

After installing Elan, Git and Python 3, run `./setup.sh` followed by `./verify.sh` in the extracted directory. The latter builds the proofs and audits their axiom dependencies; only Lean's standard logical axioms are permitted. Some formal proofs use arguments different from those presented here.

= References
\[BHKP25\] L. Bary-Soroker, D. Hokken, G. Kozma and B. Poonen, #emph[Irreducibility of Littlewood polynomials of special degrees], International Mathematics Research Notices 2025 (2025), no. 21, rnaf326. #link("https://doi.org/10.1093/imrn/rnaf326")[doi:10.1093/imrn/rnaf326].

\[BKK23\] L. Bary-Soroker, D. Koukoulopoulos and G. Kozma, #emph[Irreducibility of random polynomials: general measures], Inventiones Mathematicae 233 (2023), 1041--1120. #link("https://doi.org/10.1007/s00222-023-01193-6")[doi:10.1007/s00222-023-01193-6].

\[BV19\] E. Breuillard and P. P. Varjú, #emph[Irreducibility of random polynomials of large degree], Acta Mathematica 223 (2019), 195--249. #link("https://doi.org/10.4310/ACTA.2019.v223.n2.a1")[doi:10.4310/ACTA.2019.v223.n2.a1].

\[Dob79\] E. Dobrowolski, #emph[On a question of Lehmer and the number of irreducible factors of a polynomial], Acta Arithmetica 34 (1979), 391--401. #link("https://doi.org/10.4064/aa-34-4-391-401")[doi:10.4064/aa-34-4-391-401].

\[Fil99\] M. Filaseta, #emph[On the factorization of polynomials with small Euclidean norm], in K. Győry, H. Iwaniec and J. Urbanowicz (eds.), Number Theory in Progress, Vol. 1, de Gruyter, Berlin, 1999, 143--164. #link("https://doi.org/10.1515/9783110285581.143")[doi:10.1515/9783110285581.143].

\[KRW\] D. J. Katz, A. Rahman and M. J. Ward, #link("https://arxiv.org/abs/2308.07467")[Sequences with identical autocorrelation functions], arXiv:2308.07467.

\[Kog26\] C. Kogler, #emph[The Odlyzko--Poonen conjecture on irreducibility of random polynomials], preprint, #link("https://arxiv.org/abs/2609.26771v2")[arXiv:2609.26771v2], first posted 22 September 2026, revised 14 October 2026 (v2).

\[KogLean\] C. Kogler (maintainer), #emph[Odlyzko--Poonen Lean formalization], #link("https://github.com/ckkogler/odlyzko-poonen-lean/tree/e79540e23d591907eed55268f1ada10340d1de69")[source code], revision e79540e23d591907eed55268f1ada10340d1de69.

\[Lju60\] W. Ljunggren, #emph[On the irreducibility of certain trinomials and quadrinomials], Mathematica Scandinavica 8 (1960), 65--70.
