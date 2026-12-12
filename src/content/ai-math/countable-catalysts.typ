#show: paper.with(
  title: "Countable Catalysts and Sharp Rates in Approximate Majorization",
  abstract: "Given finite probability vectors p and q, we minimize the total variation distance between n-dimensional probability vectors x and y such that p ⊗ x majorizes q ⊗ y. For distinct spectra, an unchanged countable catalyst exists exactly when the Rényi entropy of p is strictly smaller at every finite order at least one. When H(p) < H(q), the nearest intersections of the Rényi entropy curves on either side of one determine the decay exponent. When H(p) ≥ H(q), the cost is asymptotic to C/(log n)ᵏ, where k is the first order at which the moments of the information content differ. We compute C and determine the limiting law of the rescaled information content of every asymptotically optimal catalyst in this regime.",
  date: "2026-12-12",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let tv = math.op("TV")
#let var = math.op("Var")
#let sign = math.op("sgn")

= 1. Main results

Write $p succ q$ if the sum of the $j$ largest entries of $p$ is at least the corresponding sum for $q$ for every $j$, padding with zeros as needed. A catalyst is a probability vector $x$ for which $p ⊗ x succ q ⊗ x$. Consider
$ p=(9/10,1/20,1/20), quad q=(1/2,1/2,0). $
A catalyst with $d$ positive entries would require $3d lt.eq 2d$. Yet a countable catalyst exists, even with finite entropy. How closely can finite catalysts approximate this transformation?

Let $Delta_n$ be the probability simplex on $n$ points. We study
$ E_n (p,q)=inf \{ tv(x,y): x,y in Delta_n, quad p ⊗ x succ q ⊗ y \}, $
where $tv(x,y)=norm(x-y)_1/2$ and $inf emptyset=infinity$. The output on the first factor is exactly $q$ and the output factors are independent. Unless otherwise stated, $p,q$ have common finite length $m$ and distinct decreasing rearrangements. We use natural logarithms and omit zero entries from information moments. Put
$ M_j (p)=sum_i p_i (-log p_i)^j, quad H=M_1, quad V=M_2-H^2. $
For $alpha>0$ let $H_alpha (p)=log(sum_i p_i^alpha)/(1-alpha)$, with $H_1=H$ by continuity.

Klimesh and Turgut characterized finite catalysis, also called trumping [1, 2]. Aubrun and Nechita [3] characterized the closure obtained by varying one of the vectors in the transformation. Klimesh [1, p. 22] also asked about infinite catalysts with summable powers above a prescribed order. For probability vectors we obtain the following answer at order one.

*Theorem 1.* A finite or countable catalyst exists if and only if
$ H_alpha (p)<H_alpha (q) quad (1 lt.eq alpha<infinity). $
In that case one can choose $x$ with $sum_i x_i^(1-delta)<infinity$ for some $0<delta<1$.

For the example above, $H_alpha (p) lt.eq H(p)<log 2=H_alpha (q)$ for $alpha gt.eq 1$. The rate of approximation depends on orders below one as well.

*Theorem 2.* Suppose $H(p)<H(q)$. Let $alpha_(-)$ and $alpha_(+)$ be the nearest orders below and above one, respectively, in $(0,infinity)$ at which the Rényi entropies agree. Set
$ b=alpha_(-)/(1-alpha_(-)), quad a=alpha_(+)/(alpha_(+) -1), $
assigning zero to a term whose intersection is absent. Then
$ lim_(n -> infinity) (-log E_n (p,q))/(log n)=1/(a+b), $
with $-log 0=1/0=infinity$. A tangency counts as an intersection.

In our example $alpha_(-) approx 0.464823$ is the unique root in $(0,1)$ of $1.8^alpha+2(0.1)^alpha=2$, by strict convexity and the root at one. Thus $E_n=n^(-beta+o(1))$ with $beta=1/alpha_(-)-1 approx 1.151356$. Section 5 gives an explicit catalyst at the critical power.

Gour et al. [4, Theorem 69] give a joint error of $exp(-Omega(sqrt(log n)))$ in the favourable entropy regime. Section 2 compares the two error criteria. In the reverse direction, for uniform input of length $m$ and pure output, Ng et al. [5, Eq. (3)] obtained $(m-1)/(1+(m-1)j)$ at $n=m^j$. At equal entropy the first nonzero difference of higher moments determines the scale. Related uses of information variance for correlated catalysts and of higher moments as majorization monotones appear in [6, 7].

