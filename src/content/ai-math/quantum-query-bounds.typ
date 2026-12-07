#show: paper.with(
  title: "Worst-Case Quantum Query Complexity of Total Boolean Functions at Small Error",
  abstract: "For every fixed error probability ε with 0 < ε < 1/10, there exist total n-bit Boolean functions whose bounded-error quantum query complexity is at least n/2 + Ω(√n). This matches the additive term in van Dam’s oracle interrogation bound. For q queries, let γ be the probability that a binomial random variable with parameters n and 1/2 exceeds q. The maximum over Boolean functions of the minimum worst-case error lies between γ²/32 and γ. If the two output probabilities are only required to be sums of squares of degree-q polynomials, the corresponding error is Θ(γ²). For nonadaptive algorithms we obtain a lower bound of γ/4 for the inner product function in even dimensions. This gives sharp asymptotics for the maximum nonadaptive query complexity in the moderate- and large-deviation regimes for all input lengths. With n − 1 queries we determine the maximum worst-case error for unrestricted algorithms and the optimal nonadaptive error for each bent function.",
  date: "2026-12-07",
)

// The paper numbers only displays cited in the argument.
#set heading(numbering: none)
#set math.equation(numbering: none)
#let numbered(n, body) = {
  set math.equation(numbering: (..) => [(#n)])
  body
}
#set table(stroke: none, inset: (x: 5pt, y: 3pt))
#show table.header: set text(weight: "bold")

= 1. Introduction
<introduction>
Write $Q_epsilon(f)$ for the minimum number of bit-oracle queries computing a total Boolean function with error at most $epsilon$ on each input, and $M(n,epsilon)=max_f Q_epsilon(f)$ over $n$-bit functions. Computation between queries is unrestricted.

At fixed error $0 < epsilon < 1 \/ 2$, van Dam's oracle interrogation gives an upper bound of
$n \/ 2 + O_epsilon(sqrt(n))$ \[vD98\]. The matching lower bound for recovering the input
\[FGGS99\] leaves open the cost of computing a single output bit. Parity needs
$ceil.l n \/ 2 ceil.r$ queries at error below $1 \/ 2$ \[FGGS98, BBCMW01\], and almost all
functions need at least $n \/ 2 - o(n)$ at bounded error \[ABSW13\]. Kimmel's question,
recorded in \[Aar14\], asks whether a Boolean function can exceed the half-input bound.
Deng et al. \[DHLLMSW26, Section 1.1\] obtain an additive term of order $n^(1\/3)$ for
symmetric functions and ask whether general functions can require $Omega(sqrt(n))$ extra
queries. The following theorem answers this question for small constant error. The symmetric-function upper bound then rules out symmetric extremizers for large $n$.

#strong[Theorem 1 (worst-case query complexity).] Fix $0 < epsilon_0 < 1 \/ 10$. There exist
constants $c \, C > 0$ and $n_0$, depending only on $epsilon_0$, such that for every
$n gt.eq n_0$ and every $0 < epsilon lt.eq epsilon_0$,

#numbered(1)[
$ n / 2 + c min {n \, sqrt(n ln \( 1 \/ epsilon \))} lt.eq M \( n \, epsilon \) lt.eq n / 2 + C min {n \, sqrt(n ln \( 1 \/ epsilon \))} . $
]

Thus $M \( n \, epsilon \) = n \/ 2 + Theta_epsilon \( sqrt(n) \)$ for every fixed
$epsilon in \( 0 \, 1 \/ 10 \)$. The hard function need not be the same at different error
levels.

Let $e_q(f)$ denote the infimum worst-case error over algorithms using at most $q$ queries, and $E(n,q)=max_f e_q(f)$. For $0 lt.eq q lt.eq n$, put $alpha=2^(-n) sum_(j=0)^q binom(n,j)$ and $gamma=1-alpha$, suppressing the arguments $(n,q)$ when clear.

#strong[Theorem 2 (error bounds for a fixed number of queries).] For every $n gt.eq 1$ and
$0 lt.eq q lt.eq n$,

#numbered(2)[
$ frac(gamma \( n \, q \)^2, 32) lt.eq E \( n \, q \) lt.eq gamma \( n \, q \) . $
]

Use a superscript $upright(n a)$ for the corresponding quantities when all queries are made in parallel.

#strong[Theorem 3 (an explicit nonadaptive lower bound).] For $n=2m gt.eq 2$, let $"IP"_(2m)(x,y)=x dot.op y mod 2$ for two $m$-bit strings. For $0 lt.eq q lt.eq n$,

#numbered(3)[
$ frac(gamma \( n \, q \), 4) lt.eq frac(1 - sqrt(alpha \( n \, q \)), 2) lt.eq e_q^(upright(n a)) \( "IP"_(2 m) \) lt.eq gamma \( n \, q \) . $
]

Section 7 determines the errors at $q=n-1$ and Section 8 analyzes the sum-of-squares relaxation.

= 2. Acceptance probabilities and Fourier projections
<quantum-amplitudes-and-spectral-certificates>

== 2.1. Notation and the query model
<notation-and-the-query-model>
Equip $bb(C)^X$, $X=\{0,1\}^n$, with the Euclidean inner product and put $N=2^n$. The characters $chi_S(x)=(-1)^(sum_(i in S)x_i)$ give the orthonormal basis $u_S=N^(-1\/2)chi_S$. Write $cal(V)_q$ for the span in degrees at most $q$, and $P_q$ for its orthogonal projection. Then

#numbered(4)[
$ P_q = sum_(\| S \| lt.eq q) u_S u_S^(\*) \, quad "rank" P_q = N alpha \( n \, q \) \, quad \( P_q \)_(x \, x) = alpha \( n \, q \) quad \( x in X \) . $
]

For $A subset.eq X$ and a matrix $P$ indexed by $X$, denote its principal submatrix on $A$ by
$P \[ A \]$. Write $parallel dot.op parallel_(upright(o p))$ for operator norm,
$parallel dot.op parallel_F$ for Frobenius norm, and $prec.curly.eq$ for the positive
semidefinite order.

The bit oracle adds $x_i$ modulo two to its answer qubit. In the Hadamard basis it multiplies $\|i,a,z⟩$ by $(-1)^(a x_i)$. Purify measurements and use $a=0$ for dummy queries after stopping.

#strong[Lemma 4 (sum of squares).] The probability $p \( x \)$ of output $1$ in a $q$-query
quantum algorithm has a representation

#numbered(5)[
$ p \( x \) = sum_j \| g_j \( x \) \|^2 \, #h(2em) g_j in cal(V)_q . $
]

#emph[Proof.] Each query multiplies an amplitude by $1$ or $chi_({i})$, raising Fourier
degree by at most one. Input-independent unitaries take linear combinations, so induction
from degree zero places every final amplitude in $cal(V)_q$. For output effect $F$, the
coordinates of $F^(1\/2) \|psi_x ⟩$ still lie in this space and their squared moduli sum to
$p(x)$ \[BBCMW01, ABSW13\]. $square.stroked.tiny$

== 2.2. Restricting low-degree amplitudes to a subset of inputs
<a-principal-submatrix-criterion>
#strong[Lemma 5 (error bound for an indicator function).] If $A subset.eq X$ has density $t>0$ and $P_q[A] prec.curly.eq beta I_A$ with $0 lt.eq beta<1$, then

