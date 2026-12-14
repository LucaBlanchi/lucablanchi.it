#show: paper.with(
  title: "Worst-Case Quantum Query Complexity of Total Boolean Functions at Small Error",
  abstract: "How many quantum queries does it take to compute one Boolean output bit? Among total n-bit Boolean functions, the largest query complexity at error ε is n/2 + Θ(min{n, √(n log(1/ε))}), uniformly for 0 < ε ≤ ε₀ with any fixed ε₀ < 1/10. For q parallel queries, write γ = Pr[Bin(n, 1/2) > q]. As γ → 0 with q < n, the maximum over functions of the least worst-input error is asymptotic to γ/2. Almost every function attains the same asymptotic even on uniformly random inputs. For each such budget there are also functions attaining this error that admit exact adaptive algorithms using o(n) queries. Almost every Boolean function and its complement are sums of squares of polynomials of degree at most n/2 + O(√(n log n)).",
  date: "2026-12-14",
  formalization: "full",
  formalization-scope: "Theorems 1–3, the threshold table, the spectral criterion, universal algorithms, addressed parities with exact adaptive readouts and polynomial-size descriptions, the symmetric example, the one-missing-character proposition, and both random-function results on exact parallel queries and exact sums of squares.",
)
#set heading(numbering: none)

= 1. Unrestricted queries

Van Dam recovered the whole input with $n\/2+O(sqrt(n))$ queries at fixed error \[vD98\]. For one output bit parity requires $ceil.l n/2 ceil.r$ queries \[FGGS98\]. Deng et al. obtained an excess of order $n^(1/3)$ for symmetric functions and asked whether a general function can require order $sqrt(n)$ extra queries \[DHLLMSW26, §1.1; Aar14\].

At a fixed query budget, parallel algorithms must issue all their queries in one batch. Unrestricted algorithms may interleave queries with quantum operations. Both have output probabilities that are sums of squared moduli of low-degree Fourier amplitudes. Requiring only this last property for the two output probabilities gives a relaxation. The optimal error can therefore only decrease as we pass from parallel queries to unrestricted queries and then to sums of squares. We compare these errors near the interrogation threshold.

For a total Boolean function $f$ on $n$ bits, let $e_q (f)$ be its least worst-input error with at most $q$ bit-oracle queries. Write $E(n,q)=max_f e_q (f)$ and $M(n,epsilon)=min\{q:E(n,q) lt.eq epsilon\}$.

*Theorem 1.* Fix $0<epsilon_0<1\/10$. For all sufficiently large $n$, uniformly in $0<epsilon lt.eq epsilon_0$,
$ M(n,epsilon)=n/2+Theta_(epsilon_0)(min\{n,sqrt(n ln(1/epsilon))\}). $

Let $N=2^n$, $Z tilde.op "Bin"(n,1/2)$ and $gamma=Pr[Z>q]$. The span $V$ of the characters $chi_S (x)=(-1)^(sum_(i in S)x_i)$ of degree at most $q$ has dimension $N alpha$, where $alpha=1-gamma$. In counting measure its orthogonal projection $P$ has diagonal $alpha$. Both output probabilities of a $q$-query algorithm are sums of squared moduli of functions in $V$: in the phase basis each query multiplies an amplitude by one or a coordinate character, and the square root of a measurement effect takes linear combinations of the final amplitudes \[BBCMW01, ABSW13\].

*Lemma (compression).* If the principal submatrix $P[A]$ has norm at most $beta<1$ on a set of density $t>0$, then
$ e_q (bold(1)_A) gt.eq frac((1-beta)t,(1-beta)t+beta(1-t)). $
Indeed restriction from $V$ to $A$ has squared norm $parallel P[A] parallel$. Summing over the accepting amplitudes bounds $sum_A p$ by $beta sum_x p(x)$ for their acceptance probability $p$. At error $e$, $sum_A p gt.eq N t(1-e)$ and $sum_(A^c)p lt.eq N(1-t)e$. Rearrangement gives the claim.