*Theorem 3.* Suppose $H(p) gt.eq H(q)$. Let $k$ be the least positive integer with $Delta=M_k (p)-M_k (q) != 0$. Put $r=k-1$, $s=sign Delta$ and choose $a,b in \{0,1\}$ with $(-1)^b=s$ and $r-a-b=2d$ for an integer $d gt.eq 0$. Then
$ lim_(n -> infinity) (log n)^k E_n (p,q)=C=frac(abs(Delta),k B), quad
 B=frac(d! (d+a+b)! (d+a)! (d+b)!,r! (r+1)!). $
For every feasible sequence of cost $(C+o(1))/(log n)^k$, the law of $frac(-log x_i,log n)$ under $i tilde.op x$ converges weakly to a common probability law on $[0,1]$. It is uniform for $r=0$ and has the density given in §6 for $r gt.eq 1$. The same holds for $y$.

The information law determines the spectrum: an atom of mass $w$ at $t$ accounts for $w exp(t)$ entries. Finite support thus ensures that $k$ exists. The first two cases give $C=H(p)-H(q)$ and $C=abs(V(p)-V(q))$, respectively. For $k=3$ we obtain $4 abs(Delta)$ for positive $Delta$ and $2 abs(Delta)$ for negative $Delta$.

Every order occurs for equal support sizes. Use the positive and negative parts of the coefficients of $(1-z)(1-2z)^k$ as multiplicities at weights $2^(-j)$ for the coefficient of $z^j$. The zeros at one and at $1/2$ give equal lengths and equal masses. After common normalization, the power-sum difference has a zero of order $k$ at $alpha=1$ by substitution of $z=2^(-alpha)$. Interchange the spectra if necessary.

= 2. A convolution formula

For a finite or countable probability vector $v$ put
$ G_v (t)=sum_i (v_i-exp(-t))_+, quad mu_v=sum_(v_i>0) v_i delta_(-log v_i). $
If $S_j (v)$ is the sum of the $j$ largest entries, then
$ G_v (t)=sup_(j gt.eq 0) \{S_j (v)-j exp(-t)\}, quad S_j (v)=inf_t \{G_v (t)+j exp(-t)\}. $
A threshold between consecutive entries gives equality, with a limit at zero if needed. Thus majorization is pointwise comparison of the functions $G$. Factoring out each $x_i$ gives $G_(v ⊗ x)=G_v ∗ mu_x$. Equivalently, $G_v$ is the distribution function of $I_v+Z$, where $I_v$ has law $mu_v$ and $Z$ is an independent standard exponential.

Put $J=G_p-G_q$. It vanishes for $t lt.eq 0$ and $abs(J(t)) lt.eq m exp(-t)$ for $t gt.eq 0$. Integrating first for $"Re" u>0$ and continuing analytically gives
$ Phi(u)=integral_RR exp(-u t) J(t) dif t
 =frac(sum_i p_i^(1+u)-sum_i q_i^(1+u),u(1+u)) quad ("Re" u> -1), $
with $Phi(0)=H(q)-H(p)$. Distinct spectra imply $Phi$ is not identically zero.

Define $D_n=min_(x in Delta_n) sup_t (-(J ∗ mu_x)(t))$. By [8, Proposition 5], the total variation distance from $w$ to the vectors majorized by $v$ is $max_j (S_j (w)-S_j (v))$ for finite vectors of equal length. The two threshold formulas identify this maximum with $sup_t (G_w (t)-G_v (t))$. Hence
$ D_n lt.eq E_n lt.eq D_(floor(n/m)) quad (n gt.eq m). $
Indeed, $q ⊗ y$ approximates $q ⊗ x$ at cost $tv(x,y)$. Conversely, for $z$ of length $floor(n/m)$, let $w$ be closest to $q ⊗ z$ among vectors majorized by $p ⊗ z$. Take $x=q ⊗ z$ and $y=w$, padding with zeros. Tensoring preserves majorization, so $p ⊗ q ⊗ z succ q ⊗ w$.

= 3. Positive convolution multipliers

Turgut [2] constructs positive polynomial multipliers. For a bounded interval of positivity we need a two-sided sequence with prescribed exponential moments. The tail correction uses the geometric convolution series in the proof of the Ruzsa–Székely lemma, also used by Mattner and reproduced in [9, Lemma 1]. Here both exponential weights must survive that correction. For compactly supported noise see Fritz [10, Theorem 1.1 and Remark 5.7].