#numbered(6)[
$ e_q \( upright(bold(1))_A \) gt.eq frac(\( 1 - beta \) t, \( 1 - beta \) t + beta \( 1 - t \)) . $
]

#emph[Proof.] For coordinate restriction $J_A$, the squared operator norm of $J_A P_q$ equals the norm of $J_A P_q J_A^(\*)=P_q[A]$. Thus at most a fraction $beta$ of the squared norm of any $g in cal(V)_q$ lies on $A$. Summing (5) gives $(1-beta) sum_(x in A)p(x) lt.eq beta sum_(x in.not A)p(x)$. At error $e$ the two sums are respectively at least $(1-e)t N$ and at most $e(1-t)N$, giving (6). $square.stroked.tiny$

The bound increases with $t$, decreases with $beta$, and is at least $(1-beta)t$. It uses only (5), so applies also to the relaxation in Section 8.

= 3. Restricted invertibility and a binomial-tail bound
<restricted-invertibility-and-a-binomial-tail-bound>
== 3.1. The lower bound
<the-lower-bound>
#strong[Proof of Theorem 2, lower bound.] Restricted invertibility \[BT87; SS12, Theorem 2\] selects at least $floor.l eta^2 parallel L parallel_F^2 \/ parallel L parallel_(upright(o p))^2 floor.r$ columns of a nonzero real $N times N$ matrix $L$, with Gram matrix bounded below by $(1-eta)^2 parallel L parallel_F^2 I\/N$, for $0<eta<1$ and positive selected size. Take $L=I-P_q=R_q$. For $gamma>0$ this projection has norm one, squared Frobenius norm $N gamma$ and diagonal $gamma$. If $N gamma gt.eq 4$, taking $eta=1\/2$ gives

#numbered(7)[
$ \| A \| gt.eq floor.l N gamma \/ 4 floor.r gt.eq N gamma \/ 8 \, #h(2em) R_q \[ A \] succ.curly.eq \( gamma \/ 4 \) I_A . $
]

Indeed $R_q^(\*) R_q = R_q$, so its selected Gram matrix is $R_q[A]$. Lemma 5 with
$t gt.eq gamma\/8$ and $beta=1-gamma\/4$ gives (2). The case $gamma=0$ is immediate. For $1 lt.eq N gamma lt.eq 3$, take
a singleton: $t=1\/N$, $beta=1-gamma$, and (6) is at least $gamma\/N gt.eq gamma^2\/3$.
The construction in \[SS12\] is polynomial in $N=2^n$. $square.stroked.tiny$

== 3.2. The upper bound
<the-upper-bound>
In van Dam's interrogation algorithm \[vD98\], prepare a uniform superposition over the $D=N alpha$ subsets $S$ of size at most $q$. Compute each subset's index list, pad with dummy queries, apply all phases in parallel and uncompute the list. The amplitude at label $S$ is now $chi_S(x)\/sqrt(D)$. A Hadamard transform on the characteristic-vector labels gives amplitude $sqrt(D\/N)$ at $x$. Evaluating $f$ on the measured string errs with probability at most $1-D\/N=gamma$. $square.stroked.tiny$

= 4. A parity restriction for fixed error
<a-parity-restriction-for-fixed-error>
On the even-parity hyperplane $H=\{x:chi_(\[n\])(x)=1\}$, two characters agree exactly when their indices differ by the empty or full set. Hence one $sqrt(2) u_S\|_H$ from each complement pair gives an orthonormal basis.

#strong[Lemma 6 (parity compression).] If $q gt.eq floor.l n \/ 2 floor.r$, then there is a real
orthogonal projection $B$ on $bb(R)^H$ such that

#numbered(8)[
$ P_q \[ H \] = 1 / 2 \( I_H + B \) \, #h(2em) B_(x \, x) = theta := 2 alpha \( n \, q \) - 1 quad \( x in H \) . $
]

#emph[Proof.] Each complement pair has at least one member of size at most $q$. On its restricted basis vector, $P_q[H]$ has eigenvalue $1\/2$ for one such member and $1$ for two. Let $B$ project onto the doubly represented characters. There are $N alpha-N\/2$ of these, each with squared entries $2\/N$, giving (8). $square.stroked.tiny$

The frame partition theorem of Marcus, Spielman and Srivastava \[MSS15, Corollary 1.5\] has the
following consequence. If an orthogonal projection $B$ has diagonal entries at most $theta$,
then its coordinate set can be partitioned into $r$ classes $A_j$ satisfying

#numbered(9)[
$ parallel B \[ A_j \] parallel_(upright(o p)) lt.eq (r^(- 1 \/ 2) + sqrt(theta))^2 . $
]

Indeed, factor $B = U U^(\*)$ with the columns of $U$ orthonormal. The rows of $U$, viewed as
vectors $v_i$, satisfy $sum_i v_i v_i^(\*) = I$ and $parallel v_i parallel^2 = B_(i \, i)$.
Apply the frame partition theorem and use the equality of the largest eigenvalues of the
selected frame operator and its Gram matrix. The case $B = 0$ is immediate.

Apply (9) with $r = 2$ to the projection in (8). Let $A$ be a larger class of the partition.
Then $\| A \| gt.eq \| H \| \/ 2 = N \/ 4$, and

$ P_q \[ A \] prec.curly.eq beta \( theta \) I_A \, #h(2em) beta \( theta \) = 1 / 2 [1 + (1 / sqrt(2) + sqrt(theta))^2] . $

When $beta \( theta \) < 1$, Lemma 5 implies

#numbered(10)[
$ E \( n \, q \) gt.eq frac(1 - beta \( theta \), 1 + 2 beta \( theta \)) . $
]

At $theta=0$ the right-hand side is $1\/10$. For $q_n=floor.l n\/2+c sqrt(n) floor.r$ the central limit theorem gives $theta arrow.r 2Phi(2c)-1$ with $Phi$ the standard normal distribution function. By continuity, for each $0<epsilon_0<1\/10$ there is $c_0>0$ giving a strict lower bound above $epsilon_0$ for all sufficiently large $n$. Thus

#numbered(11)[
$ M \( n \, epsilon \) > ⌊n \/ 2 + c_0 sqrt(n)⌋ quad upright("for all ") 0 < epsilon lt.eq epsilon_0 $
]

for all sufficiently large $n$.

#strong[Corollary 7 (finite-size bounds).]

#numbered(12)[
$ M \( n \, 1 \/ 80 \) & > ⌊n \/ 2 + sqrt(n) \/ 20⌋ &  & \( n gt.eq 1600 \) \,\
M \( n \, 1 \/ 12 \) & > ⌊n \/ 2 + sqrt(n) \/ 2048⌋ &  & \( n gt.eq 2^20 \) . $
]

#emph[Proof.] The largest binomial atom is at most $1\/sqrt(n)$. For $n=2k$ the central mass $b_k=4^(-k)binom(2k,k)$ satisfies $b_k lt.eq (2k+1)^(-1\/2)$ by induction: $b_0=1$, the successive ratio is $(2k+1)\/(2k+2)$, and $(2k+1)(2k+3) lt.eq (2k+2)^2$. For odd $n=2k+1$ the largest atom is $b_k(2k+1)\/(2k+2)$. By symmetry, counting central atoms up to $q=floor.l n\/2+c sqrt(n) floor.r$ with $c gt.eq 0$ gives

