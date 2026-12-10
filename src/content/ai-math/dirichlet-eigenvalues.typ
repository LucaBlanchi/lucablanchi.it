#show: paper.with(
  title: "Lower Bounds for Dirichlet Eigenvalues and a Faber–Krahn Limit for Clustered Eigenvalues",
  abstract: "For every planar open set of finite area A, the kth Dirichlet eigenvalue satisfies Aλₖ ≥ 0.76451947 · 4πk. The proof couples Fourier currents across two spectral cutoffs and reduces the estimate to a finite rational inequality. In every dimension d ≥ 2 a signed current strictly improves the optimized Wang–Xie bound. When the mean of the first k eigenvalues approaches λₖ, a sharper volume bound has the limiting constant attained by k congruent balls. Near equality, after scaling to λₖ = 1, the domain approaches a disjoint union of equal balls in relative measure, and its counting measure divided by k converges to the counting measure of one ball.",
  date: "2026-12-10",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let numbered(n, body) = {
  set math.equation(numbering: (..) => [(#n)])
  body
}

#let asset(file, label) = {
  let path = "/ai-math/checks/dirichlet/" + file
  if sys.inputs.at("format", default: "pdf") == "html" {
    html.elem("a", attrs: (href: path, download: file), label)
  } else {
    link("https://lucablanchi.it" + path, label)
  }
}

= 1. Individual eigenvalues and spectral clusters

Let $lambda_k$ be the $k$th Dirichlet eigenvalue, counted with multiplicity, of an open set $Omega subset bb(R)^d$ of finite positive volume $A$. We use the form domain $H_0^1(Omega)$. With $omega_d$ the unit ball volume and $W_d=(2pi)^2 omega_d^(-2/d)$, Pólya's conjecture \[1\] reads $lambda_k gt.eq W_d(k/A)^(2/d)$. It holds for tiling domains and balls \[1,4\], and a proof has been reported for bounded simply connected planar domains \[5\]. For general open sets Berezin--Li--Yau \[2,3\] gives
#numbered("1.1")[
$ sum_(i lt.eq k) lambda_i gt.eq frac(d,d+2) W_d A^(-2/d) k^(1+2/d). $
]

*Theorem 1 (individual eigenvalues).* In dimension two, for every $k gt.eq 1$,
#numbered("1.2")[
$ c_k:=frac(A lambda_k,4pi k) gt.eq 0.76451947 . $
]
In every fixed dimension $d gt.eq 2$ a signed Fourier moment strictly improves the optimized coefficient of Wang and Xie \[7, Theorem 4.1\]. In dimension three it gives $lambda_k gt.eq 0.771(6pi^2 k/A)^(2/3)$.

Put $m_k=(sum_(i lt.eq k)lambda_i)/(k lambda_k)$. In the plane Speciel's trace inequality gives $c_k gt.eq 2m_k/(4m_k-1) gt.eq 2/3$ \[6\]. Wang and Xie report trial values of $0.681188$ and $0.748347$ in dimensions two and three, respectively, and discuss the limitations of their relaxation in Remark 4.3. Uyar reports $0.72532285$ and $0.78224749$ using signed Fourier moments \[17\]. For the planar estimate we divide the spectrum at $0.9 lambda_k$ and at $lambda_k$. A transition from below the first cut to above the second appears in two Fourier identities. Its two contributions have different multipliers but the same transition weight. Their mixed product supplies a constraint absent when the identities are tested separately (§4.3). The numerical bound in dimension three concerns the comparison with Wang and Xie. Uyar's three-dimensional coefficient is larger.

There is a different regime in which the first $k$ eigenvalues nearly coincide. Dilate to $lambda_k=1$ and let $B$ be the ball whose first Dirichlet eigenvalue equals one. Its radius and volume are $r_d=j_(d/2-1,1)$ and $V_d=omega_d r_d^d$, where $j_(nu,1)$ is the first positive zero of $J_nu$. A disjoint union of $k$ copies of $B$ has all its first $k$ eigenvalues equal to one. The next two results show when this example minimizes volume and what near equality forces.

*Theorem 2 (concentration).* For $d gt.eq 2$, in the original scale, with $epsilon=1-m_k$,
$ frac(A lambda_k^(d/2),k) gt.eq V_d-C_d epsilon^(2/(8+5d)) log^(2(d+2)/(8+5d))(2/epsilon). $
The error is zero at $epsilon=0$ and the constant depends only on dimension. In particular the sharp limiting planar coefficient as $m_k arrow.r 1$ is $j_(0,1)^2/4$.

*Theorem 3 (rigidity).* Suppose $m_(k_n) arrow.r 1$ and $|Omega_n|lambda_(k_n)^(d/2)/k_n arrow.r V_d$. After dilation to $lambda_(k_n)=1$ there are unions $U_n$ of $M_n$ disjoint balls of a common radius $r_n$ such that
$ M_n/k_n arrow.r 1, quad r_n arrow.r r_d, quad frac(|Omega_n triangle.stroked.t U_n|,|Omega_n|) arrow.r 0. $
Moreover $N_(Omega_n)(E)/k_n arrow.r N_B(E)$ at every continuity point of the ball counting function $N_B(E)=\#\{j:lambda_j(B) lt.eq E\}$. The normalized heat traces converge at every positive time.

A small mean deficit allows a few eigenvalues far below $lambda_k$. Spatial localization removes these modes in the volume estimate (§5). At limiting equality we construct disjoint sets carrying the low eigenfunctions and apply Faber--Krahn stability to their superlevel sets (§6). For stability near one ball or two equal balls see \[11,16\].

= 2. Commutator and Fourier identities
<commutator-and-fourier-identities>
== 2.1. The radial Fourier current
Work first on bounded sets and dilate so that $lambda_k=1$. Put $p=d\/2$ and let $P$ project onto the first $k$ real orthonormal eigenfunctions. At frequency $xi=r theta$, with $|theta|=1$, set $q=P exp(i xi dot x)\/sqrt(A)$, $M_j=P(-i partial_j)P$, and
$ f=parallel q parallel^2, quad g=sum_j parallel M_j q parallel^2, quad H=⟨q,sum_j theta_j M_j q⟩ . $
With $dif I=dif xi\/omega_d$, write $M=integral f dif I=(2pi)^d k\/(omega_d A)$; the eigenvalue coefficient is $M^(-1\/p)$. Integration by parts against the plane wave and projection of the gradient onto $P$ and $I-P$ give
$ |H| lt.eq sqrt(f g), quad |r f-H| lt.eq sqrt((1-f)(f-g)), quad 0 lt.eq g lt.eq f lt.eq 1 . $
Indeed the projected pairing is $H$, the full pairing is $r f$, and $parallel nabla q parallel^2 lt.eq f$ by the cutoff. The commutator estimate of \[7, (3.38)\] gives $integral (r^2 f+g\/p) dif I lt.eq M$. We also retain the signed moment
$ integral r H dif I = integral g dif I . $
To see the sign, the entries of $q$ are proportional to the conjugate Fourier transforms of the eigenfunctions extended by zero. Plancherel gives $integral q q^* dif I=(M\/k) I_P$ and $integral xi_j q q^* dif I=(M\/k) M_j$. Both sides of the signed identity thus equal $(M\/k)sum_j "Tr"(M_j^2)$.

For $a>1$ and $0 lt.eq gamma < 1\/p$, let $J_gamma (a)$ be the integral, with radial measure $d r^(d-1) dif r$, of the pointwise maximum of
$ (a-r^2) f - g\/p - gamma (r H-g) $
subject to the displayed pointwise bounds. Integration gives $(a-1) M lt.eq J_gamma (a)$. At $gamma=0$, elimination of $H$ recovers exactly the Wang--Xie relaxation \[7, (3.33), (4.1)--(4.3)\].

To prove strict improvement, fix $0<t=r^2<a$, $t eq.not 1$. For fixed $f$ the least admissible $g$ is $Psi=f [sqrt(t) f-sqrt((1-f)(1-t f))]_+^2$ on $0 lt.eq f lt.eq min(1,1\/t)$ \[7, Lemma 3.6\]. Every maximizer at $gamma=0$ has $f>1\/(1+t)$: at this threshold the penalty grows quadratically while $(a-t)f$ grows linearly. Also $f<1$: for $t>1$ this follows from the cap, and for $0<t<1$ decreasing $f$ from one by $h$ decreases $Psi$ by $2sqrt(t(1-t)h)+O(h)$. At the minimum $g=Psi>0$ the two upper bounds on $H$ and $r f-H$ sum to $r f$. Hence $H=sqrt(f g)$. The formula for $Psi$ gives $0<sqrt(g\/f) lt.eq r f<r$, so $r H-g=sqrt(f g)(r-sqrt(g\/f))>0$ at every maximizer.