*Lemma 4.* Suppose $0 lt.eq l<1 lt.eq U<infinity$, $f(z)=sum_(j gt.eq 0) f_j z^j$ has real coefficients, $sum abs(f_j) U^j<infinity$, and $f>0$ on $[l,U]$. There are $eta>0$ and a nonzero sequence $c_i gt.eq 0$ such that, coefficientwise,
$ f ∗ c gt.eq eta abs(f) ∗ c, quad sum_(i gt.eq 0)c_i U^i + sum_(i<0)c_i l^i < infinity, $
where $abs(f)$ denotes the absolute coefficients. If $l=0$, omit negative indices, set $c_i=0$ there and, for any prescribed $0<rho<1/U$, require $c_i gt.eq rho^i$ for $i gt.eq 0$.

*Proof.* Choose $eta$ so that $F=f-eta abs(f)$ is positive on the interval. Truncate $F=P+R$ so that $min P>3 delta$ there and $sum abs(R_j) U^j<delta$ for some $delta>0$. Enlarge the interval to $[l',U']$ with $P>2 delta$, $U'>U$ and $0<l'<l$ if $l>0$. For $l=0$ take $l'=0$ and $U'<1/rho$.

We seek $P ∗ g gt.eq delta g$. Set $g_0=1$ and prescribe $g_(i-1)/g_i=t_i$ with nondecreasing ratios, constant at $l'$ far to the left and $U'$ far to the right, with increments at most $epsilon$. For $l=0$ set $g_i=0$ for $i<0$, $t_i=0$ for $i lt.eq 0$, and use the recurrence for $i>0$ with positive ratios. Both tails are summable with the stated weights since $l'/l<1$ on the bilateral left tail and $U/U'<1$ on the right.