#numbered(13)[
$ 0 lt.eq 2 alpha \( n \, q \) - 1 lt.eq 2 c + n^(- 1 \/ 2) . $
]

For $n gt.eq 1600$ and $c = 1 \/ 20$, (13) gives $alpha lt.eq 9 \/ 16$, so
$gamma gt.eq 7 \/ 16$. The first inequality in (7), with the floor retained, gives
$t gt.eq 7 \/ 64 - 1 \/ N > 1 \/ 10$, and $beta lt.eq 57 \/ 64$. Lemma 5 gives an error of at
least $7 \/ \( 7 + 9 dot.op 57 \) = 7 \/ 520 > 1 \/ 80$ for the selected function.

For $n gt.eq 2^20$ and $c = 1 \/ 2048$, (13) gives $theta lt.eq 1 \/ 512$. Hence
$beta \( theta \) lt.eq \( 1 + \( 17 \/ \( 16 sqrt(2) \) \)^2 \) \/ 2 = 801 \/ 1024$. Equation
(10) bounds the error from below by $223 \/ 2626 > 1 \/ 12$. Both inequalities in (12) follow.
$square.stroked.tiny$

= 5. Error dependence and asymptotic consequences
<error-dependence-and-asymptotic-consequences>
All logarithms in this section are natural. Put

$ I \( s \) = s ln \( 2 s \) + \( 1 - s \) ln \( 2 \( 1 - s \) \) \, #h(2em) 1 \/ 2 lt.eq s lt.eq 1 \, $

with the usual continuous extension at $s = 1$. We give the binomial estimates needed for
Theorem 1 and for more precise asymptotic bounds.

#strong[Lemma 8 (binomial tails).] Let $Z_n tilde.op "Bin" \( n \, 1 \/ 2 \)$ and
$gamma \( n \, q \) = Pr \[ Z_n > q \]$.

(i) For $n \/ 2 lt.eq q < n$,
  $gamma \( n \, q \) lt.eq exp \[ - n I \( q \/ n \) \] lt.eq exp \[ - 2 \( q - n \/ 2 \)^2 \/ n \]$.

(ii) For $n gt.eq 256$ and $n \/ 2 lt.eq q lt.eq 5 n \/ 8$,
  $ln gamma \( n \, q \) gt.eq - 40 \[ 1 + \( q - n \/ 2 \)^2 \/ n \]$.

(iii) If $t_n = q_n - n \/ 2$ satisfies $t_n \/ sqrt(n) arrow.r oo$ and $t_n \/ n arrow.r 0$, then

#numbered(14)[
$ ln gamma \( n \, q_n \) = - \( 2 + o \( 1 \) \) t_n^2 \/ n . $
]

(iv) If $q_n \/ n arrow.r s in \( 1 \/ 2 \, 1 \)$, then
  $n^(- 1) ln gamma \( n \, q_n \) arrow.r - I \( s \)$.

#emph[Proof.] For (i), Markov\'s inequality gives
$Pr \[ Z_n gt.eq q \] lt.eq e^(- lambda q) \[ \( 1 + e^lambda \) \/ 2 \]^n$ for
$lambda gt.eq 0$. Minimization over $lambda$ yields $exp \[ - n I \( q \/ n \) \]$. Since
$I \( 1 \/ 2 \) = I' \( 1 \/ 2 \) = 0$ and $I'' \( s \) = 1 \/ \[ s \( 1 - s \) \] gt.eq 4$, the
second estimate follows.

For the lower bound tilt to $W tilde.op "Bin"(n,p)$ with $p=(q+1)\/n+1\/sqrt(n)<1$. Since $"Var"(W)=n p(1-p) lt.eq n\/4$, Chebyshev gives probability at least $3\/4$ to $\|W-n p\| lt.eq sqrt(n)$, where $W gt.eq q+1$. The log likelihood ratio of the fair to the tilted law at $w$ is $-n I(p)-(w-n p) ln(p\/(1-p))$. Since $p>1\/2$, integration on this event gives

#numbered(15)[
$ gamma \( n \, q \) gt.eq 3 / 4 exp [- n I \( p \) - sqrt(n) ln frac(p, 1 - p)] . $
]

For (ii), the stated range implies $1 \/ 2 < p lt.eq 3 \/ 4$. On this interval
$I'' lt.eq 16 \/ 3$, so $I \( p \) lt.eq \( 8 \/ 3 \) \( p - 1 \/ 2 \)^2$ and
$ln \[ p \/ \( 1 - p \) \] lt.eq \( 16 \/ 3 \) \( p - 1 \/ 2 \)$. Writing
$u = \( q - n \/ 2 \) \/ sqrt(n) gt.eq 0$, we have $sqrt(n) \( p - 1 \/ 2 \) lt.eq u + 2$.
Substitution in (15) yields

$ - ln gamma \( n \, q \) lt.eq ln \( 4 \/ 3 \) + \( 8 \/ 3 \) \( u + 2 \)^2 + \( 16 \/ 3 \) \( u + 2 \) lt.eq 40 \( 1 + u^2 \) . $

The last inequality follows from $\( u + 2 \)^2 lt.eq 2 u^2 + 8$ and
$u lt.eq \( u^2 + 1 \) \/ 2$.

For (iii), $p - 1 \/ 2 = \( 1 + o \( 1 \) \) t_n \/ n$, because $t_n \/ sqrt(n) arrow.r oo$.
Taylor expansion at $1 \/ 2$ gives $n I \( p \) = \( 2 + o \( 1 \) \) t_n^2 \/ n$. The remaining
term in the exponent in (15) is $O \( t_n \/ sqrt(n) + 1 \) = o \( t_n^2 \/ n \)$. Combining
(15) with (i) proves (14).

For (iv), $p arrow.r s < 1$, so $n I \( p \) = n I \( s \) + o \( n \)$ and the second term in
the exponent in (15) is $O \( sqrt(n) \)$. The upper bound in (i) has the same exponential rate.
$square.stroked.tiny$

== 5.1. Proof of the uniform estimate
<proof-of-the-uniform-estimate>
#emph[Proof of Theorem 1.] Put $L=ln(1\/epsilon)$. Choose $q=min(n,ceil.l n\/2+sqrt(n L\/2) ceil.r)$ in oracle interrogation. Recovery is exact at $q=n$; otherwise Lemma 8(i) bounds its error by $epsilon$. Rounding costs at most one query, uniformly absorbed since $L gt.eq ln(1\/epsilon_0)>0$.

For $L gt.eq 200$, take $q=floor.l n\/2+min(n,sqrt(n L))\/16 floor.r$. At $n gt.eq 256$ this lies between $n\/2$ and $5n\/8$, with $(q-n\/2)^2\/n lt.eq L\/256$. Lemma 8(ii) and (2) give $ln E(n,q) gt.eq -80-ln 32-5L\/16 > -L$, hence $M(n,epsilon)>q$. For $L<200$, (11) gives the lower bound since $min(n,sqrt(n L)) lt.eq sqrt(200n)$. Taking $c=min(1\/16,c_0\/sqrt(200))$ proves (1). $square.stroked.tiny$