*Tail bounds.* For every $0 lt.eq q lt.eq n$,
$ gamma^2/32 lt.eq E(n,q) lt.eq gamma. $
Apply restricted invertibility \[SS12, Theorem 2\] to the columns of $R=I-P$, with selection parameter $1/2$. Its stable rank is $N gamma$, its mean squared column norm is $gamma$, and its column Gram is $R$. When $N gamma gt.eq 4$ this gives $|A| gt.eq floor.l N gamma/4 floor.r gt.eq N gamma/8$ and $R[A] succ.curly.eq (gamma/4)I$. The compression bound is at least $(1-beta)t gt.eq gamma^2/32$. For $1 lt.eq N gamma<4$, a singleton gives $(1-beta)t=gamma/N gt.eq gamma^2/3$. For the upper bound, query in parallel the uniform superposition over subsets of size at most $q$, padding each list with inactive queries. After the phases $chi_S (x)$ are applied, a Hadamard transform gives the correct input $x$ with probability $alpha$ \[vD98\]. This includes exact recovery when $gamma=0$.

*The parity restriction.* On the even-parity inputs $H$, complementary characters agree. One normalized restriction per complement pair forms an orthonormal basis. For $q gt.eq floor.l n/2 floor.r$ each pair is represented, and
$ P[H]=(I+B)/2, quad B_(x x)=theta=2alpha-1, $
where $B$ projects onto the doubly represented pairs. Factor $B=U U^*$ with orthonormal columns. The frame partition theorem \[MSS15, Corollary 1.5\] partitions its rows into two sets on either of which the Gram matrix has norm at most $(1/sqrt(2)+sqrt(theta))^2$. The larger set has density at least $1/4$ in the full cube. With $beta=(1+(1/sqrt(2)+sqrt(theta))^2)/2$, compression therefore gives $E(n,q) gt.eq (1-beta)/(1+2beta)$ whenever $beta<1$. At $theta=0$ this equals $1/10$. For $q=floor.l n/2+c sqrt(n) floor.r$, the central limit theorem gives $theta arrow.r 2 Phi(2c)-1$, with $Phi$ the standard normal distribution function. Choosing $c>0$ small proves $M(n,epsilon_0)>q$ for all large $n$.

*Proof of Theorem 1.* Write $L=ln(1/epsilon)$ and $I(s)=s ln(2s)+(1-s)ln(2(1-s))$, with $I(1)=ln 2$. For $q gt.eq n/2$, Chernoff gives $gamma lt.eq exp(-n I(q/n))$, where $I(s) gt.eq 2(s-1/2)^2$. Thus interrogation at $min(n,ceil.l n/2+sqrt(n L/2) ceil.r)$ suffices. For a lower estimate on the tail, tilt the binomial law to $p=(q+1)/n+1/sqrt(n)$ whenever $p<1$. The interval $|Z-n p| lt.eq sqrt(n)$ lies above $q$ and has tilted probability at least $3/4$ by Chebyshev. On it the likelihood ratio gives
$ gamma gt.eq (3/4) exp(-n I(p)-sqrt(n) ln(p/(1-p))). $
For $q lt.eq 5n/8$ and large $n$, $p lt.eq 3/4$. Taylor expansion at $1/2$ bounds $-ln gamma$ by $C(1+(q-n/2)^2/n)$. Taking $q=floor.l n/2+c min(n,sqrt(n L)) floor.r$ with $c$ small now gives $gamma^2/32>epsilon$ for large $L$. For bounded $L$ use the parity restriction. $square.stroked.tiny$

= 2. Parallel queries

Let $B=\{S:|S| lt.eq q\}$, let $C$ be its complement, and write $F=(-1)^f$. Denote the optimal parallel errors on the worst input and on a uniform input by $e_q^("par")(f)$ and $overline(e)_q^("par")(f)$, respectively. Their distinction matters because a parallel algorithm may choose both its initial state and its final measurement to suit $f$.

*Theorem 2.* Put $E^("par")(n,q)=max_f e_q^("par")(f)$. For every $0 lt.eq q lt.eq n$,
$ E^("par")(n,q) lt.eq min(1/2, gamma/(2alpha)). $
For any sequence $q<n$ with $gamma arrow.r 0$, a uniformly random Boolean function satisfies, with probability tending to one,
$ overline(e)_q^("par")(f) = (1+o(1)) gamma/2, quad e_q^("par")(f) = (1+o(1)) gamma/2 . $
In particular $E^("par")(n,q)=(1+o(1))gamma/2$ for either parity of $n$.