For $g_i>0$, replacing the factors of $t_i dots.c t_(i-j+1)$ one at a time by $t_i$ gives
$ abs(frac((P ∗ g)_i,g_i)-P(t_i))
 lt.eq epsilon sum_(j=2)^("deg" P) abs(P_j) (U')^(j-1) frac(j(j-1),2). $
A product crossing the unilateral boundary contains $t_0=0$. Choose $epsilon$ so the right side is below $delta$. This proves the claimed bound, including the zero part of the unilateral sequence.

Set $c=g ∗ sum_(j gt.eq 0)(abs(R)/delta)^(∗ j)$, starting with unit mass at zero. The weight $max(l^i,U^i)$ is submultiplicative in the bilateral case, and the unilateral weight is $U^i$. The weighted norm of $abs(R)/delta$ is less than one. Convolution with the series therefore gives
$ F ∗ c gt.eq delta c-abs(R) ∗ c=delta g. $
For $l=0$ we have $c_i gt.eq g_i gt.eq rho^i$ on the nonnegative indices. $square.stroked.tiny$

*Lemma 5.* Let $0 lt.eq B<1$. Suppose $J$ is continuous, vanishes on $(-infinity,0]$, and $integral_0^infinity exp(B t)(abs(J(t)) dif t+abs(dif J)(t))<infinity$, with $abs(dif J)$ its variation measure. If its Laplace transform is positive on $[-B,A]$ for $0<A<infinity$, there exist $h>0$ and nonzero nonnegative weights satisfying
$ sum_(i in ZZ)c_i J(t-i h) gt.eq 0 quad (t in RR), quad
 sum_(i<0)c_i exp(-A i h)+sum_(i gt.eq 0)c_i exp(B i h)<infinity. $
If positivity holds on $[-B,infinity)$ and $J>0$ immediately to the right of zero, we can take $c_i=0$ for $i<0$ and $c_i=m_i exp(-i h)$ for positive integers $m_i$ for $i gt.eq 0$.

*Proof.* Take $b_j$ to be the minimum on $[j h,(j+1)h]$. The step function of minima approximates $J$ in weighted $L^1$ with error at most $h exp(B h) integral exp(B t) abs(dif J)(t)$. Its transform is
$ (integral_0^h exp(-u t) dif t) sum_(j gt.eq 0)b_j exp(-u j h). $
Uniform convergence on $[-B,A]$ gives positivity for small $h$. Apply Lemma 4 with $l=exp(-A h)$ and $U=exp(B h)$. On cell $j$ the desired convolution is bounded below by $(b ∗ c)_j$.

For the half-line suppose $J>0$ on $(0,d)$. For $h<d/8$ the step functions are uniformly positive on $[d/4,d/2]$. Their negative parts start beyond $3d/4$ and have uniformly bounded integrals. The positive contribution thus dominates uniformly for all large $u$. Use compact convergence for the remaining interval. Since $b_0=0$ and $b_1>0$, dividing the series by $z$ gives strict positivity on $[0,U]$.

Choose $exp(-h)<rho<1/U$ in Lemma 4. Replace $c_i$ by $exp(-i h) floor(D exp(i h)c_i)/D$. As $exp(i h)c_i gt.eq 1$, the relative error is at most $1/D$. For $D>max(1,1/eta)$ the coefficientwise margin preserves positivity wherever the absolute convolution is positive. Multiplying by $D$ gives the required weights. $square.stroked.tiny$

*Proof of Theorem 1.* If $J ∗ mu_x gt.eq 0$, it is integrable and nonzero since its transform is $Phi$ times a strictly positive function on the nonnegative axis. Its transform is therefore strictly positive there, including at zero, even if $H(x)$ is infinite. This gives the stated inequalities.

Conversely, those inequalities give $Phi>0$ on $[0,infinity)$ and hence on $[-B,infinity)$ for some small $B>0$. Cancel common entries. The largest remaining entry belongs to $p$, by considering large orders. Translating the start of the support of $J$ to zero gives the initial positivity of Lemma 5. The derivative is $O(exp(-t))$ at infinity. Take $m_i$ copies of $exp(-i h)$ and normalize by their total mass. Normalization translates and rescales the convolution by a positive factor. The sum of powers of order $1-B$ is finite by the weighted bound. $square.stroked.tiny$

= 4. A boundary condition for Dirichlet multipliers

Pereira and Plosker [11, Corollary 4.11] related positivity of Dirichlet polynomials to complete monotonicity after multiplication. Their Conjecture 1 in [12] asks for an extension to series with a simple zero at the boundary of convergence. We distinguish a holomorphic zero from a first-order limit there. Recall that complete monotonicity means $(-1)^j F^((j)) gt.eq 0$ for every $j gt.eq 0$.

*Theorem 6.* Let $zeta(s)=sum_(j gt.eq 1) a_j exp(-lambda_j s)$ have real coefficients, $0<lambda_1<lambda_2<dots.c -> infinity$ and $sum abs(a_j) exp(-lambda_j)<infinity$. Suppose $zeta(1)=0$ and $lim_(u arrow.b 0) zeta(1+u)/u in (0,infinity)$. There exists a nonzero generalized Dirichlet series $zeta_2$ with positive coefficients and positive exponents, absolutely convergent at one, such that
$ frac(zeta(s) zeta_2 (s),s(s-1)) $
is completely monotone on $(1,infinity)$ if and only if $zeta(s)>0$ for $s>1$ and
$ sum_(j gt.eq 1)(lambda_(j+1)-lambda_j) abs(sum_(i lt.eq j) a_i exp(-lambda_i))<infinity. $
The multiplier can have positive integer coefficients and exponents in arithmetic progression. The summability condition is automatic if $zeta$ extends holomorphically across one.

*Proof.* Set $S(t)=sum_(lambda_j lt.eq t)a_j exp(-lambda_j)$ and $J=S ∗ k$ with $k(t)=exp(-t) bold(1)_(t gt.eq 0)$. Both functions have bounded variation and $J$ is continuous. The translation inequality $norm(S-S(⋅-v))_1 lt.eq abs(v) var(S)$ follows by integration against the variation measure. Hence
$ norm(S-J)_1 lt.eq var(S) integral_0^infinity v k(v) dif v=var(S). $
The condition is precisely $S in L^1$, equivalently $J in L^1$. For $u>0$ the Laplace transform of $J$ is $zeta(1+u)/(u(1+u))$.

Write $zeta_2 (1+u)$ as the transform of a finite positive measure $nu$ on $[0,infinity)$. Bernstein's theorem and uniqueness of Laplace transforms imply $J ∗ nu gt.eq 0$ (weight both measures by $exp(-t)$ first). The limit at zero gives this convolution finite positive mass by monotone convergence, hence $zeta(s)>0$ for $s>1$.

Choose $M$ with $a=nu([0,M])>b=nu((M,infinity))$ and put $I_T=integral_0^T abs(J(t)) dif t$. The part of the convolution from $[0,M]$ differs from $a J$ in $L^1$ by at most $a M var(J)$. The rest has norm at most $b I_T$ on $[0,T]$, since $J$ vanishes at negative arguments. Thus $(a-b)I_T lt.eq norm(J ∗ nu)_1+a M var(J)$ uniformly in $T$.

Conversely, the two conditions and the assumed limit make the transform of $J$ positive on $[0,infinity)$. The first nonzero coefficient is positive by dominance at large $s$. Immediately after its exponent $lambda_j$, we have $J(t)=a_j exp(-lambda_j)(1-exp(-(t-lambda_j)))$. Translate the start of the support to zero and apply Lemma 5 with $B=0$. For any $tau>0$ put
$ zeta_2 (s)=sum_(i gt.eq 0)m_i exp(-(tau+i h)s). $
This converges at one. The product in the theorem at $s=1+u$ is the Laplace transform of the nonnegative convolution in Lemma 5 with the original $J$, shifted right by $tau$ and scaled by $exp(-tau)$.

Finally, if $zeta$ extends across one, the Fourier transform of $exp(-epsilon t) S(t)$ is $zeta(1+epsilon+"i" xi)/(epsilon+"i" xi)$. Near zero it converges locally uniformly to a smooth function as $epsilon arrow.b 0$ by removability. Choose a Schwartz function $psi$ of integral one whose smooth Fourier transform is supported in that neighbourhood. Passing to the limit in tempered distributions shows that $psi ∗ S$ has smooth compactly supported Fourier transform and is integrable. Also $norm(S-psi ∗ S)_1 lt.eq var(S) integral_RR abs(v psi(v)) dif v$. $square.stroked.tiny$

This proves the conjectured implication for a simple analytic zero. The summability condition also follows from $sum lambda_j abs(a_j) exp(-lambda_j)<infinity$ by writing $S$ as the negative tail. In particular the existence criterion of Theorem 1 extends to countable vectors of finite entropy. Apply Theorem 6 to $sum p_i^s-sum q_i^s$, grouping equal entries and shifting the exponents by a common positive constant if needed. Finite sums may be padded with zero coefficients. The integer multiplicities give the catalyst upon normalization. Necessity follows as in §3 since $J$ is integrable by the translation estimate and the largest unequal entry excludes identical power sums.

*First-order boundary zeros.* For $2^j lt.eq n<2^(j+1)$, $j gt.eq 1$, put $d_n=(-1)^j/(j 2^j)$. For $0<epsilon<1$ set
$ A(z)=1+epsilon sum_(n gt.eq 2)d_n z^n, quad zeta(1+u)=exp(-u)(1-exp(-u))A(exp(-u)). $
The coefficients of $(1-z)A(z)$ are absolutely summable since $(d_n)$ has bounded variation. The partial sums of $d_n$ lie in $[-1,0]$, giving $A(z) gt.eq 1-epsilon$ on $[0,1)$, and $A(1)=1-epsilon log 2$.

For $abs(z) lt.eq 1$ set $h=abs(1-z)$ and choose $2^J lt.eq 1/h<2^(J+1)$. Through block $J$ the difference from the sum at one is at most $2h sum_(j=1)^J 2^j/j=o(1)$ by $abs(z^n-1) lt.eq n h$. Later blocks contribute at most $sum_(j>J)2/(h j 2^j)=O(1/J)$ by geometric summation, and the alternating tail at one tends to zero. Thus $zeta(1+u)/u -> A(1)$ even within $"Re" u gt.eq 0$. But $S$ on successive unit intervals takes the coefficients of $A$ up to a shift. Their absolute sum diverges, so no such multiplier exists.

= 5. The polynomial exponent

*Proof of Theorem 2.* Put $A_* = alpha_(+) -1$ and $B_* = 1-alpha_(-)$, using $infinity$ and $1$, respectively, for absent intersections. Then $Phi>0$ on $(-B_*,A_*)$.

*Necessary dimension.* For $x in Delta_n$ set $F=J ∗ mu_x$, $epsilon=sup(-F)$, $L=log n$ and $h_x=H(x)$. If a zero exists, $epsilon>0$ by strict positivity of the transform of a nonzero nonnegative function. At a real zero $u> -1$ of multiplicity $d$, the integral of $exp(-u t)F(t)$ vanishes. Put $tau=L^(-2)$ and $F_(-)=max(-F,0)$. Then
$ 2 integral_RR exp(-u t) F_(-) (t) dif t
 gt.eq abs(Phi(u+"i" tau)) abs(sum_i x_i^(1+u+"i" tau))
 gt.eq c L^(-2d) sum_i x_i^(1+u). $
The first inequality uses the absolute integral. The first factor on the right of that inequality is bounded below by a constant times $tau^d$. For $-log x_i>K L$ the total modulus of the terms is at most $n^(1-K(1+u))$. Choose $K$ so this is $o(min(1,n^(-u)))$. The full sum of moduli is at least $min(1,n^(-u))$, while the remaining phases have absolute value at most $K/L$.

At $u=A_*<infinity$, $F$ vanishes before $-log max_i x_i$. The integral without the factor two is at most $epsilon (max_i x_i)^u/u$. Put $Z=sum_i x_i^(1+u)$. Since $max_i x_i lt.eq Z^(1/(1+u))$ and $Z gt.eq exp(-u h_x)$ by Jensen's inequality, we obtain
$ h_x gt.eq a log(1/epsilon)-O(log L). $
At $u=-B_*$ with $B_*<1$, use $F_(-) (t) lt.eq min(epsilon,m n exp(-t))$ and split at $log(frac(m n,epsilon))$. The integral is $O((m n)^(B_*) epsilon^(1-B_*))$. Since $sum_i x_i^(1-B_*) gt.eq exp(B_* h_x)$, this gives
$ L-h_x gt.eq b log(1/epsilon)-O(log L). $
For a missing zero use $0 lt.eq h_x lt.eq L$. Adding and using $D_n lt.eq E_n$ bounds the upper limit whenever $a+b>0$.

*Construction.* Fix $0<B<B_*$. If $A_*<infinity$, take $0<A<A_*$ and the bilateral weights in Lemma 5. Retain $-T/A lt.eq i h lt.eq T/B$, losing $O(exp(-T))$ mass by the weighted bounds. Translate the locations to $s_i=T+T/A+i h$ and take $floor(c_i exp(s_i))$ copies of $exp(-s_i)$. The geometric sum of rounding losses is $O(exp(-T))$. Since $J$ is bounded, the convolution is at least $-O(exp(-T))$. Normalization translates it and divides by a mass bounded away from zero. The number of entries is at most
$ exp(T+T/A) sum_(i h lt.eq T/B)c_i exp(i h)
 lt.eq C_(A,B) exp((1+1/A+(1-B)/B)T). $
If $A_*=infinity$, the initial sign is positive as in §3. Use the integer multiplicities of Lemma 5 before truncation. Retaining $i h lt.eq T/B$ loses $O(exp(-T))$ mass and takes at most $C_B exp((1-B)T/B)$ entries. This removes the cost of rounding at the left endpoint.

Allow a further factor $m$ in dimension by §2. For a bound $C' exp(lambda T)$ choose $T=log(n/C')/lambda$. Let $B arrow.t B_*$ and, when finite, $A arrow.t A_*$. The lower limit is at least $1/(a+b)$, including when it is infinite. $square.stroked.tiny$