== 5.2. Inverting the binomial tail
<moderate-deviations>
Write $r$ for the inverse of $I$ on $[1\/2,1]$, extended by $r(u)=1$ for $u gt.eq ln 2$.
The following observation applies to a single function or to a worst-case error over functions.

#strong[Lemma (query thresholds).] Let $D(n,q)$ decrease weakly in $q$, with $D(n,n)=0$,
and let $T$ be the least $q$ with $D(n,q) lt.eq epsilon_n$. Suppose for $q<n$ that
$c gamma^u lt.eq D(n,q) lt.eq C gamma^v$, with positive constants $c,C$ and $u gt.eq v>0$.
Put $L_n=ln(1\/epsilon_n)$. If $L_n arrow.r oo$ and $L_n=o(n)$, the lower and upper
limits of $(T-n\/2)\/sqrt(n L_n)$ lie in $[1\/sqrt(2u),1\/sqrt(2v)]$.
If $L_n=a n+o(n)$ with $a>0$, the corresponding interval for $T\/n$ is $[r(a\/u),r(a\/v)]$.

#emph[Proof.] At $q=floor.l n\/2+b sqrt(n L_n) floor.r$ with $b>0$, Lemma 8(iii) gives
$ln gamma=-(2b^2+o(1))L_n$. For $2u b^2<1$, the lower bound exceeds $exp(-L_n)$
eventually, so $T>q$. For $2v b^2>1$, the upper bound is below $exp(-L_n)$, so $T lt.eq q$.
The constants contribute only $O(1)$ to the logarithm. Let $b$ approach each boundary.
At $q=floor.l s n floor.r$, $1\/2<s<1$, Lemma 8(iv) gives $ln gamma=-n I(s)+o(n)$.
The same comparisons now read $u I(s)<a$ and $v I(s)>a$. Monotonicity of $I$ gives the
stated bounds. When $a\/u gt.eq ln 2$, every $s<1$ in this interval gives the lower bound;
when $a\/v gt.eq ln 2$, use $T lt.eq n$ for the upper bound. $square.stroked.tiny$

#strong[Corollary 9.] Suppose $L_n = ln \( 1 \/ epsilon_n \) arrow.r oo$ and $L_n = o \( n \)$.
Then

#numbered(16)[
$ 1 / 2 lt.eq liminf_(n arrow.r oo) frac(M \( n \, epsilon_n \) - n \/ 2, sqrt(n L_n)) lt.eq limsup_(n arrow.r oo) frac(M \( n \, epsilon_n \) - n \/ 2, sqrt(n L_n)) lt.eq 1 / sqrt(2) . $
]

This follows from the threshold lemma with $(u,v)=(2,1)$ by (2).

== 5.3. Exponentially small error
<exponentially-small-error>

#strong[Corollary 10.] If $ln \( 1 \/ epsilon_n \) = a n + o \( n \)$ with $a > 0$, then

#numbered(17)[
$ r \( a \/ 2 \) lt.eq liminf_(n arrow.r oo) frac(M \( n \, epsilon_n \), n) lt.eq limsup_(n arrow.r oo) frac(M \( n \, epsilon_n \), n) lt.eq r \( a \) . $
]

In particular, $M \( n \, epsilon_n \) = n - o \( n \)$ if $a gt.eq 2 ln 2$.

Apply the exponential-error part of the same lemma with $(u,v)=(2,1)$.

= 6. Nonadaptive query complexity of the inner product function
<an-explicit-family-for-nonadaptive-algorithms>
In the parallel model \[Mon10, MJM15\], purify the input-independent initial state and absorb the final unitary into the measurement. Group computational basis components by the subset $S$ queried an odd number of times with active phase registers. Different subsets label orthogonal subspaces and acquire phases $chi_S(x)$, giving

#numbered(18)[
$ \| psi_x ⟩ = sum_(\| S \| lt.eq q) chi_S \( x \) \| v_S ⟩ \, #h(2em) ⟨ v_S \, v_T ⟩ = 0 quad \( S eq.not T \) \, #h(2em) sum_S parallel v_S parallel^2 = 1 . $
]

Write $F=(-1)^f$ and $hat(F)(T)=N^(-1)sum_x F(x)chi_T(x)$. A bent function has $\|hat(F)(T)\|=N^(-1\/2)$ for every $T$ \[Rot76\].

#strong[Lemma 11 (flat Fourier spectrum).] If $f$ is bent, then

#numbered(19)[
$ e_q^(upright(n a)) \( f \) gt.eq frac(1 - sqrt(alpha \( n \, q \)), 2) . $
]

#emph[Proof.] Set $K=N^(-1)sum_x F(x) \|psi_x⟩⟨psi_x\|$. For output-zero effect $G$, uniform-input success is $(1+"Tr"[(2G-I)K])\/2 lt.eq (1+parallel K parallel_1)\/2$ since $2G-I$ is a contraction. In the normalized basis of nonzero $v_S$, with $a_S=parallel v_S parallel$, (18) gives $K_(S,T)=a_S a_T hat(F)(S triangle.stroked.t T)$. Flatness yields $parallel K parallel_F^2=(sum_S a_S^2)^2\/N=1\/N$. Its rank is at most $N alpha$, so Cauchy–Schwarz on the singular values gives $parallel K parallel_1 lt.eq sqrt(alpha)$. Worst-case error dominates uniform-input error. $square.stroked.tiny$

#emph[Proof of Theorem 3.] For $n = 2 m$, the Fourier coefficient of $\( - 1 \)^(x dot.op y)$ at
the pair $\( s \, t \) in { 0 \, 1 }^m times { 0 \, 1 }^m$ is

$ 2^(- 2 m) sum_(x \, y) \( - 1 \)^(x dot.op y + s dot.op x + t dot.op y) = 2^(- m) \( - 1 \)^(s dot.op t) . $

Only $y=s$ survives the sum over $x$, so the function is bent. Lemma 11, the identity $1-sqrt(1-gamma)=gamma\/(1+sqrt(1-gamma))$, and parallel interrogation give (3). $square.stroked.tiny$

The following limits are along even input lengths.

#strong[Corollary 12.]

(i) For every fixed $0 < epsilon < \( 1 - 1 \/ sqrt(2) \) \/ 2$,

$ Q_epsilon^(upright(n a)) \( "IP"_n \) = n \/ 2 + Theta_epsilon \( sqrt(n) \) . $

(ii) If $L_n = ln \( 1 \/ epsilon_n \) arrow.r oo$ and $L_n = o \( n \)$, then

#numbered(20)[
$ Q_(epsilon_n)^(upright(n a)) \( "IP"_n \) = n / 2 + (1 / sqrt(2) + o \( 1 \)) sqrt(n L_n) . $
]

(iii) If $L_n = a n + o \( n \)$ with $a > 0$, then

#numbered(21)[
$ lim_(n arrow.r oo \, med n thin upright(e v e n)) frac(Q_(epsilon_n)^(upright(n a)) \( "IP"_n \), n) = r \( a \) . $
]

#emph[Proof.] At $q = floor.l n \/ 2 + c sqrt(n) floor.r$, (19) tends to
$\( 1 - sqrt(Phi \( 2 c \)) \) \/ 2$, which approaches $\( 1 - 1 \/ sqrt(2) \) \/ 2$ as
$c arrow.b 0$. This gives the lower bound in (i); the upper bound follows from Section 3.2.