By compactness the right derivative of the pointwise maximum at zero is the largest value of $g-r H$ on its maximizing set. For $t>a$ the maximizer has $f=0$. The difference quotients are bounded on a common compact frequency interval since the objective is at most $(a-r^2+gamma r)f$. Dominated convergence therefore gives a strictly negative right derivative of $J_gamma (a)$ at zero. The Wang--Xie quotient $((a-1)\/J_0 (a))^(1\/p)$ attains its maximum in the interior: it is continuous, $J_0 (1)>0$, and the admissible choice $f=1\/(1+t)$, $g=0$ on $t<a\/2$ gives $J_0 (a)\/a gt.eq (p\/2) integral_0^(a\/2) t^(p-1)\/(1+t) dif t arrow.r infinity$ for every $p gt.eq 1$. Taking small positive $gamma$ at this maximizer proves the strict comparison.

*Dimension three.*

For the explicit coefficient put $x=sqrt(g\/f)$ and $y=sqrt((1-f)\/f)$ when $f>0$. Then $r lt.eq x+y sqrt(1-x^2)$ and $H\/f gt.eq max(-x,r-y sqrt(1-x^2))$. Substitution bounds the objective by
$ frac(a-r^2-(1\/p-gamma)x^2-gamma r max(-x,r-y sqrt(1-x^2)),1+y^2) . $
Take $(a,gamma)=(1.781,0.372)$. On each radial shell the #asset("current.py")[supplementary calculation] bounds the last expression by a rational height $U$. Exceeding $U$ would impose an upper bound on $y$ from the first branch and a strict quadratic inequality from the second. Subdivision in $x$ and outward rounding exclude this possibility. Beyond $r=2$ the objective is nonpositive. Summing the heights against the exact shell volumes gives $((a-1)\/J_gamma (a))^(2\/3)>771\/1000$. The supplement also verifies the same coefficient for $d=4,5,6$, and (1.1) implies it for $d gt.eq 7$. For arbitrary open sets of finite measure, exhaustion by $Omega inter B_R$ preserves each bound by the min--max principle and density of compactly supported smooth functions in $H_0^1 (Omega)$.

== 2.2. Compressed momentum in the plane
<compressed-momentum>
Keep $lambda_k=1$ and work with the real low eigenbasis and its complex span, with inner product conjugate-linear in the first entry. On this space let $D=op("diag")(lambda_1,...,lambda_k)$, $T_a=-i partial_a$, $M_a=P T_a P$ and $K=sum_a M_a^2$. Compression of the Dirichlet form gives
#numbered("2.1")[
$ 0 prec.curly.eq K prec.curly.eq D prec.curly.eq I . $
]
For $b_(i j)=sum_a |⟨u_j,T_a u_i⟩|^2$, symmetry and completeness give $b_(i j)=b_(j i)$ and $sum_j b_(i j)=lambda_i$. Multiplication by $x_a$ preserves the form domain on a bounded open set. The weak eigenvalue equation gives
#numbered("2.2")[
$ (D_Omega-lambda_i)(x_a u_i)=-2 partial_a u_i . $
]
Equal-energy momentum entries therefore vanish. Testing with $x_a^2 u_i$ gives $frak(a)_Omega[x_a u_i]-lambda_i parallel x_a u_i parallel^2=1$ for each coordinate, where $frak(a)_Omega[u]=parallel nabla u parallel^2$. Expansion in the eigenbasis and summation give \[6,12,13\]
#numbered("2.3")[
$ sum_(j : lambda_j eq.not lambda_i) frac(b_(i j), lambda_j - lambda_i) = 1 / 2 . $
]

*Crossing the spectral cut.* Put $Q=I-P$, $D_Q=D_Omega|_("Ran" Q)$, $W=I-D$ and $R_a=Q T_a P$. Thus $D_Q succ.curly.eq I$ and $sum_a R_a^* R_a=D-K$. In the sum of (2.3) over $i lt.eq k$ the internal terms cancel in pairs. Consequently the weights
$ nu_(i j)=frac(2b_(i j),k(Y-X)), quad X=lambda_i, quad Y=lambda_j quad (i lt.eq k<j) $
sum to one, with zero weight assigned to ties. Throughout the planar argument $M=4pi k/A$, $w=1-X$ and $t=1/Y$. The transition moments needed below are $gamma_(p,l)=M bb(E)_nu[w^p t^l]$ for $0 lt.eq p lt.eq 5$, $-1 lt.eq l lt.eq 2$.

*Lemma 2.1.* For every integer $p gt.eq 1$,
#numbered("2.4")[
$ k bb(E)_nu X^p = "Tr" D^p + sum_a sum_(h=0)^(p-1) "Tr"(D^h M_a D^(p-1-h) M_a) lt.eq k . $
]
Indeed multiply (2.3) by $2 lambda_i^p$ and sum over the low indices. The two orientations of each internal pair contribute a negative divided difference of $x^p$. Moving it across the equality and expanding that difference gives the displayed traces. All exterior terms are nonnegative and $X lt.eq 1$. In particular $alpha=bb(E)X="Tr"(D+K)/k$ and $chi=bb(E)X^2="Tr"(D^2+2D K)/k$. Also $bb(E)(Y-X)=2 "Tr"(D-K)/k$ by completeness, so $bb(E)Y=4m_k-alpha lt.eq 3$. Since $M lt.eq 2$ by (1.1), even the moments with $l=-1$ lie in $[0,6]$.

== 2.3. A planar trace constraint
The operators $(T_1 plus.minus i T_2) D_Omega^(-1 \/ 2)$ are isometries: the mixed terms cancel by integration by parts on compactly supported smooth functions and then by density in $H_0^1$. Subtracting the average of their two range projections from the identity gives the positive contraction
$ B=I-sum_a (T_a D_Omega^(-1/2))(T_a D_Omega^(-1/2))^*. $
In the real eigenbasis let $a_i=⟨u_i,B u_i⟩ \/ lambda_i$. The trace estimate of Speciel \[6\] takes the form $sum_i a_i lt.eq A \/ (4 pi)$. Indeed, off equal energies put
$ h_(i j)=(1/lambda_i+1/lambda_j)b_(i j)/(lambda_j-lambda_i) $
and put it equal to zero otherwise. Equation (2.3) yields $sum_j h_(i j)=1 \/ lambda_i-sum_j b_(i j) \/ (lambda_i lambda_j)=a_i$. Since $sum_j b_(i j)=lambda_i$, it follows that $sum_j (lambda_j-Lambda)h_(i j)=2-Lambda a_i$. Multiply by $(Lambda-lambda_i)_+$ and sum over $i$. Antisymmetry cancels the internal terms and the crossing terms are nonnegative. Hence
$ sum_i (1-lambda_i/Lambda)_+ a_i lt.eq 2 Lambda^(-2) sum_i (Lambda-lambda_i)_+ lt.eq A/(4 pi), $
by the planar Berezin bound \[2\]. Monotone convergence gives the estimate. Summing $h_(i j)$ over $i lt.eq k$ in the same way gives $M bb(E)(1 \/ X+1 \/ Y) lt.eq 2$. In particular $sum_(p=0)^5 gamma_(p,0)+gamma_(0,1) lt.eq 2$. These inequalities hold for each spectral prefix, a fact we shall use at both cutoffs.

*Two cuts of the spectrum.* Fix $a=9/10$ and split $P=P_A+P_B$, where $P_A$ projects onto energies below $a$. Write $P_C=I-P$, $kappa=M/k$ and $q_S=P_S e$, with $e$ the normalized plane wave. For $S=A,B$, set $f_S=parallel q_S parallel^2$ and let $m_S,e_S,v_S$ be $kappa$ times the traces of $I,D,D^2$ over $S$. On each upward transition define a measure with atom
$ dif beta=frac(2kappa Y b_(i j),Y-X), quad (X,t)=(lambda_i,1/lambda_j). $
The supports for $A B,A C,B C$ lie in $[0,a] times [1,1/a]$, $[0,a] times [0,1]$ and $[a,1] times [0,1]$. Ties carry zero weight. For $S=A,B$ write $g_S=kappa sum_(i,j in S)b_(i j)$ and $h_S=kappa sum_(i,j in S)lambda_j b_(i j)$. To sum (2.3) on a band $S$, multiply the equation for $i$ by $2 kappa lambda_i^j$, $j=0,1,2$. On an outgoing transition the contribution is $X^j t dif beta$. On an incoming transition it is $-Y^j t dif beta$, since the index in $S$ is now the upper endpoint. The two orientations of an internal pair cancel for $j=0$. For $j=1,2$ their sums over the band are $-g_S$ and $-2h_S$ by symmetry. Thus
$ (m_S,e_S+g_S,v_S+2h_S)
 =integral_("out")(t,X t,X^2 t) dif beta-integral_("in")(t,1,1/t) dif beta . $
