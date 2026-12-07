#show: paper.with(
  title: "Graph Probing: A Constant-Factor Approximation and Tight Adaptivity Gaps",
  abstract: "In Graph Probing, vertices are independently active and probing an edge reveals whether either endpoint is active. The goal is to find k active edges using as few probes as possible in expectation. If fewer than k edges are active, every edge must be probed. We give a polynomial-time (4 − 1/k)-approximation for graphs. For hypergraphs the approximation ratio is linear in the maximum edge size. When the observed active edges must span a matroid of rank k, we obtain a logarithmic approximation in k, with matching logarithmic hardness in the worst case. For graphs and hypergraphs with at most n vertices, the worst-case ratio of the optimal fixed-order cost to the optimal adaptive cost is asymptotic to n/ln n. For graphs with at most m edges this ratio has order √(m/log* m), even when restricted to trees with identically distributed vertex states.",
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
Graph Probing asks for $k$ observed positive edges when vertex states are independent and an edge is positive if either endpoint is active. Ghuge, Moondra and Singh \[GMS26, Theorems 3–4 and Lemma 1\] gave $O(log k)$ and $O(rho^2 log k)$ approximations for graphs and rank-$rho$ hypergraphs, respectively, and an $Omega(sqrt(n)\/log n)$ graph adaptivity gap. We retain their exploration routine and change how roots are chosen. Sections 3–5 treat approximation and hardness, and Sections 6–7 determine the worst-case gaps under vertex and edge budgets.

Our charging arguments draw on submodular set cover \[Wol82\] and stochastic submodular
cover \[GK11, DHK16, HKP21\]. A positive edge can raise the conditional probability of an
adjacent edge, so adaptive diminishing returns need not hold. We use the graph stopping rule
of \[GMS26\], including infeasible realizations. Their general one-sided certification model
assumes feasibility, and their nonadaptive bounds under arbitrary correlations use a different
benchmark. Bayesian Probing \[GMZ26\] reveals both endpoint states and maximizes reward under
a budget.

= 2. Model and preliminaries
<model-and-preliminaries>
Each labelled test $e in E$ has a known incidence set $S_e subset.eq V$. Write $n=\|V\|$, $m=\|E\| gt.eq 1$, $rho=max(1,max_e \|S_e\|)$ and $I(v)=\{e:v in S_e\}$. Independent Bernoulli variables $Y_v$ have known parameters $p_v$ (binary-encoded rationals for algorithmic results). A unit-cost probe reveals $X_e=or.big_(v in S_e)Y_v$, with empty OR equal to zero. Put $X^(+)=\{e:X_e=1\}$. Distinct labels may have identical incidence sets.

Fix a normalized monotone submodular $f:2^E arrow.r {0,1,dots.h,k}$ with $f(E)=k gt.eq 1$.
Let $F$ consist of the tests probed and found positive. A policy stops when $f(F)=k$ or all
tests have been probed. Thus on $Q={f(X^(+))=k}$ it reaches the target, and on $Q^c$ it makes
$m$ probes, even if it can infer infeasibility earlier.

For the #emph[cardinality objective], $f \( F \) = min \( k \, \| F \| \)$, where
$1 lt.eq k lt.eq m$. In Graph Probing, the tests are the edges of a simple undirected graph.
Hypergraph Probing allows arbitrary incidence sets. For the #emph[matroid rank objective],
a rank oracle specifies a matroid of rank $k$ on $E$. The target is reached when the observed
positive tests contain a basis.

Write $A$ and $N$ for the least expected costs of adaptive and fixed-order policies. Finite histories admit a deterministic optimum by averaging, and a final scan extends any policy beyond its support. For cardinality or matroid rank, the optimum when all states are known in advance is

#numbered(1)[
$ B = k Pr \( Q \) + m Pr \( Q^c \) . $
]

Indeed, an informed policy probes a basis or $k$ positive tests on $Q$ and all $m$ tests otherwise. Thus $k lt.eq B lt.eq A lt.eq N lt.eq m$.

#strong[First incidence.] For a policy $pi$, let $T_v^pi$ be the event that the policy probes at least one test in
$I \( v \)$. Fix the other states and the random seed. The two runs with different $Y_v$ agree until a first incident probe, so $T_v^pi$ is independent of $Y_v$.

We will use two choices of weights on vertices with $p_v > 0$:

#numbered(2)[
$ w_v^(upright(u)) = 1 / p_v \, #h(2em) w_v^(upright(o)) = frac(1 - p_v, p_v) . $
]

The superscripts refer to inverse probabilities and odds of inactivity, respectively. If
$J_pi = { v : Y_v = 1 \, med T_v^pi }$, then the first-incidence property gives

#numbered(3)[
$ bb(E) sum_(v in J_pi) w_v^(upright(u)) & = sum_(v : p_v > 0) Pr \( T_v^pi \) lt.eq rho thin bb(E) C_pi \,\
bb(E) sum_(v in J_pi) w_v^(upright(o)) & = bb(E) sum_(v : p_v > 0) \( 1 - Y_v \) upright(bold(1))_(T_v^pi) . $
]

Here $C_pi$ counts probes, each incident to at most $rho$ vertices. On $Q$ the incident sets of $J_pi$ cover the observed positives, hence attain utility $k$.

Suppose an exploration selects $v$ as a root only before its first incident probe and immediately probes an incident test. Its selection event $U_v$ is then also independent of $Y_v$, and

#numbered(4)[
$ bb(E) \[ \( 1 - Y_v \) upright(bold(1))_(U_v) upright(bold(1))_Q \] lt.eq bb(E) \[ w_v^(upright(o)) Y_v upright(bold(1))_(U_v) upright(bold(1))_Q \] . $
]

Indeed, given $Y_(-v)$ and the seed, $U_v$ is fixed, $Q$ is increasing, and both expectations have the factor $1-p_v$.

#strong[Preprocessing.] Delete isolated and zero-probability vertices, retaining all tests. Merge vertices with identical incident tests by taking their OR, of probability $1-(1-p_u)(1-p_v)$. This preserves the joint test law and cannot increase $rho$. Of the $n'$ surviving vertices at most $m$ have degree one. Counting incidences gives

#numbered(5)[
$ 2 n' lt.eq rho m + m \, #h(2em) n' lt.eq frac(rho + 1, 2) m . $
]

We use this preprocessing for the approximation algorithms. For adaptivity-gap statements we
retain the original $n$ and $m$ as size parameters.

= 3. An approximation algorithm for Hypergraph Probing
<adaptive-approximation-for-cardinality-certification>
#strong[Theorem 1.] For $rho gt.eq 2$, there is a polynomial-time adaptive policy for Hypergraph
Probing with expected cost at most

#numbered(6)[
$ (3 rho - 2 - frac(rho - 1, k)) A . $
]

In particular, for Graph Probing the approximation ratio is $4 - 1 \/ k$. For incidence rank
one, the same method gives ratio at most $3 - 1 \/ k$.

== 3.1. Exploration
<exploration>
For a general utility $f$, a test is #emph[useful] at $F$ if
$f \( F union { e } \) > f \( F \)$. A useless test cannot become useful as $F$ grows, by
submodularity. For the cardinality objective, every unprobed test is useful until the quota is
reached.

Call a variable #emph[untouched] until its first incident probe. Fix an order for breaking
ties and for scanning incident tests. The queue and the processed set implement the following
exploration.