For (ii) and (iii), apply the threshold lemma along even $n$ with $D=e_q^(upright(n a))("IP"_n)$.
Equation (3) gives $(u,v)=(1,1)$, so the two bounds coincide in each regime. $square.stroked.tiny$

The bounds for the maximum nonadaptive query complexity hold along all input lengths. For odd
$n$, ignore the last bit and compute $"IP"_(n-1)$. Fixing the ignored bit to zero simulates any
queries to it by dummy queries, so the extended and original functions have the same complexity
at error $epsilon_n$. Replacing $n$ by $n-1$ shifts the center by $1\/2$, changes
$sqrt(n L_n)$ by a factor tending to one, and preserves the limit of $L_n\/n$. The upper
bounds from oracle interrogation apply directly.

= 7. Exact errors with one fewer than $n$ queries
<exact-errors-with-one-fewer-than-n-queries>
Throughout this section $n gt.eq 1$ and $N=2^n$.

== 7.1. A binary measurement on the regular simplex
<a-binary-measurement-on-the-regular-simplex>
#strong[Proposition 13 (a universal parallel-query upper bound).] Suppose $f$ takes the value
$0$ on $a$ inputs and $1$ on $b$ inputs, where $a + b = N$ and $a \, b > 0$. Then

#numbered(22)[
$ e_(n - 1)^(upright(n a)) \( f \) lt.eq frac(a b, \( N - 1 \) \( a^2 + b^2 \)) lt.eq frac(1, 2 \( N - 1 \)) . $
]

Constant functions have error zero without queries.

#emph[Proof.] The parallel interrogation algorithm of Section 3.2, at $q = n - 1$, produces the
states

$ \| psi_x ⟩ = 1 / sqrt(N - 1) sum_(S subset.neq \[ n \]) chi_S \( x \) \| S ⟩ . $

Set $\| phi.alt_x ⟩ = chi_(\[ n \]) \( x \) \| psi_x ⟩$. These differ from the
actual states only by input-dependent global phases, which do not affect measurement
probabilities. By orthogonality of the full family of characters,

#numbered(23)[
$ ⟨ phi.alt_x \| phi.alt_y ⟩ = cases(delim: "{", 1 \, & x = y \,, - 1 \/ \( N - 1 \) \, & x eq.not y \,) #h(2em) sum_x \| phi.alt_x ⟩ = 0 . $
]

Let $A = f^(- 1) \( 0 \)$ and $B = f^(- 1) \( 1 \)$. Write $U_A$ for the span of all differences
$\| phi.alt_x ⟩ - \| phi.alt_(x') ⟩$ with $x \, x' in A$, and define $U_B$
analogously. The inner product of a difference from $A$ with a difference from $B$ vanishes by
(23). Define $s = sum_(x in A) \| phi.alt_x ⟩ = - sum_(y in B) \| phi.alt_y ⟩$.
Equation (23) gives

#numbered(24)[
$ parallel s parallel^2 = frac(a b, N - 1) \, #h(2em) ⟨ s \| phi.alt_x ⟩ = cases(delim: "{", b \/ \( N - 1 \) \, & x in A \,, - a \/ \( N - 1 \) \, & x in B .) $
]

Thus $s$ is orthogonal to both difference spaces. For $x in A$, subtract its class mean $s\/a$ from $\|phi.alt_x⟩$ to get an average of within-class differences in $U_A$; similarly on $B$ with mean $-s\/b$. The squared projections onto the common line are

#numbered(25)[
$ c_A = frac(b, a \( N - 1 \)) \, #h(2em) c_B = frac(a, b \( N - 1 \)) . $
]

Use $G=P_(U_A)+t P_s$ for output zero, where the projections are onto $U_A$ and the common line, respectively and $t=c_A\/(c_A+c_B)$. These orthogonal summands give a valid effect. The errors $(1-t)c_A$ on $A$ and $t c_B$ on $B$ both equal $c_A c_B\/(c_A+c_B)$, giving (22) by (25) and $2a b lt.eq a^2+b^2$. $square.stroked.tiny$

== 7.2. The unrestricted worst-case error
<the-unrestricted-worst-case-error>
#strong[Theorem 14 (optimal worst-case error with $n - 1$ queries).] For every $n gt.eq 1$,

#numbered(26)[
$ E \( n \, n - 1 \) = frac(1, 1 + \( 2^n - 1 \)^2) . $
]

More precisely, if one of the two level sets of $f$ is a singleton, then
$e_(n - 1) \( f \) = e_(n - 1)^(upright(n a)) \( f \)$ equals the right-hand side of (26). All
other Boolean functions have $e_(n - 1) \( f \) = 0$.

#emph[Proof.] For the singleton indicator at $x_0$, the vector of accepting amplitudes $g(x)$ has no full-degree coefficient by Lemma 4. Thus $sum_x chi_(\[n\])(x)g(x)=0$. At worst-case error $e$, its norm is at least $sqrt(1-e)$ at $x_0$ and at most $sqrt(e)$ elsewhere. Isolating $g(x_0)$ and applying the triangle inequality gives

#numbered(27)[
$ sqrt(1 - e) lt.eq \( N - 1 \) sqrt(e) \, #h(2em) e gt.eq frac(1, 1 + \( N - 1 \)^2) . $
]

Proposition 13 attains (27) for a singleton and its complement. By \[AGZ15, Theorem 6\],
the functions requiring $n$ exact queries are precisely those obtained from AND by negating
or permuting inputs and possibly negating the output. These are exactly the singleton
indicators and their complements. For $n=1,2$ this also follows directly: the other functions
are constant, literals, parity or its complement, as applicable. $square.stroked.tiny$

Since $gamma \( n \, n - 1 \) = 1 \/ N$, (26) yields

#numbered(28)[
$ frac(E \( n \, n - 1 \), gamma \( n \, n - 1 \)^2) arrow.r 1 \, #h(2em) frac(E \( n \, n - 1 \), gamma \( n \, n - 1 \)) arrow.r 0 . $
]

Thus no positive multiple of $gamma$ lower-bounds the error uniformly in $q$. Moreover,

for $0 lt.eq epsilon < 1 \/ 2$,

#numbered(29)[
$ M \( n \, epsilon \) = n quad arrow.l.r.double quad epsilon < frac(1, 1 + \( 2^n - 1 \)^2) . $
]

The strict inequality is necessary: at equality the singleton measurement in Proposition 13
attains the allowed error using $n - 1$ queries, and the other functions have exact algorithms
with that budget.

== 7.3. Optimal nonadaptive error for bent functions
<an-exact-endpoint-for-bent-functions-with-parallel-queries>
#strong[Theorem 15 (exact bent-function error).] If $n$ is even, $n gt.eq 2$, and $f$ is bent,
then

#numbered(30)[
$ e_(n - 1)^(upright(n a)) \( f \) = frac(1, 2 \( 2^n + 1 \)) . $
]

#emph[Proof.] Let $A = f^(- 1) \( 0 \)$, $B = f^(- 1) \( 1 \)$, $a = \| A \|$, $b = \| B \|$,
and $F = \( - 1 \)^f$. Both sets are nonempty, and the bent property at the empty frequency
implies $\| a - b \| = sqrt(N)$. Thus

