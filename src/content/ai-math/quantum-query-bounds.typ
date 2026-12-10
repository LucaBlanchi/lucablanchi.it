#show: paper.with(
  title: "Worst-Case Quantum Query Complexity of Total Boolean Functions at Small Error",
  abstract: "For each fixed error strictly between zero and 1/10, some total n-bit Boolean function requires n/2 + Ω(√n) quantum queries. This matches the excess in van Dam’s interrogation algorithm. The lower bound comes from restricting low-degree Fourier amplitudes to a subset of the even-parity inputs. At smaller errors the binomial tail controls three different quantities: unrestricted error lies between a constant times its square and the tail itself, parallel error has the order of the tail on even input lengths, and the sum-of-squares relaxation has the order of its square. At n − 1 queries we determine the unrestricted worst-case error and the parallel error of every bent function.",
  date: "2026-12-10",
)
#set heading(numbering: none)

= 1. Unrestricted queries

For a total Boolean function $f$ on $n$ bits, let $e_q(f)$ be its least worst-input error with at most $q$ bit-oracle queries. Write $E(n,q)=max_f e_q(f)$ and $M(n,epsilon)=min\{q:E(n,q) lt.eq epsilon\}$. Van Dam recovered the whole input with $n\/2+O(sqrt(n))$ queries at fixed error \[vD98\]. For one output bit parity requires $ceil.l n/2 ceil.r$ queries \[FGGS98\]. Deng et al. obtained an excess of order $n^(1/3)$ for symmetric functions and asked whether a general function can require order $sqrt(n)$ extra queries \[DHLLMSW26, §1.1; Aar14\].

*Theorem 1.* Fix $0<epsilon_0<1\/10$. For all sufficiently large $n$, uniformly in $0<epsilon lt.eq epsilon_0$,
$ M(n,epsilon)=n/2+Theta_(epsilon_0)(min\{n,sqrt(n ln(1/epsilon))\}). $

Let $N=2^n$, $Z tilde.op "Bin"(n,1/2)$ and $gamma=Pr[Z>q]$. The span $V$ of the characters $chi_S(x)=(-1)^(sum_(i in S)x_i)$ of degree at most $q$ has dimension $N alpha$, where $alpha=1-gamma$. In counting measure its orthogonal projection $P$ has diagonal $alpha$. Both output probabilities of a $q$-query algorithm are sums of squared moduli of functions in $V$: in the phase basis each query multiplies an amplitude by one or a coordinate character, and the square root of a measurement effect takes linear combinations of the final amplitudes \[BBCMW01, ABSW13\].

*Lemma (compression).* If the principal submatrix $P[A]$ has norm at most $beta<1$ on a set of density $t>0$, then
$ e_q(bold(1)_A) gt.eq frac((1-beta)t,(1-beta)t+beta(1-t)). $
Indeed restriction from $V$ to $A$ has squared norm $parallel P[A] parallel$. Summing over the accepting amplitudes bounds $sum_A p$ by $beta sum_x p(x)$ for their acceptance probability $p$. At error $e$, $sum_A p gt.eq N t(1-e)$ and $sum_(A^c)p lt.eq N(1-t)e$. Rearrangement gives the claim.

*Tail bounds.* For every $0 lt.eq q lt.eq n$,
$ gamma^2/32 lt.eq E(n,q) lt.eq gamma. $
Apply restricted invertibility \[SS12, Theorem 2\] to the columns of $R=I-P$, with selection parameter $1/2$. Its stable rank is $N gamma$, its mean squared column norm is $gamma$, and its column Gram is $R$. When $N gamma gt.eq 4$ this gives $|A| gt.eq floor.l N gamma/4 floor.r gt.eq N gamma/8$ and $R[A] succ.curly.eq (gamma/4)I$. The compression bound is at least $(1-beta)t gt.eq gamma^2/32$. For $1 lt.eq N gamma<4$, a singleton gives $(1-beta)t=gamma/N gt.eq gamma^2/3$. For the upper bound, query in parallel the uniform superposition over subsets of size at most $q$, padding each list with inactive queries. After the phases $chi_S(x)$ are applied, a Hadamard transform gives the correct input $x$ with probability $alpha$ \[vD98\]. This includes exact recovery when $gamma=0$.