```
Explore(v):
    put v in the queue
    while the queue is nonempty and f(F) < k:
        remove u from the queue
        if u is already processed: continue
        mark u processed
        while f(F) < k and u has an unprobed useful incident test e:
            probe e
            if X_e = 0:
                mark every variable in S_e processed (known inactive)
                break
            else:
                add e to F
                enqueue every not-yet-processed variable in S_e
```

Processing a variable does not reveal its state. Once the queue is empty, choose a root from untouched
variables with positive marginal utility

#numbered(7)[
$ a_v \( F \) = f \( F union I \( v \) \) - f \( F \) . $
]

If no eligible root remains, scan the remaining tests. Every touched active vertex in a completed exploration was processed, since a negative probe could never mark it inactive. Its remaining incident tests have zero marginal, also jointly and at all later steps by submodularity. If all untouched active vertices also have zero marginal, the target is infeasible. Conversely a positive marginal guarantees a useful first probe, as required in (4).

Write $R,R_0$ for the numbers of roots and inactive roots, and $P$ for the positive exploration probes. A processed vertex incurs at most one negative probe. Such a vertex is either an inactive root or one of at most $rho-1$ other vertices enqueued by a positive probe. Adding the $P$ positive probes bounds exploration cost by

#numbered(8)[
$ R_0 + rho P lt.eq R + rho P . $
]

On $Q$, both the cardinality and matroid rank objectives give $P = k$, and the final scan is unnecessary.
On $Q^c$ the total cost is exactly $m$, including any scan.

== 3.2. A global dual rule for choosing roots
<a-global-dual-rule-for-choosing-roots>
Apply the compression of Section 2 and use odds weights $w_v = w_v^(upright(o))$. For
the cardinality objective, the marginal coefficient in (7) is

$ a_v \( F \) = min { k - \| F \| \, med \| I \( v \) \\ F \| } . $

Maintain nonnegative slacks $s_v$, initially $s_v = w_v$. At each root-selection step with
positive set $F_t$ and residual quota $r_t = k - \| F_t \| > 0$, let $D_t$ be the set of
untouched variables with $a_v \( F_t \) > 0$. If it is empty, scan the remaining tests as
specified above. Otherwise choose a root $v_t in D_t$ minimizing $s_v \/ a_v \( F_t \)$, set

#numbered(9)[
$ z_t = frac(s_(v_t), a_(v_t) \( F_t \)) \, #h(2em) s_v arrow.l s_v - z_t a_v \( F_t \) quad \( v in D_t \) \, $
]

and run `Explore` on $v_t$, carrying forward all slacks, including zeros.

#strong[Lemma 2 (deterministic comparison).] On any feasible realization, let $J$ be a set of
active variables for which $\| union.big_(v in J) I \( v \) \| gt.eq k$. If $S$ denotes the
active roots selected by the rule (9), then

#numbered(10)[
$ sum_(v in S) w_v lt.eq (2 - 1 / k) sum_(v in J) w_v . $
]

#emph[Proof.] The proof works with arbitrary nonnegative weights in (9). Every active variable
satisfies the dual constraint

#numbered(11)[
$ sum_t a_v \( F_t \) z_t lt.eq w_v . $
]

Every positive coefficient of an active vertex is charged while it is untouched, because after exploration its marginal vanishes. The update preserves nonnegative slack and exhausts it for selected roots, giving equality in (11) there. The sets of $J$ cover at least $r_t$ tests outside $F_t$, so even after individual truncation $sum_(v in J)a_v(F_t) gt.eq r_t$.

Multiplication by $z_t$ and summation, followed by (11), yields

#numbered(12)[
$ sum_t r_t z_t lt.eq sum_(v in J) w_v . $
]

Distinct active roots have disjoint incident sets: a nonterminal active root probes all its incident tests, touching every vertex sharing one. At step $t$ earlier active roots have zero marginal. The nonterminal active roots from $t$ onward contribute disjoint positives outside $F_t$, at most $r_t-1$ in all before termination. The final root can add at most $r_t$ to the sum of truncated coefficients.

It follows that

#numbered(13)[
$ sum_(v in S) a_v \( F_t \) lt.eq 2 r_t - 1 lt.eq (2 - 1 / k) r_t . $
]

The last inequality uses $r_t lt.eq k$. Summing the equalities in (11) for selected active roots
and using (13) and (12) proves (10). $square.stroked.tiny$

== 3.3. Expected-cost analysis
<expected-cost-analysis>
Fix an optimal adaptive policy $pi^(\*)$ in the compressed instance. Write $C^(\*)$ for its
realized cost, $J^(\*) = J_(pi^(\*))$, and

$ L = sum_(v in J^(\*)) w_v^(upright(o)) \, #h(2em) W = sum_(v in S) w_v^(upright(o)) \, #h(2em) c = 2 - 1 \/ k . $

On $Q$, the set of positive tests observed by $pi^(\*)$ is covered by
$union.big_(v in J^(\*)) I \( v \)$. Lemma 2 therefore gives $W lt.eq c L$ on $Q$. Equation (4),
summed over the roots, gives

#numbered(14)[
$ bb(E) \[ R_0 upright(bold(1))_Q \] lt.eq bb(E) \[ W upright(bold(1))_Q \] lt.eq c thin bb(E) \[ L upright(bold(1))_Q \] lt.eq c thin bb(E) L . $
]

Let $I^(\*)$ be the number of distinct inactive
variables encountered by $pi^(\*)$. By (3), $bb(E) L = bb(E) I^(\*)$. Decompose the optimum as

$ A_(+) = bb(E) \[ C^(\*) upright(bold(1))_Q \] \, #h(2em) A_(-) = m Pr \( Q^c \) \, #h(2em) A = A_(+) + A_(-) \, #h(2em) s = k Pr \( Q \) . $

On $Q$, the optimal policy makes exactly $k$ positive probes. Each positive probe can encounter
at most $rho - 1$ inactive variables, and each negative probe at most $rho$. Thus
$I^(\*) lt.eq rho C^(\*) - k$ on $Q$. On $Q^c$ we use $I^(\*) lt.eq n'$. It follows that

#numbered(15)[
$ bb(E) I^(\*) lt.eq rho A_(+) - s + n' / m A_(-) . $
]

By (8), the cost $C$ of our policy on $Q$ is at most $R_0 + rho k$, and on $Q^c$ it is $m$.
Applying (14) and (15),

#numbered(16)[
$ bb(E) C & lt.eq c thin bb(E) I^(\*) + rho s + A_(-)\
 & lt.eq c rho A_(+) + \( rho - c \) s + (1 + c n' / m) A_(-) . $
]

For $rho gt.eq 2$, substitute $s lt.eq A_(+)$ since $rho-c gt.eq 0$. The coefficient of $A_(+)$ becomes $rho+c(rho-1)$, exceeding the bound $1+c(rho+1)\/2$ from (5) for the other coefficient by $rho-1+c(rho-3)\/2 gt.eq 0$ (use $c lt.eq 2$ at $rho=2$). For $rho=1$ discard the nonpositive $s$ term and use $n' lt.eq m$, obtaining $(1+c)A$. $square.stroked.tiny$