*The measurement.* After the Hadamard transform, van Dam's interrogation state on input $x$ is $psi_x=P e_x/sqrt(alpha)$. Regard $F$ as a diagonal sign matrix on inputs and set $A=P F P$ on $V$. Measure the two effects
$ G_± = (I ± A)^2 (2(I+A^2))^(-1). $
They are positive and sum to the identity. For $s=F(x)$ we have $(I-s A)P e_x=s P F R e_x$, where $R=I-P$. Thus the probability of reporting the wrong sign is at most $norm(P F R e_x)^2/(2alpha) lt.eq gamma/(2alpha)$. A fair coin gives the other bound.

*Optimal measurement for a fixed state.* Write $hat(F)(S)=N^(-1)sum_x F(x)chi_S (x)$. In the Fourier basis multiplication by $F$ is the real symmetric involution $U_(S T)=hat(F)(S triangle.stroked.t T)$. Set $K_(S T)=U_(S T)^2$ (entrywise square) and $r=lambda_"max" (K[B])$. For every $f$ and $q$,
$ (1-sqrt(r))/2 lt.eq overline(e)_q^("par")(f) lt.eq (1-r)/2 . $

Indeed, before the final measurement a parallel algorithm has states $sum_(S in B) chi_S (x)v_S$ with orthogonal $v_S$: group phase-query basis vectors by the indices queried an odd number of times \[Mon10\]. Conversely any weights $u_S=norm(v_S) gt.eq 0$ of squared sum one on $B$ are realized by querying the corresponding superposition of subsets. Extend $u$ by zero and put $D=op("diag")(u)$. The difference of the two prior-weighted density matrices under uniform inputs is $D U D$. Measuring its sign minimizes the error, giving $(1-norm(D U D)_1)/2$, where the subscript denotes trace norm.

For these weights,
$ u^T K u lt.eq norm(D U D)_1 lt.eq sqrt(u^T K u). $
The lower bound follows by testing the trace norm against $U$. For the upper bound test against the real orthogonal sign matrix $W$ of $D U D$, completed on its kernel. Weighted Cauchy–Schwarz bounds the trace by the product of $sqrt(u^T K u)$ and $(sum_(S,T)u_S u_T W_(S T)^2)^(1/2)$. The latter is at most one by $2u_S u_T lt.eq u_S^2+u_T^2$ and orthogonality. Since $K[B]$ has nonnegative entries, a nonnegative unit vector attains its largest eigenvalue. Optimizing over $u$ gives the assertion.

*Proof of the lower bound in Theorem 2.* The spectral estimate controls how far optimal weights can depart from the uniform vector $u_0=bold(1)_B/sqrt(|B|)$. The characters diagonalize the convolution matrix $K$. Its eigenvalue at $z$ is the autocorrelation $a_z=N^(-1)sum_x F(x)F(x ⊕ z)$, by Fourier inversion. Put $rho=max_(z != 0)|a_z|$ and define
$ delta=1-rho, quad tau=frac(norm(K bold(1)_C)_2,sqrt(|C|)). $
We show that $delta>0$ and $tau=o(sqrt(delta))$ suffice for the asymptotic in Theorem 2. In particular $rho=o(1)$ suffices, since decomposing $bold(1)_C$ along the constant vector and its orthogonal complement gives $tau^2 lt.eq gamma+(1-gamma)rho^2$.

Take weights minimizing the uniform-input error. The measurement above gives $norm(D U D)_1 gt.eq 1-O(gamma)$, hence $u^T K u gt.eq 1-O(gamma)$. The constant unit vector has eigenvalue one and inner product $sqrt(alpha)u^T u_0$ with $u$. Resolving along it and its orthogonal complement gives
$ 1-u^T K u gt.eq (1-rho)(1-alpha(u^T u_0)^2). $
In particular $norm(u-u_0)=O(sqrt(gamma/delta))$.