All transitions out of $A$ go to $B$ or $C$; $B$ receives from $A$ and sends to $C$. At either cut the trace constraint reads $integral(t/X+t^2)dif beta lt.eq 2$. At each cut the crossing mass is at most six, since $integral dif beta=integral X t dif beta+2kappa sum_("crossing") b_(i j) lt.eq 3M$. The moments $gamma_(j,l)$ integrate $(1-X)^j t^(l+1)$ over $A C+B C$.

= 3. Fourier moments and transport
== 3.1. Gram matrices
Let $e=A^(-1 \/ 2) exp(i xi dot x)$ on $Omega$, $q=P e$, $e_Q=Q e$, $r=|xi|$ and $theta=xi \/ r$ for $r>0$. Use $cal(I)(f)=pi^(-1) integral f(xi) dif xi$ and take real parts in all Gram matrices. For the zero extensions of the low eigenfunctions, Plancherel gives
#numbered("3.1")[
$ cal(I)(q q^*)=(M/k) I_P, quad cal(I)(xi_a q q^*)=(M/k) M_a, quad cal(I)(r^2 q q^*)=(M/k) D. $
]
The entries of $q$ are $2 pi overline(hat(u)_j)/sqrt(A)$ in the unitary convention. Thus the three identities express orthonormality, momentum and energy, respectively.

Set $v_i=W^i q$. To track the low spectral energy, retain the occupation $U_i=⟨q,v_i⟩$, the current $H_(i j)="Re"⟨v_i,M_theta v_j⟩$, and $K^p_(i j)=sum_a "Re"⟨M_a v_i,W^p M_a v_j⟩$. A subscript $theta$ contracts the coordinate index with the unit frequency direction. The remaining fields are entries of Gram matrices. In the following list the vector after the comma occupies the final row and column, denoted by $ast$:
- In the low space, $L$ uses $(D^(-1/2)M_a v_i)_a$, $(r theta_a D^(-1/2) q)_a$.
- In the complementary space, $G_n$ uses $(D_Q^(-n/2)R_a v_i)_a$, $(theta_a D_Q^(-n/2)e_Q)_a$, for $n=0,1,2$.

Integration by parts against $e$ gives $G_(0,i ast)=r U_i-H_(i 0)$; its other entries are $G_(0,i j)=U_(i+j)-U_(i+j+1)-K^0_(i j)$ and $G_(0,ast ast)=1-U_0$. Here and below $G_(n,i j)$ denotes entry $(i,j)$ of $G_n$.

Equation (3.1) permits the following reductions. Integration of $K^p_(i j)$ gives $(M \/ k) sum_a "Tr"(W^(i+j) M_a W^p M_a)$, symmetric in $i+j$ and $p$. Integration of $r H_(i j)$ gives the same trace with powers $i,j$. An $r^2$ factor on a leading-block entry inserts $D=I-W$ on the Fourier vector, hence subtracts the entry with one low index incremented. The mixed first-moment formula gives $cal(I)(r G_(n,i ast))=cal(I)(G_(n,i 0))$ for $n=1,2$: apply Plancherel to the cross element between a low eigenfunction and $D_Q^(-n)R_a W^i u_j$, which belongs to the form domain. Likewise $cal(I)(L_(i ast))=cal(I)(L_(i 0))$ and $cal(I)(L_(ast ast))=M$.

Two identities couple these Fourier integrals to the transitions. For $p=i+j$, expanding the trace of the high Gram block gives
$ 2 cal(I)(G_(n,i j))=gamma_(p,n-1)-gamma_(p,n)+gamma_(p+1,n), $
since $Y-X=Y-1+w$. Weighting (2.3) by $w^p$ instead gives $gamma_(p,0)=cal(I)(U_p)-(M \/ k) sum_(h=0)^(p-1) sum_a "Tr"(W^h M_a W^(p-1-h) M_a)$, with an empty sum for $p=0$. Each trace here is one of the integrated $K$ entries. Finally $cal(I)(U_p-L_(i j)-G_(1,i j))=(M \/ k)"Tr"(W^p P B P)$; partial sums over $p$ are at most one by §2.3 and $sum_p W^p=D^(-1)$.

== 3.2. Filtered derivatives in frequency
Write $X_a=P x_a P$, $Z_a=Q x_a P$, and $[A,B]=A B-B A$. On crossing pairs let $(S_a)_(j i)=(R_a)_(j i) \/ (Y-X)$, zero on equal energies. The coordinate commutator gives $[W,X_a]=2i M_a$ and $D_Q Z_a-Z_a D=-2i R_a$. Every equal-energy crossing has $X=Y=1$. Consequently
$ Z_a W^p=-2i S_a W^p quad (p gt.eq 1), $
even when the cutoff splits an eigenspace. The unfiltered position matrix may have a nonzero equal-energy block.

Differentiate $q$ to obtain $partial_(xi_a) q=i X_a q+i Z_a^*e_Q$. Put $J_a=⟨v_p,M_a v_p⟩$ for $p gt.eq 1$. The density and current equations are
#numbered("3.2")[
$ partial_(xi_a) U_p = -2 sum_(h=0)^(p-1) "Re"⟨v_h,M_a v_(p-1-h)⟩ -4 "Re"⟨e_Q,S_a v_p⟩. $
]
#numbered("3.3")[
$ "div" J = 2 U_(2p)-4 sum_(h=0)^(p-1) K^(p-1-h)_(h p)
 -4 sum_a "Re"⟨R_a v_p,S_a v_p⟩ -4 "Re"⟨e_Q,sum_a S_a W^p M_a v_p⟩. $
]
For (3.2), expand $[W^p,X_a]$ by the product rule. For (3.3), apply the rule to $[W^p M_a W^p,X_a]$. The two end terms give the sum of $K$ entries. In the middle use $[M_a,X_a]=-i I-R_a^*Z_a+Z_a^*R_a$, obtained by compressing $[T_a,x_a]=-i I$. Substitution of the filtered position identity gives the third term, and differentiating the external Fourier vector gives the last. Boundedness of $Omega$ justifies differentiating the plane wave in $L^2$.

Expand $S_a W^p$ as $sum_(h=0)^(N-1) D_Q^(-h-1) R_a D^h W^p+S_(a,p,N)$. Here $N=0,1,2$ and empty sums are zero. Entrywise this is the finite geometric series for $1 \/ (Y-X)$ with remainder multiplier $w^p X^N t^N \/ (Y-X)$ on $R_a$. Put $F_(p,N)=(D_Q^(1 \/ 2) S_(a,p,N)q)_a$, with squared norm integrated by $cal(I)$. Plancherel and the definition of the crossing measure give
#numbered("3.4")[
$ 16 ⟨F_(p,N),F_(j,L')⟩ = 8M bb(E)_nu frac(w^(p+j) X^(N+L') t^(N+L'),1-X t). $
]
For the unweighted vectors obtained by omitting $D_Q^(1 \/ 2)$ there is an extra factor $t$ on the right. The denominator is positive on the support of the crossing measure. Writing $f_(p,N)=w^(p-1 \/ 2) X^N t^N$, the right side is a Gram matrix with weight $w \/ (1-X t)$. This weight is at most one and, by convexity in $t$, at most $w+X t$. Replacing the weight in the integral of $f f^T$ gives an upper bound in positive semidefinite order for every signed combination of filters.