#strong[Running time.] There are at most $n'$ root selections. Scan all vertices to update slacks at each selection
and the incidence list of each new positive test to update counts. Exploration scans each
processed vertex's list once. With membership markers the total is
$O \( (n')^2 + m + sum_e \| S_e \| \)$ operations after grouping equal incidence lists.
Each slack update subtracts a multiple of the selected slack divided by an integer at most
$k$. For a reduced probability $p_v=u_v\/d_v$, the initial slack is $(d_v-u_v)\/u_v$.
A common denominator is therefore the product of the $u_v$ and one such divisor per selection.
It has polynomial bit length: within each merged class, multiplying the original inactivity
probabilities adds their bit lengths. Slacks lie between zero and their initial values,
so exact arithmetic takes polynomial time.

= 4. Matroid rank and submodular cover
<matroid-and-submodular-certification>
For a matroid objective let $d = max_v f \( I \( v \) \)$, and let $H_d = sum_(j = 1)^d 1 \/ j$
with $H_0 = 0$. One always has $d lt.eq k$.

#strong[Theorem 3.] There is an adaptive policy for the matroid rank objective, executable in
polynomial time with a rank oracle, whose expected cost is at most

#numbered(17)[
$ rho \( H_d + 1 \) A . $
]

More generally, for normalized monotone integer-valued submodular $f$ with $f \( E \) = k$ and
$beta = max_(e in E) f \( { e } \)$, there is a policy with approximation ratio
$rho \( H_d + beta \)$, using a value oracle for $f$.

#emph[Proof.] In Section 3.1 choose each root to minimize $lambda_t=w_v\/a_v(F_t)$ over eligible vertices, with $w_v=1\/p_v$. If $d=0$ the target is infeasible and exhaustive probing is optimal. Otherwise fix a feasible run of $T$ explorations. Eligibility shrinks and marginals decrease, hence $z_t=lambda_t-lambda_(t-1) gt.eq 0$ with $lambda_0=0$.

Let $W$ be the total weight of active roots. For an active root $v_t$, termination or exhaustion of its marginal gives $f(F_(t+1))=f(F_(t+1) union I(v_t)) gt.eq f(F_t union I(v_t))$. Its weight is therefore at most $lambda_t Delta_t$, where $Delta_t=f(F_(t+1))-f(F_t)$. Summing over active roots and using $f(F_(T+1))=k$ gives

#numbered(18)[
$ W lt.eq sum_(t = 1)^T lambda_t Delta_t = sum_(t = 1)^T z_t \( k - f \( F_t \) \) . $
]

For any active $v$, the integers $a_t=a_v(F_t)$ decrease from at most $d$ to zero. Whenever $a_t>0$, $v$ is untouched, hence $lambda_t a_t lt.eq w_v$. Summation by parts gives

#numbered(19)[
$ sum_(t = 1)^T z_t a_t & = sum_(t = 1)^T lambda_t \( a_t - a_(t + 1) \)\
 & lt.eq w_v sum_(t : a_t > 0) frac(a_t - a_(t + 1), a_t) lt.eq H_d w_v . $
]

For the last inequality, each term $\( a_t - a_(t + 1) \) \/ a_t$ is bounded by
$sum_(j = a_(t + 1) + 1)^(a_t) 1 \/ j$, and these intervals of integers are disjoint.

For the active variables $J^(\*)$ encountered by an optimal policy,
$f \( union.big_(v in J^(\*)) I \( v \) \) = k$. Monotonicity and submodularity therefore imply

$ k - f \( F_t \) lt.eq sum_(v in J^(\*)) a_v \( F_t \) . $

Combining (18) and (19) proves $W lt.eq H_d sum_(v in J^(\*)) w_v$ pointwise on $Q$. On $Q^c$,
the optimum probes all tests and thus meets every nonisolated variable; the selected active
roots form a subset of $J^(\*)$. Since $H_d gt.eq 1$, the same inequality holds on $Q^c$.

By first incidence, $bb(E) R = bb(E) W$, where $R$ is the number of selected roots. Applying (3)
to the optimum yields

#numbered(20)[
$ bb(E) R lt.eq H_d rho A . $
]

On $Q$ each useful positive probe adds one to matroid rank. Equations (1), (8) and (20) give $bb(E)C lt.eq H_d rho A+rho k Pr(Q)+m Pr(Q^c) lt.eq rho(H_d+1)A$. For general integer utility there are at most $k$ positive exploration probes, while any feasible policy needs at least $k\/beta$ probes by submodularity. Thus $k Pr(Q)+m Pr(Q^c) lt.eq beta A$, giving the claimed ratio. At most $n'$ root selections require marginal comparisons. Each usefulness check takes one oracle call, and a useless test may be skipped permanently. All counts and rational comparisons have polynomial complexity. $square.stroked.tiny$

= 5. Hardness for partition matroids
<hardness-for-partition-matroids>

#strong[Theorem 4.] For every fixed $epsilon.alt in \( 0 \, 1 \)$, it is NP-hard to approximate
the optimal expected cost for a partition matroid within
$\( 1 - epsilon.alt \) ln k$, where $k$ is the matroid rank, even when each test depends on a
single latent variable and all these variables have the same probability. Here approximation of
the optimal value means returning a number $V$ with
$A lt.eq V lt.eq \( 1 - epsilon.alt \) ln k thin A$. A polynomial-time algorithm producing an
efficiently executable policy with this approximation guarantee would imply
$upright(N P) = upright(R P)$.

#emph[Proof.] Take a Set Cover instance of $b$ nonempty sets $S_i$ covering $k$ elements, with optimum $tau$. Set $D=k+b+2$, $p=D^(-3)$ and $M=D^4$. Make $M$ independent Bernoulli($p$) copies of each set. Each copy has one test per element of its set, all revealing the same copy state. Partition tests by element with capacity one: full rank requires a positive test of each color. There are $m=M sum_i \|S_i\| lt.eq D^6$ tests. For the event $G$ that every set has an active copy,

#numbered(21)[
$ Pr \( G^c \) lt.eq b \( 1 - p \)^M lt.eq D e^(- D) = : delta . $
]

On $G$ a successful policy meets at least $tau$ distinct active copies. By first incidence, the expected number encountered equals $p$ times the expected number of distinct copies probed, at most $p A$ for the optimum. Thus

#numbered(22)[
$ p A gt.eq \( 1 - delta \) tau . $
]

Conversely search the copies of each set in a minimum cover with one representative test per copy. Each truncated geometric search costs at most $1\/p$ in expectation. On success use the active copies to probe the missing colors at cost at most $k$. A failed search requires a scan of cost at most $m$ and has probability at most $delta$. Stop whenever full rank is reached. Hence

#numbered(23)[
$ p A lt.eq tau + p k + p m delta . $
]

Since $tau lt.eq k lt.eq D$, $p k lt.eq D^(- 2)$, and $p m delta lt.eq D^4 e^(- D)$,
inequalities (22)--(23) give

#numbered(24)[
$ \| p A - tau \| lt.eq max { D^2 e^(- D) \, D^(- 2) + D^4 e^(- D) } = o \( 1 \) . $
]

For sufficiently large $k$, the Set Cover promise $tau lt.eq t$ versus $tau>(1-epsilon.alt\/2) ln k thin t$ is NP-hard \[DS14\]. Since $tau gt.eq 1$, the uniform additive error in (24) preserves the slack between this gap and the claimed approximation factor. Bounded $k$ admits subset dynamic programming.