To recover the leading constant, set $J=U[B]$, $H=U[C]$ and let $X$ be the off-diagonal block between them. Since $U^2=I$, we have $I-J^2=X X^*$ and $I-H^2=X^* X$. The two products have the same nonzero eigenvalues. Applying $t mapsto 1-sqrt(1-t)$ and taking traces gives
$ "Tr"(I-|J|)=|C|-"Tr"|H|. $
Here $|J|$ denotes the operator absolute value. Also $norm(H)_F^2=bold(1)_C^T K bold(1)_C lt.eq |C| tau$ by Cauchy–Schwarz, so $"Tr"|H| lt.eq |C|sqrt(tau)$.

Let $b_S=(I-|J|)_(S S)$ on $B$. The positive and negative parts of $J$ give $norm(D U D)_1 lt.eq sum_(S in B)u_S^2 |J|_(S S)$, so twice the error is at least $sum_(S in B)b_S u_S^2$. The uniform weights give exactly $"Tr"(I-|J|)\/|B|$ in this sum. To control the loss from changing weights, use $0 prec.curly.eq I-|J| prec.curly.eq X X^*$, whence $0 lt.eq b_S lt.eq sum_(T in C)K_(S T)$. Thus $norm(b)_2 lt.eq sqrt(|C|) tau$. Expanding $u=u_0+(u-u_0)$ and retaining the constant and linear terms therefore yields
$ 2 overline(e)_q^("par")(f) gt.eq frac(|C|,|B|)(1-sqrt(tau))
- frac(2 norm(b) norm(u-u_0),sqrt(|B|)) = gamma(1-o(1)). $

For independent random signs $F(x)$, each $a_z$ with $z != 0$ is an average of $N/2$ independent signs indexed by the pairs $\{x,x ⊕ z\}$. A union bound and Hoeffding's inequality give $rho=O(sqrt((log N)/N))$ with high probability. The spectral criterion now proves Theorem 2. $square.stroked.tiny$

*Universal algorithms.* Suppose the algorithm may depend on $f$ only through its final measurement. Its optimal worst-case error over all functions and inputs is $(1+o(1))gamma\/2$ when $q<n$ and $gamma arrow.r 0$, even with adaptive queries. Indeed, the upper bound uses a common interrogation state. Conversely, purify any common algorithm with states $psi_x$ and prepare
$ phi_x=N^(-1/2) sum_a |a⟩ ⊗ psi_(x ⊕ a). $
The translation is implemented by known flips at each query. Conditional on $a$, use the original measurement for $z mapsto f(z ⊕ a)$. This preserves the error guarantee. Writing $psi_x=sum_(S in B) chi_S (x) w_S$, the new coefficient vectors are the ⊗ products of the orthonormal Fourier basis on the translation register with $w_S$. They are mutually orthogonal, so the entire family is realizable in parallel. The lower bound follows from Theorem 2.

*Addressed parities.* For each sequence of budgets in Theorem 2 let $L=ln(1/gamma)$. There are functions with polynomial-size descriptions attaining both error asymptotics of that theorem and computable exactly with
$ O(n (ln L)/L + log n)=o(n) $
adaptive queries. In particular $O(log n)$ suffice when $L$ has order $n$.

*Proof.* Take $m=ceil.l 9 log_2 n ceil.r$ address bits and $k=n-m$ data bits. Independently for each address $a$, form $S_a subset.eq [k]$ by including each index with probability $p=100 (ln L)\/L$, eventually below $1/4$. The function returns the parity on $S_a$. Reading the address and the selected bits suffices. Put $M=2^m$. The probability of a collision is at most
$ M^2(1-2p(1-p))^k. $
The probability that some set has size at least $3k p+20 ln n$ is at most $M n^(-20)$. Hoeffding's inequality and a union bound over all data characters bound the probability of an empirical character mean differing from its expectation by at least $n^(-3)$ by
$ 2^(k+1)exp(-M n^(-6)/8). $
Here $n^9 lt.eq M lt.eq 2n^9$ and $k p gt.eq 20 ln n$ eventually, since $L lt.eq n ln 2$ and $ln L\/L$ decreases for large $L$. The three failure bounds have sum less than one for all sufficiently large $n$. Fix a table with none of these failures.