*The opening example.* Put $gamma=1/alpha_(-)$. The weights $j^(-gamma)$, $j gt.eq 5$, give an exact catalyst after normalization. For threshold $t>0$ set
$ h_t (v)=sum_i min(q_i v^(-gamma),t)-sum_i min(p_i v^(-gamma),t). $
We need $sum_(j gt.eq 5) h_t (j) gt.eq 0$. For $t gt.eq 5^(-gamma)/10$ each summand is nonnegative by direct comparison. Otherwise $integral_0^infinity h_t (v) dif v=0$: each single-weight integral is proportional to $w^(1/gamma)t^(1-1/gamma)$, and the power sums agree. On $(0,4]$ the integrand is nonpositive and on $(0,2]$ it is $-t$, so $integral_4^infinity h_t (v) dif v gt.eq 2t$. Replacing the integral by its right endpoint sum costs at most $t$ for each of the two positive terms by monotonicity. For the subtracted terms it increases the difference. Truncation loses $O(n^(1-gamma))$ mass, giving $E_n=O(n^(1-gamma))$ by §2.

= 6. Sharp asymptotics at and above equal entropy

*Proof of Theorem 3.* Write $K=-J$, $F=K ∗ mu_x$ and $L=log n$. Integrating the difference of the distribution functions of §2 gives
$ integral_RR t^j K(t) dif t=frac(bb(E)(I_p+Z)^(j+1)-bb(E)(I_q+Z)^(j+1),j+1). $
Thus the moments of $K$ below order $r$ vanish and the moment of order $r$ is $Delta/k$. The binomial formula gives the same identities for $F$ for each finite $x$.