#numbered(31)[
$ a^2 + b^2 = frac(N \( N + 1 \), 2) \, #h(2em) a b = frac(N \( N - 1 \), 4) . $
]

For an arbitrary parallel algorithm with at most $n - 1$ queries, write its post-query states as
in (18), padding the query budget if necessary. Put

$ w = sum_(x in A) chi_(\[ n \]) \( x \) \| psi_x ⟩ . $

Because $S eq.not \[ n \]$ for every frequency appearing in (18), character orthogonality gives
$sum_(x in X) chi_(\[ n \]) \( x \) \| psi_x ⟩ = 0$. Hence
$w = - sum_(y in B) chi_(\[ n \]) \( y \) \| psi_y ⟩$. Expanding $w$ in the mutually
orthogonal vectors $v_S$ of (18) yields

$ w = sum_(S subset.neq \[ n \]) (sum_(x in A) chi_(S triangle.stroked.t \[ n \]) \( x \)) v_S . $

For every such $S$, the frequency $T = S triangle.stroked.t \[ n \]$ is nonempty. Using
$upright(bold(1))_A = \( 1 + F \) \/ 2$, its coefficient in parentheses is
$\( N \/ 2 \) hat(F) \( T \)$, of modulus $sqrt(N) \/ 2$. Consequently

#numbered(32)[
$ parallel w parallel^2 = N / 4 sum_S parallel v_S parallel^2 = N / 4 . $
]

Let $G$ be the algorithm\'s measurement effect for output $0$. If its worst-case error is $e$,
then $parallel G^(1 \/ 2) \| psi_y ⟩ parallel lt.eq sqrt(e)$ on $B$ and
$parallel \( I - G \)^(1 \/ 2) \| psi_x ⟩ parallel lt.eq sqrt(e)$ on $A$. Applying the
triangle inequality to the two expressions for $w$ gives

$ parallel G^(1 \/ 2) w parallel lt.eq b sqrt(e) \, #h(2em) parallel \( I - G \)^(1 \/ 2) w parallel lt.eq a sqrt(e) . $

Since $G + \( I - G \) = I$, the sum of the squares on the left equals $parallel w parallel^2$.
Combining with (31) and (32) gives
$e gt.eq N \/ \[ 4 \( a^2 + b^2 \) \] = 1 \/ \[ 2 \( N + 1 \) \]$. Finally, Proposition 13 and
(31) give an algorithm attaining exactly that error. $square.stroked.tiny$

== 7.4. Separation between the optimal worst-case errors
<separation-between-the-optimal-worst-case-errors>
Define $E^(upright(n a)) \( n \, q \) = max_f e_q^(upright(n a)) \( f \)$. For every even
$n gt.eq 2$ we have, by Theorem 15 applied to $"IP"_n$ and Proposition 13 applied to arbitrary
functions,

#numbered(33)[
$ frac(1, 2 \( 2^n + 1 \)) lt.eq E^(upright(n a)) \( n \, n - 1 \) lt.eq frac(1, 2 \( 2^n - 1 \)) . $
]

It follows that, as $n$ tends to infinity through even integers,

#numbered(34)[
$ E^(upright(n a)) \( n \, n - 1 \) tilde.op 2^(- n) / 2 \, #h(2em) E \( n \, n - 1 \) tilde.op 4^(- n) \, #h(2em) frac(E^(upright(n a)) \( n \, n - 1 \), E \( n \, n - 1 \)) tilde.op 2^(n - 1) . $
]

This compares the maxima over functions at a common fixed query budget, rather than asserting a
finite error ratio for the same function. The explicit function $"IP"_n$ itself also
distinguishes the two models: for every even $n gt.eq 4$ it has neither a singleton nor a
level set of size $2^n - 1$, by (31), so $e_(n - 1) \( "IP"_n \) = 0$ by \[AGZ15\], whereas its
parallel-query error is strictly positive by (30). Neither comparison is a separation of query
counts at the usual constant error $1 \/ 3$.

= 8. Worst-case error of the sum-of-squares relaxation
<the-worst-case-sum-of-squares-relaxation>
We express the maximum approximation error in terms of the dual cone of sums of squares. A vector balancing theorem bounds the negative part of every vector in this cone.

== 8.1. Dual characterization
<dual-characterization>
Let $cal(C)_q subset.eq bb(R)^X$ be the cone of functions expressible as a finite sum
$sum_j \| g_j \|^2$, with $g_j in cal(V)_q$. Define its dual cone with respect to the
unnormalized real inner product by

$ cal(C)_q^(\*) = {lambda in bb(R)^X : sum_x lambda \( x \) p \( x \) gt.eq 0 upright(" for all ") p in cal(C)_q} . $

Testing rank-one squares gives the equivalent condition $P_q "diag"(lambda) P_q succ.curly.eq 0$.
The cone is closed: its elements are precisely the diagonals of positive semidefinite
$K=P_q K P_q$, by rank-one decomposition. For convergent diagonals the traces are bounded,
hence so are the matrices. A convergent subsequence gives a representing matrix for the limit.

For a Boolean function $f$ define

$ e_q^(upright(S O S)) \( f \) = inf_(p \, thin 1 - p in cal(C)_q) max_(x in X) \| p \( x \) - f \( x \) \| \, #h(2em) E_(upright(S O S)) \( n \, q \) = max_f e_q^(upright(S O S)) \( f \) . $

Such $p$ takes values in $\[ 0 \, 1 \]$. The relaxation is nonempty because $p = 1 \/ 2$ is
feasible. Lemma 4 applied to both output effects gives
$e_q^(upright(S O S)) \( f \) lt.eq e_q \( f \)$; we do not assume the reverse inequality.

#strong[Theorem 16 (dual characterization of the worst-case error).] For $0 lt.eq q lt.eq n$,

#numbered(35)[
$ E_(upright(S O S)) \( n \, q \) = max_(lambda in cal(C)_q^(\*) \\ { 0 }) frac(parallel lambda_(-) parallel_1, parallel lambda parallel_1) \, #h(2em) lambda_(-) \( x \) = max { - lambda \( x \) \, 0 } . $
]

#emph[Proof.] Normalize $parallel lambda parallel_1=1$ and let $L$ be its total negative mass.
The normalized dual is compact and contains the coordinate vectors. Since $1 in cal(C)_q$,
$1-2L gt.eq 0$. Write $d=max L$. For the indicator of the negative coordinates, a feasible
approximation $p$ of error $e$ satisfies
$0 lt.eq ⟨lambda,p⟩ lt.eq e(1-L)-(1-e)L=e-L$. Thus the worst-case error is at least $d$.

Conversely every vector with entries in $[d,1-d]$ has inner product at least
$d(1-L)-(1-d)L=d-L gt.eq 0$ with every normalized dual vector. By the bipolar theorem it belongs
to the closed cone $cal(C)_q$. For any Boolean $f$, both $p=d+(1-2d)f$ and $1-p$ lie in
that box, and $p$ has error $d$. This proves (35) using both output constraints for the upper
bound and just one for the lower bound. $square.stroked.tiny$

At $q = n - 1$, the relaxation is tight in the worst case. For any input $x_0$, take the signed
vector $lambda \( x_0 \) = - 1 \/ \( N - 1 \)$ and $lambda \( x \) = 1$ elsewhere. Every
$g in cal(V)_(n - 1)$ satisfies $sum_x chi_(\[ n \]) \( x \) g \( x \) = 0$, so by
Cauchy--Schwarz,