For distinct sets, averaging first over data bits gives $hat(F)(T,S_a)=2^(-m)chi_T (a)$ for every address frequency $T$, with all other coefficients zero. Thus $K$ averages the address frequencies and convolves the data frequencies with the empirical law of the sets. Replacing that law by its expectation gives the Boolean noise operator of correlation $s=1-2p$ on the data, preceded by address averaging. The character means of the expected law are $s^j$, where $j$ is the character's degree. Thus the empirical bound makes the operator norm of the difference at most $n^(-3)$.

The nonconstant eigenvalues of the expected operator are zero or powers $s^j$ with $j gt.eq 1$, so $delta gt.eq p$. In uniform probability norms address averaging is contractive, and the Bonami–Beckner inequality \[OD14, Ch. 9\] bounds the noise operator from $L^(1+s^2)$ to $L^2$ by one. Applying this to the indicator of $C$ gives
$ tau lt.eq gamma^(1/(1+s^2)-1/2)+n^(-3) lt.eq exp(-p L/2)+n^(-3)=o(sqrt(delta)). $
Here $(1-s^2)\/(2(1+s^2)) gt.eq p\/2$. The spectral criterion applies. $square.stroked.tiny$

*A symmetric example.* For even $n$ take $f(x)=binom(|x|,2) mod 2$. Its polar form has matrix $I+bold(1)bold(1)^T$ over $bb(F)_2$, which is invertible since $n$ is even. Each nonzero derivative is therefore balanced, so $a_z=0$ for $z != 0$. Fourier inversion gives $hat(F)(S)^2=1/N$ for every $S$: the function is bent \[Rot76\]. Here $rho=0$, so the same function attains the small-tail asymptotic in Theorem 2. At every budget $r=alpha$ and its parallel error is at least $(1-sqrt(alpha))/2$. At $q=floor.l n/2+n^(5/12) floor.r$ this lower bound tends to $(1-1/sqrt(2))/2$. Yet its unrestricted error tends to zero: the function depends only on Hamming weight, which Deng et al. recover at each fixed sufficiently small error $epsilon>0$ with $n/2+O_epsilon (n^(1/3))$ queries \[DHLLMSW26, Theorem 1.4\].

*Proposition (one missing character).* With $n-1$ queries,
$ E(n,n-1)=frac(1,1+(N-1)^2), quad e_(n-1)^("par")(f)=frac(1,2(N+1)) quad "for bent" f . $

*Proof.* The parallel interrogation states, multiplied by the unobservable full-parity phase, form a regular simplex: distinct states $phi_x,phi_y$ have inner product $-1/(N-1)$ by character orthogonality. Let $A,B$ be the two nonempty level sets of sizes $a,b$. The within-class difference spaces are orthogonal. Their common complement in the simplex span is the line through $s=sum_(x in A)phi_x=-sum_(y in B)phi_y$. Each state is its class mean ($s/a$ or $-s/b$) plus a within-class difference vector. Since $parallel s parallel^2=a b/(N-1)$, the squared masses on the common line are $c_A=b/(a(N-1))$ and $c_B=a/(b(N-1))$. Output the class on each difference space, and on the line output $A$ with probability $c_A/(c_A+c_B)$. Both errors equal
$ frac(c_A c_B,c_A+c_B)=frac(a b,(N-1)(a^2+b^2)). $

For a singleton $A=\{x_0\}$ the accepting amplitude vector $g(x)$ has vanishing full-parity coefficient. Isolating $g(x_0)$ gives $sqrt(1-e) lt.eq (N-1)sqrt(e)$, with equality attained by the simplex measurement. Singletons and their complements are the only functions requiring $n$ exact queries \[AGZ15, Theorem 6\] (for $n lt.eq 2$ this follows by inspection). This proves the first formula.

For a bent function $|a-b|=sqrt(N)$. For any parallel algorithm let
$ w=sum_(x in A)chi_([n])(x)psi_x=-sum_(y in B)chi_([n])(y)psi_y . $
Take $A$ to be the positive sign class. For each proper $S$ the coefficient of $v_S$ in $w$ is $N hat(F)(S triangle.stroked.t [n])\/2$, since $bold(1)_A=(1+F)/2$. Hence $parallel w parallel^2=N/4$. If effect $G$ detects $A$ with error at most $e$, the two expressions for $w$ give $parallel G^(1/2)w parallel lt.eq b sqrt(e)$ and $parallel (I-G)^(1/2)w parallel lt.eq a sqrt(e)$. Adding squares gives $e gt.eq N/(4(a^2+b^2))=1/(2(N+1))$. The simplex attains equality since $a b=N(N-1)/4$. $square.stroked.tiny$