*The parity restriction.* On the even-parity inputs $H$, complementary characters agree. One normalized restriction per complement pair forms an orthonormal basis. For $q gt.eq floor.l n/2 floor.r$ each pair is represented, and
$ P[H]=(I+B)/2, quad B_(x x)=theta=2alpha-1, $
where $B$ projects onto the doubly represented pairs. Factor $B=U U^*$ with orthonormal columns. The frame partition theorem \[MSS15, Corollary 1.5\] partitions its rows into two sets on either of which the Gram matrix has norm at most $(1/sqrt(2)+sqrt(theta))^2$. The larger set has density at least $1/4$ in the full cube. With $beta=(1+(1/sqrt(2)+sqrt(theta))^2)/2$, compression therefore gives $E(n,q) gt.eq (1-beta)/(1+2beta)$ whenever $beta<1$. At $theta=0$ this equals $1/10$. For $q=floor.l n/2+c sqrt(n) floor.r$, the central limit theorem gives $theta arrow.r 2 Phi(2c)-1$, with $Phi$ the standard normal distribution function. Choosing $c>0$ small proves $M(n,epsilon_0)>q$ for all large $n$.

*Proof of Theorem 1.* Write $L=ln(1/epsilon)$ and $I(s)=s ln(2s)+(1-s)ln(2(1-s))$, with $I(1)=ln 2$. For $q gt.eq n/2$, Chernoff gives $gamma lt.eq exp(-n I(q/n))$, where $I(s) gt.eq 2(s-1/2)^2$. Thus interrogation at $min(n,ceil.l n/2+sqrt(n L/2) ceil.r)$ suffices. For a lower estimate on the tail, tilt the binomial law to $p=(q+1)/n+1/sqrt(n)$ whenever $p<1$. The interval $|Z-n p| lt.eq sqrt(n)$ lies above $q$ and has tilted probability at least $3/4$ by Chebyshev. On it the likelihood ratio gives
$ gamma gt.eq (3/4) exp(-n I(p)-sqrt(n) ln(p/(1-p))). $
For $q lt.eq 5n/8$ and large $n$, $p lt.eq 3/4$. Taylor expansion at $1/2$ bounds $-ln gamma$ by $C(1+(q-n/2)^2/n)$. Taking $q=floor.l n/2+c min(n,sqrt(n L)) floor.r$ with $c$ small now gives $gamma^2/32>epsilon$ for large $L$. For bounded $L$ use the parity restriction. $square.stroked.tiny$

= 2. Parallel queries

Write $e_q^("par")(f)$ and $E^("par")(n,q)$ for the corresponding parallel errors. The final states of a parallel algorithm have the form $psi_x=sum_(|S| lt.eq q)chi_S(x)v_S$, with orthogonal $v_S$ and $sum_S parallel v_S parallel^2=1$. Group the query-register basis states by the set of indices appearing an odd number of times in active registers. These groups remain orthogonal after a common final unitary \[Mon10\].

*Bent functions.* Suppose $F=(-1)^f$ has normalized Fourier coefficients of modulus $1/sqrt(N)$ \[Rot76\]. Then
$ gamma/4 lt.eq (1-sqrt(alpha))/2 lt.eq e_q^("par")(f) lt.eq gamma . $
Indeed for $K=N^(-1)sum_x F(x)psi_x psi_x^*$, a measurement effect $G$ for output zero gives uniform-input success $(1+"Tr"((2G-I)K))/2 lt.eq (1+parallel K parallel_1)/2$. In the normalized basis of nonzero $v_S$, the entries of $K$ are $parallel v_S parallel parallel v_T parallel hat(F)(S triangle.stroked.t T)$. Thus $parallel K parallel_F^2=1/N$ and $"rank" K lt.eq N alpha$, giving $parallel K parallel_1 lt.eq sqrt(alpha)$. Interrogation supplies the upper bound. An explicit example on $n=2m$ bits is $f(x,y)=x dot y mod 2$: summing over $x$ first gives $hat(F)(s,t)=2^(-m)(-1)^(s dot t)$.