$ \| g \( x_0 \) \|^2 lt.eq \( N - 1 \) sum_(x eq.not x_0) \| g \( x \) \|^2 . $

Hence $lambda in cal(C)_(n - 1)^(\*)$. Formula (35), together with $E_(upright(S O S)) lt.eq E$
and Theorem 14, gives

#numbered(36)[
$ E_(upright(S O S)) \( n \, n - 1 \) = E \( n \, n - 1 \) = frac(1, 1 + \( N - 1 \)^2) . $
]

== 8.2. An upper bound from the Gram--Schmidt Walk
<a-squared-tail-upper-bound-by-vector-balancing>
#strong[Theorem 17 (uniform error in the SOS relaxation).] For every $n gt.eq 1$ and
$0 lt.eq q lt.eq n$, writing $gamma = gamma \( n \, q \)$,

#numbered(37)[
$ gamma^2 / 32 lt.eq E_(upright(S O S)) \( n \, q \) lt.eq min {1 / 2 \, frac(gamma^2, gamma^2 + \( 1 - gamma \)^2)} . $
]

In particular, $gamma^2 \/ 32 lt.eq E_(upright(S O S)) \( n \, q \) lt.eq 2 gamma^2$. Both
inequalities are uniform in $n$ and $q$.

For the upper bound we use the following covariance bound for a random signing. Given finitely many real vectors $v_1 \, dots.h \, v_m in bb(R)^d$ with
$parallel v_i parallel_2 lt.eq 1$, there exists a random vector of signs
$sigma in { - 1 \, 1 }^m$ such that, for $Y = sum_(i = 1)^m sigma_i v_i$,

#numbered(38)[
$ bb(E) Y = 0 \, #h(2em) bb(E) \[ Y Y^tack.b \] prec.curly.eq P_("span" \( v_1 \, dots.h \, v_m \)) prec.curly.eq I_d . $
]

This is the covariance estimate for the Gram–Schmidt Walk \[BDGL19; HSSZ24, supplement, Theorem 6.3\*, (S29)\], initialized at zero. Its martingale property gives zero mean \[HSSZ24, Lemma 6.1 and supplement, Section S3.3\]. The projection onto the span is defined even for dependent vectors.

#emph[Proof of Theorem 17.] Lemma 5 and the construction of (7), including its singleton case, give the lower bound using only the sum-of-squares constraint. Write $P=P_q$, $R=I-P$. For $gamma=0$ every nonnegative function is the square of its pointwise square root in $cal(V)_q$; otherwise $0<gamma<1$ since $P$ contains the constant character.

Take a nonzero dual vector $lambda$ with negative set $A$, and let $L_(+),L_(-)$ be its total positive and negative masses. If $A$ is empty the ratio in (35) is zero. Otherwise the coordinate vectors $R e_x\/sqrt(gamma)$ for $x in A$ have unit norm since $R^2=R$ and $R_(x,x)=gamma$. Extend their random signing by zero off $A$ to obtain $z$. In (38) the signed sum is $R z\/sqrt(gamma)$ and the projection onto the vectors' span is bounded by $R$, giving

#numbered(39)[
$ bb(E) \[ R z z^tack.b R \] prec.curly.eq gamma R . $
]

Taking the diagonal entry at any coordinate $x$ gives

#numbered(40)[
$ bb(E) \[ \| \( R z \)_x \|^2 \] lt.eq gamma R_(x \, x) = gamma^2 . $
]

Set $g=P z=z-R z in cal(V)_q$. Off $A$, (40) gives $bb(E)\|g_x\|^2 lt.eq gamma^2$. On $A$, $\|z_x\|=1$ and the reverse triangle inequality in $L^2$ gives $parallel g_x parallel_(L^2) gt.eq 1-parallel (R z)_x parallel_(L^2) gt.eq 1-gamma$, hence

#numbered(41)[
$ bb(E) \| g_x \|^2 gt.eq \( 1 - gamma \)^2 #h(2em) \( x in A \) . $
]

Dual feasibility gives $0 lt.eq bb(E) sum_x lambda(x)\|g_x\|^2 lt.eq gamma^2 L_(+) -(1-gamma)^2 L_(-)$ by (40)–(41). Substituting $L_(+)=parallel lambda parallel_1-L_(-)$ gives

#numbered(42)[
$ frac(parallel lambda_(-) parallel_1, parallel lambda parallel_1) lt.eq frac(gamma^2, gamma^2 + \( 1 - gamma \)^2) . $
]

This applies to every nonzero dual vector, with no restriction on the magnitudes of its positive
and negative entries. Maximizing in (35) proves the stated upper bound; the independent upper
bound $1 \/ 2$ follows either from (35) or from the feasible choice $p = 1 \/ 2$. Finally,
$gamma^2 + \( 1 - gamma \)^2 gt.eq 1 \/ 2$, giving $E_(upright(S O S)) lt.eq 2 gamma^2$.
$square.stroked.tiny$

At $q = n - 1$, $gamma = 1 \/ N$ and the rational upper bound in (37) equals
$1 \/ \[ 1 + \( N - 1 \)^2 \]$. Equation (36) therefore gives equality when $q = n - 1$.

More generally, put $eta=min {1\/2, gamma^2\/(gamma^2+(1-gamma)^2)}$.
By (42) and the box argument in Theorem 16, $eta+(1-2eta)f$ and its complement belong to
$cal(C)_q$ for every Boolean $f$.

The same bounds hold for any nonzero real orthogonal projection $P$ with constant diagonal
$1-gamma$, using its range in place of the Fourier space. Indeed $P\/(1-gamma)$ represents
the constant diagonal $1$, so the closure and duality proofs apply; (7) and (38) only use
the projection identities and the common diagonal.

== 8.3. Asymptotic thresholds of the relaxation
<asymptotic-thresholds-of-the-relaxation>
For $0 < epsilon < 1 \/ 2$, define

$ M_(upright(S O S)) \( n \, epsilon \) = max_f min { q in { 0 \, dots.h \, n } : e_q^(upright(S O S)) \( f \) lt.eq epsilon } . $

Feasible probabilities form a compact set, the cones increase with $q$, and full degree
allows every Boolean function. Thus the threshold is the least $q$ with
$E_(upright(S O S))(n,q) lt.eq epsilon$. The uniform bound (1) also holds for this threshold:
both lower bounds in Sections 3 and 4 use only sums of squares, and oracle interrogation gives
the upper bound.

#strong[Corollary 18 (query thresholds for the SOS relaxation as the error tends to zero).] Let
$0 < epsilon_n < 1 \/ 2$ and set $L_n = ln \( 1 \/ epsilon_n \)$.

(i) If $L_n arrow.r oo$ and $L_n = o \( n \)$, then

#numbered(43)[
$ M_(upright(S O S)) \( n \, epsilon_n \) = n / 2 + (1 / 2 + o \( 1 \)) sqrt(n L_n) . $
]

(ii) If $L_n = a n + o \( n \)$ for a fixed $a > 0$, then, with $r$ defined in Section 5.2,

#numbered(44)[
$ lim_(n arrow.r oo) frac(M_(upright(S O S)) \( n \, epsilon_n \), n) = r \( a \/ 2 \) . $
]