For a policy approximation, sample a run and return the original sets of the active copies encountered if they cover the universe. In a yes instance the expected count of active copies is at most $(1-epsilon.alt) ln k thin (t+o(1))$. Markov's inequality at threshold $(1-epsilon.alt\/2) ln k thin t$ gives failure probability at most $(1-epsilon.alt)\/(1-epsilon.alt\/2)+o(1)$, plus $delta$ for infeasibility. No cover of that size exists in a no instance. Repetition and verification give one-sided error. Approximate the independent rational Bernoulli draws with enough random bits per draw that their total variation error is below half the constant success probability. This takes polynomial time and yields $upright(N P)=upright(R P)$. $square.stroked.tiny$

Giving each test a private inactive leaf realizes the same partition objective on a simple forest. At incidence rank one, Theorem 3 gives $H_k+1=ln k+O(1)$, matching the leading hardness factor.

= 6. The adaptivity gap as a function of the number of latent variables
<the-adaptivity-gap-as-a-function-of-the-number-of-latent-variables>
For the remainder of the paper we return to the cardinality objective. We write
$Gamma_(upright(G)) \( n \)$ for the supremum of $N \/ A$ over Graph Probing instances with at
most $n$ vertices, and $Gamma_(upright(H)) \( n \)$ for the analogous supremum over finite
hypergraph instances with at most $n$ vertices, without restricting the number of tests or the
incidence rank. We optimize over the probabilities and the quota as well. Isolated vertices can
be added without changing a policy\'s cost. The supremum over hypergraphs includes the supremum
over graphs.

#strong[Theorem 5.] As $n arrow.r oo$,

#numbered(25)[
$ Gamma_(upright(G)) \( n \) tilde.op Gamma_(upright(H)) \( n \) tilde.op frac(n, ln n) . $
]

The upper bound is constructive and also holds with the informed optimum $B$ in place of $A$; the lower construction attains the same asymptotic ratio for both.

== 6.1. A two-threshold bound
<a-two-threshold-bound>
Fix $0 < theta < 1 \/ 2$ and $0 < epsilon < 1$. Set
$ell = max \( 1 \, floor.l epsilon k floor.r \)$ and partition the variables into

$ H = { v : p_v gt.eq 2 theta } \, #h(2em) M = { v : theta lt.eq p_v < 2 theta } \, #h(2em) L = { v : p_v < theta } . $

Order the variables of $H$ before those of $M$, with arbitrary deterministic order inside each
group. For the $i$th such variable $v_i$, write $P_(i - 1)$ for the set of tests already
scheduled, initially empty. Let $D_i$ consist of an arbitrary subset of
$I \( v_i \) \\ P_(i - 1)$ of size

$ c_i = min { b_i \, \| I \( v_i \) \\ P_(i - 1) \| } \, #h(2em) b_i = cases(delim: "{", k \, & v_i in H \,, ell \, & v_i in M .) $

Schedule the tests of $D_i$ and put $P_i = P_(i - 1) union D_i$. For the analysis also define

#numbered(26)[
$ B_i = D_i union \( I \( v_i \) ∩ P_(i - 1) \) . $
]

Append all remaining tests after the disjoint $D_i$. For $h=\|H union M\|$, set $U_i=union.big_(j lt.eq i:Y_(v_j)=1) B_j$, with $U_0=diameter$. Stop the auxiliary process at the first $tau$ with $\|U_tau\| gt.eq k$, or at $h$ if none exists. Every test in $U_i$ is positive and already scheduled, so reaching quota in this process suffices for the fixed ordering.

#strong[Lemma 6.] The expected length of the auxiliary prefix is at most
$\( 1 + epsilon \) k \/ theta$.

#emph[Proof.] The event ${ tau gt.eq i }$ depends only on the states of the variables preceding
$v_i$, and is independent of $Y_(v_i)$. Hence

$ bb(E) sum_(i lt.eq tau) c_i & = bb(E) sum_(i lt.eq tau) frac(c_i Y_(v_i), p_(v_i))\
 & lt.eq 1 / theta bb(E) [1 / 2 sum_(i lt.eq tau : v_i in H) c_i Y_(v_i) + sum_(i lt.eq tau : v_i in M) c_i Y_(v_i)] . $

Before the last reached block the active $D_i$ are disjoint subsets of the coverage, so their total size is at most $k-1$. If the last block is in $H$, the bracket is at most $(2k-1)\/2$. Otherwise it adds at most $ell$, giving $k-1+ell lt.eq (1+epsilon)k$. This also bounds a prefix ending without success. $square.stroked.tiny$

Let $F'=\{\|U_h\|<k\}$, and let $F_0$ mean that even the full incident sets of active vertices in $H union M$ cover fewer than $k$ tests. Put

$ s = min (n \, ⌊frac(k - 1, ell)⌋) \, #h(2em) K_s = sum_(j = 0)^s binom(n, j) (frac(2 theta, 1 - 2 theta))^j . $

#strong[Lemma 7.] $Pr \( F' \) lt.eq K_s Pr \( F_0 \)$.

#emph[Proof.] An incomplete block ($B_i eq.not I(v_i)$) introduces exactly $b_i$ new tests. On $F'$ no active block in $H$ can be incomplete. Each incomplete active block in $M$ contributes $ell$ disjoint tests to $U_h$, so there are at most $s$. Turn off precisely these vertices. Every remaining active vertex has its full incidence set in the original $U_h$, giving an image in $F_0$. An image has at most $binom(n,j)$ preimages differing on $j$ coordinates. By independence each has probability at most $(2theta\/(1-2theta))^j$ times that of the image, since only coordinates in $M$ change. Summing for $0 lt.eq j lt.eq s$ gives the claim. $square.stroked.tiny$

#strong[Proposition 8.] For every instance and parameters above,

#numbered(27)[
$ N / B lt.eq frac(1 + epsilon, theta) + frac(K_s, \( 1 - theta \)^n) . $
]

#emph[Proof.] By Lemma 6, the fixed ordering has expected cost at most
$\( 1 + epsilon \) k \/ theta + m Pr \( F' \)$. Let $Z$ be the event that every variable in $L$
is inactive. Independence implies $Pr \( Z \) gt.eq \( 1 - theta \)^n$ and $Z$ is independent of
$F_0$. On $Z ∩ F_0$ fewer than $k$ positive tests exist, and even an informed policy pays
$m$. Therefore $B gt.eq m Pr \( F_0 \) \( 1 - theta \)^n$. The conclusion follows from Lemma 7
and $B gt.eq k$. $square.stroked.tiny$

== 6.2. Asymptotic upper bound
<asymptotic-upper-bound>
For $u=ln n$ choose $epsilon=u^(-1\/3)$ and $theta=(u-u^(2\/3))\/n$ for large $n$.
Then $s lt.eq 2\/epsilon$: if $epsilon k gt.eq 2$, use $ell gt.eq epsilon k\/2$;
otherwise $k<2\/epsilon$. Since $2n theta\/(1-2theta)=O(u)$ and $binom(n,j) lt.eq n^j$,
we have $ln K_s=O(u^(1\/3) ln u)=o(u^(2\/3))$. Also $n theta^2=o(1)$, so
$-n ln(1-theta)=u-u^(2\/3)+o(1)$. Hence

$ K_s \/ (1-theta)^n = n exp(-u^(2\/3)+o(u^(2\/3)))=o(n\/u). $

The first term in (27) is $\( 1 + o \( 1 \) \) n \/ u$. Thus
$N \/ A lt.eq N \/ B lt.eq \( 1 + o \( 1 \) \) n \/ ln n$, uniformly over the incidence system
and the quota. Classifying the vertices by probability and scanning their incidence lists constructs the
ordering.

== 6.3. A matching lower bound
<a-matching-lower-bound>
We first record a monotonicity inequality for fixed orderings. If $D$ is a decreasing event in
independent binary latent states and $X_e$ is the OR of some of these states, then

#numbered(28)[
$ bb(E) \[ X_e upright(bold(1))_D \] lt.eq bb(E) \[ X_e \] Pr \( D \) . $
]