*The polynomial test.* Among degree-$r$ polynomials with leading coefficient $s$ and nonnegative on $[0,1]$, we seek one of least integral. Put $w(t)=t^a(1-t)^b$ and let $pi_d$ be the monic orthogonal polynomial of degree $d$ for this weight on $[0,1]$. Set
$ P=w pi_d^2, quad w(t) pi_d (t)=frac((-1)^d (d+a+b)!,r!) frac(dif^d,dif t^d) [t^(d+a)(1-t)^(d+b)]. $
The second identity follows by matching leading terms and integrating by parts against polynomials of degree below $d$. Testing against $pi_d$ gives
$ integral_0^1 P(t) dif t=frac(d! (d+a+b)!,r!) integral_0^1 t^(d+a)(1-t)^(d+b) dif t=B. $

For $r gt.eq 1$ let $Q$ be interpolatory quadrature for Lebesgue measure on the distinct zeros of $P$ in $[0,1]$. These are the $d$ simple interior zeros of $pi_d$ and the endpoints prescribed by $w$: fewer interior sign changes would contradict orthogonality to the product of the corresponding linear factors. Division by $w pi_d$ proves exactness through degree $r-1$, since the quotient has degree below $d$. The weights are positive. At an interior node $z$ test with $w(t)(frac(pi_d (t),t-z))^2$. At an endpoint use $pi_d^2$ times the factor of $w$ for the other endpoint, if present. Each test is nonnegative, vanishes at every other node and has degree at most $r-1$.