== 3.3. Weak transport inequalities
Test (3.2) with $g(r)theta$ and (3.3) with $phi(r)$, both compactly supported. After integration by parts the derivative terms on the left are $cal(I)(U_p(g'+g/r))$ and $cal(I)(phi' H_(p p))$ with the signs chosen below. Write $L_d(g),L_c(phi)$ for the two residuals: move the known terms across the equality and replace $S_a W^p$ in the external density term and the $R_a v_p$ term by its first $N$ series terms. Keep the final term of (3.3) unexpanded. Equivalently, writing real pairings integrated over frequency, the residuals are
$ L_d(g)=4⟨F_(p,N),B_g⟩, quad
L_c(phi)=4⟨F_(p,N),C_phi⟩+4 cal(I)(phi "Re"⟨e_Q,sum_a S_a W^p M_a v_p⟩). $
The subtracted series terms use only $G_1,G_2$ because $D=I-W$.

Write $B_g=(g theta_a D_Q^(-1 \/ 2)e_Q)_a$ and $C_phi=(phi D_Q^(-1 \/ 2)R_a v_p)_a$. For the last term of (3.3), the column operator $(M_a W^p)_a$ has squared norm at most $c_p=max_(0 lt.eq x lt.eq 1)x(1-x)^(2p)=(2p)^(2p) \/ (2p+1)^(2p+1)$ since $K prec.curly.eq D$. Composition with the row $(D_Q^(1 \/ 2)S_a W^p)_a$ therefore costs at most $sqrt(c_p)$ times its Hilbert--Schmidt norm. Plancherel converts this estimate to the integrated squared norm.

Let $E_N$ be an upper bound for $2 parallel F_(p,N) parallel^2$ from (3.4). One may take $M bb(E)[w^(2p-1)X^(2N)t^2]$ for $N=1,2$, using $t^(2N) lt.eq t^2$, and $M bb(E)[w^(2p-1) (w+X t)]$ for $N=0$. Dropping the chord factor in the latter gives a coarser bound. For an unweighted unexpanded remainder use $M bb(E)[w^(2p-1)t]$. Powers of $w$ above five may be lowered to five in this last bound. For $a,b>0$, Cauchy--Schwarz and Young's inequality now give
$ |L_d (g)+L_c (phi)| lt.eq a E_N+b E_0+2/a parallel B_g+C_phi parallel^2
 + (2c_p)/b cal(I)(phi^2 G_(1,ast ast)). $
The mixed term in the squared norm is $2 cal(I)(g phi G_(1,p ast))$. Testing the two equations separately gives the corresponding individual bounds (omit the second remainder for density). For unweighted tests replace the squared test norms by the corresponding $G_0$ entries. For several density filters one may instead form the joint Gram matrix of $4F_(p,N)$ and the test vectors $B_g$, enlarging its first diagonal block by (3.4). These formulas produce the fixed and variable test inequalities used below.

= 4. Coupling two spectral cutoffs
== 4.1. Pointwise matrix constraints
To obtain a finite system from the identities of §3 we retain $U_0,...,U_5$, the $H_(i j)$ with $0 lt.eq i lt.eq 2$, $i lt.eq j lt.eq 4$ (using symmetry), $K^p_(i j)$ with $0 lt.eq p lt.eq 4$ and $0 lt.eq i,j lt.eq 2$, and the three symmetric matrices $L,G_1,G_2$ with indices $0,1,2,ast$. This gives 78 real fields. The pointwise inequalities are obtained by taking the following Grams and compressions.
- The moment matrices in $U$ are Grams of $v_i$ with weights $W$ and $I-W$. Joint Grams of $(W^h M_a v_i)_a$ and $(theta_a v_j)_a$ give the blocks in $K,H,U$; inserting $W(I-W)$ in the first block gives the localizing inequality. All powers are restricted to the index ranges above.
- For $p=0,...,4$, compress $I-sum_a T_a P (sum_(h=0)^p W^h)P T_a^*$ to the vectors $v_i,e$. This operator dominates $B$ by $sum_(h=0)^p W^h prec.curly.eq D^(-1)$. For the full $B$ the resulting Gram has entries $U_(i+j)-L_(i j)-G_(1,i j)$, $U_i-L_(i ast)-r G_(1,i ast)$ and $1-L_(ast ast)-r^2 G_(1,ast ast)$. In particular $r^2 sum_(h=0)^4 U_h lt.eq 1$.
- In the high space take the joint Gram of the defining vectors of $G_0$ and their images by $D_Q^(-1)$. Its blocks are $G_0,G_1,G_2$; also $G_0 succ.curly.eq G_1 succ.curly.eq G_2$. In the low space take the joint Gram of the defining vectors of $L$ and the vectors $(D^(1 \/ 2)M_a v_i)_a$, $(theta_a D^(1 \/ 2)q)_a$. The inequality $D^(-1) succ.curly.eq sum_(h=0)^4 W^h$ gives the corresponding lower bound on $L$, retaining the factor $r$ on its final vector. The low-space Gram weighted by $W-W^2$ is positive as well.
- The transition moments are integrals against the positive measure $M Y dif nu$ on $(w,t) in [0,1]^2$. Integrating squares of polynomials, with weights made of nonnegative powers of $w,t,1-w,1-t$, gives the scalar finite differences and the moment matrices in the model.

== 4.2. Radial cells and the infinite tail
Angular averaging preserves the affine and positive semidefinite constraints. With radial measure $2r dif r$, use endpoints $13j \/ 50$ for $0 lt.eq j lt.eq 10$, followed by $3,4,6,10$. On a cell $[a,b]$ write $z=(r-a) \/ (b-a)$ and store the integrals of every field against $B_i (z)=binom(2,i) z^i (1-z)^(2-i)$, $i=0,1,2$. The integral of $B_i$ alone is $2(b-a)(a \/ 3+(b-a)(i+1) \/ 12)$. Thus polynomial coefficients of degree at most two integrate exactly. For a pointwise positive matrix, integrate against nonnegative Bernstein weights or test with vectors of affine polynomials whenever every resulting entry has degree at most two.

Use continuous piecewise affine nodal tests vanishing at and beyond $13 \/ 5$. Integration by parts holds by approximation, including at the origin for the density field $g=r psi$. For fixed nonnegative affine $psi$ on a cell, $r psi$ is bounded above by its chord plus $max(0,-psi')(b-a)^2 \/ 4$, by the quadratic interpolation identity. Both sides are nonnegative and may be squared. For signed nodal tests replace $r^2$ by $b^2$ in the whole positive quadratic form of §3.3. This preserves its mixed term. If $|L(v)| lt.eq C+Q(v)$ for every coefficient vector $v$, homogeneity gives $C z^2+z L(v)+Q(v) gt.eq 0$ for every real $z$. This is precisely the block matrix with off-diagonal $L \/ 2$ used for variable tests.

For the tail $r>R=10$, retain degrees $d=0,1,2$ for the leading-block fields and for $U,H,K$. Their absolute values are at most $u=U_0$ by Gram Cauchy--Schwarz and the contractions above. Thus their tail moments are bounded by $M \/ R^(2-d)$ since $cal(I)(r^2 u) lt.eq M$. For the final column of $L$ retain its zeroth moment, including the diagonal: $cal(I)(L_(ast ast))=M$ and the absolute cross integral is at most $sqrt(M cal(I)_(r>R) (u))$. For $G_n$, $n=1,2$, retain the first tail moment of the off-diagonal final column. Indeed the vectors $f_(a,j)=D_Q^(-n)R_a W^i u_j$ satisfy $sum_(a,j) parallel D_Omega^(1 \/ 2) f_(a,j) parallel^2 lt.eq k$. Pointwise $|G_(n,i ast)| lt.eq sqrt(u)(sum_(a,j)|⟨e,f_(a,j)⟩|^2)^(1 \/ 2)$, so weighted Plancherel gives
$ cal(I)_(r>R) (r |G_(n,i ast)|) lt.eq sqrt(M cal(I)_(r>R) (u)) lt.eq M/R. $
Young's inequality gives the affine bounds on both types of cross terms. Applying the same estimates with the left endpoint of each cell in place of $R$ gives its coordinate bounds, together with $L_(ast ast) lt.eq 1$ and $G_(n,ast ast) lt.eq min(1,r^(-2))$ from the full Gram matrix. Unused tail coordinates may be assigned zero. In particular the tail energy of $u$ is retained.

== 4.3. Coupling the band currents
Write $A,B,C$ for the three bands of §2.3. Only transitions from $A$ to $C$ cross both cuts. We first identify the quantity that such a transition contributes to each current.

*The current identity.* Let $P_z=P_A$ for $z=a=9/10$ and $P_z=P$ for $z=1$. Put $f_z=parallel P_z e parallel^2$ and $d_z=⟨P_z e,(z-D_Omega)P_z e⟩$. In $(I-P_z)T_j P_z$ multiply each matrix entry from energy $X$ to energy $Y$ by
$ c_z(X,Y)=1-2(z-X)/(Y-X). $
Denote the resulting operator by $R'_(z,j)$. By (2.2) equal energies have zero momentum entry, even when the cut splits an eigenspace. Since $X lt.eq z lt.eq Y$, every nonzero entry has $|c_z| lt.eq 1$. Equation (3.2) with weight $z-X$ gives
$ (partial_r d_z)/2 + r f_z = "Re"⟨(I-P_z)e,R'_(z,theta) P_z e⟩ . $
Indeed half the derivative contributes minus the internal current and an external current with multiplier $-2(z-X)/(Y-X)$. Integration by parts against the plane wave writes $r f_z$ as the sum of the unweighted internal and external currents.

*The mixed term.* Fix a source band $S$ and a receiving band $R$. Form the columns $(P_R T_j q_S)_j$ and, for each cut crossed upwards, $(P_R R'_(z,j) q_S)_j$. Adjoin $(theta_j P_R e)_j$ to their real Gram matrix. Its last column contains the currents in the radial identity. By (3.1), columns with different sources have zero integrated inner product. For the transition $A$ to $C$, the integrated Gram of the raw column and the two filtered columns is
$ integral_(A C) (1-X t)/2 v v^T dif beta, quad v=(1,c_a,c_1)^T . $
Indeed each momentum entry contributes $kappa b_(i j)=(1-X t)dif beta/2$ by Plancherel. In particular the mixed entry uses $c_a c_1$ on the very same transition. For $A$ to $B$ keep just $(1,c_a)$, and for $B$ to $C$ just $(1,c_1)$. Pointwise, summing the raw gradient blocks over all receivers gives $op("diag")(⟨q_A,D_Omega q_A⟩,⟨q_B,D_Omega q_B⟩)$ by the Dirichlet form.

*Band and transition moments.* On every radial cell retain the moments of $w=1-X$ of orders zero through five in each low band, against each Bernstein weight. On the tail use the weights $1,r,r^2$. If the band has $l lt.eq w lt.eq u$, integrate $(w-l)p(w)^2$ and $(u-w)p(w)^2$ for $deg p lt.eq 2$. Plancherel gives $cal(I)(r^2 f_S)=e_S$.

Divide each of the three transition rectangles of §2.3 into $16 times 16$ boxes. Assign each atom to one box, including atoms on grid lines, and use the closure to bound kernels there. A box of mass $b$ contributes between $b L$ and $b U$ to any row whose kernel lies in $[L,U]$ on that box. Use one mass per box throughout. In the balances of §2.3 an incoming contribution therefore lies between $-b U$ and $-b L$. For the trace row a lower bound suffices: for $x_0 lt.eq X lt.eq x_1$ and $t_0 lt.eq t lt.eq t_1$ use $t_0/x_1+t_0^2$. For the mixed Gram use interval products for $(1-X t)c_z c_(z')/2$, taking the raw multiplier as one. These enclosures can also be checked at two corners: away from a zero gap the filter $1-2(z-X)t/(1-X t)$ increases with $X$ and decreases with $t$, since $z t lt.eq 1$ and $X lt.eq z$. At a zero gap the momentum entry vanishes.

*Inverse-energy Gram matrices.* Put $E_i=(M_j W^i q)_j$ for $i=0,1,2$ and $E_ast=(theta_j q)_j$. Set $s_i=1$ and $s_ast=r$. For each $ell=0,1,2$ take the joint Gram of $s_i D^(-1/2) W^ell E_i$ for all four indices and $D^(1/2)W^h E_i$ for $h=0,1$, together with $D^(1/2)W^2 E_ast$. Its entries use only §3.1 since $D^(-1) W^(2 ell)=D^(-1)-sum_(m=0)^(2 ell-1) W^m$. On each finite cell integrate this Gram and a second Gram also containing the vectors multiplied by the affine cell coordinate, except for the inverse-energy vector with index $ast$. This adds 84 matrices of radial degree at most two.

*The lower band.* Let $n$ be the rank of $P_A$. For $n>0$, (1.1) gives $2pi n^2/A lt.eq sum_(i lt.eq n) lambda_i lt.eq a n$, hence $m_A=4pi n/A lt.eq 2a$. The same bound holds at $n=0$. Berezin's inequalities for Riesz means of orders one and two and Yang's inequality give, respectively,
$ a m_A-e_A lt.eq a^2/2, quad a^2 m_A-2a e_A+v_A lt.eq a^3/3, quad a^2 m_A-4a e_A+3v_A lt.eq 0. $

*Inverse energies.* Form the two-column Gram $J_R$ after applying the inverse square root of the receiving Laplacian to the raw columns. Its comparison with their ordinary Gram follows by bounding the inverse energy on that band. Its integral on an upward crossing inserts $t$, and on a downward crossing inserts $1/X$. For finite receiving bands, adjoining $(theta_j D_Omega^(1/2)P_R e)_j$ recovers the same signed currents. The positive contraction in §2.3 gives $sum_R J_R prec.curly.eq op("diag")(f_A,f_B)$ by compression to $q_A,q_B$. Summing all four entries of $J_C$ recovers $G_(1,00)$. The raw Grams and currents on the two low receiving bands likewise recover $K^0_(00)$ and $H_(00)$.

*Weak tests.* Pair the radial identity with $r phi$ for each nonnegative nodal function of §4.2. With radial measure $2r dif r$, its left side becomes
$ integral_0^infinity (r^2 phi f_z - (2phi+r phi')d_z/2) 2r dif r . $
The boundary term vanishes at zero and at the end of the support. On a cell $[l,u]$ let $L$ be the chord of $r^2$. Then $L-(u-l)^2/4 lt.eq r^2 lt.eq L$, since $L-r^2=(r-l)(u-r)$. Multiplication by $phi f_z gt.eq 0$ gives two rows involving only the retained moments. The resulting weak current at $a$ is the sum of the currents received by $B$ and $C$ from $A$. At one it is the current received by $C$ from $A$ and $B$.

For each receiver take the joint integrated Gram of its crossing columns and its test vectors $(r phi theta_j P_R e)_j$. In the test-vector block replace $r^2$ by $u^2$ on the whole cell. Write $f_R=parallel P_R e parallel^2$ for the receiving band. For coefficients $s_i$ the added quadratic form is the integral of $(u^2-r^2) f_R (sum_i s_i phi_i)^2$, hence is nonnegative, including for signed combinations of tests. The mixed entries retain the actual weak currents.

For finite source and receiver, (3.1) identifies the first radial moment of the raw current with the integrated squared norm of its column. On $r>10$, the first factor in the squared Cauchy--Schwarz bound integrates $r^2 f_R$ to at most $M lt.eq 2$. The second integrates the squared raw gradient column, bounded pointwise by $⟨q_S,D_Omega q_S⟩ lt.eq f_S lt.eq U_0$. Its tail integral is at most $M/100$. This gives the interval $[-1/5,1/5]$ and the corresponding two-by-two positive matrix. On finite cells the integrated squared gradient columns are bounded by two by Plancherel and $|c_z| lt.eq 1$. The integrated squared direction vector is bounded by the radial volume $10^2$, giving the current bound $20$.

== 4.4. Rational verification
The objective $M=cal(I)(U_0)$ sums the three Bernstein moments on every finite cell and the zeroth tail moment. Each domain supplies a feasible vector by the preceding constructions. To bound its objective it suffices to add scalar inequalities and compensate for the residual coefficient in each coordinate.

Write the scalar inequalities as $A z lt.eq b$, the equalities as $E z=d$, and the coordinate bounds as $l_j lt.eq z_j lt.eq h_j$. Let $c$ be the objective vector. For an affine positive matrix $G(z)=G_0+sum_j z_j G_j$, each rational test $v$ contributes the scalar row $-sum_j (v^T G_j v)z_j lt.eq v^T G_0 v$. For any $y gt.eq 0$ and unrestricted $s$, set $e=c-A^T y-E^T s$. Then
#numbered("4.1")[
$ c^T z lt.eq b^T y+d^T s+sum_j max(e_j l_j,e_j h_j). $
]
This follows by writing $c^T z=y^T A z+s^T E z+e^T z$ and maximizing each residual term over its interval. In particular the tests and multipliers need no optimality property.

The #asset("verify.py")[verifier] constructs the #asset("two_cutoffs.py")[two-cutoff program] from the #asset("model.py")[base model] and the #asset("inverse_energy.py")[inverse-energy Grams], then applies (4.1) with the #asset("two-cutoffs.json.gz")[rational witness]. Including the interval correction in (4.1) gives
$ M lt.eq frac(894681729375486023354783772344455140526517761759819301,684001604429990556866956800000000000000000000000000000). $
Its reciprocal exceeds $76451947/10^8$ by integer multiplication. Dilation and exhaustion as in §2.1 give (1.2). Extract the verification archive and run `python3 verify.py` with assertions enabled. A #asset("cross_check.py")[second verifier] uses the same model builder and checks the arithmetic of (4.1) by expanding the quadratic tests as separate scalar rows. The archive includes a #asset("README.md")[table matching constraints to formulas and code] and the #asset("SHA256SUMS")[file hashes]. $square.stroked.tiny$


= 5. Volume of an eigenvalue cluster

We prove Theorem 2 first when the bottom eigenvalue is close to $lambda_k$, then remove this restriction by spatial localization. Normalize $lambda_k=1$ throughout. Write $U=(u_1,...,u_k)=h v$ with $h=|U|$, $|v|=1$ where $h>0$, and $dif mu=h^2 dif x$. Orthonormality gives $integral v v^T dif mu=I$ and $mu(Omega)=k$. All angular quantities below carry weight $h^2$ and are set to zero where $h=0$.

The arguments below may be carried out on bounded domains. Exhaustion by $Omega inter B_R$ passes the quantitative estimate to finite-volume domains by min--max at each fixed index.

*The angular energy.* Put $delta=1-lambda_1$. Expanding $|nabla U|^2$ and testing $h$ in the Rayleigh principle gives
$ cal(E):=integral h^2 |nabla v|^2 = sum_(j lt.eq k)lambda_j - parallel nabla h parallel^2 lt.eq k delta. $
For any Lipschitz vector function $F$ on the unit sphere, $g=h F(v)$ is in the Dirichlet form domain. Indeed its homogeneous extension is globally Lipschitz and vanishes at zero. Testing the eigenfunction equations with $U |F(v)|^2$ and subtracting the expansion of $|nabla g|^2$ cancels the mixed derivative of $h$. This gives
$ integral |nabla g|^2 = integral h^2 |nabla (F(v))|^2 + integral h^2 (sum_j lambda_j v_j^2-|nabla v|^2)|F(v)|^2 . $
The identity holds on $h>0$ by the local chain rule and extends across $h=0$ since Sobolev gradients vanish almost everywhere on a level set.

*Mass in a projective cap.* For unit $w$, integer $m gt.eq 2$ and $0<eta<1$, put
$ a(w)=integral |⟨w,v⟩|^(2m) dif mu, quad b(w)=max(a(w),eta). $
Consider the positive operator $T$ whose kernel is the Gram kernel of $h v^(⊗ 2m)/sqrt(b(v))$, where the power denotes the tensor product of $2m$ copies. Its trace is $integral 1/b(v) dif mu$. The kernel is nonnegative, and applying it to $h sqrt(b(v))$ gives $h a(v)/sqrt(b(v)) lt.eq h sqrt(b(v))$. The weighted Schur test on $h>0$ gives $0 prec.curly.eq T prec.curly.eq I$.

For a unit tangent direction at $w$, write $z=⟨w,v⟩$. By Cauchy--Schwarz,
$ |partial a|^2 lt.eq 4m^2 a(w) integral |z|^(2m-2)(1-z^2) dif mu lt.eq 8m a(w). $
Here $|z|^(2m-4)(1-z^2) lt.eq 1/(m-1)$ and $integral z^2 dif mu=1$. The derivative of the unit tensor has squared norm $2m$ and is orthogonal to the tensor. Thus the squared derivative of $w^(⊗ 2m)/sqrt(b(w))$ is at most $2m/eta+2m/eta^2$. The composition identity bounds the form energy of $T$ by its trace plus $(2m/eta+2m/eta^2)k delta$. Assume this last term is at most $k$ and $A lt.eq V_d k$ (otherwise the required volume bound already holds). The Berezin--Li--Yau inequality for a positive contraction gives
$ frac(d,d+2)W_d A^(-2/d)("Tr" T)^(1+2/d) lt.eq "Tr" T+k. $
Indeed its Fourier density has mass $"Tr" T$ and is bounded by $A/(2pi)^d$ by Bessel's inequality. It follows that $"Tr" T lt.eq C_d k$. In particular $mu\{a(v)<eta\} lt.eq C_d eta k$. This is where the estimate becomes independent of the rank.

*Disjoint trial functions.* We use a random partition of the directions, as in higher-order Cheeger inequalities \[9\]. The tensor estimate controls the number of neighboring centers in terms of $eta$ alone. Use projective distance $d_(plus.minus)(w,v)=min(|w-v|,|w+v|)$. For $r lt.eq 1/8$ take $m=1+ceil.l r^(-2)log(2/eta) ceil.r$. Outside the radius-$r$ cap, $|⟨w,v⟩| lt.eq 1-r^2/2$. Integrating the remaining quadratic power shows $a(w) lt.eq mu(B(w,r))+eta/2$. Conversely Parseval gives $mu(B(w,R)) lt.eq (1-R^2/2)^(-2)$ for $R<sqrt(2)$. A maximal $2r$-separated family among the good directions $a gt.eq eta$ therefore covers them at radius $2r$. Its disjoint radius-$r$ caps each have mass at least $eta/2$. At most $4/eta$ centers can lie within $5r$ of any direction, by the upper cap bound at $6r$.

Order the centers uniformly at random and choose $R$ uniformly on $[3r,4r]$. With $B=1+log(4/eta)$ and $s=eta r/(2B)$ define the cutoff of center $i$ to be the minimum of one, $(R-d_i)_+/s$, and $(d_j-R)_+/s$ over earlier centers $j$, where $d_i$ is distance to center $i$. These are disjoint, $1/s$-Lipschitz cutoffs. The probability of a transition at any point is at most $2 B s/r$. Indeed if $N(t)$ counts centers within $t$, the earliest center within $R+s$ is uniform there. When $N(R-s)>0$, its probability of missing the inner cap is at most $log N(R+s)-log N(R-s)$. Integration over $R$ bounds the contribution by $(2s/r)log(4/eta)$, using $log max(1,N)$, and the interval where the first center is within $s$ of $R$ costs at most $2s/r$. At a good point a center exists within $2r$, so the same estimate bounds the probability that no cutoff equals one.

Multiply the cutoffs by $h$ and write $m_i,E_i,V_i$ for their squared masses, energies and positivity-set volumes. Then $m_i lt.eq m_0=(1-8r^2)^(-2)$ and $bb(E)sum_i m_i gt.eq k(1-C_d eta)$. The composition identity and the transition probability give $bb(E)sum_i E_i lt.eq k(1+4B^2 delta/(eta r^2))$: only a cutoff in transition can contribute angular energy. By Faber--Krahn for Sobolev functions via rearrangement \[15\], Hölder, and $sum_i V_i lt.eq A$,
$ sum_i E_i gt.eq V_d^(2/d) sum_i m_i V_i^(-2/d)
 gt.eq V_d^(2/d) frac((sum_i m_i)^(1+2/d),m_0^(2/d) A^(2/d)). $
Zero masses may be omitted. Jensen's inequality now yields
$ A/k gt.eq V_d frac((1-C_d eta)_+^((d+2)/2)(1-8r^2)^2,(1+4 B^2 delta/(eta r^2))^(d/2)). $
Set $eta=r^2=C delta^(1/3)log^(2/3)(2/delta)$ for a sufficiently large absolute $C$. Then $m=O(log(2/delta)/eta)$, the required energy condition holds, and $B^2 delta/(eta r^2)=O(eta)$. We obtain $A/k gt.eq V_d-O_d(delta^(1/3)log^(2/3)(2/delta))$. For $delta=0$ send $eta=r^2$ to zero.

*From the bottom to the mean.* Put $epsilon=1-m_k$, so $"Tr"(1-D_Omega)_+=k epsilon$. For small $x,y>0$ use cubes on a grid of spacing $l=w/y$, with overlap width $w=pi sqrt(d)/(2sqrt(x))$. Tensor products of complementary sine and cosine cutoffs across each overlap give $sum chi_i^2=1$ and $sum |nabla chi_i|^2 lt.eq x$. Each localized function lies in $H_0^1(Omega_i)$ for $Omega_i=Omega inter Q_i$: the cutoffs vanish linearly on the cube boundary and compactly supported approximants can be cut off in shrinking boundary strips. The IMS identity and min--max applied to $u mapsto (chi_i u)_i$ give $sum N_(Omega_i)(1+x) gt.eq k$. A grid translation has $sum |Omega_i| lt.eq (1+y)^d A$ by averaging the coverage multiplicity.

Discard cubes with first eigenvalue below $1-x$. Their normalized ground states have frame bound $2^d$ by support overlap, and each pairs with $(1-D_Omega)_+$ to at least $x$. There are at most $2^d k epsilon/x$ such cubes. By (1.1) each contributes at most $C_d l^d$ eigenvalues below $1+x$. In every retained cube with nonzero count the first and last counted energies have ratio at least $(1-x)/(1+x)$. Applying the bottom-eigenvalue bound there, rescaling, and summing gives
$ A/k gt.eq V_d-O_d(x^(1/3) log^(2/3)(2/x)+y+epsilon x^(-1-d/2)y^(-d)). $
Choose $x=epsilon^(6/(8+5d))log^(-4(d+1)/(8+5d))(2/epsilon)$ and $y=x^(1/3)log^(2/3)(2/x)$. All three terms have the order asserted in Theorem 2. At zero deficit all first $k$ eigenvalues coincide. For deficits bounded away from zero enlarge $C_d$. A union of $k$ congruent balls attains the limiting constant exactly.

= 6. Equality in the cluster limit

Assume the hypotheses of Theorem 3 and normalize $lambda_(k_n)=1$. Denote the resulting Dirichlet Laplacian by $D_n$.

*Selecting the cluster.* The measures $nu_n=k_n^(-1)sum_j delta_(lambda_j)$ have $nu_n([0,E]) lt.eq C E^(d/2)$ by (1.1). On a vaguely convergent subsequence their limit $nu$ has zero mass below one by the mean deficit and an atom of mass $a gt.eq 1$ at one. Take spectral projections $P_n$ below or at $1+delta_n$, where $delta_n arrow.b 0$ slowly enough that the ranks $K_n$ satisfy $K_n/k_n arrow.r a$ (diagonalize over continuity points above one). Their first $K_n$ eigenvalues still have mean tending to one: the initial $k_n$ have this property and every additional energy lies in $[1,1+delta_n]$. Applying Theorem 2 at $K_n$ gives $liminf |Omega_n|/K_n gt.eq V_d$, so $a=1$.

Spectral calculus gives
$ lim_(t arrow.r infinity) limsup_n K_n^(-1) parallel P_n-e^t exp(-t D_n) parallel_("HS")^2=0. $
Indeed the selected normalized spectral measures tend to the unit atom at one, and for fixed $t$ the remaining integral tends to $integral_((1,infinity)) exp(-2t(s-1)) dif nu(s)$. Polynomial counting growth controls the tails. The Dirichlet heat kernel lies between zero and the free Gaussian $G_t$ \[14\]. It follows that the kernel $p_n$ of $P_n$ has $parallel (p_n)_- parallel_2=o(sqrt(K_n))$, and that its squared mass per rank at $|x-y|>R$ tends to zero as $R arrow.r infinity$ after $n arrow.r infinity$. For the latter, the Gaussian contribution is bounded by $2 e^(2t)|Omega_n| integral_(|z|>R)G_t^2 dif z/K_n$ for each fixed $t$. The densities $rho_n=p_n(x,x)$ are uniformly bounded, by localizing $P_n prec.curly.eq e^(1+delta_n)exp(-D_n)$ and taking traces.

*Selecting disjoint regions.* For a real rank-$K$ projection use the frame $v=U/sqrt(rho)$ with $dif mu=rho dif x$, and put $b(x,y)=⟨v(x),v(y)⟩$. Thus $p=sqrt(rho(x)rho(y))b$ and $integral.double b^2 dif mu dif mu=K$. We claim that for the projections just selected
$ Q_+=K^(-1)integral.double b_+^4 dif mu dif mu arrow.r 1. $
To see this put $chi=exp(-|x-y|^2/R^2)$ and $L_R=K^(-1)integral.double (1-chi)p^2 dif x dif y$. The kernel $chi p$ is an average of unitary modulation conjugates of the projection. Testing the contraction on $sqrt(rho)$ gives $integral.double chi b dif mu dif mu lt.eq K$. Use $b^2(1-b^2) lt.eq 2(b-b^2)+4b_-$ under $chi$ and bound the complementary part by $K L_R$. This bounds $1-K^(-1)integral.double b^4 dif mu dif mu$ by $3 L_R+C_d R^(d/2)parallel rho parallel_infinity^(1/2)parallel p_- parallel_2/sqrt(K)$ by Cauchy--Schwarz. The difference between the two fourth moments is at most $parallel p_- parallel_2^2/K$. First fix $R$, then let it increase, using the spatial tail estimate.

Sample $K$ frame vectors with density $det[b(y_i,y_j)]/K!$ against $mu^K$. The determinant integration formula and $integral v v^T dif mu=I$ give void probability $det(I-C_E)$ for $C_E=integral_E v v^T dif mu$ \[8\]. Thus the probability of hitting $E$ is at least $⟨w,C_E w⟩$ for any unit $w$. Use $w=v(x)$ and $E=\{y:b_+(x,y)^2>t\}$, then integrate over $0<t<1$ and over $x$. Some sample satisfies $integral max_i b_+(x,y_i)^2 dif mu(x) gt.eq K Q_+$. Assign each point to a maximizing index, breaking ties in index order. The resulting disjoint regions $E_i$ and normalized columns $g_i=p(dot.op,y_i)/sqrt(rho(y_i))$ satisfy
$ sum_i integral_(E_i)(g_i)_+^2 gt.eq K Q_+, quad parallel nabla g_i parallel^2 lt.eq lambda_K . $

*Recovery of the balls.* Suppress $n$. After discarding $o(K)$ indices the squared mass of $(g_i)_+$ on $E_i$ exceeds $1-eta_n$ uniformly, for some $eta_n arrow.r 0$. For regions of volume at most $2V_d$ truncate $w_i=(g_i-t_n)_+$ with $t_n arrow.r 0$ and $eta_n/t_n^2 arrow.r 0$. Then $parallel w_i-g_i parallel_2=o(1)$ and $|\{w_i>0\} ∖ E_i| lt.eq eta_n/t_n^2$. The open set $A_i=\{g_i>t_n\}$ supports $w_i$ in $H_0^1(A_i)$: first truncate at $t_n+s$, take minima with nonnegative compactly supported form approximants in $Omega_n$, and let $s arrow.b 0$. Interior continuity puts the approximating supports inside $A_i$. Faber--Krahn and the energy bound give $|A_i| gt.eq V_d-o(1)$. Hence all retained regions have $|E_i| gt.eq V_d-o(1)$, including the larger ones automatically. Disjointness bounds their total volume by $|Omega_n|=K(V_d+o(1))$. Discarding another $o(K)$ indices leaves $|E_i|=V_d+o(1)$ uniformly, so the truncation applies to each of them.

Now $|A_i triangle.stroked.t E_i|=o(1)$, and $lambda_1(A_i) lt.eq 1+o(1)$ by the Rayleigh quotient of $w_i$. Quantitative Faber--Krahn stability \[10\] gives $|A_i triangle.stroked.t B_(r_d)(z_i)|=o(1)$ uniformly. The comparison balls have pairwise intersection volumes $o(1)$ because the $E_i$ are disjoint. Their center separations are consequently at least $2r_d-o(1)$. Shrinking all radii by the same $o(1)$ gives disjoint balls whose union differs from $Omega_n$ by $o(k_n)$ in volume. This proves the geometric assertion.

*Recovery of the spectrum.* Translate each $w_i$ by its center. The translated functions converge in $H^1$ to the normalized positive ground state $phi$ of $B=B_(r_d)$, uniformly over retained indices. Indeed their $H^1$ bounds give a uniform $L^p$ bound for some $p>2$, hence vanishing squared mass off $B$ by the symmetric-difference estimate. Local Rellich compactness gives a normalized nonnegative limit supported on the closed ball and thus in $H_0^1(B)$. Its energy is at most one, forcing the unique ground state, and convergence of the gradient norms gives strong convergence. The same holds for $g_i$ by their $L^2$ proximity and energy bound. This subsequence argument applies to any choice of retained indices.

At a continuity point $E$ of $N_B$, approximate the first $N_B(E)$ eigenfunctions by compactly supported smooth functions in $B$ spanning a space of maximal Rayleigh quotient below $E$. Divide each test by $phi$, translate it to $z_i$, and multiply by $g_i$. Strong $H^1$ convergence preserves the strict quotient bound for each finite block. The blocks have disjoint support for large $n$, hence $liminf N_(Omega_n)(E)/k_n gt.eq N_B(E)$ by min--max.

For the opposite estimate on heat traces, sample a free Brownian bridge from $x$ to $x$ at $m$ equally spaced times, integrate the probability of all sampled points lying in a set $U$ over $x in U$, and multiply by $G_t(0)$. Denote this integral by $I_m(U)$. Killing on exit gives $"Tr" exp(-t D_Omega) lt.eq I_m(Omega)$. Replacing one indicator at a time in the cyclic product of Gaussian transition densities gives
$ |I_m(U)-I_m(V)| lt.eq m G_t(0) |U triangle.stroked.t V| . $
At fixed $m$ the geometric conclusion therefore permits replacement of $Omega_n$ by the ball union.

For uniformity in the number of balls, translate one center to zero and consider all locally finite configurations with radii $r in [r_d/2,2r_d]$ and spacing at least $2r$. These form a compact family in the local topology by separation and diagonal extraction. At fixed $m$ the contribution from starting points in the central ball is continuous: the indicators converge off the limiting spheres, and the internal sampling points have densities. Along dyadic $m$ the contributions decrease to the heat trace of the central ball. Indeed a path passing every dyadic test stays in the union of closed balls. Their countably many tangencies are polar in $d gt.eq 2$. At any other boundary hit, Brownian motion crosses the tangent plane arbitrarily soon by the strong Markov property, and thus visits the open exterior. The same holds for a bridge by local absolute continuity before its endpoint. The limiting heat trace is continuous in $r$ by scaling. Dini's theorem gives uniform convergence over the configurations. Summing the contributions and then sending $m$ to infinity proves the heat-trace upper bound per rank.

The counting liminf gives the reverse heat-trace inequality by Fatou applied to $t integral e^(-t E)N(E) dif E$. Polynomial counting growth controls exponential tails, so every vague subsequential limit has the ball's Laplace transform for all $t>0$. Uniqueness gives convergence at every continuity point. The subsequence criterion gives both conclusions for the original sequence (for the ball unions apply it to the infimum of the combined count, radius and relative-volume errors). $square.stroked.tiny$

= Appendix. Two sharpness comparisons

*Scalar Fourier constraints.*

Here is a planar admissible profile for the scalar problem of Wang and Xie \[7, Remark 4.3\]. With $s=r^2$ put
$ (f,g)=cases((1-s/4,s f/4) & 0 lt.eq s lt.eq 1, ((25-s)/(25+15s),s f/25) & 1<s lt.eq 43/20, (0,0) & "otherwise"). $
On either interval $sqrt(s) f=sqrt(f g)+sqrt((1-f)(f-g))$ by substitution, and $0 lt.eq g lt.eq f lt.eq min(1,1/s)$ (on the second interval $s f lt.eq 1$ reduces to $(s-5)^2 gt.eq 0$). Put $l=log(229/160)$. The mass and integrated deficit are respectively
$ 7/8-23/300+(16/9)l, quad -17/48-(13/375)(1449/400)+(431/225)(23/20)-(656/135)l . $
The bound $l>2(a+a^3/3)$ with $a=69/389$ puts the mass above $10/7$ and the deficit below zero. Thus $J_0(b) gt.eq integral ((b-s)f-g) dif s gt.eq (b-1)integral f dif s$ for every $b>1$. Even after optimization the scalar coefficient is below $0.7$.

The #asset("barrier.py")[supplementary example] tests a stronger scalar model. With $u=U_0$ it retains the signed momentum, first and second energy moments, the compressed gradient energy and its mixed moment with the energy. A mixture on 40 annuli satisfies the two scalar Cauchy--Schwarz constraints, the six integrated moment balances and the trace bound of §2.3 at reciprocal mass $0.73207429478 dots.h$. The script specifies and checks these constraints in rational arithmetic. Such a profile need not satisfy the joint matrix conditions of §4.

*Distance to a positive projection.* For a real rank-$K$ projection let $Q_+$ be the fourth-order frame integral of §6. If $d_+$ is the infimum of the squared Hilbert--Schmidt distance per rank to projections onto $K$ disjoint normalized nonnegative functions, then
$ 2(1-Q_+^(1/4)) lt.eq d_+ lt.eq 2(1-Q_+). $
Apply the determinantal selection of §6. For the upper bound normalize the positive part of each $g_i$ on its assigned region. Each has positive mass since almost surely the sample vectors are independent and in the support of the frame measure, so $i$ wins on a neighborhood of its vector. The resulting projection has trace overlap at least $K Q_+$. Conversely for any admissible family $f_i$ on disjoint $E_i$, set $a_i=parallel P f_i parallel^2$. Applying Cauchy--Schwarz twice to the kernel pairing of $f_i/sqrt(rho)$ gives $a_i^4 lt.eq mu(E_i)^2 integral.double_(E_i^2)b_+^4 dif mu dif mu$. Hölder and $sum mu(E_i) lt.eq K$ give $Q_+ gt.eq (sum a_i/K)^4$. Use the identity for the squared distance, $2K-2 sum a_i$.

Both sides have sharp examples. A rank-one projection onto a sign-changing unit vector with equal positive and negative squared masses gives $Q_+=1/2$ and $d_+=1$. For the lower envelope fix $0 lt.eq a lt.eq 1$ and use $K$ disjoint probability spheres in $e_i^perp subset bb(R)^K$, with frame $sqrt(a)e_i+sqrt(1-a)w$ on sphere $i$. Summing the covariances gives $I$. Within one sphere the inner product of two independent frame vectors tends in mean square to $a$. Across different spheres its fourth moment is $O(K^(-2))$: each coordinate of a uniform sphere vector in dimension $m$ has fourth moment $3/(m(m+2))$, and conditioning on one vector gives the same bound for the mixed inner product. Thus $Q_+ arrow.r a^4$. Projection onto the $K$ sphere indicators has trace overlap $K a$. The two bounds squeeze $d_+$ to $2(1-a)$, including values arbitrarily close to zero.

= References
<references>
#link("https://doi.org/10.1112/plms/s3-11.1.419")[\[1\]] G. Pólya, On the eigenvalues of vibrating membranes, #emph[Proc. London Math. Soc.] (3)
#strong[11] (1961), 419--433.

#link("https://doi.org/10.1070/SM1972v017n02ABEH001504")[\[2\]] F. A. Berezin, Convex operator functions, #emph[Math. USSR-Sb.] #strong[17] (1972),
269--277.

#link("https://doi.org/10.1007/BF01213210")[\[3\]] P. Li and S.-T. Yau, On the Schrödinger equation and the eigenvalue problem, #emph[Comm.
Math. Phys.] #strong[88] (1983), 309--318.

#link("https://doi.org/10.1007/s00222-023-01198-1")[\[4\]] N. Filonov, M. Levitin, I. Polterovich and D. A. Sher, Pólya\'s conjecture for Euclidean
balls, #emph[Invent. Math.] #strong[234] (2023), 129--169.

#link("https://arxiv.org/abs/2610.13139")[\[5\]] Q. Tang and Z. Wang, Strict Dirichlet Pólya inequality for simply connected planar
domains, preprint, arXiv:2610.13139 (2026).

#link("https://arxiv.org/abs/2610.05636")[\[6\]] R. Speciel, Planar Dirichlet eigenvalue bounds from a trace identity, preprint,
arXiv:2610.05636 (2026).

#link("https://arxiv.org/abs/2611.01741v2")[\[7\]] Y. Wang and H. Xie, Improved Berezin--Li--Yau bounds for Dirichlet eigenvalues via Fourier
coupling and frequency concentration, preprint, arXiv:2611.01741v2 (13 November 2026).

#link("https://doi.org/10.1214/154957806000000078")[\[8\]] J. B. Hough, M. Krishnapur, Y. Peres and B. Virág, Determinantal processes and
independence, #emph[Probab. Surveys] #strong[3] (2006), 206--229.

#link("https://doi.org/10.1145/2665063")[\[9\]] J. R. Lee, S. Oveis Gharan and L. Trevisan, Multiway spectral partitioning and
higher-order Cheeger inequalities, #emph[J. ACM] #strong[61] (2014), Art. 37, 1--30.

#link("https://doi.org/10.1215/00127094-3120167")[\[10\]] L. Brasco, G. De Philippis and B. Velichkov, Faber--Krahn inequalities in sharp
quantitative form, #emph[Duke Math. J.] #strong[164] (2015), 1777--1831.

#link("https://doi.org/10.1002/cpa.70021")[\[11\]] D. Bucur, J. Lamboley, M. Nahon and R. Prunier, Sharp quantitative stability of the
Dirichlet spectrum near the ball, #emph[Comm. Pure Appl. Math.] #strong[79] (2026), 827--896.

#link("https://doi.org/10.1006/jfan.2001.3913")[\[12\]] M. Levitin and L. Parnovski, Commutators, spectral trace identities, and universal
estimates for eigenvalues, #emph[J. Funct. Anal.] #strong[192] (2002), 425--445.

\[13\] E. M. Harrell II and J. Stubbe, On trace identities and universal eigenvalue estimates
for some partial differential operators, #emph[Trans. Amer. Math. Soc.] #strong[349] (1997),
1797--1809.

\[14\] E. B. Davies, #emph[Heat Kernels and Spectral Theory], Cambridge Tracts in Mathematics
92, Cambridge University Press, 1989.

\[15\] E. H. Lieb and M. Loss, #emph[Analysis], 2nd ed., Graduate Studies in Mathematics 14,
American Mathematical Society, 2001.

#link("https://arxiv.org/abs/2506.05870v3")[\[16\]] A. de Villeroché, Quantitative stability control of the full spectrum of the Dirichlet
Laplacian by the second eigenvalue, preprint, arXiv:2506.05870v3 (2026).

#link("https://doi.org/10.5281/zenodo.24852141")[\[17\]] A. Uyar, Universal Lower Bounds for Individual Dirichlet Eigenvalues from Signed Fourier Moments, Weighted Coordinate Identities, and Fourier Gram Matrices (2026).