*Theorem 2 (one missing character).* With $n-1$ queries,
$ E(n,n-1)=frac(1,1+(N-1)^2), quad e_(n-1)^("par")(f)=frac(1,2(N+1)) quad "for bent" f . $

*Proof.* The parallel interrogation states, multiplied by the unobservable full-parity phase, form a regular simplex: distinct states $phi_x,phi_y$ have inner product $-1/(N-1)$ by character orthogonality. Let $A,B$ be the two nonempty level sets of sizes $a,b$. The within-class difference spaces are orthogonal. Their common complement in the simplex span is the line through $s=sum_(x in A)phi_x=-sum_(y in B)phi_y$. Each state is its class mean ($s/a$ or $-s/b$) plus a within-class difference vector. Since $parallel s parallel^2=a b/(N-1)$, the squared masses on the common line are $c_A=b/(a(N-1))$ and $c_B=a/(b(N-1))$. Output the class on each difference space, and on the line output $A$ with probability $c_A/(c_A+c_B)$. Both errors equal
$ frac(c_A c_B,c_A+c_B)=frac(a b,(N-1)(a^2+b^2)). $

For a singleton $A=\{x_0\}$ the accepting amplitude vector $g(x)$ has vanishing full-parity coefficient. Isolating $g(x_0)$ gives $sqrt(1-e) lt.eq (N-1)sqrt(e)$, with equality attained by the simplex measurement. Singletons and their complements are the only functions requiring $n$ exact queries \[AGZ15, Theorem 6\] (for $n lt.eq 2$ this follows by inspection). This proves the first formula.

For a bent function $|a-b|=sqrt(N)$. For any parallel algorithm let
$ w=sum_(x in A)chi_([n])(x)psi_x=-sum_(y in B)chi_([n])(y)psi_y . $
For each proper $S$ the coefficient of $v_S$ in $w$ is $N hat(F)(S triangle.stroked.t [n])/2$, since $bold(1)_A=(1+F)/2$. Hence $parallel w parallel^2=N/4$. If effect $G$ detects $A$ with error at most $e$, the two expressions for $w$ give $parallel G^(1/2)w parallel lt.eq b sqrt(e)$ and $parallel (I-G)^(1/2)w parallel lt.eq a sqrt(e)$. Adding squares gives $e gt.eq N/(4(a^2+b^2))=1/(2(N+1))$. The simplex attains equality since $a b=N(N-1)/4$. $square.stroked.tiny$

In particular the worst parallel error at this budget lies between $1/(2(N+1))$ and $1/(2(N-1))$ for even $n$. The unrestricted maximum has order $N^(-2)$.

= 3. Sums of squares

Let $C$ be the cone of sums of squared moduli from $V$. Write $E_("SOS")$ for the worst uniform approximation error over Boolean functions when $p,1-p in C$. The cone consists of diagonals of positive matrices $K=P K P$. It is closed since bounded diagonals bound the trace. Testing individual squares gives $C^*=\{lambda in bb(R)^N:P op("diag")(lambda) P succ.curly.eq 0\}$.

*Theorem 3.* With $lambda_-(x)=max(0,-lambda(x))$,
$ E_("SOS")=max_(lambda in C^*,parallel lambda parallel_1=1)parallel lambda_- parallel_1, quad
gamma^2/32 lt.eq E_("SOS") lt.eq min(1/2,frac(gamma^2,gamma^2+alpha^2)). $

*Proof.* Call the maximum $d$. Since $1 in C$, $d lt.eq 1/2$. For a maximizing dual vector, approximate the indicator of its negative set by $p$ with error $e$. Then $0 lt.eq ⟨lambda,p⟩ lt.eq e-d$. Conversely every vector with entries in $[d,1-d]$ pairs nonnegatively with every normalized dual vector and therefore belongs to $C$. Both $d+(1-2d)f$ and its complement lie in this box. This proves the equality. The compression argument in §1 uses only the accepting sum of squares and supplies the lower bound.