Write $R=bold(1)_([0,1]) dif t-Q$. Then $R(P)=B$ and $R(t^r)=s B$. Every competing polynomial has the same remainder and nonnegative quadrature sum, proving minimality. For $r=0$ take $P=1$.

*Lower bound.* Put $T=L+(k+2)log L$. The moment identities give
$ integral_0^infinity P(t/T) F(t) dif t=abs(Delta)/(k T^r). $
Both product distribution functions lie between $1-m n exp(-t)$ and one. Since all roots lie in $[0,1]$, $abs(P(u)) lt.eq u^r$ for $u gt.eq 1$. The integral beyond $T$ is therefore $O(m n exp(-T))=o(T^(-r))$ uniformly in $x$. On $[0,T]$ use $F lt.eq sup F$ and $P(t/T) gt.eq 0$. Thus $T B sup F gt.eq abs(Delta)/(k T^r)-o(T^(-r))$, giving $liminf L^k D_n gt.eq C$.

*The limiting density.* For $r gt.eq 1$ define the Peano kernel and its normalization by
$ A(u)=R_t (frac((t-u)_+^(r-1),(r-1)!)), quad f(u)=frac(s r!,B) A(u), $
where the truncated power for $r=1$ is $bold(1)_(t>u)$. Exactness gives $A=0$ off $[0,1]$, and Taylor's formula gives $R(phi)=integral A phi^((r))$. For $phi^((r)) gt.eq 0$ interpolate at all nodes, matching derivatives as well at interior nodes. The Hermite remainder off the nodes is $s P(t) phi^((r)) (xi) slash r!$ for some $xi in [0,1]$, since the monic nodal product with these multiplicities is $s P$. Hence $s R(phi) gt.eq 0$. Taking arbitrary smooth nonnegative functions as $phi^((r))$ shows $s A gt.eq 0$ almost everywhere. Testing on $t^r$ gives $integral A=s B slash r!$. Thus $f$ is a probability density, and distributionally on the whole line
$ frac((-1)^r Delta,k!) partial^r f=C R lt.eq C dif t. $
For $r=0$ the inequality holds with $f=bold(1)_([0,1])$. For $k=2$ the quadrature is a single mass at zero if $Delta>0$ and at one otherwise. The corresponding densities on $(0,1)$ are $2(1-u)$ and $2u$, respectively.

*Realization.* Push this law forward by $u mapsto eta+(1-2eta)u$ for $0<eta<1/2$, then convolve with a smooth probability density supported in $(-eta/2,eta/2)$. The resulting density $g$ satisfies $(-1)^r Delta g^((r)) slash k! lt.eq C(1-2eta)^(-k)$. For $g_L (t)=g(t/L)/L$, Taylor expansion uniformly in $t$ gives
$ (K ∗ g_L)(t)=frac((-1)^r Delta,k! L^k) g^((r)) (t/L)+O_g (L^(-k-1)), $
since $integral abs(v)^k abs(K(v)) dif v<infinity$.