Conditioning on $X_e=0$ sets the incident coordinates to zero and preserves the others' law, so $Pr(D divides X_e=0) gt.eq Pr(D)$. Taking complements gives (28), also trivially when $X_e=1$ almost surely. For a fixed ordering $e_1,dots.h,e_m$ with stopping time $T$, the event $T gt.eq i$ is decreasing. If $bb(E)X_e lt.eq p_(\*)$ for all tests, then

#numbered(29)[
$ bb(E) sum_(i = 1)^T X_(e_i) = sum_(i = 1)^m bb(E) \[ X_(e_i) upright(bold(1))_({ T gt.eq i }) \] lt.eq p_(\*) bb(E) T . $
]

In particular $N gt.eq k Pr \( Q \) \/ p_(\*)$.

Consider now $K_(a \, b)$. Each of its $a$ vertices on the first side is independently active
with probability $p in \( 0 \, 1 \)$, and each of the $b$ vertices on the other side is always
inactive. Set $k = b$ and $q = \( 1 - p \)^a$. Its $a b$ edges form $a$ groups of $b$
identically valued tests, with independent group states. A realization is feasible exactly when
at least one group is active.

For this family the exact optima are

#numbered(30)[
$ N = frac(b \( 1 - q \), p) \, #h(2em) A = (b - 1 + 1 / p) \( 1 - q \) + a \( b - 1 \) q . $
]

To prove the first equality, (29) gives the lower bound. Testing all $b$ edges of each group
consecutively realizes it: the number of groups reached is a truncated geometric variable with
expectation $\( 1 - q \) \/ p$.

For the second equality, probe one representative of each new group until a positive appears,
then finish that group. By independence and equal probabilities, the first active group has
index $j$ with probability $p(1-p)^(j-1)$ under any order of first visits. Every policy then
needs at least $j-1$ negative and $b$ positive probes, exactly the cost of the stated policy.
With probability $q$ all $a b$ probes are compulsory. Summing these costs gives (30), using
the same truncated geometric mean.

Choose $b tilde.op n \/ sqrt(ln n)$, $a = n - b$ (rounded to integers), and
$p = \( ln a + 2 ln ln a \) \/ a$. For large $n$ these are admissible parameters. We have
$q lt.eq 1 \/ \[ a \( ln a \)^2 \]$, $1 \/ p = o \( b \)$, and $a b q = o \( b \)$. Consequently
$A tilde.op b$ and $N tilde.op b \/ p$. This yields $N \/ A tilde.op n \/ ln n$ on simple
graphs. Together with Proposition 8 it proves Theorem 5, including the claim for $B$ since
$B lt.eq A$. $square.stroked.tiny$

= 7. The adaptivity gap as a function of the number of tests
<the-adaptivity-gap-as-a-function-of-the-number-of-tests>
A bound in terms of latent variables can conceal the effect of the representation of the test
distribution. For example, a family of disjoint stars and a complete bipartite graph can induce
the same distribution on tests with very different numbers of vertices. We therefore also
consider the maximum adaptivity gap as a function of the number of labelled tests.

Write $Gamma_(upright(G))^E \( m \)$ for the supremum over graphs with at most $m$ edges and
$Gamma_(upright(T))^E \( m \)$ for the supremum restricted to connected trees. For $x > 0$
define

$ log^(\*) x = min { j gt.eq 0 : ln^(\( j \)) x lt.eq 1 } \, $

where iteration stops as soon as the argument is at most one. All iterated logarithms below use
this convention with the natural logarithm.

#strong[Theorem 9.] As $m arrow.r oo$,

#numbered(31)[
$ Gamma_(upright(T))^E \( m \) = Theta (sqrt(frac(m, log^(\*) m))) \, #h(2em) Gamma_(upright(G))^E \( m \) = Theta (sqrt(frac(m, log^(\*) m))) . $
]

The upper bound extends to hypergraphs of any fixed incidence rank, with constants depending on
the rank. The lower bound on trees holds with independent and identically distributed latent
variables whose probabilities are strictly between zero and one.

== 7.1. Hierarchical star construction
<hierarchical-star-construction>
Fix a large integer $h$, set $k = h$, and let every vertex be active independently with
probability $p = 1 \/ h$. Define a sequence of positive integers by $t_1 = 1$ and, until
$t_j = ceil.l ln h ceil.r$, set

$ t_(j + 1) = min { ceil.l ln h ceil.r \, ceil.l e^(t_j) ceil.r } . $

The sequence is strictly increasing up to its last term $t_J = ceil.l ln h ceil.r$, and
$J = O \( log^(\*) h \)$: before truncation, $t_j$ is at least the $\( j - 1 \)$-fold iteration
of $exp$ starting from one. In level $j$ introduce $a_j = 8 h t_j$ disjoint stars with
$b_j = ceil.l h \/ t_j ceil.r$ leaves each. All levels are vertex-disjoint. Each level contains
at most $16 h^2$ edges for sufficiently large $h$, since $t_j lt.eq h$. The total edge count
$m_0$ is $O \( h^2 log^(\*) h \)$.

An adaptive policy processes levels in increasing order and stars within each level in a fixed
order. In each star it probes incident edges until a negative result, exhaustion of that star,
or attainment of the overall quota. It then proceeds to the next star. If the quota is not met
after all levels, it probes any remaining edges, as required by the stopping rule.

Let $Z_j$ be the number of active centers in level $j$. It is binomial with mean $8 t_j$. A
Chernoff bound gives

#numbered(32)[
$ Pr \( Z_j < t_j \) lt.eq exp (- frac(\( 7 \/ 8 \)^2, 2) thin 8 t_j) lt.eq e^(- 3 t_j) . $
]

If $Z_j gt.eq t_j$, those centers alone supply at least $t_j b_j gt.eq h$ positive edges. Each
active center has no negative incident result, and so its star will be processed fully unless
the global quota is reached first. In particular reaching level $j + 1$ implies $Z_j < t_j$,
regardless of the states of leaves. Every processed star incurs at most one negative test in
this first pass. The expected number of negative tests is at most

$ a_1 + sum_(j = 1)^(J - 1) a_(j + 1) e^(- 3 t_j) lt.eq 8 h + 16 h sum_(t = 1)^oo e^(- 2 t) = O \( h \) \, $

using $t_(j + 1) lt.eq 2 e^(t_j)$ and the strict increase of $t_j$. There are at most $h$
positive tests in the first pass. Reaching the final exhaustive scan implies $Z_J < t_J$, an
event of probability at most $h^(- 3)$, by (32). Therefore

#numbered(33)[
$ A lt.eq O \( h \) + m_0 h^(- 3) = O \( h \) . $
]

Moreover $Pr \( Q \) gt.eq 1 - h^(- 3)$, since the last level alone suffices when
$Z_J gt.eq t_J$. Every edge has probability $2 \/ h - 1 \/ h^2 lt.eq 2 \/ h$ of being positive.
Equation (29) therefore gives