In particular the worst parallel error at this budget lies between $1/(2(N+1))$ and $1/(2(N-1))$ for even $n$. The unrestricted maximum has order $N^(-2)$.

= 3. Sums of squares

Let $C$ be the cone of sums of squared moduli from $V$. Write $E_("SOS")$ for the maximum over Boolean $f$ of the least possible value of $max_x |p(x)-f(x)|$ subject to $p,1-p in C$. The cone consists of diagonals of positive matrices $K=P K P$. It is closed since bounded diagonals bound the trace. Testing individual squares gives $C^*=\{lambda in bb(R)^N:P op("diag")(lambda) P succ.curly.eq 0\}$.

*Theorem 3.* With $lambda_-(x)=max(0,-lambda(x))$,
$ E_("SOS")=max_(lambda in C^*,parallel lambda parallel_1=1)parallel lambda_- parallel_1, quad
gamma^2/32 lt.eq E_("SOS") lt.eq min(1/2,frac(gamma^2,gamma^2+alpha^2)). $

*Proof.* Call the maximum $d$. Since $1 in C$, $d lt.eq 1/2$. For a maximizing dual vector, approximate the indicator of its negative set by $p$ with error $e$. Then $0 lt.eq ⟨lambda,p⟩ lt.eq e-d$. Conversely every vector with entries in $[d,1-d]$ pairs nonnegatively with every normalized dual vector and therefore belongs to $C$. Both $d+(1-2d)f$ and its complement lie in this box. This proves the equality. The compression argument in §1 uses only the accepting sum of squares and supplies the lower bound.

For $gamma>0$, let $A$ be the negative set of any normalized dual vector and $L$ its negative mass. Apply the Gram--Schmidt Walk to the unit vectors $R e_x/sqrt(gamma)$, $x in A$. Its mean-zero signing has covariance bounded by the projection onto their span \[HSSZ24, supplement, Theorem 6.3\*, (S29)\]. Extending the signs $z$ by zero off $A$ therefore gives $bb(E)[R z z^T R] prec.curly.eq gamma R$, so $bb(E)|(R z)_x|^2 lt.eq gamma^2$ everywhere. Off $A$ this bounds $bb(E)|(P z)_x|^2$ from above. On $A$, $|z_x|=1$ and the reverse triangle inequality in $L^2$ bounds it from below by $(1-gamma)^2$. Testing on $P z$ and averaging yields $0 lt.eq gamma^2(1-L)-alpha^2 L$. For $q=n$ every nonnegative function is a square. $square.stroked.tiny$

At $q=n-1$ the relaxation is tight in the worst case. Take $lambda(x_0)=-1/(N-1)$ and one elsewhere. Vanishing of the full-parity coefficient gives $|g(x_0)|^2 lt.eq (N-1)sum_(x eq.not x_0)|g(x)|^2$ for every $g in V$. This dual vector attains the unrestricted value in §2 after normalization.

*Exact representations of random functions.* With probability tending to one, a uniformly random Boolean function and its complement belong to $C$ already at $q=ceil.l n/2+sqrt(n ln(100n)/2) ceil.r$. In contrast, exact parallel computation requires $n$ queries with high probability. Indeed, a fixed nonzero translation preserves the function with probability $2^(-N/2)$. In the absence of such symmetries every nonzero difference occurs between opposite outputs. Parallel state inner products depend only on this difference, so all $N$ states must be orthogonal, forcing $dim V=N$.

To prove the first assertion, put $A_x=R e_x e_x^T R$. These rank-one positive matrices satisfy $sum_x A_x^2=gamma R prec.curly.eq gamma I$. For independent uniform signs $epsilon_x$, set $X=sum_x epsilon_x A_x$. On the range of $R$, the frame sums over the two level sets are $(I+X)/2$ and $(I-X)/2$. It suffices to bound both $X$ and $-X$ above by $I/2$.