For $gamma>0$, let $A$ be the negative set of any normalized dual vector and $L$ its negative mass. Apply the Gram--Schmidt Walk to the unit vectors $R e_x/sqrt(gamma)$, $x in A$. Its mean-zero signing has covariance bounded by the projection onto their span \[HSSZ24, supplement, Theorem 6.3\*, (S29)\]. Extending the signs $z$ by zero off $A$ therefore gives $bb(E)[R z z^T R] prec.curly.eq gamma R$, so $bb(E)|(R z)_x|^2 lt.eq gamma^2$ everywhere. Off $A$ this bounds $bb(E)|(P z)_x|^2$ from above. On $A$, $|z_x|=1$ and the reverse triangle inequality in $L^2$ bounds it from below by $(1-gamma)^2$. Testing on $P z$ and averaging yields $0 lt.eq gamma^2(1-L)-alpha^2 L$. For $q=n$ every nonnegative function is a square. $square.stroked.tiny$

At $q=n-1$ the relaxation is tight in the worst case. Take $lambda(x_0)=-1/(N-1)$ and one elsewhere. Vanishing of the full-parity coefficient gives $|g(x_0)|^2 lt.eq (N-1)sum_(x eq.not x_0)|g(x)|^2$ for every $g in V$. This dual vector attains the unrestricted value in Theorem 2 after normalization.

= 4. Thresholds at vanishing error

Let $L=ln(1/epsilon_n) arrow.r infinity$ and let $r$ be the inverse of $I$ on $[1/2,1]$, extended by one above $ln 2$. For each model let $M$ be the least query budget at which all functions have error at most $epsilon_n$.

#table(columns: (auto, auto, auto), align: (left, center, center), stroke: none, inset: 5pt,
 table.header([*Model*], [$(M-n/2)/sqrt(n L)$, $L=o(n)$], [$M/n$, $L/n arrow.r a>0$]),
 [Unrestricted], [$[1/2,1/sqrt(2)]$], [$[r(a/2),r(a)]$],
 [Parallel], [$1/sqrt(2)$], [$r(a)$],
 [Sum of squares], [$1/2$], [$r(a/2)$],
)

Intervals enclose all subsequential limits. To see this, at $q=n/2+b sqrt(n L)+O(1)$ for fixed $b>0$, the two binomial estimates of §1 give $ln gamma=-(2b^2+o(1))L$. At $q=s n+O(1)$ for $1/2<s<1$ they give $ln gamma=-n I(s)+o(n)$. Bracket the threshold by testing slopes just above and below each endpoint, using exact recovery at $n$ for saturation. The powers of $gamma$ in the lower and upper error bounds are respectively $(2,1)$, $(1,1)$ and $(2,2)$. In the parallel lower bound at odd input lengths one uses the inner product on the first $n-1$ bits: fixing the last bit to zero simulates queries to it for free. The shift of the center by $1/2$ leaves both limits unchanged. At fixed error this same family requires $n/2+Theta(sqrt(n))$ parallel queries for $0<epsilon<(1-1/sqrt(2))/2$ by the central limit theorem. Whether an unrestricted lower bound of this order holds at error $1/3$ remains open.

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

#link("https://doi.org/10.1016/0097-3165%2876%2990024-8")[\[Rot76\]]  Oscar S. Rothaus. On \"bent\" functions. #emph[Journal of Combinatorial Theory, Series
A], 20(3):300--305, 1976.

#link("https://doi.org/10.1007/s11856-011-0194-2")[\[SS12\]]  Daniel A. Spielman and Nikhil Srivastava. An elementary proof of the restricted
invertibility theorem. #emph[Israel Journal of Mathematics], 190:83--91, 2012.

#link("https://doi.org/10.1109/SFCS.1998.743486")[\[vD98\]]  Wim van Dam. Quantum oracle interrogation: Getting all information for almost half the
price. In #emph[39th Annual Symposium on Foundations of Computer Science (FOCS 1998)], pp.
362--367, 1998.