#numbered(34)[
$ N gt.eq h^2 / 2 \( 1 - h^(- 3) \) = Omega \( h^2 \) . $
]

The same construction can be made into a tree by ordering all stars and adding one edge between
a leaf of each consecutive pair of stars. These edges connect different components, so they
introduce no cycle. The number of additional edges is less than the number of stars, which is at
most $m_0$. All vertex probabilities remain equal. The adaptive policy can ignore the connecting
edges in its first pass and inspect them in the final exhaustive scan. The bound (33) is
unchanged in order, and (34) remains valid because the new edges have the same marginal
activation probability. Thus the tree has $O \( h^2 log^(\*) h \)$ edges and gap
$Omega \( h \)$.

Taking $h$ to be a sufficiently small constant times $sqrt(m \/ log^(\*) m)$ (rounded down)
ensures the edge budget is respected: $log^(\*) h lt.eq log^(\*) m$ for large $m$. This proves
the lower bounds in Theorem 9.

== 7.2. A structural upper bound
<a-structural-upper-bound>
We give the upper-bound argument for general incidence rank $rho$. Its application with
$rho = 2$ proves the graph case.

#strong[Lemma 10.] Let $H \, M \, S$ partition the nonisolated variables of positive
probability, with $p_v gt.eq theta > 0$ on $H$. Suppose

$ min { k \, \| I \( v \) \| } lt.eq d quad \( v in S \) $

for some integer $1 lt.eq d lt.eq k$. Then

#numbered(35)[
$ N lt.eq frac(2 k - 1, theta) + sum_(v in M) \| I \( v \) \| + #scale(x: 120%, y: 120%)[\[] rho \( 2 d - 1 \) + 1 #scale(x: 120%, y: 120%)[\]] A . $
]

When $H$ is empty the first term can be omitted. Likewise, an empty $M$ contributes zero.

#emph[Proof.] Build a fixed ordering by processing the vertices in three successive groups. For
$H$ use the block construction (26) with a budget of $k$ new tests per block. For $M$ schedule
every remaining incident test of each vertex, with no truncation. For $S$ use (26) with a budget
of $d$ new tests per block, ordering those vertices by nonincreasing $p_v$. Append all
unscheduled tests. For every variable, its set $B_i$ includes previously scheduled incident
tests. An active vertex whose block omits an incident test necessarily has introduced
$k$ new tests, except possibly in $S$ when $d < k$. But in that case $\| I \( v \) \| lt.eq d$,
so incompleteness is impossible. Thus any active vertex processed before the auxiliary coverage
process reaches its quota has a complete block, or its block itself brings the process to the
quota.

Use the same auxiliary process as in Section 6.1, stopping when its coverage first reaches $k$,
or after the final block. Denote the number of new tests scheduled in the reached blocks of each
group by $C_H \, C_M \, C_S$. On a feasible realization this process reaches the quota: if it
were to run to the end without success, all active blocks would be complete and their union
would include all positive tests. Thus the realized cost of the fixed ordering on $Q$ is at most
$C_H + C_M + C_S$. On $Q^c$ the realized cost is $m$.

By the independence calculation of Lemma 6 with uniform block budget $k$ and probabilities at
least $theta$, $bb(E) C_H lt.eq \( 2 k - 1 \) \/ theta$. Also
$C_M lt.eq sum_(v in M) \| I \( v \) \|$. It remains to control $C_S$ on $Q$. In this comparison
a block adds only the probes in $D_i$ to the cost, while $B_i$ also contains previously scheduled incident tests. For example, an edge shared by an earlier inactive vertex
and a later active vertex may cost nothing in the later block and still contribute one positive
to its coverage. Counting only new tests as coverage would lose this edge.

For the reached blocks in $S$ define

$ W = sum_(i in S : thin i lt.eq tau) frac(c_i Y_(v_i), p_(v_i)) \, $

where indices follow the ordering and $c_i = \| D_i \| lt.eq d$. Independence of $Y_(v_i)$ from
reaching its block gives $bb(E) W = bb(E) C_S$. On $Q^c$ all the blocks are reached, so $C_S$
equals the deterministic number $C_S^(upright(a l l)) = sum_(i in S) c_i$. The event $Q^c$ is
decreasing. Conditioning one coordinate to be active cannot increase its probability, hence
$bb(E) \[ Y_(v_i) upright(bold(1))_(Q^c) \] lt.eq p_(v_i) Pr \( Q^c \)$. We deduce

$ bb(E) \[ W upright(bold(1))_(Q^c) \] lt.eq C_S^(upright(a l l)) Pr \( Q^c \) = bb(E) \[ C_S upright(bold(1))_(Q^c) \] \, $

and therefore $bb(E) \[ C_S upright(bold(1))_Q \] lt.eq bb(E) \[ W upright(bold(1))_Q \]$.

The last comparison holds in expectation. For three independent tests of probability $1 \/ 2$,
all in $S$, with $k = d = 1$, the ordered outcomes zero, zero, one give $C_S = 3$ and $W = 2$ on
a feasible realization. A pointwise comparison between these two quantities would fail.

Fix a feasible realization. The following argument works for any set of active vertices whose incident edges cover at least
$k$ tests, even one chosen after seeing all states. Take in particular the set $J^(\*)$ of
active variables touched by the optimal adaptive policy. We claim

#numbered(36)[
$ W lt.eq \( 2 d - 1 \) sum_(v in J^(\*) ∩ S) 1 / p_v . $
]

For this purpose put $w_v = 1 \/ p_v$ and fix a threshold $t gt.eq 0$. The vertices of $S$ with
$w_v > t$ form a suffix of the third group. If this suffix is never reached, its contribution is
zero. Otherwise, at its start let $r$ be the number of additional positives required by the
auxiliary process, with $1 lt.eq r lt.eq k$. Every active vertex processed earlier has its full
incident set contained in the current auxiliary coverage (otherwise the process would have
already terminated). It follows that at least $r$ of the positive tests covered by
$J^(\*)$ lie outside the current coverage and must be incident to active vertices of $J^(\*)$ in the suffix. Each such vertex can contribute at most $d$ toward the residual quota: it has degree at
most $d$ when $d < k$, and the quota itself is at most $d$ when $d = k$. Thus, writing
$J_t = { v in J^(\*) ∩ S : w_v > t }$,

$ r lt.eq d \| J_t \| . $

In the reached part of this suffix, every new test of an active block lies outside the prefix
scheduled before the suffix. All such new test sets are disjoint, and all their elements enter
the auxiliary coverage. Before the final block their total size is at most $r - 1$. The last
block introduces at most $d$ new tests. Since $\| J_t \| gt.eq 1$ in this case, we obtain

$ sum_(i in S : thin i lt.eq tau \, med w_(v_i) > t) c_i Y_(v_i) lt.eq r - 1 + d lt.eq \( 2 d - 1 \) \| J_t \| . $

Integrating over $t in \[ 0 \, oo \)$ and using
$w = integral_0^oo upright(bold(1))_({ t < w }) d t$ gives (36). By (3), the expected right-hand
side of (36), restricted to $Q$, is at most $\( 2 d - 1 \) rho A$. Finally
$m Pr \( Q^c \) lt.eq A$. The claimed bound follows by summing the three group costs on $Q$ and
the exhaustive cost on $Q^c$.