Partition $[eta L/2,(1-eta/2)L]$ into $O(L^(k+3))$ intervals of length at most $L^(-k-2)$. For each interval of mass $b_i$ under $g_L$, choose $t_i$ in it and take $floor(b_i exp(t_i))$ entries of size $exp(-t_i)$. Their number is at most $exp((1-eta/2)L)$. Moving mass within intervals costs $O(L^(-k-2))$ in uniform convolution error since $K$ is Lipschitz. Rounding loses at most $O(L^(k+3) exp(-eta L/2))$ mass. Normalization translates the convolution and scales it by $1+o(L^(-k))$. Hence $limsup L^k D_n lt.eq C(1-2eta)^(-k)$. Let $eta arrow.b 0$ and use §2, since $log floor(n/m) tilde.op log n$.

*Uniqueness.* Let $nu_n$ be the law of $I_x/L$ along a feasible sequence of the stated cost. The bound $nu_n ((u,infinity)) lt.eq n^(1-u)$ for $u>1$ gives tightness and puts every weak limit $nu$ on $[0,1]$. Along a convergent subsequence, for each smooth compactly supported $phi$,
$ integral L^k F(L t) phi(t) dif t
 = L^r integral integral K(v) phi(u+v/L) dif v dif nu_n (u)
 -> frac(Delta,k!) integral phi^((r)) dif nu $
by Taylor expansion and the moment identities. Since $sup F lt.eq tv(x,y)$, the distribution $U=(-1)^r Delta partial^r nu slash k!$ satisfies $U lt.eq C dif t$. A positive distribution is a measure, so $U$ is a signed measure supported on $[0,1]$. The positive measure $lambda=C bold(1)_([0,1]) dif t-U$ satisfies
$ lambda(P)=C B-abs(Delta)/k=0, $
using a smooth cutoff equal to one near $[0,1]$. For $r=0$ this gives $lambda=0$ and the uniform law directly. Otherwise $lambda$ is supported on the nodes and agrees with $C dif t$ on $[0,1]$ on polynomials of degree below $r$. There are at most $r$ nodes, so interpolation gives $lambda=C Q$. Thus $partial^r (nu-f dif t)=0$. A distribution with vanishing $r$th derivative is polynomial for $r gt.eq 1$, so compact support forces $nu=f dif t$. This determines every subsequential limit.

Under $x$, indices with $y_i/x_i$ outside $[1/2,2]$ have mass at most $2 norm(x-y)_1$. Elsewhere the scaled information contents differ by at most $(log 2)/L$. Changing the sampling law to $y$ costs $o(1)$ in total variation. $square.stroked.tiny$

= References

\[1\] M. Klimesh. #link("https://arxiv.org/abs/0709.3680")[Inequalities that collectively completely characterize the catalytic majorization relation] (2007).

\[2\] S. Turgut. #link("https://arxiv.org/abs/0707.0444")[Necessary and sufficient conditions for the trumping relation] (2007).

\[3\] G. Aubrun and I. Nechita. #link("https://arxiv.org/abs/quant-ph/0702153")[Catalytic majorization and ℓₚ norms] (2007).

\[4\] G. Gour, M. P. Müller, V. Narasimhachar, R. W. Spekkens and N. Yunger Halpern. #link("https://arxiv.org/abs/1309.6586")[The resource theory of informational nonequilibrium in thermodynamics] (2013).

\[5\] N. H. Y. Ng, L. Mančinska, C. Cirstoiu, J. Eisert and S. Wehner. #link("https://arxiv.org/abs/1405.3039")[Limits to catalysis in quantum thermodynamics] (2014).

\[6\] P. Boes, N. H. Y. Ng and H. Wilming. #link("https://arxiv.org/abs/2009.08391")[The variance of relative surprisal as single-shot quantifier] (2020).

\[7\] R. Arias, J. de Boer, G. Di Giulio, E. Keski-Vakkuri and E. Tonni. #link("https://arxiv.org/abs/2301.01053")[Sequences of resource monotones from modular Hamiltonian polynomials] (2023).

\[8\] M. Horodecki, J. Oppenheim and C. Sparaciari. #link("https://arxiv.org/abs/1706.05264")[Approximate majorization] (2017).

\[9\] L. Pomatto, P. Strack and O. Tamuz. #link("https://arxiv.org/abs/1807.06927")[Stochastic dominance under independent noise] (2018).

\[10\] T. Fritz. #link("https://arxiv.org/abs/2004.13655")[Characterizing the asymptotic and catalytic stochastic orders on topological abelian groups] (2020).

\[11\] R. Pereira and S. Plosker. #link("https://arxiv.org/abs/1310.5088")[Dirichlet polynomials, majorization, and trumping] (2013).

\[12\] R. Pereira and S. Plosker. #link("https://arxiv.org/abs/1405.2845")[Extending a characterization of majorization to infinite dimensions] (2014).