For real symmetric matrices $H,J$ and integers $r gt.eq 0$,
$ "Tr"((H-J)(H^(2r+1)-J^(2r+1))) lt.eq
frac(2r+1,2) "Tr"((H-J)^2(H^(2r)+J^(2r))). $
To verify this, diagonalize $H$ and $J$ separately, expand the trace using the squared overlaps of their eigenvectors, and apply the corresponding scalar inequality. Averaging over the maps that flip one sign, then using $sum_x A_x^2 prec.curly.eq gamma I$, gives
$ bb(E)"Tr" X^(2r+2) lt.eq (2r+1)gamma bb(E)"Tr" X^(2r). $
Induction yields $bb(E)"Tr" X^(2r) lt.eq N(2r gamma)^r$. Every eigenvalue exceeding $1/2$ contributes at least $2^(-2r)$ to the even trace. Markov's inequality with $r=n$ and a union bound for $X$ and $-X$ therefore bound the failure probability by
$ 2N(8n gamma)^n lt.eq 2(4/25)^n arrow.r 0, $
since Hoeffding's inequality gives $gamma lt.eq 1/(100n)$ at the stated budget.

For either level set let $W$ have columns $v_x=R e_x$, regarded as vectors in the range of $R$, on which the frame bound makes $W W^*$ invertible. On the coordinates of the level set the projection onto vectors whose zero extension belongs to $V$ is $T=I-W^*(W W^*)^(-1) W$. Its diagonal entries $t_x$ are at least $1-4gamma$. Set $J_(x y)=T_(x y)^2$. Since $T$ is a real orthogonal projection, the absolute row sum of $I-J$ is
$ 1-t_x^2+t_x-t_x^2=(1-t_x)(1+2t_x) lt.eq 12gamma. $
The Neumann series gives $norm(J^(-1)bold(1)-bold(1))_infinity lt.eq 12gamma\/(1-12gamma)<1$. Hence $w=J^(-1)bold(1)$ is positive and $T op("diag")(w)T$ has unit diagonal. Extending by zero gives the required positive matrix for each indicator. If $gamma=0$ the assertion is immediate. $square.stroked.tiny$

= 4. Thresholds at vanishing error

Let $L=ln(1/epsilon_n) arrow.r infinity$ and let $r$ be the inverse of $I$ on $[1/2,1]$, extended by one above $ln 2$. For each model let $M$ be the least query budget at which all functions have error at most $epsilon_n$.

#table(columns: (auto, auto, auto), align: (left, center, center), stroke: none, inset: 5pt,
 table.header([*Model*], [$(M-n/2)/sqrt(n L)$, $L=o(n)$], [$M/n$, $L/n arrow.r a>0$]),
 [Unrestricted], [$[1/2,1/sqrt(2)]$], [$[r(a/2),r(a)]$],
 [Parallel], [$1/sqrt(2)$], [$r(a)$],
 [Sum of squares], [$1/2$], [$r(a/2)$],
)

Intervals enclose all subsequential limits. To see this, at $q=n/2+b sqrt(n L)+O(1)$ for fixed $b>0$, the two binomial estimates of §1 give $ln gamma=-(2b^2+o(1))L$. At $q=s n+O(1)$ for $1/2<s<1$ they give $ln gamma=-n I(s)+o(n)$. Bracket the threshold by testing slopes just above and below each endpoint, using exact recovery at $n$ for saturation. The powers of $gamma$ in the lower and upper error bounds are respectively $(2,1)$, $(1,1)$ and $(2,2)$. Our argument leaves open whether some functions require $n/2+Omega(sqrt(n))$ unrestricted queries at error $1/3$.

= 5. Formal verification

The #link("https://lucablanchi.it/ai-math/checks/quantum-query-bounds-lean.zip")[Lean supplement] contains the proof sources, a statement correspondence, and instructions for reproducing the verification. The Lean version and all dependency revisions are fixed in the archive.

After installing Elan, Git and Python 3, run `./setup.sh` followed by `./verify.sh` in the extracted directory. The latter builds the proofs and audits their axiom dependencies; only Lean's standard logical axioms are permitted. Expected output is provided in `verification.txt`.