The coefficient $2 d - 1$ in the suffix comparison can be attained. Take two disjoint stars with
$d - 1$ and $d$ edges, $k = d gt.eq 2$, inactive leaves, and equally likely independent centers
with probability $p > 0$. Put both centers in $S$, smaller star first. When both centers are
active the reached blocks introduce $2 d - 1$ edges, while the larger center alone covers $d$
positives. The block charge is $\( 2 d - 1 \) \/ p$ against a cover weight of $1 \/ p$. This
concerns the full-block charge in (36); physical probing can stop partway through the final
block. $square.stroked.tiny$

Taking $H = M = diameter$ and $d = k$ gives the useful inequality

#numbered(37)[
$ g := N / A lt.eq rho \( 2 k - 1 \) + 1 lt.eq 2 rho k . $
]

In particular $N = g A gt.eq g k gt.eq g^2 \/ \( 2 rho \)$, using $A gt.eq k$. The inequalities
below strengthen this quadratic relation by a factor of order $log^(\*) g$.

== 7.3. Conditioning low-probability vertices to be inactive
<iterated-removal-of-rare-causes>
We first prove the graph case with explicit constants. Let $g = N \/ A gt.eq 32$, since a
bounded gap is already consistent with (31). For a set $B_0 subset.eq V$ of variables with
$p_v < 1$, consider the product distribution obtained by setting all variables in $B_0$ to zero.
Define

$ q_(B_0) = product_(v in B_0) \( 1 - p_v \) \, $

and let $N_(B_0) \, A_(B_0)$ be the optimal costs for that modified distribution, keeping all
labelled tests and the quota unchanged. For every fixed ordering, setting coordinates to zero
cannot decrease its stopping time, so $N_(B_0) gt.eq N$. The conditional expected cost of an
optimal policy for the original instance is at most $A \/ q_(B_0)$. It is a valid policy for the
modified distribution, which is the original conditional distribution given these coordinates
equal zero. Hence $A_(B_0) lt.eq A \/ q_(B_0)$.

Set $theta = 8 \/ g$. Starting with $B_0 = diameter$, we iteratively enlarge $B_j$ while
$q_j g gt.eq 32$, where $q_j = q_(B_j)$. Define

$ d_j = ⌊frac(q_j g, 32)⌋ \, #h(2em) M_j = { v in.not B_j : 0 < p_v < theta \, med min \( k \, \| I \( v \) \| \) > d_j } . $

We have $1 lt.eq d_j lt.eq k$ by (37). In the modified instance apply Lemma 10 with $H$
consisting of positive-probability vertices of probability at least $theta$, $M = M_j$, and the
rest in $S$. Since $rho = 2$, $A_(B_j) lt.eq A \/ q_j$, $A gt.eq k$, and
$d_j lt.eq q_j g \/ 32$, we obtain

$ N lt.eq N_(B_j) & lt.eq frac(2 k - 1, theta) + sum_(v in M_j) \| I \( v \) \| + \( 4 d_j - 1 \) A / q_j\
 & lt.eq N / 4 + sum_(v in M_j) \| I \( v \) \| + N / 8 . $

Thus the newly removed vertices carry at least $N \/ 2$ incidences:

#numbered(38)[
$ sum_(v in M_j) \| I \( v \) \| gt.eq N \/ 2 . $
]

Set $B_(j + 1) = B_j union M_j$. These sets $M_j$ are disjoint. Since the graph has $2 m$
incidences, the process must terminate after a finite number $J$ of iterations with $q_J g < 32$
and

#numbered(39)[
$ J lt.eq 4 m \/ N . $
]

Every vertex in $M_j$ has degree at least $d_j + 1 > q_j g \/ 32$, so
$\| M_j \| lt.eq 64 m \/ \( q_j g \)$. Also $p_v < 8 \/ g lt.eq 1 \/ 4$ there. Using
$- ln \( 1 - p \) lt.eq 2 p$ on $\[ 0 \, 1 \/ 2 \]$, we have

#numbered(40)[
$ - ln \( q_(j + 1) \/ q_j \) = sum_(v in M_j) - ln \( 1 - p_v \) lt.eq frac(1024 m, q_j g^2) . $
]

Write $R = m \/ g^2$ and $x_j = 1 \/ q_j$. Then $x_0 = 1$, and (40) implies

#numbered(41)[
$ x_(j + 1) lt.eq x_j e^(1024 R x_j) lt.eq e^(\( 1024 R + 1 \) x_j) . $
]

By (37), $N gt.eq g^2 \/ 4$, so $R gt.eq 1 \/ 4$ and $J lt.eq 16 R$. To relate (41) to iterated
logarithms, let $D = 1024 R + 2$ and $z_j = 2 D x_j$. Since $x_j gt.eq 1$ and
$ln \( 2 D \) lt.eq \( D + 1 \) x_j$, (41) gives $z_(j + 1) lt.eq e^(z_j)$. Thus
$log^(\*) z_J lt.eq J + log^(\*) \( 2 D \)$. At termination $x_J > g \/ 32$ and $2 D > 32$, so
$z_J > g$. Consequently

#numbered(42)[
$ log^(\*) g lt.eq J + log^(\*) \( 2 D \) lt.eq 16 R + O \( 1 + log^(\*) \( R + 1 \) \) = O \( R \) . $
]

The last step uses $R gt.eq 1 \/ 4$. We have proved

#numbered(43)[
$ g^2 log^(\*) g = O \( m \) . $
]

If $g lt.eq m^(1 \/ 4)$, the desired bound $g = O \( sqrt(m \/ log^(\*) m) \)$ follows directly
as $m arrow.r oo$. Otherwise $m < g^4$ and, for all sufficiently large $g$, $g^4 lt.eq e^g$,
giving $log^(\*) m lt.eq 1 + log^(\*) g$. Equation (43) therefore gives the same bound. To pass
to a budget of #emph[at most] $m$ edges, write $s$ for the actual edge count. If
$s lt.eq sqrt(m)$, the coarse bound $g lt.eq 2 sqrt(s)$ suffices. Otherwise $m < s^2 lt.eq e^s$
for large $s$, so $log^(\*) m lt.eq 1 + log^(\*) s$. Applying (43) and the preceding comparison
at size $s$ gives the required bound uniformly under the budget. This avoids any monotonicity
assumption on $s \/ log^(\*) s$ at jumps of the iterated logarithm.

For completeness, in incidence rank $rho$ one may repeat the proof using
$g gt.eq max \( 32 \, 16 rho \)$, $theta = 8 \/ g$, and
$d_j = floor.l q_j g \/ \( 16 rho \) floor.r$, stopping at $q_j g < 16 rho$. In (35),
$rho \( 2 d_j - 1 \) + 1 lt.eq 2 rho d_j$, so the two non-incidence terms are again bounded by
$N \/ 4$ and $N \/ 8$. The total incidence budget is at most $rho m$, giving
$J lt.eq 2 rho m \/ N$. The number of removed vertices at step $j$ is at most
$16 rho^2 m \/ \( q_j g \)$, and their total logarithmic probability loss is at most
$256 rho^2 m \/ \( q_j g^2 \)$. Equation (37) gives $N gt.eq g^2 \/ \( 2 rho \)$. Thus
(41)--(43) hold with constants depending on $rho$; the argument comparing iterated logarithms is
unchanged. For fixed $rho$ this establishes the same upper-bound order. The tree lower bound
from Section 7.1 concludes the proof of Theorem 9. $square.stroked.tiny$