#emph[Proof.] For every $q < n$, $gamma \( n \, q \) > 0$, and (37) gives

#numbered(45)[
$ 2 ln gamma \( n \, q \) - ln 32 lt.eq ln E_(upright(S O S)) \( n \, q \) lt.eq 2 ln gamma \( n \, q \) + ln 2 . $
]

Equation (45) supplies $(u,v)=(2,2)$ in the threshold lemma of Section 5.2. Its two intervals
reduce to the singletons $1\/2$ and $r(a\/2)$, proving (43) and (44). $square.stroked.tiny$

Equations (16), (20), and (43) give the following comparison in the moderate-deviation regime.
The coefficients refer to the excess above $n \/ 2$, divided by $sqrt(n L_n)$, in the maximum
over Boolean functions.

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Model], [Leading coefficient],),
    table.hline(),
    [Degree-based SOS relaxation], [$1 \/ 2$ (limit)],
    [Unrestricted quantum queries], [$liminf gt.eq 1 \/ 2$, $limsup lt.eq 1 \/ sqrt(2)$],
    [Parallel quantum queries], [$1 \/ sqrt(2)$ (limit)],
  )]
  , kind: table
  )

For each $c>1\/2$ and $q=floor.l n\/2+c sqrt(n L_n) floor.r$, (43) makes the two
sum-of-squares constraints feasible for every Boolean function at the required error for all
large $n$. An unrestricted lower bound with coefficient greater than $1\/2$ must therefore
use additional constraints on quantum algorithms.

= 9. Discussion
<discussion>
Does some total Boolean function require $n \/ 2 + Omega \( sqrt(n) \)$ queries at error
$1 \/ 3$? Repeating a bounded-error algorithm changes the leading query count, so standard
amplification does not resolve this additive question. It would also be of interest to give
an explicit family with polynomial-size circuits that attains the adaptive lower bound.

For unrestricted algorithms, the leading coefficient in (16) and the large-deviation rate
in (17) remain open. Theorem 14 rules out a lower bound proportional to $gamma$ uniformly
in $q$. Theorem 17 determines the error in the sum-of-squares relaxation, but an acceptance
probability feasible for that relaxation need not come with a quantum algorithm. In
particular, it remains open whether an unrestricted algorithm can attain the coefficient
$1 \/ 2$ in (16).

= References
<references>
#link("https://scottaaronson.blog/?p=1792")[\[Aar14\]]  Scott Aaronson. The NEW Ten Most Annoying Questions in Quantum Computing.
#emph[Shtetl-Optimized];, 13 May 2014, Question 5.

#link("https://doi.org/10.4230/LIPIcs.STACS.2013.446")[\[ABSW13\]]  Andris Ambainis, Artūrs Bačkurs, Juris Smotrovs, and Ronald de Wolf. Optimal quantum
query bounds for almost all Boolean functions. In #emph[30th International Symposium on
Theoretical Aspects of Computer Science (STACS 2013)];, LIPIcs 20, pp. 446--453, 2013.

#link("https://arxiv.org/abs/1404.1684v3")[\[AGZ15\]]  Andris Ambainis, Jozef Gruska, and Shenggen Zheng. Exact quantum algorithms have
advantage for almost all Boolean functions. #emph[Quantum Information and Computation];,
15(5--6):435--452, 2015.

#link("https://doi.org/10.1145/502090.502097")[\[BBCMW01\]]  Robert Beals, Harry Buhrman, Richard Cleve, Michele Mosca, and Ronald de Wolf.
Quantum lower bounds by polynomials. #emph[Journal of the ACM];, 48(4):778--797, 2001.

#link("https://doi.org/10.4086/toc.2019.v015a021")[\[BDGL19\]]  Nikhil Bansal, Daniel Dadush, Shashwat Garg, and Shachar Lovett. The Gram--Schmidt
Walk: A cure for the Banaszczyk blues. #emph[Theory of Computing];, 15(21):1--27, 2019.

#link("https://doi.org/10.1007/BF02772174")[\[BT87\]]  Jean Bourgain and Lior Tzafriri. Invertibility of \'large\' submatrices with
applications to the geometry of Banach spaces and harmonic analysis. #emph[Israel Journal of
Mathematics];, 57:137--224, 1987.

\[DHLLMSW26\] Yuan Deng, Zihan Hao, Honghao Lin, Qipeng Liu, Vahab Mirrokni, Jianan Shao, and
David P. Woodruff. Beyond the $n \/ 2$ threshold: Quantum query complexity for computing Hamming
weight and symmetric functions. Preprint #link("https://arxiv.org/abs/2611.09809v1")[arXiv:2611.09809v1].

#link("https://doi.org/10.1103/PhysRevLett.81.5442")[\[FGGS98\]]  Edward Farhi, Jeffrey Goldstone, Sam Gutmann, and Michael Sipser. Limit on the speed
of quantum computation in determining parity. #emph[Physical Review Letters];, 81:5442--5444, 1998.

#link("https://doi.org/10.1103/PhysRevA.60.4331")[\[FGGS99\]]  Edward Farhi, Jeffrey Goldstone, Sam Gutmann, and Michael Sipser. Bound on the number
of functions that can be distinguished with $k$ quantum queries. #emph[Physical Review A];,
60:4331--4333, 1999.

#link("https://arxiv.org/html/1911.03071v8")[\[HSSZ24\]]  Christopher Harshaw, Fredrik Sävje, Daniel A. Spielman, and Peng Zhang. Balancing
covariates in randomized experiments with the Gram--Schmidt Walk design. #emph[Journal of the
American Statistical Association];, 119(548):2934--2946, 2024.

#link("https://doi.org/10.1007/s00453-013-9826-8")[\[MJM15\]]  Ashley Montanaro, Richard Jozsa, and Graeme Mitchison. On exact quantum query
complexity. #emph[Algorithmica];, 71(4):775--796, 2015.

#link("https://doi.org/10.1016/j.ipl.2010.09.009")[\[Mon10\]]  Ashley Montanaro. Nonadaptive quantum query complexity. #emph[Information Processing
Letters];, 110(24):1110--1113, 2010.

#link("https://doi.org/10.4007/annals.2015.182.1.8")[\[MSS15\]]  Adam W. Marcus, Daniel A. Spielman, and Nikhil Srivastava. Interlacing families II:
Mixed characteristic polynomials and the Kadison--Singer problem. #emph[Annals of Mathematics];,
182(1):327--350, 2015.

#link("https://doi.org/10.1016/0097-3165%2876%2990024-8")[\[Rot76\]]  Oscar S. Rothaus. On \"bent\" functions. #emph[Journal of Combinatorial Theory, Series
A];, 20(3):300--305, 1976.

#link("https://doi.org/10.1007/s11856-011-0194-2")[\[SS12\]]  Daniel A. Spielman and Nikhil Srivastava. An elementary proof of the restricted
invertibility theorem. #emph[Israel Journal of Mathematics];, 190:83--91, 2012.

#link("https://doi.org/10.1109/SFCS.1998.743486")[\[vD98\]]  Wim van Dam. Quantum oracle interrogation: Getting all information for almost half the
price. In #emph[39th Annual Symposium on Foundations of Computer Science (FOCS 1998)];, pp.
362--367, 1998.