The formalization covers Theorems 1--3, the threshold table, the spectral criterion, universal algorithms, the addressed-parity construction, both halves of the symmetric separation, the one-missing-character proposition and both exact random-function results. The adaptive algorithms include exact readout constructions. The random sum-of-squares result includes the probability estimate at the stated degree budget. Some formal proofs use different arguments; the archive records their correspondence.

= References
<references>
#link("https://scottaaronson.blog/?p=1792")[\[Aar14\]]  Scott Aaronson. The NEW Ten Most Annoying Questions in Quantum Computing.
#emph[Shtetl-Optimized], 13 May 2014, Question 5.

#link("https://doi.org/10.4230/LIPIcs.STACS.2013.446")[\[ABSW13\]]  Andris Ambainis, Artūrs Bačkurs, Juris Smotrovs, and Ronald de Wolf. Optimal quantum
query bounds for almost all Boolean functions. In #emph[30th International Symposium on
Theoretical Aspects of Computer Science (STACS 2013)], LIPIcs 20, pp. 446--453, 2013.

#link("https://arxiv.org/abs/1404.1684v3")[\[AGZ15\]]  Andris Ambainis, Jozef Gruska, and Shenggen Zheng. Exact quantum algorithms have
advantage for almost all Boolean functions. #emph[Quantum Information and Computation],
15(5--6):435--452, 2015.

#link("https://doi.org/10.1145/502090.502097")[\[BBCMW01\]]  Robert Beals, Harry Buhrman, Richard Cleve, Michele Mosca, and Ronald de Wolf.
Quantum lower bounds by polynomials. #emph[Journal of the ACM], 48(4):778--797, 2001.

\[DHLLMSW26\] Yuan Deng, Zihan Hao, Honghao Lin, Qipeng Liu, Vahab Mirrokni, Jianan Shao, and
David P. Woodruff. Beyond the $n \/ 2$ threshold: Quantum query complexity for computing Hamming
weight and symmetric functions. Preprint #link("https://arxiv.org/abs/2611.09809v1")[arXiv:2611.09809v1].

#link("https://doi.org/10.1103/PhysRevLett.81.5442")[\[FGGS98\]]  Edward Farhi, Jeffrey Goldstone, Sam Gutmann, and Michael Sipser. Limit on the speed
of quantum computation in determining parity. #emph[Physical Review Letters], 81:5442--5444, 1998.

#link("https://arxiv.org/html/1911.03071v8")[\[HSSZ24\]]  Christopher Harshaw, Fredrik Sävje, Daniel A. Spielman, and Peng Zhang. Balancing
covariates in randomized experiments with the Gram--Schmidt Walk design. #emph[Journal of the
American Statistical Association], 119(548):2934--2946, 2024.

#link("https://doi.org/10.1016/j.ipl.2010.09.009")[\[Mon10\]]  Ashley Montanaro. Nonadaptive quantum query complexity. #emph[Information Processing
Letters], 110(24):1110--1113, 2010.

#link("https://doi.org/10.4007/annals.2015.182.1.8")[\[MSS15\]]  Adam W. Marcus, Daniel A. Spielman, and Nikhil Srivastava. Interlacing families II:
Mixed characteristic polynomials and the Kadison--Singer problem. #emph[Annals of Mathematics],
182(1):327--350, 2015.

#link("https://doi.org/10.1017/CBO9781139814782")[\[OD14\]] Ryan O’Donnell. _Analysis of Boolean Functions_. Cambridge University Press, 2014.

#link("https://doi.org/10.1016/0097-3165%2876%2990024-8")[\[Rot76\]]  Oscar S. Rothaus. On \"bent\" functions. #emph[Journal of Combinatorial Theory, Series
A], 20(3):300--305, 1976.

#link("https://doi.org/10.1007/s11856-011-0194-2")[\[SS12\]]  Daniel A. Spielman and Nikhil Srivastava. An elementary proof of the restricted
invertibility theorem. #emph[Israel Journal of Mathematics], 190:83--91, 2012.


#link("https://doi.org/10.1109/SFCS.1998.743486")[\[vD98\]]  Wim van Dam. Quantum oracle interrogation: Getting all information for almost half the
price. In #emph[39th Annual Symposium on Foundations of Computer Science (FOCS 1998)], pp.
362--367, 1998.