== 7.4. Simultaneous budgets on vertices and edges
<simultaneous-budgets-on-vertices-and-edges>
One additional consequence clarifies the role of graph representation. Let
$Gamma_(upright(G)) \( n \, m \)$ be the supremum over simple graphs with at most $n$ vertices
and at most $m$ edges, optimizing over quotas. For $n \, m gt.eq 3$, as the smaller of the two
budgets tends to infinity,

#numbered(44)[
$ Gamma_(upright(G)) \( n \, m \) = Theta (min {frac(n, ln n) \, sqrt(frac(m, log^(\*) m))}) . $
]

The upper bound follows from Theorems 5 and 9. For the lower bound use the hierarchical
construction of Section 7.1, but replace the private leaves of each star by distinct elements of
a common pool of $h$ leaves. Every center is still a separate vertex, and all centers lie on one
side of a bipartition. Each center at level $j$ is connected to the first $b_j lt.eq h$ leaves
in the common pool. There are no parallel edges. The number of labelled tests is unchanged. The
proof of (33) uses only the number of active centers in each level and the fact that an active
center supplies all its incident edges; sharing leaves does not affect either property. The
proof of (34) uses only the marginal probability of each edge and independence of the latent
variables, which also remain unchanged. The number of centers is
$sum_j 8 h t_j = O \( h ln h \)$: before the final term the sequence increases at least
geometrically, since $e^t gt.eq 2 t$ for $t gt.eq 1$, and the final truncation can contribute at
most one extra term of size $ceil.l ln h ceil.r$. Hence the number of vertices is
$O \( h ln h \)$ and the number of edges is $O \( h^2 log^(\*) h \)$, with gap $Omega \( h \)$.
Taking $h$ to be a sufficiently small universal constant times the minimum in (44), rounded
down, respects both budgets and proves the matching order. No claim is made here about the full
dependence on a separately fixed quota $k$.

= 8. Discussion
<discussion>
The bounds use unit probe costs and independent vertex states. Conditioning on feasibility
can destroy independence. The partition-matroid reduction allows probabilities to decrease
with instance size and leaves open the approximability of the cardinality problem.

Allowing early termination on infeasible inputs changes Theorem 5. In Section 6.3 take $a=b$ and $p=1\/a$. An adaptive policy tests one representative per group and completes the first positive group, using at most $a+b-1$ probes even if all groups are inactive. With probability tending to $e^(-1)$ exactly one group is active, uniformly among the $a$. A fixed ordering without skipping must reach its last edge. The $j$th smallest last position is at least $j b$, so their average is at least $b(a+1)\/2$. With only probed positives counting, the gap is then linear in $n$.

Open problems include nonuniform probe costs, the best approximation ratio for graphs,
the optimal dependence on hypergraph rank, and the leading constant in (31) or its dependence
on a separately fixed quota.

= Appendix A. Exact computations on small instances
<appendix-a.-small-instance-verification>
The #link("https://lucablanchi.it/ai-math/checks/graph_probing_strengthened_checks.py")[reference implementation]
compares the policies in Sections 3 and 4 with an exact dynamic program.

Let $P$ and $Z$ be disjoint sets of tests observed positive and negative, respectively. Define
the unconditional probability of their joint observations by

$ mu \( P \, Z \) = Pr \( P subset.eq X^(+) \, med Z ∩ X^(+) = diameter \) . $

Let $V \( P \, Z \)$ be the optimal remaining conditional expected cost multiplied by
$mu \( P \, Z \)$; set it to zero for zero-mass histories. For $f \( P \) = k$ or
$P union Z = E$, let $V \( P \, Z \) = 0$. Otherwise,

$ V \( P \, Z \) = mu \( P \, Z \) + min_(e in E \\ \( P union Z \)) { V \( P union { e } \, Z \) + V \( P \, Z union { e } \) } . $

Conditioning on the next probe gives the two continuation terms. The implementation enumerates
latent states to compute $mu$ and evaluates $V \( diameter \, diameter \)$ in rational
arithmetic. With seed 20261207, six latent variables or fewer, and at most eight tests, all
1,140 instances satisfied the bounds. For cardinality objectives the largest cost ratios were
$1250 \/ 981$ in 485 rank-at-most-two cases and $46 \/ 39$ in 255 other cases. The maxima for
partition matroids and submodular coverage were $67 \/ 58$ and $2$ over 200 cases each.

On all 63 nonempty labelled simple graphs on four vertices, a
#link("https://lucablanchi.it/ai-math/checks/suffix.cpp")[suffix enumeration] tests (36)
over vertex orders, consecutive partitions, admissible quotas and truncations, and latent states,
using label order within blocks. Of 561,840 feasible suffix comparisons, 576 attained equality
with $d gt.eq 2$ and none violated the inequality. A separate
#link("https://lucablanchi.it/ai-math/checks/optima.py")[optimal-cost calculation] checked
$N_B gt.eq N$ and $q_B A_B lt.eq A$ on 7,104 positive-probability conditioning events across
576 graph, quota and probability combinations.

= References
<references>
- #link("https://doi.org/10.1145/2876506")[#strong[\[DHK16\]]] Amol Deshpande, Lisa Hellerstein, and Devorah Kletenik. Approximation
  algorithms for stochastic submodular set cover with applications to Boolean function
  evaluation and min-knapsack. #emph[ACM Transactions on Algorithms];, 12(3), Article 42, 2016. Preliminary version in SODA
  2014, pp. 1453--1466,
  #link("https://doi.org/10.1137/1.9781611973402.107")[doi:10.1137/1.9781611973402.107];.
- #link("https://doi.org/10.1145/2591796.2591884")[#strong[\[DS14\]]] Irit Dinur and David Steurer. Analytical approach to parallel repetition. In
  #emph[Proceedings of the 46th Annual ACM Symposium on Theory of Computing (STOC)];, pp.
  624--633, 2014.
- #link("https://doi.org/10.1613/jair.3278")[#strong[\[GK11\]]] Daniel Golovin and Andreas Krause. Adaptive submodularity: Theory and
  applications in active learning and stochastic optimization. #emph[Journal of Artificial
  Intelligence Research];, 42:427--486, 2011.
- #link("https://arxiv.org/abs/2604.02611v1")[#strong[\[GMS26\]]] Rohan Ghuge, Jai Moondra, and Mohit Singh. Stochastic function
  certification with correlations. arXiv:2604.02611v1, 3 April 2026. Comparisons in this
  manuscript refer to Section 4, Theorems 3 and 4, Lemma 1, and Appendix D of this version.
- #link("https://arxiv.org/abs/2606.09729v1")[#strong[\[GMZ26\]]] Anupam Gupta, Benjamin Moseley, and Rudy Zhou. Bayesian probing on graphs.
  arXiv:2606.09729v1, 8 June 2026.
- #link("https://doi.org/10.1613/jair.1.12368")[#strong[\[HKP21\]]] Lisa Hellerstein, Devorah Kletenik, and Srinivasan Parthasarathy. A tight
  bound for stochastic submodular cover. #emph[Journal of Artificial Intelligence Research];,
  71:347--370, 2021.
- #link("https://doi.org/10.1007/BF02579435")[#strong[\[Wol82\]]] Laurence A. Wolsey. An analysis of the greedy algorithm for the submodular
  set covering problem. #emph[Combinatorica];, 2(4):385--393, 1982.

