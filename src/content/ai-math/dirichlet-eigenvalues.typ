#show: paper.with(
  title: "Lower Bounds for Dirichlet Eigenvalues in the Plane and a Faber–Krahn Limit for Clustered Eigenvalues",
  abstract: "For every bounded open set in the plane, the kth Dirichlet eigenvalue is at least 0.71899 times the corresponding Weyl term. The proof combines Fourier moment identities with an integer-arithmetic bound on a variational integral. In dimensions two and higher we also consider domains whose first k eigenvalues have mean close to the kth eigenvalue. We give a lower bound for the volume per eigenvalue after rescaling the kth eigenvalue to one. The leading constant is the volume of a ball with first eigenvalue one. Near equality the domain approaches a disjoint union of congruent balls in relative measure, and its counting measure divided by k converges to the spectral counting measure of one ball. A fourth-moment estimate for finite-rank projections provides the disjoint sets used in the rigidity argument.",
  date: "2026-12-07",
)
#set heading(numbering: none)
#set math.equation(numbering: none)
#let numbered(n, body) = {
  set math.equation(numbering: (..) => [(#n)])
  body
}

= 1. Introduction
<introduction>
Let $Omega$ be a nonempty bounded open subset of $bb(R)^d$, $d gt.eq 2$, and write
$A = \| Omega \|$. The Dirichlet Laplacian $D_Omega$ is associated with the closed quadratic
form

$ frak(a)_Omega \[ u \] = integral_Omega \| nabla u \|^2 \, #h(2em) "Dom" \( frak(a)_Omega \) = H_0^1 \( Omega \) . $

Its eigenvalues, repeated with multiplicity, are denoted by
$0 < lambda_1 lt.eq lambda_2 lt.eq dots.h.c$. No regularity of the boundary, connectedness or
bound on the number of components is assumed. Eigenfunctions and elements of $H_0^1 \( Omega \)$
will be extended by zero to $bb(R)^d$ whenever necessary.

Set

$ W_d = \( 2 pi \)^2 omega_d^(- 2 \/ d) \, #h(2em) m_k = frac(sum_(i = 1)^k lambda_i, k lambda_k) \, #h(2em) c_k = frac(A lambda_k, 4 pi k) quad \( d = 2 \) . $

Weyl\'s law gives $lambda_k tilde.op W_d \( k \/ A \)^(2 \/ d)$. Pólya\'s conjecture \[1\]
asserts the termwise lower bound $lambda_k gt.eq W_d \( k \/ A \)^(2 \/ d)$. The
Berezin--Li--Yau inequality \[2,3\],

#numbered("1.1")[
$ sum_(i = 1)^k lambda_i gt.eq frac(d, d + 2) W_d A^(- 2 \/ d) k^(1 + 2 \/ d) \, $
]

yields the individual coefficient $d \/ \( d + 2 \)$. Pólya proved the conjecture for tiling
domains. Filonov, Levitin, Polterovich and Sher established it for balls in the Dirichlet case
and for planar sectors \[4\]. Tang and Wang have reported a proof for bounded simply connected
planar domains \[5\].

For arbitrary bounded planar open sets, Speciel \[6\] obtained

#numbered("1.2")[
$ c_k gt.eq frac(2 m_k, 4 m_k - 1) gt.eq 2 / 3 . $
]

The first inequality is more informative than the universal constant alone; it becomes
asymptotically sharp when $m_k arrow.r 1 \/ 2$. Wang and Xie \[7\] developed a coupled
scalar--vector Fourier relaxation, reporting a numerical planar trial value of $0.681188$ in the
second version of their preprint. Their variational coefficient is defined rigorously, but that
particular numerical evaluation is not certified in \[7\].

Our first result strengthens this Fourier relaxation. Its proof preserves additional
matrix-valued Plancherel information instead of replacing all projected momenta by their
magnitudes.

#strong[Theorem 1 (planar individual bound).] For every nonempty bounded open set
$Omega subset bb(R)^2$ and $k gt.eq 1$,

#numbered("1.3")[
$ lambda_k \( Omega \) gt.eq 0.71899 thin frac(4 pi k, A) . $
]

The proof gives the rational coefficient

#numbered("1.4")[
$ c_(\*) := 119360000000000000 / 166008527980489870 = 0.71899920716138 dots.h . $
]

Section 3 gives an integer-arithmetic proof of (1.4). Section 4 retains the first two moments of
the eigenvalues on the lower side of the spectral cutoff.

For the second question, suppose the mean of the first $k$ eigenvalues is close to $lambda_k$. A
disjoint union of $k$ congruent balls gives equality of these eigenvalues. We ask how little
volume a domain with such a cluster can occupy and when it approaches this minimum.

Put

$ nu = d / 2 - 1 \, #h(2em) r_d = j_(nu \, 1) \, #h(2em) L_d = r_d^2 \, #h(2em) V_d = omega_d r_d^d . $

Thus the ball $B_(r_d)$ has first Dirichlet eigenvalue one.

#strong[Theorem 2 (quantitative concentration).] For each fixed $d gt.eq 2$ there exists a
finite constant $C_d$ such that, with $epsilon = 1 - m_k$,

#numbered("1.5")[
$ frac(A lambda_k^(d \/ 2), k) gt.eq V_d - C_d epsilon^(2 \/ \( 8 + 5 d \)) (log 2 / epsilon)^(2 \( d + 2 \) \/ \( 8 + 5 d \)) . $
]

At $epsilon = 0$ the error term is defined to be zero. In dimension two, after changing the constant,

#numbered("1.6")[
$ c_k gt.eq j_(0 \, 1)^2 / 4 - C epsilon^(1 \/ 9) (log 2 / epsilon)^(4 \/ 9) . $
]

The leading constant $V_d$ is optimal, uniformly over domains and indices. The theorem does not
assume a spectral gap. In particular, if $epsilon_n arrow.r 0$ along any sequence
$\( Omega_n \, k_n \)$, then

#numbered("1.7")[
$ liminf_n frac(\| Omega_n \| lambda_(k_n) \( Omega_n \)^(d \/ 2), k_n) gt.eq V_d . $
]

The next theorem describes the limiting equality case.

#strong[Theorem 3 (geometric and spectral rigidity).] Suppose $m_(k_n) \( Omega_n \) arrow.r 1$
and

#numbered("1.8")[
$ frac(\| Omega_n \| lambda_(k_n) \( Omega_n \)^(d \/ 2), k_n) arrow.r V_d . $
]

After dilating each domain so that $lambda_(k_n) \( Omega_n \) = 1$, there exist integers $M_n$,
radii $r_n$, and pairwise disjoint open balls

$ U_n = union.big_(i = 1)^(M_n) B_(r_n) \( z_(n \, i) \) $

such that

#numbered("1.9")[
$ M_n / k_n arrow.r 1 \, #h(2em) r_n arrow.r r_d \, #h(2em) frac(\| Omega_n triangle.stroked.t U_n \|, \| Omega_n \|) arrow.r 0 . $
]

In addition, with $B = B_(r_d) \( 0 \)$ and
$N_Omega \( E \) = \# { j : lambda_j \( Omega \) lt.eq E }$,

#numbered("1.10")[
$ frac(N_(Omega_n) \( E \), k_n) arrow.r N_B \( E \) $
]

at every continuity point of $N_B$. Equivalently, the normalized spectral counting measures
converge vaguely to the counting measure of $B$; their Laplace transforms converge for every
positive time.

Both hypotheses enter this conclusion. Approximation in measure allows thin connections between
the balls.

A principal ingredient in Theorem 3 is a theorem for projections, stated independently of the
Laplacian. Let $P$ be a real orthogonal projection of rank $k > 0$ on $L^2 \( X \, sigma \)$,
where $\( X \, sigma \)$ is a sigma-finite measure space. Write $p$ for its kernel and
$rho \( x \) = p \( x \, x \)$ for its density (defined using any real orthonormal basis of the
range). Define

#numbered("1.11")[
$ cal(Q)_(+) \( P \) = 1 / k integral.double frac(p \( x \, y \)_(+)^4, rho \( x \) rho \( y \)) thin d sigma \( x \) d sigma \( y \) \, $
]

with zero integrand when a denominator vanishes. Let $cal(P)_k^(+)$ be the class of projections
onto the spans of $k$ normalized nonnegative functions with pairwise disjoint essential
supports, and set

$ d_(+) \( P \) = inf_(R in cal(P)_k^(+)) frac(parallel P - R parallel_(upright(H S))^2, k) . $

#strong[Theorem 4 (quantitative positive decomposition).] One has

#numbered("1.12")[
$ 2 #scale(x: 120%, y: 120%)[\(] 1 - cal(Q)_(+) \( P \)^(1 \/ 4) #scale(x: 120%, y: 120%)[\)] lt.eq d_(+) \( P \) lt.eq 2 #scale(x: 120%, y: 120%)[\(] 1 - cal(Q)_(+) \( P \) #scale(x: 120%, y: 120%)[\)] . $
]

In particular, the constants in

#numbered("1.13")[
$ 1 / 2 \( 1 - cal(Q)_(+) \( P \) \) lt.eq d_(+) \( P \) lt.eq 2 \( 1 - cal(Q)_(+) \( P \) \) $
]

are both optimal. The lower nonlinear envelope in (1.12) is asymptotically attained at every
value of $cal(Q)_(+) in \[ 0 \, 1 \]$ when the rank is allowed to increase.

The upper bound follows by sampling a basis from a projection determinantal process \[8\]. For
Theorem 2 we instead partition the directions of the vector of the first $k$ eigenfunctions,
using tensor powers to bound the number of nearby cells independently of $k$. Related partitions
occur in higher-order Cheeger inequalities \[9\]. The proof of Theorem 3 uses quantitative
Faber--Krahn stability \[10\] for the shape of the components and heat traces for the rest of
the spectrum. For stability of the Dirichlet spectrum near a single ball under a
first-eigenvalue hypothesis, see \[11\]. For two equal balls, de Villeroché \[16\] controls
the full spectrum quantitatively by the second-eigenvalue deficit.

= 2. Commutator and Fourier identities
<commutator-and-fourier-identities>
== 2.1. Compressed momentum
<compressed-momentum>
We first work in dimension two. By dilation, assume $lambda_k = 1$. Let $P$ be the orthogonal
projection onto the span of the first $k$ real orthonormal eigenfunctions $u_i$. We write $D$
for the matrix $"diag" \( lambda_1 \, dots.h \, lambda_k \)$ on this space and use complex
scalars for the Fourier calculations. The inner product is conjugate-linear in its first entry.

For $alpha = 1 \, 2$ set

$ T_alpha = - i partial_alpha \, quad M_alpha = P T_alpha P \, quad K = M_1^2 + M_2^2 . $

All compressed matrices are regarded as acting on $"Ran" P$. Integration by parts on
$H_0^1 \( Omega \)$ makes $M_alpha$ Hermitian. For $v in "Ran" P$,

$ ⟨ v \, K v ⟩ = sum_alpha parallel P T_alpha v parallel^2 lt.eq sum_alpha parallel T_alpha v parallel^2 = ⟨ v \, D v ⟩ \, $

so

#numbered("2.1")[
$ 0 prec.curly.eq K prec.curly.eq D prec.curly.eq I . $
]

For all spectral indices, let

$ b_(i j) = sum_(alpha = 1)^2 \| ⟨ u_j \, partial_alpha u_i ⟩ \|^2 . $

Then $b_(i j) = b_(j i)$, $sum_j b_(i j) = lambda_i$, and $b_(i j) = 0$ if
$lambda_i = lambda_j$. Indeed, multiplication by a coordinate preserves $H_0^1 \( Omega \)$ and

#numbered("2.2")[
$ \( D_Omega - lambda_i \) \( x_alpha u_i \) = - 2 partial_alpha u_i $
]

in the operator sense, since the right side is in $L^2$. Thus

$ \( lambda_j - lambda_i \) ⟨ u_j \, x_alpha u_i ⟩ = - 2 ⟨ u_j \, partial_alpha u_i ⟩ . $

Testing the weak eigenvalue equation with $x_alpha^2 u_i$ gives

$ frak(a)_Omega \[ x_alpha u_i \] - lambda_i parallel x_alpha u_i parallel^2 = 1 . $

Expanding in the eigenbasis and summing in the two coordinates yields the standard sum rule

#numbered("2.3")[
$ sum_(j : lambda_j eq.not lambda_i) frac(b_(i j), lambda_j - lambda_i) = 1 / 2 . $
]

The negative part is a finite sum; the positive part is convergent by the coordinate form
identity. These are familiar commutator identities (see \[6,12,13\]); the following weighted
version records precisely the information used in our Fourier argument.

#strong[Lemma 2.1.] For every integer $p gt.eq 1$,

#numbered("2.4")[
$ "Tr" D^p + sum_(alpha = 1)^2 sum_(r = 0)^(p - 1) "Tr" \( D^r M_alpha D^(p - 1 - r) M_alpha \) lt.eq k . $
]

In particular, $"Tr" \( D + K \) lt.eq k$ and $"Tr" \( D^2 + 2 D K \) lt.eq k$.

#emph[Proof.] Multiply (2.3) by $1 - lambda_i^p$ and sum over $i lt.eq k$. Contributions with
$j > k$ are nonnegative, including when a multiplicity straddles the index $k$ (equal-energy
terms vanish). On symmetrizing the internal contribution, one obtains

$ sum_(i lt.eq k) \( 1 - lambda_i^p \) gt.eq sum_(i \, j lt.eq k \, thin lambda_i eq.not lambda_j) frac(lambda_j^p - lambda_i^p, lambda_j - lambda_i) b_(i j) . $

The difference quotient is $sum_(r = 0)^(p - 1) lambda_i^r lambda_j^(p - 1 - r)$. Equal-energy
terms may be included because $b_(i j) = 0$ there. The resulting sum is exactly the second term
on the left of (2.4). $square.stroked.tiny$

== 2.2. Matrix-valued Plancherel identities
<matrix-valued-plancherel-identities>
Let $A = \| Omega \|$, $e_xi = A^(- 1 \/ 2) e^(i xi dot.op x)$ on $Omega$, and $q_xi = P e_xi$.
Put $u = parallel q_xi parallel^2 in \[ 0 \, 1 \]$ and, where $u > 0$, let
$v = q_xi \/ sqrt(u)$. We identify $q_xi$ with its coordinate column vector. With
$B_0 = 4 pi^2 \/ A$ and the unitary Fourier convention
$hat(f) \( xi \) = \( 2 pi \)^(- 1) integral e^(- i xi dot.op x) f \( x \) thin d x$, Plancherel
gives

#numbered("2.5")[
$ integral q_xi q_xi^(\*) thin d xi = B_0 I \, #h(2em) integral xi_alpha q_xi q_xi^(\*) thin d xi = B_0 M_alpha \, #h(2em) integral \| xi \|^2 q_xi q_xi^(\*) thin d xi = B_0 D . $
]

For example, the $\( i \, j \)$ entry of the middle identity is

$ B_0 integral xi_alpha overline(hat(u)_i \( xi \)) hat(u)_j \( xi \) thin d xi = B_0 ⟨ u_i \, T_alpha u_j ⟩ . $

The last identity is the Plancherel representation of the Dirichlet form. Only the zero-extended
$H^1$ regularity of the eigenfunctions is used, not $H^2$ regularity across the boundary.

Write $s = \| xi \|^2$, $theta = xi \/ \| xi \|$ and $M_theta = theta_1 M_1 + theta_2 M_2$ (any
direction is permissible at zero). Define

$ w = ⟨ v \, M_theta v ⟩ \, #h(2em) mu = ⟨ v \, K v ⟩ \, #h(2em) ell = ⟨ v \, D v ⟩ \, $

$ d_2 = ⟨ v \, D^2 v ⟩ \, #h(2em) R = "Re" ⟨ D v \, M_theta v ⟩ . $

All these observables occur multiplied by $u$, and their values where $u = 0$ are immaterial. We
have

#numbered("2.6")[
$ w^2 lt.eq mu lt.eq ell lt.eq 1 \, #h(2em) ell^2 lt.eq d_2 lt.eq ell . $
]

The first inequality follows from Cauchy--Schwarz and
$parallel M_theta v parallel^2 lt.eq sum_alpha parallel M_alpha v parallel^2$. The remaining
inequalities follow from (2.1).

Set

#numbered("2.7")[
$ alpha = frac("Tr" \( D + K \), k) \, #h(2em) chi = frac("Tr" \( D^2 + 2 D K \), k) . $
]

By (2.4), $alpha \, chi lt.eq 1$. Tracing (2.5) gives the following identities, with all
integrals over $bb(R)^2$:

#numbered("2.8")[
$ integral u & = B_0 k \,\
integral u \( s + mu \) & = B_0 k alpha \,\
integral u \( sqrt(s) w - mu \) & = 0 \,\
integral u s \( ell + 2 mu \) & = B_0 k chi \,\
integral u \( ell - s \) & = 0 \,\
integral u \( d_2 - s ell \) & = 0 \,\
integral u \( sqrt(s) R - s mu \) & = 0 . $
]

Here the signed momentum identity follows by integrating
$sum_alpha xi_alpha q_xi^(\*) M_alpha q_xi$, obtaining $B_0 "Tr" K$. For the final identity, the
integrand before subtraction is

$ u sqrt(s) R = sum_alpha xi_alpha "Re" \( q_xi^(\*) D M_alpha q_xi \) . $

Its integral equals $B_0 sum_alpha "Tr" \( D M_alpha^2 \) = B_0 "Tr" \( D K \)$, which also
equals $integral u s mu$. The identities involving $D^2$ follow by testing (2.5) with $D$. All
integrals are absolutely convergent: the observables are bounded and the Fourier second moment
is finite.

The signed momentum and covariance equalities in (2.8), and their use together with the
quadratic trace inequality, are the additional constraints retained below.

== 2.3. Pointwise compatibility and variances
<pointwise-compatibility-and-variances>
#strong[Lemma 2.2.] For $0 < u < 1$,

#numbered("2.9")[
$ ell gt.eq mu + frac(u, 1 - u) \( sqrt(s) - w \)^2 . $
]

Also,

#numbered("2.10")[
$ \| R - ell w \|^2 lt.eq \( d_2 - ell^2 \) \( mu - w^2 \) . $
]

#emph[Proof.] Integration by parts against the plane wave gives
$⟨ e_xi \, T_theta q_xi ⟩ = sqrt(s) u$. Subtracting
$⟨ q_xi \, T_theta q_xi ⟩ = u w$ and using orthogonality,

$ u \( sqrt(s) - w \) = ⟨ e_xi - q_xi \, \( I - P \) T_theta q_xi ⟩ . $

The squared norm of the first vector is $1 - u$, whereas the squared norm of the second is at
most

$ sum_alpha parallel \( I - P \) T_alpha q_xi parallel^2 = u \( ell - mu \) . $

Cauchy--Schwarz proves (2.9). For (2.10), subtract the components parallel to $v$ from $D v$ and
$M_theta v$. Their squared norms are respectively $d_2 - ell^2$ and
$parallel M_theta v parallel^2 - w^2 lt.eq mu - w^2$. Apply Cauchy--Schwarz to their inner
product. $square.stroked.tiny$

Define the nonnegative variances

$ p = mu - w^2 \, #h(2em) v_2 = d_2 - ell^2 . $

They satisfy

#numbered("2.11")[
$ - 1 lt.eq w lt.eq 1 \, quad w^2 lt.eq ell lt.eq 1 \, quad 0 lt.eq p lt.eq ell - w^2 \, quad 0 lt.eq v_2 lt.eq ell \( 1 - ell \) . $
]

Let $x = ell - w^2 - p gt.eq 0$, $y = \( sqrt(s) - w \)^2$. Equation (2.9) yields
$u lt.eq x \/ \( x + y \)$ whenever $x + y > 0$. If $x = y = 0$ we use the valid upper bound
$u lt.eq 1$. For $u = 1$ the original orthogonality identity forces $w = sqrt(s)$, so this
convention covers the endpoint as well.

= 3. A variational lower bound in the plane
<a-variational-lower-bound-in-the-plane>
== 3.1. Dual combination of the moments
<dual-combination-of-the-moments>
Fix the following rational parameters; the decimals in this display are exact terminating
decimals:

#numbered("3.1")[
$ \( tau \, z \, h \, beta \, eta \, gamma \) = \( 3.238 \, thin 0.105 \, thin 0.373 \, thin - 0.180 \, thin 0.791 \, thin 0.054 \) . $
]

The identities (2.8) imply

#numbered("3.2")[
$ B_0 k \( tau - alpha - h chi \) = integral u G thin d xi \, $
]

where

$ G =  & tau - s - \( 1 - z \) mu - z sqrt(s) w - h s \( ell + 2 mu \)\
 & - beta \( ell - s \) - gamma \( d_2 - s ell \) - eta \( sqrt(s) R - s mu \) . $

The last three terms integrate to zero, as does the difference between the signed momentum term
and $- z mu$. In particular, the left side of (3.2) is at least $B_0 k \( tau - 1 - h \)$, with
$tau - 1 - h = 373 \/ 200$.

Use the notation

#numbered("3.3")[
$ a \( s \) & = 1 - z + \( 2 h - eta \) s = 0.895 - 0.045 s \,\
cal(A) \( s \, w \) & = tau - \( 1 - beta \) s - z sqrt(s) w - a \( s \) w^2 \,\
cal(B) \( s \, w \) & = \( gamma - h \) s - beta - eta sqrt(s) w . $
]

By (2.10) and $eta > 0$,

#numbered("3.4")[
$ G lt.eq cal(A) + cal(B) ell - gamma ell^2 - a p + eta sqrt(s p v_2) - gamma v_2 . $
]

For $0 lt.eq s lt.eq 4$, define $L \( s \)$ as the supremum of

#numbered("3.5")[
$ frac(x, x + y) [cal(A) + cal(B) ell - gamma ell^2 - a p + eta sqrt(s p v_2) - gamma v_2]_(+) $
]

over (2.11), with $x \, y$ defined there and the exceptional convention already stated. It
follows that $u G lt.eq L \( s \)$.

No frequency contribution above $s = 4$ is required. To check this using the original expression
for $G$, note that $\| R \| lt.eq sqrt(d_2 mu) lt.eq ell$, $\| w \| lt.eq 1$, and
$mu lt.eq ell$. Hence for $s gt.eq 4$,

$ G & lt.eq 3.238 - 1.180 s + 0.105 sqrt(s) + #scale(x: 120%, y: 120%)[\[] 0.180 - 0.274 s + 0.791 sqrt(s) #scale(x: 120%, y: 120%)[\]]_(+) . $

Indeed, the term $- 0.895 mu$ and $- gamma d_2$ can be discarded, and the term $0.045 s mu$ can
be bounded by $0.045 s ell$. The first expression on the right is decreasing for $s gt.eq 4$,
and so is the expression inside the positive part. At $s = 4$ the displayed bound is $- 0.606$
(or smaller). Thus $G < 0$ throughout the tail.

Polar integration in (3.2) now yields, with $J = integral_0^4 L \( s \) thin d s$,

#numbered("3.6")[
$ B_0 k \( tau - alpha - h chi \) lt.eq pi J \, #h(2em) c_k gt.eq frac(tau - alpha - h chi, J) gt.eq frac(373, 200 J) . $
]

The integral is finite: the admissible variables are bounded on $\[ 0 \, 4 \]$, and the
occupation factor is in $\[ 0 \, 1 \]$. Its integrand is measurable; for instance it is a
supremum of the continuous expressions away from the zero-denominator locus, with the endpoint
value assigned separately.

== 3.2. Upper bound on each rectangle
<upper-bound-on-each-rectangle>
Put $r = sqrt(s)$, so $J = integral_0^2 2 r L \( r^2 \) thin d r$. For a positive integer $N$,
partition $\[ 0 \, 2 \] times \[ - 1 \, 1 \]$ into rectangles

$ \[ i \/ N \, \( i + 1 \) \/ N \] times \[ j \/ N \, \( j + 1 \) \/ N \] \, quad 0 lt.eq i < 2 N \, quad - N lt.eq j < N . $

For each cell define

$ m = min \( \| j \| \, \| j + 1 \| \) \, quad d = max \( 0 \, i - j - 1 \, j - i - 1 \) \, quad c = j cases(delim: "{", i + 1 & j < 0 \,, i & j gt.eq 0 .) $

Write

$ s_(-) = i^2 \/ N^2 \, quad s_(+) = \( i + 1 \)^2 \/ N^2 \, quad m_0 = m^2 \/ N^2 \, quad y_0 = d^2 \/ N^2 . $

On the cell, $s_(-) lt.eq s lt.eq s_(+)$, $w^2 gt.eq m_0$, $r w gt.eq c \/ N^2$ and
$\( r - w \)^2 gt.eq y_0$. Since $a \( s \) > 0$ on the entire integration interval, we have the
following valid bounds:

#numbered("3.7")[
$ a \( s \) & gt.eq a_(-) := 0.895 - 0.045 s_(+) \,\
cal(A) \( s \, w \) & lt.eq A_(+) := 3.238 - 1.180 s_(-) - 0.105 c \/ N^2 - a_(-) m_0 \,\
cal(B) \( s \, w \) & lt.eq B_(+) := 0.180 - 0.319 s_(-) - 0.791 c \/ N^2 . $
]

For any $t gt.eq a_(-) > 0$, Young\'s inequality gives

$ eta sqrt(s p v_2) lt.eq t p + frac(eta^2 s_(+), 4 t) v_2 . $

Define $C = \[ eta^2 s_(+) \/ \( 4 t \) - gamma \]_(+)$ and $b = t - a_(-) gt.eq 0$. The bracket
in (3.5) is bounded above by

$ A_(+) + \( B_(+) + C \) ell - \( gamma + C \) ell^2 + b p . $

For the actual value $x = ell - w^2 - p$, one has $p lt.eq ell - m_0 - x$,
$0 lt.eq x lt.eq 1 - m_0$, and $ell gt.eq m_0 + x$. Thus the preceding bound is at most

#numbered("3.8")[
$ A_(+) - b m_0 - b x + \( B_(+) + C + b \) ell - \( gamma + C \) ell^2 . $
]

We have also $u lt.eq x \/ \( x + y_0 \)$, using $1$ as an upper bound if both vanish. The term
$- b x$ retains a cost for the momentum variance in the occupation bound. Simply maximizing that
variance out first gives a weaker certificate.

For any rational tangent point $ell_0 in \[ 0 \, 1 \]$, the quadratic in (3.8) is bounded above
by its tangent. Put $g = gamma + C$ and $q = B_(+) + C + b - 2 g ell_0$. Its upper bound is

$ A_(+) - b m_0 + g ell_0^2 - b x + q ell . $

If $q gt.eq 0$ use $ell lt.eq 1$; if $q < 0$ use $ell gt.eq m_0 + x$. In both cases the result
is $g_0 + g_1 x$, with

$ q gt.eq 0 : & g_0 = A_(+) - b m_0 + g ell_0^2 + q \, & g_1 = - b \,\
q < 0 : & g_0 = A_(+) - b m_0 + g ell_0^2 + q m_0 \, & g_1 = - b + q . $

In particular $g_1 lt.eq 0$. We have reduced the cell maximum to the explicit one-dimensional
bound

#numbered("3.9")[
$ sup_(0 lt.eq x lt.eq 1 - m_0) frac(x, x + y_0) \[ g_0 + g_1 x \]_(+) . $
]

If $y_0 = 0$, a valid bound is $\[ g_0 \]_(+)$. If $y_0 > 0$, substitute
$u' = x \/ \( x + y_0 \)$ and $x = y_0 u' \/ \( 1 - u' \)$. Then (3.9) equals

$ Psi \( g_0 \, b_0 \, U \) := max_(0 lt.eq u' lt.eq U) [g_0 u' - b_0 frac(u'^2, 1 - u')] \, $

where $b_0 = - g_1 y_0 gt.eq 0$ and $U = \( 1 - m_0 \) \/ \( 1 - m_0 + y_0 \) < 1$. Taking
$u' = 0$ ensures that the maximum is nonnegative, so the positive-part convention gives the same
supremum. If $g_0 lt.eq 0$ it is zero; if $b_0 = 0$ and $g_0 > 0$ it is $g_0 U$. Otherwise the
concave objective has the unconstrained maximizer

$ u_(\*) = 1 - sqrt(frac(b_0, g_0 + b_0)) . $

Consequently,

#numbered("3.10")[
$ Psi \( g_0 \, b_0 \, U \) = cases(delim: "{", g_0 U - b_0 U^2 \/ \( 1 - U \) \, & U lt.eq u_(\*) \,, g_0 + 2 b_0 - 2 sqrt(b_0 \( g_0 + b_0 \)) \, & U > u_(\*) .) $
]

The function is nondecreasing in $g_0 \, U$ and nonincreasing in $b_0$. These monotonicities
will be used to round coefficients conservatively.

== 3.3. Evaluation of the integral bound
<evaluation-of-the-integral-bound>
The companion program implements (3.7)--(3.10) with a fixed-point scale $F = 10^9$ and a tangent
scale $10^6$. The quantities $A_(+) \, B_(+)$ are rounded upward and $a_(-)$ downward to
multiples of $1 \/ F$. In computing $A_(+)$, the product $a_(-) m_0$ uses the exact rational
$a_(-)$ before $A_(+)$ is rounded upward. In the coefficient of $p$ the program uses the
rounded-down $a_(-)$. The proof of (3.8) remains valid when $a_(-)$ is replaced by any smaller
positive lower bound and $A_(+) \, B_(+)$ by larger upper bounds. For a fixed integer $t F$ at
least as large as the rounded $a_(-) F$, the coefficient $C$ is rounded upward; this can only
increase the bound because it multiplies $ell \( 1 - ell \) gt.eq 0$. The slope of the tangent
is rounded upward, which is valid because $ell gt.eq 0$. Its constant and the final constant
$g_0$ are also rounded upward. If the rounded slope is negative, it is multiplied by the lower
bound $m_0 + x$ as above. The coefficient $b_0$ in (3.10) is rounded downward, and the
subtracted square root is replaced by its integer floor. All resulting cell bounds are upper
bounds regardless of how the tangent point or the positive parameter $t$ was selected.

One additional pruning step in the code uses $t = a_(-)$ after rounding. Then $b = 0$, and the
bracket is bounded by the unrestricted maximum of the concave quadratic
$A_(+) + \( B_(+) + C \) ell - \( gamma + C \) ell^2$ on $\[ 0 \, 1 \]$. Multiplication by the
maximal allowed occupation $U$ is valid when this maximum is positive; otherwise the cell
contributes zero. If this bound does not exceed an already computed upper bound for the row
maximum, the cell may be discarded. The refinement subsequently takes the minimum of several
valid cell upper bounds. Neither pruning nor refinement changes the validity of the row maximum.

Let $V_i$ be the maximal integer upper bound in row $i$, expressed in units of $1 \/ F$. For
every $r in \[ i \/ N \, \( i + 1 \) \/ N \]$, $L \( r^2 \) lt.eq V_i \/ F$. Therefore

#numbered("3.11")[
$ J lt.eq frac(1, F N^2) sum_(i = 0)^(2 N - 1) \( 2 i + 1 \) V_i . $
]

The row bounds hold throughout each radial interval, including its endpoints.

For $N = 8000$, the program evaluates $256000000$ cells and returns

#numbered("3.12")[
$ J lt.eq J_(\*) := 166008527980489870 / 64000000000000000 . $
]

Substituting (3.12) into (3.6) proves (1.4) and hence Theorem 1, since the normalized Weyl ratio
is invariant under dilation. It also proves the refined estimate

#numbered("3.13")[
$ c_k gt.eq frac(3.238 - alpha - 0.373 chi, J_(\*)) . $
]

The #link(if sys.inputs.at("format", default: "pdf") == "html" { "/ai-math/checks/dirichlet.cpp" } else { "https://lucablanchi.it/ai-math/checks/dirichlet.cpp" })[C++17 program] evaluates
(3.11). Compile with GCC or Clang using `-O3 -std=c++17` and pass `8000` as its argument.
Products in the upper bounds use signed 128-bit integers. For this grid the Young-inequality
numerator, $F^2 thin 791^2 \( 2 N \)^2$, is below $2 dot.op 10^32$; the remaining products are
below $10^34$. Floating point selects a rational tangent point and the visit order. The integer
square root used in (3.10) is corrected by exact comparisons. Each discarded cell is bounded by
the current row maximum.

== 3.4. Comparison with the earlier Fourier relaxation
<comparison-with-the-earlier-fourier-relaxation>
Wang and Xie \[7, Remark 4.3\] identify an upper bound inherent in their relaxation.
The admissible pair below places its optimized planar coefficient below $0.7$.

In dimension two their scalar relaxation uses radial functions
$f \, g$ satisfying

$ 0 lt.eq f lt.eq min \( 1 \, 1 \/ s \) \, quad 0 lt.eq g lt.eq f \, quad sqrt(s) f lt.eq sqrt(f g) + sqrt(\( 1 - f \) \( f - g \)) \, quad integral_0^oo \[ \( s - 1 \) f + g \] thin d s lt.eq 0 . $

An admissible pair is

$ \( f \, g \) = cases(delim: "{", \( 1 - s \/ 4 \, thin s f \/ 4 \) \, & 0 lt.eq s lt.eq 1 \,, \( \( 25 - s \) \/ \( 25 + 15 s \) \, thin s f \/ 25 \) \, & 1 < s lt.eq 43 \/ 20 \,, \( 0 \, 0 \) \, & s > 43 \/ 20 .) $

The pointwise constraints are checked directly. On each nonzero interval the compatibility
inequality is an equality: after division by $f > 0$, its right side equals $sqrt(s)$, using
respectively $sqrt(g \/ f) = sqrt(s) \/ 2$ and $sqrt(s) \/ 5$. The bound $s f lt.eq 1$ is
immediate on the first interval and is equivalent to $\( s - 5 \)^2 gt.eq 0$ on the second.

Let $l = log \( 229 \/ 160 \)$. Direct integration gives

$ integral f = 7 / 8 - 23 / 300 + 16 / 9 l \, $

$ integral \[ \( s - 1 \) f + g \] = - 17 / 48 - 13 / 375 1449 / 400 + 431 / 225 23 / 20 - 656 / 135 l . $

For $a = 69 \/ 389$, the convergent expansion of $log \( \( 1 + a \) \/ \( 1 - a \) \)$ implies
$l > 2 \( a + a^3 \/ 3 \)$. Substituting this rational lower bound gives $integral f > 10 \/ 7$
and $integral \[ \( s - 1 \) f + g \] < 0$ by rational comparison. For any outer dual parameter
$b > 1$ in the planar variational quotient of \[7, Section 4\], its integral denominator is at
least

$ integral \[ \( b - s \) f - g \] gt.eq \( b - 1 \) integral f . $

Every trial quotient is therefore at most $1\/integral f<0.7$, giving a strict comparison even after optimization.

= 4. Refinements through spectral transitions
<refinements-through-spectral-transitions>

== 4.1. A weighted transition distribution
<a-weighted-transition-distribution>
Retain $lambda_k = 1$, and put $m = m_k$, $kappa = k^(- 1) "Tr" K$, so $alpha = m + kappa$. For
pairs $i lt.eq k < j$ with $lambda_j > lambda_i$, define

$ pi_(i j) = frac(2 b_(i j), k \( lambda_j - lambda_i \)) . $

All other pairs have zero weight, including equal energies on opposite sides of the index
cutoff. Summing (2.3) over $i lt.eq k$ and cancelling internal terms shows that
$sum pi_(i j) = 1$. Regard $X = lambda_i$ and $Y = lambda_j$ as random variables on this
probability space. Multiplying (2.3) by $lambda_i$ and by $lambda_i^2$ before summation yields

#numbered("4.1")[
$ bb(E) X = alpha \, #h(2em) bb(E) X^2 = chi . $
]

the internal contribution for the first weight is
$- 1 / 2 sum_(i \, j lt.eq k) b_(i j) = - 1 / 2 "Tr" K$, and that for the second is
$- 1 / 2 sum_(i \, j lt.eq k) \( lambda_i + lambda_j \) b_(i j) = - "Tr" \( D K \)$. This proves
both formulas. Also

$ bb(E) \( Y - X \) = 2 / k sum_(i lt.eq k < j) b_(i j) = 2 \( m - kappa \) \, $

since $sum_j b_(i j) = lambda_i$. Therefore $bb(E) Y = 4 m - alpha$. Since
$0 < X lt.eq 1 lt.eq Y$, we have

#numbered("4.2")[
$ alpha^2 lt.eq chi lt.eq alpha lt.eq 1 \, #h(2em) 4 m - alpha gt.eq 1 . $
]

== 4.2. Trace inequality and variance refinement
<trace-inequality-and-variance-refinement>
The trace identity of Speciel \[6, Proposition 2 and Lemma 5\] implies

#numbered("4.3")[
$ c_k gt.eq 1 / 2 bb(E) (1 / X + 1 / Y) . $
]

We include a derivation of the inequality needed here, avoiding any dependence on the detailed
operator theory behind the trace formula. Let
$U = \( partial_1 + i partial_2 \) D_Omega^(- 1 \/ 2)$. The equality
$parallel \( partial_1 + i partial_2 \) f parallel^2 = parallel nabla f parallel^2$ on
$H_0^1 \( Omega \)$, obtained by integration by parts and density, makes $U$ an isometry. Set
$B = I - U U^(\*)$, a positive projection. In the real eigenbasis,

$ a_i := lambda_i^(- 1) ⟨ u_i \, B u_i ⟩ = 1 / lambda_i - sum_j frac(b_(i j), lambda_i lambda_j) gt.eq 0 . $

By (2.3), this equals $sum_(j : lambda_j eq.not lambda_i) h_(i j)$, where

$ h_(i j) = (1 / lambda_i + 1 / lambda_j) frac(b_(i j), lambda_j - lambda_i) \, #h(2em) h_(j i) = - h_(i j) . $

Here the equality follows from the identity
$\( 1 \/ x + 1 \/ y \) \/ \( y - x \) = 2 \/ \[ x \( y - x \) \] - 1 \/ \( x y \)$. Furthermore,
using $sum_j b_(i j) = lambda_i$,

$ sum_j \( lambda_j - Lambda \) h_(i j) = 2 - Lambda a_i . $

Indeed, summing $\( lambda_j - lambda_i \) h_(i j)$ gives $1 + sum_j b_(i j) \/ lambda_j$, and
adding $\( lambda_i - Lambda \) a_i$ gives the formula. Multiply it by
$\( Lambda - lambda_i \)_(+)$ and sum. Internal terms with both energies below $Lambda$ cancel
by antisymmetry, whereas the terms crossing the threshold are nonnegative. It follows that

$ sum_i \( 1 - lambda_i \/ Lambda \)_(+) a_i lt.eq 2 / Lambda^2 sum_i \( Lambda - lambda_i \)_(+) lt.eq frac(A, 4 pi) . $

The last inequality is the planar Berezin bound; it also follows directly by integrating the
Fourier Bessel bound against $\( Lambda - \| xi \|^2 \)_(+)$. For each finite $Lambda$ the outer
sum is finite and the inner sums converge by (2.3) and the row-energy identity. Letting
$Lambda arrow.r oo$ and using monotone convergence gives $sum_i a_i lt.eq A \/ \( 4 pi \)$.
Cancelling internal terms in $sum_(i lt.eq k) a_i$ now yields (4.3). This is the partial trace
mechanism of \[6\], expressed in terms of the derivative weights.

For any positive random variable $X$ of mean $alpha$,

$ bb(E) \( 1 \/ X \) = 1 / alpha + 1 / alpha^2 bb(E) frac(\( X - alpha \)^2, X) . $

Using $X lt.eq 1$ and Jensen on $Y$ proves

#numbered("4.4")[
$ c_k gt.eq 1 / 2 (1 / alpha + frac(1, 4 m - alpha)) + frac(chi - alpha^2, 2 alpha^2) . $
]

The first term alone implies (1.2), because $\( 1 - alpha \) \( 4 m - alpha - 1 \) gt.eq 0$ and
thus $alpha \( 4 m - alpha \) lt.eq 4 m - 1$. Combining (4.4) with (3.13) gives the explicit
joint estimate

#numbered("4.5")[
$ c_k gt.eq max {frac(3.238 - alpha - 0.373 chi, J_(\*)) \, 1 / 2 (1 / alpha + frac(1, 4 m - alpha)) + frac(chi - alpha^2, 2 alpha^2)} . $
]

The constant $c_(\*)$ improves on (1.2) for $m > c_(\*) \/ \( 4 c_(\*) - 2 \)$. At smaller $m$,
(4.5) retains the stronger dependence on the mean.

= 5. Quantitative decomposition of orthogonal projections
<quantitative-decomposition-of-orthogonal-projections>
Let $P$ be a real orthogonal projection of rank $k$ on a sigma-finite measure space
$\( X \, sigma \)$.

== 5.1. Frame representation
<frame-representation>
Let $\( u_i \)_(i = 1)^k$ be a real orthonormal basis of the range of $P$. Write

$ p \( x \, y \) = sum_i u_i \( x \) u_i \( y \) \, #h(2em) rho \( x \) = sum_i u_i \( x \)^2 . $

On the set where $rho > 0$, set

$ v \( x \) = frac(\( u_1 \( x \) \, dots.h \, u_k \( x \) \), sqrt(rho \( x \))) \, #h(2em) d mu \( x \) = rho \( x \) d sigma \( x \) \, #h(2em) r \( x \, y \) = ⟨ v \( x \) \, v \( y \) ⟩ . $

The vectors $v \( x \)$ have norm one and constitute a Parseval frame in the sense that

#numbered("5.1")[
$ integral v \( x \) v \( x \)^T thin d mu \( x \) = I_k \, #h(2em) mu \( X \) = k . $
]

In particular, $p \( x \, y \) = sqrt(rho \( x \) rho \( y \)) r \( x \, y \)$ and

$ integral.double r \( x \, y \)^2 thin d mu \( x \) d mu \( y \) = k . $

Define

$ cal(Q) \( P \) = 1 / k integral.double r^4 thin d mu thin d mu \, #h(2em) cal(Q)_(+) \( P \) = 1 / k integral.double r_(+)^4 thin d mu thin d mu . $

They satisfy $0 lt.eq cal(Q)_(+) lt.eq cal(Q) lt.eq 1$. We will also use

#numbered("5.2")[
$ 0 lt.eq cal(Q) - cal(Q)_(+) lt.eq frac(parallel p_(-) parallel_2^2, k) \, $
]

which follows from $r_(-)^4 lt.eq r_(-)^2$.

== 5.2. Determinantal selection and the upper bound
<determinantal-selection-and-the-upper-bound>
Consider the random ordered $k$-tuple $\( Y_1 \, dots.h \, Y_k \)$ with probability measure

#numbered("5.3")[
$ frac(1, k !) det \[ r \( Y_i \, Y_j \) \]_(i \, j = 1)^k thin d mu \( Y_1 \) dots.h.c d mu \( Y_k \) . $
]

This is the projection determinantal process associated with the frame. We use only the
following elementary identities, which are included for completeness.

The Gram determinant in (5.3) is the square of the determinant of the matrix with columns
$v \( Y_i \)$. Expanding both determinants, applying Fubini, and using (5.1) shows that its
integral is $k ! det I = k !$. Thus (5.3) is a probability measure. For any measurable set $E$
put

$ C_E = integral_E v \( y \) v \( y \)^T thin d mu \( y \) . $

Applying the same determinant expansion on $\( X \\ E \)^k$ gives the void probability

$ bb(P) \( Y_i in.not E upright(" for all ") i \) = det \( I - C_E \) . $

Since $0 prec.curly.eq C_E prec.curly.eq I$, for every unit vector $w$,

#numbered("5.4")[
$ bb(P) \( Y_i in E upright(" for some ") i \) gt.eq lambda_max \( C_E \) gt.eq ⟨ w \, C_E w ⟩ . $
]

Fix $x$ and take $E = { y : r \( x \, y \)_(+)^2 > t }$, $w = v \( x \)$. Integrating (5.4) over
$0 < t < 1$ and using the layer-cake representation yields

$ bb(E) max_i r \( x \, Y_i \)_(+)^2 gt.eq integral_X r \( x \, y \)_(+)^4 thin d mu \( y \) . $

Indeed, the right side is obtained by integrating
$r \( x \, y \)^2 upright(bold(1))_({ r \( x \, y \)_(+)^2 > t })$ in $t$. Integrating also over
$x$ gives

#numbered("5.5")[
$ bb(E) integral_X max_i r \( x \, Y_i \)_(+)^2 thin d mu \( x \) gt.eq k cal(Q)_(+) \( P \) . $
]

Choose a sample attaining at least the mean bound (5.5). Almost surely its vectors are independent, by the determinant density, and each lies in the support of the frame measure on the sphere. The sample can therefore satisfy all three conditions.

Partition ${ rho > 0 }$ into measurable sets $E_i$ according to the index maximizing
$r \( x \, y_i \)_(+)^2$, with a fixed tie-breaking rule. Define the normalized column functions

$ g_i \( x \) = frac(p \( x \, y_i \), sqrt(rho \( y_i \))) \, #h(2em) a_i = integral_(E_i) \( g_i \)_(+)^2 thin d sigma . $

Each $g_i$ belongs to $"Ran" P$ and has norm one by (5.1). Moreover,

#numbered("5.6")[
$ sum_i a_i gt.eq k cal(Q)_(+) \( P \) . $
]

At $v(y_i)$ the maximizing index is uniquely $i$ and the correlation is positive. Both properties persist on an open neighborhood of positive frame measure, so $a_i>0$.

The functions $f_i = upright(bold(1))_(E_i) \( g_i \)_(+) \/ sqrt(a_i)$ are therefore
well-defined, nonnegative, normalized and disjointly supported. Let
$R = sum_i f_i ⊗ f_i$. Since $g_i in "Ran" P$ and
$⟨ g_i \, f_i ⟩ = sqrt(a_i)$,

$ "Tr" \( P R \) = sum_i parallel P f_i parallel^2 gt.eq sum_i a_i gt.eq k cal(Q)_(+) \( P \) . $

Both projections have rank $k$, so

#numbered("5.7")[
$ parallel P - R parallel_(upright(H S))^2 = 2 k - 2 "Tr" \( P R \) lt.eq 2 k \( 1 - cal(Q)_(+) \( P \) \) . $
]

Section 8 will use the functions $g_i$ in the range of $P$. The disjoint truncations $f_i$ need not belong to the Dirichlet form domain.

== 5.3. The lower bound
<the-lower-bound>
Let $R in cal(P)_k^(+)$, with normalized nonnegative spanning functions $f_i$ on disjoint
supports $E_i$. Put $a_i = parallel P f_i parallel^2$ and $h_i = f_i \/ sqrt(rho)$ on
${ rho > 0 }$, extended by zero otherwise. Then $h_i gt.eq 0$ and $integral h_i^2 d mu lt.eq 1$,
with inequality allowed because $f_i$ may have mass where $rho = 0$. Hence

$ a_i = integral.double_(E_i^2) r \( x \, y \) h_i \( x \) h_i \( y \) thin d mu \( x \) d mu \( y \) lt.eq (integral.double_(E_i^2) r_(+)^2 thin d mu thin d mu)^(1 \/ 2) . $

A second Cauchy--Schwarz inequality gives

$ integral.double_(E_i^2) r_(+)^4 thin d mu thin d mu gt.eq frac(a_i^4, mu \( E_i \)^2) \, $

where a zero denominator contributes zero because then $a_i = 0$. The squares $E_i^2$ are
pairwise disjoint. By Hölder and Jensen,

$ k cal(Q)_(+) \( P \) & gt.eq sum_i frac(a_i^4, mu \( E_i \)^2)\
 & gt.eq frac(\( sum_i a_i^(4 \/ 3) \)^3, \( sum_i mu \( E_i \) \)^2) gt.eq k (frac(sum_i a_i, k))^4 . $

If all denominators vanish the desired inequality is trivial; otherwise we used
$sum_i mu \( E_i \) lt.eq k$. Since $sum_i a_i = "Tr" \( P R \)$, we conclude that

$ cal(Q)_(+) \( P \) gt.eq (1 - frac(parallel P - R parallel_(upright(H S))^2, 2 k))^4 . $

The expression inside parentheses is nonnegative. Taking fourth roots and the infimum over $R$
proves the lower bound in (1.12). Concavity of $x^(1 \/ 4)$, or its tangent inequality at one,
implies (1.13).

== 5.4. Sharpness
<sharpness>
For the upper constant, consider a rank-one projection $P = u ⊗ u$ with
$parallel u_(+) parallel^2 = parallel u_(-) parallel^2 = 1 \/ 2$. Here
$cal(Q)_(+) \( P \) = 1 \/ 2$. For any normalized $f gt.eq 0$,

$ \| ⟨ u \, f ⟩ \|^2 lt.eq max \( parallel u_(+) parallel^2 \, parallel u_(-) parallel^2 \) = 1 \/ 2 \, $

with equality for $f = sqrt(2) u_(+)$. Thus
$d_(+) \( P \) = 1 = 2 \( 1 - cal(Q)_(+) \( P \) \)$.

For the lower constant, take the following four unit vectors in $bb(R)^2$, with weight $1 \/ 2$
each:

$ \( cos theta \, sin theta \) \, quad \( cos theta \, - sin theta \) \, quad \( sin theta \, cos theta \) \, quad \( - sin theta \, cos theta \) . $

They form a Parseval frame. For $0 < theta < pi \/ 8$, their Gram matrix, with the indicated
weights, defines a rank-two projection on a four-point measure space. Directly from the scalar
products,

$ cal(Q)_(+) = 1 / 2 + 1 / 2 cos^4 \( 2 theta \) + 1 / 4 sin^4 \( 2 theta \) \, $

so $1 - cal(Q)_(+) = 4 theta^2 + O \( theta^4 \)$. The positive projection with blocks
consisting of the first pair and the second pair has normalized overlap $cos^2 theta$ with $P$.
Hence $d_(+) \( P \) lt.eq 2 sin^2 theta$. The lower bound already proved now shows that
$d_(+) \( P \) \/ \( 1 - cal(Q)_(+) \) arrow.r 1 \/ 2$, establishing optimality.

In fact the nonlinear lower envelope is sharp at every value in the limiting sense asserted in
Theorem 4. Fix $a in \[ 0 \, 1 \]$. On the disjoint union of $k$ unit spheres in
$e_i^perp subset bb(R)^k$, each with probability measure, take the frame vectors

$ v_i \( w \) = sqrt(a) thin e_i + sqrt(1 - a) thin w \, $

where $w$ is uniform on the sphere of $e_i^perp$. The sum of their covariance matrices is $I_k$,
because the covariance of $w$ is $\( I - e_i e_i^T \) \/ \( k - 1 \)$. The coordinates of these
vectors thus form an orthonormal system in the $L^2$ space of this disjoint union, and its
projection has density identically one.

For two independent vectors of the same family the inner product is
$a + \( 1 - a \) ⟨ w \, w' ⟩$, where
$bb(E) ⟨ w \, w' ⟩^2 = 1 \/ \( k - 1 \)$. The positive fourth power converges in
expectation to $a^4$. For different families, write the inner product as the sum of two terms of
the form $sqrt(a \( 1 - a \)) w_j$ and one term $\( 1 - a \) ⟨ w \, w' ⟩$. Each has
fourth moment $O \( k^(- 2) \)$ uniformly in the family indices: for a unit vector $z$ and a
uniform sphere vector in an $m$-dimensional subspace,
$bb(E) ⟨ z \, w ⟩^4 lt.eq 3 \/ \[ m \( m + 2 \) \]$; for the last term apply this
conditionally on $w$. The sum has the same fourth-moment order by the elementary inequality
$\| x + y + z \|^4 lt.eq 27 \( \| x \|^4 + \| y \|^4 + \| z \|^4 \)$. Summing over the
$k \( k - 1 \)$ different-family pairs and dividing by $k$ gives $O \( 1 \/ k \)$. Consequently
$cal(Q)_(+) \( P_k \) arrow.r a^4$.

The positive projection onto the normalized indicators of the families has overlap $k a$ with
$P_k$, since the mean frame vector in family $i$ is $sqrt(a) thin e_i$. Thus
$d_(+) \( P_k \) lt.eq 2 \( 1 - a \)$. The proved lower bound supplies the reverse inequality in
the limit. Taking $a = q^(1 \/ 4)$ establishes the sharpness assertion for every
$q in \[ 0 \, 1 \]$. $square.stroked.tiny$

A direct consequence is the exact characterization at $cal(Q)_(+) = 1$. If $P$ has nonnegative
kernel, then $r gt.eq 0$ and, testing the contraction with $sqrt(rho)$,

$ integral.double r thin d mu thin d mu lt.eq k = integral.double r^2 thin d mu thin d mu . $

As $0 lt.eq r lt.eq 1$, it follows that $r in { 0 \, 1 }$ almost everywhere and
$cal(Q)_(+) = 1$. Equation (5.7) then gives $P in cal(P)_k^(+)$. Conversely every such
projection has a nonnegative kernel and $cal(Q)_(+) = 1$. Thus the class used above is exactly
the class of positivity-preserving finite-rank orthogonal projections. To see the kernel
implication in this characterization, a positivity-preserving integral operator has nonnegative
integrals of its kernel over every product of two finite-measure sets, by testing with their
indicators. Restricting to sigma-finite rectangles and using approximation by finite unions of
measurable rectangles then gives nonnegativity of the kernel almost everywhere.

== 5.5. Projections with small negative part
<projections-with-small-negative-part>
The fourth-order invariant cannot generally be replaced by the normalized squared norm of the
negative part of the kernel alone. The following finite-dimensional example makes this
obstruction explicit.

For $n gt.eq 5$, let $X$ be the set of unordered pairs $e = { i \, j }$ of vertices in
${ 1 \, dots.h \, n }$. In the $\( n - 1 \)$-dimensional space $upright(bold(1))^perp$ take

$ v_e = frac(e_i + e_j - \( 2 \/ n \) upright(bold(1)), sqrt(2 - 4 \/ n)) \, #h(2em) mu \( { e } \) = 2 \/ n . $

The covariance is the identity on $upright(bold(1))^perp$: permutation symmetry, or expansion of
the coordinate sums, gives a scalar multiple of the identity on this subspace, and its trace is
$n - 1$. This defines a rank-$\( n - 1 \)$ projection with normalized kernel
$r \( e \, f \) = ⟨ v_e \, v_f ⟩$. The scalar product is one if the pairs coincide,
$\( n - 4 \) \/ \( 2 \( n - 2 \) \)$ if they have one common vertex, and $- 2 \/ \( n - 2 \)$
otherwise. For a fixed pair there are $2 \( n - 2 \)$ pairs with one common vertex and
$\( n - 2 \) \( n - 3 \) \/ 2$ disjoint pairs. It follows that

$ frac(parallel p_(-) parallel_2^2, n - 1) = frac(4 \( n - 3 \), n \( n - 2 \)) arrow.r 0 \, #h(2em) cal(Q) \( P \) arrow.r 1 / 4 . $

By (5.2), $cal(Q)_(+) arrow.r 1 \/ 4$ as well, so Theorem 4 implies

$ liminf d_(+) \( P \) gt.eq 2 \( 1 - 4^(- 1 \/ 4) \) > 0 . $

In the spectral application, spatial localization provides the extra information needed to turn
small negative mass into genuine structural concentration.

= 6. Projection structure and spectral inequalities
<projection-structure-and-spectral-inequalities>
== 6.1. A finite-well inequality
<a-finite-well-inequality>
Write $B_1$ for the unit ball in $bb(R)^d$, and define

#numbered("6.1")[
$ gamma_d \( z \) = inf_(parallel f parallel_2 = 1 \, thin f in H^1 \( bb(R)^d \)) (parallel nabla f parallel_2^2 + z integral_(B_1^c) \| f \|^2) \, #h(2em) z > 0 . $
]

This is the bottom of the spectrum of the bounded-potential Schrödinger operator
$- Delta + z upright(bold(1))_(B_1^c)$. It is nondecreasing, is bounded above by
$min \( z \, L_d \)$, and satisfies

#numbered("6.2")[
$ lim_(z arrow.r oo) gamma_d \( z \) = L_d . $
]

The upper bound by $L_d$ follows by testing with the normalized ground state of $B_1$ extended
by zero; the upper bound by $z$ follows by taking normalized test functions with gradients
tending to zero far outside the ball. To verify (6.2), take normalized approximate minimizers
with $z arrow.r oo$. Their gradients are uniformly bounded and their squared mass outside $B_1$
is $O \( z^(- 1) \)$. Rellich compactness on a fixed larger ball gives a subsequential strong
$L^2 \( bb(R)^d \)$ limit of norm one, weakly in $H^1$, supported in $overline(B)_1$. Such a
Sobolev function belongs to $H_0^1 \( B_1 \)$ (the ball is Lipschitz). Lower semicontinuity then
proves the matching lower bound.

A useful explicit estimate is

#numbered("6.3")[
$ gamma_d \( z \) gt.eq frac(L_d, \( 1 + pi \/ \( 2 sqrt(z) \) \)^2 + L_d \/ z) . $
]

Indeed, put $a = pi \/ \( 2 sqrt(z) \)$ and choose a radial cutoff $chi$ equal to one on $B_1$,
zero outside $B_(1 + a)$ and $cos \( pi \( r - 1 \) \/ \( 2 a \) \)$ on the intervening annulus.
Choose the complementary sine cutoff $eta$ so that $chi^2 + eta^2 = 1$. The sum of squared
gradients equals $z$ on the annulus and zero elsewhere. The IMS identity (obtained by expanding
the two gradients) shows that the quadratic form $Q_z \[ f \]$ in (6.1) dominates
$parallel nabla \( chi f \) parallel^2$. For normalized $f$, the latter is at least
$L_d \( 1 + a \)^(- 2) parallel chi f parallel^2$, and
$parallel chi f parallel^2 gt.eq 1 - Q_z \[ f \] \/ z$. Rearranging gives (6.3).

#strong[Lemma 6.1.] If $f in H^1 \( bb(R)^d \)$, $0 lt.eq a \( x \) lt.eq 1$ is measurable and
$V = integral a in \( 0 \, oo \)$, then

#numbered("6.4")[
$ (V / omega_d)^(2 \/ d) parallel nabla f parallel^2 gt.eq gamma_d \( z \) parallel f parallel^2 - z (parallel f parallel^2 - integral a \| f \|^2) . $
]

#emph[Proof.] By homogeneity it suffices to take $parallel f parallel = 1$. Let $f^(\*)$ be the
symmetric decreasing rearrangement of $\| f \|$ and $R = \( V \/ omega_d \)^(1 \/ d)$. The
Pólya--Szegő inequality \[15\] gives
$parallel nabla f^(\*) parallel lt.eq parallel nabla f parallel$. By the bathtub principle,
$integral a \| f \|^2 lt.eq integral_(B_R) \| f^(\*) \|^2$. For example, this follows by
integrating the estimate
$integral_({ \| f \|^2 > t }) a lt.eq min \( V \, \| { \| f \|^2 > t } \| \)$ over $t$. The
normalized function $R^(d \/ 2) f^(\*) \( R dot.op \)$ is admissible in (6.1), with gradient
energy at most $R^2 parallel nabla f parallel^2$ and exterior squared mass at most
$1 - integral a \| f \|^2$. This proves (6.4). $square.stroked.tiny$

== 6.2. A volume bound for spectral projections
<a-volume-bound-for-spectral-projections>
Let $P$ be the projection onto the first $k$ Dirichlet eigenfunctions in dimension $d$. For
almost every $x$ where $rho \( x \) > 0$ put

$ g_x \( y \) = p \( x \, y \) \/ sqrt(rho \( x \)) \, quad a_x \( y \) = \| g_x \( y \) \|^2 \/ rho \( y \) \, quad V_x = integral a_x \, quad q_x = integral a_x \| g_x \|^2 . $

The usual zero-denominator convention applies. Each $g_x$ has norm one, belongs to the form
domain, and has gradient energy at most $lambda_k$. Cauchy--Schwarz gives $0 lt.eq a_x lt.eq 1$.
With respect to the probability measure $rho \( x \) d x \/ k$, the projection identity
$integral \| p \( x \, y \) \|^2 d x = rho \( y \)$ gives

#numbered("6.5")[
$ bb(E) V_x = \| { rho > 0 } \| \/ k lt.eq A \/ k \, #h(2em) bb(E) q_x = cal(Q) \( P \) . $
]

Integrating (6.4) and using concavity of $V^(2 \/ d)$ (for $d gt.eq 2$) proves

#numbered("6.6")[
$ lambda_k (frac(A, k omega_d))^(2 \/ d) gt.eq gamma_d \( z \) - z \( 1 - cal(Q) \( P \) \) . $
]

In particular, in the plane,

#numbered("6.7")[
$ c_k gt.eq 1 / 4 sup_(z > 0) [gamma_2 \( z \) - z \( 1 - cal(Q) \( P \) \)] . $
]

If $cal(Q) \( P_n \) arrow.r 1$, first fix $z$ in (6.6), pass to the limit, and then use (6.2);
this yields the sharp limiting coefficient $V_d$ for $A lambda_k^(d \/ 2) \/ k$. Also, (6.3)
implies $L_d - gamma_d \( z \) = O_d \( z^(- 1 \/ 2) \)$ for $z gt.eq 1$. Taking $z$ of order
$\( 1 - cal(Q) \)^(- 2 \/ 3)$ shows that the loss in this structural estimate is
$O_d \( \( 1 - cal(Q) \)^(1 \/ 3) \)$ near $cal(Q) = 1$.

== 6.3. Approximate positivity and spatial localization
<approximate-positivity-and-spatial-localization>
Suppose $P$ is a real rank-$k$ orthogonal projection on $L^2 \( bb(R)^d \)$ with $rho lt.eq M$.
Set

$ epsilon.alt_(-) \( P \) = k^(- 1 \/ 2) parallel p_(-) parallel_2 \, #h(2em) E_R \( P \) = 1 / k integral.double \( 1 - e^(- \| x - y \|^2 \/ R^2) \) \| p \( x \, y \) \|^2 d x d y . $

#strong[Lemma 6.2.] For every $R > 0$,

#numbered("6.8")[
$ 1 - cal(Q) \( P \) lt.eq 3 E_R \( P \) + 4 sqrt(M \( pi \/ 2 \)^(d \/ 2)) thin R^(d \/ 2) epsilon.alt_(-) \( P \) . $
]

#emph[Proof.] Use the frame measure and kernel of Section 5.1. The Gaussian
$chi_R \( x - y \) = e^(- \| x - y \|^2 \/ R^2)$ is the Fourier transform of a probability
measure. Hence the operator with kernel $chi_R p$ is a positive contraction, being an average of
unitary modulation conjugates of $P$. Testing with $sqrt(rho)$ gives
$integral.double chi_R r thin d mu thin d mu lt.eq k$. For $- 1 lt.eq r lt.eq 1$ the elementary
inequality

$ r^2 \( 1 - r^2 \) lt.eq 2 \( r - r^2 \) + 4 r_(-) $

holds: substituting $a = \| r \|$ reduces both signs to
$a^2 \( 1 - a^2 \) lt.eq 2 a \( 1 - a \)$, which follows from $a \( 1 + a \) lt.eq 2$. Split the
integral of $r^2 \( 1 - r^2 \)$ into its parts multiplied by $chi_R$ and $1 - chi_R$. The latter
is at most $k E_R$, and the former is at most
$2 k E_R + 4 integral.double chi_R r_(-) d mu d mu$. By Cauchy--Schwarz,

$ integral.double chi_R r_(-) d mu d mu lt.eq sqrt(k) epsilon.alt_(-) (integral.double chi_R^2 d mu d mu)^(1 \/ 2) lt.eq k epsilon.alt_(-) sqrt(M \( pi \/ 2 \)^(d \/ 2)) R^(d \/ 2) . $

Dividing by $k$ proves the lemma. $square.stroked.tiny$

In particular, for a sequence with uniformly bounded density, $epsilon.alt_(-) arrow.r 0$ and
$lim_(R arrow.r oo) limsup E_R = 0$ imply $cal(Q)_(+) arrow.r 1$, by (5.2). This conclusion and
Theorem 4 replace a direct compactness argument for almost positive projection kernels.

= 7. A volume bound for clustered eigenvalues
<a-volume-bound-for-clustered-eigenvalues>
We prove Theorem 2 by an argument independent of the heat-kernel approximation used later for
rigidity. The central step is a rank-independent partition of an eigenfunction frame. Unlike a
discontinuous partition in physical space, the cutoffs constructed here are Sobolev compositions
of the eigenfunctions and have a controlled energy cost.

== 7.1. Angular energy and a composition identity
<angular-energy-and-a-composition-identity>
Work in dimension $d gt.eq 2$, normalize $lambda_k = 1$, and denote the vector of the first $k$
real eigenfunctions by $U \( x \) = \( u_1 \( x \) \, dots.h \, u_k \( x \) \)$. Set

$ h \( x \) = \| U \( x \) \| \, #h(2em) v \( x \) = U \( x \) \/ h \( x \) quad \( h \( x \) > 0 \) \, #h(2em) d mu = h^2 d x . $

Thus $integral v v^T thin d mu = I_k$ and $mu \( Omega \) = k$. On the set $h > 0$ the Sobolev
derivatives of $v$ are defined locally by the chain rule, and

$ sum_i \| nabla u_i \|^2 = \| nabla h \|^2 + h^2 \| nabla v \|^2 quad upright("a.e.") $

The terms involving $v$ are defined to be zero where $h = 0$; gradients of the $u_i$ vanish
almost everywhere on that set. Since the norm is a Lipschitz map vanishing at zero,
$h in H_0^1 \( Omega \)$. Let

$ cal(E) = integral h^2 \| nabla v \|^2 \, #h(2em) delta_1 = 1 - lambda_1 . $

By the Rayleigh principle for $h$,

#numbered("7.1")[
$ 0 lt.eq cal(E) = sum_(i = 1)^k lambda_i - parallel nabla h parallel^2 lt.eq sum_(i = 1)^k lambda_i - k lambda_1 lt.eq k delta_1 . $
]

We will use the following exact identity.

#strong[Lemma 7.1 (composition of the normalized frame).] Let $F : S^(k - 1) arrow.r bb(R)^m$ be
Lipschitz, and define $g = h F \( v \)$ on ${ h > 0 }$ and zero elsewhere. Then each component
of $g$ belongs to $H_0^1 \( Omega \)$, and

#numbered("7.2")[
$ integral \| nabla g \|^2 = integral h^2 \| nabla \( F circle.stroked.tiny v \) \|^2 + integral h^2 \( ell \( x \) - \| nabla v \|^2 \) \| F \( v \) \|^2 \, $
]

where $ell \( x \) = sum_i lambda_i v_i \( x \)^2 lt.eq 1$. In particular,

#numbered("7.3")[
$ integral \| nabla g \|^2 lt.eq integral \| g \|^2 + integral h^2 \| nabla \( F circle.stroked.tiny v \) \|^2 . $
]

#emph[Proof.] The map $Z arrow.r.bar \| Z \| F \( Z \/ \| Z \| \)$ extended by zero at $Z = 0$
is globally Lipschitz. This follows by estimating the change of its radial factor and then its
direction: for nonzero $Z \, W$,

$ min \( \| Z \| \, \| W \| \) lr(|frac(Z, \| Z \|) - frac(W, \| W \|)|) lt.eq 2 \| Z - W \| . $

Sobolev composition and the zero boundary condition therefore give
$g in H_0^1 \( Omega ; bb(R)^m \)$. The same argument applies to the vector
$U \| F \( v \) \|^2$, since $F$ is bounded and Lipschitz on the sphere. Its components are
admissible test functions in the weak eigenvalue equations for $u_i$. Summing those equations
gives

$ integral h^2 ell \| F \( v \) \|^2 = integral \( \| nabla h \|^2 + h^2 \| nabla v \|^2 \) \| F \( v \) \|^2 + integral h nabla h dot.op nabla \| F \( v \) \|^2 . $

On the other hand, expanding the gradient of $h F \( v \)$ gives

$ integral \| nabla g \|^2 = integral \| nabla h \|^2 \| F \( v \) \|^2 + integral h^2 \| nabla \( F circle.stroked.tiny v \) \|^2 + integral h nabla h dot.op nabla \| F \( v \) \|^2 . $

All terms are integrable: $h^2 \| nabla v \|^2$ is integrable by (7.1), and the Lipschitz chain
rule bounds the derivative of $F circle.stroked.tiny v$ by a constant times $\| nabla v \|$. The
cross term is integrable by Cauchy--Schwarz. Subtracting proves (7.2), and then $ell lt.eq 1$
gives (7.3). The computations may first be carried out on ${ h > 0 }$ using the locally defined
Sobolev direction; the homogeneous compositions above extend the identities across ${ h = 0 }$.
If $k = 1$, the angular derivative vanishes almost everywhere and the same argument applies to
the two-point sphere. $square.stroked.tiny$

== 7.2. A normalized tensor kernel
<a-normalized-tensor-kernel>
Fix an integer $n gt.eq 2$ and $0 < eta < 1$. For a unit vector $w in bb(R)^k$, set

$ a_n \( w \) = integral \| ⟨ w \, v \( x \) ⟩ \|^(2 n) d mu \( x \) \, #h(2em) b_n \( w \) = max \( a_n \( w \) \, eta \) . $

By Parseval, $0 lt.eq a_n \( w \) lt.eq 1$. Let $T$ be the finite-rank operator with kernel

#numbered("7.4")[
$ T \( x \, y \) = frac(h \( x \) h \( y \) ⟨ v \( x \) \, v \( y \) ⟩^(2 n), sqrt(b_n \( v \( x \) \) b_n \( v \( y \) \))) \, $
]

extended by zero at points where $h = 0$. This is the Gram kernel of the vector-valued function

$ g \( x \) = h \( x \) frac(v \( x \)^(⊗ 2 n), sqrt(b_n \( v \( x \) \))) . $

In particular $T succ.curly.eq 0$, it has nonnegative kernel, and its trace is

#numbered("7.5")[
$ "Tr" T = integral frac(d mu \( x \), b_n \( v \( x \) \)) . $
]

The tensor kernel is also a contraction. On ${ h > 0 }$ use the positive weight
$W \( x \) = h \( x \) sqrt(b_n \( v \( x \) \))$. A direct calculation gives

$ \( T W \) \( x \) = frac(h \( x \) a_n \( v \( x \) \), sqrt(b_n \( v \( x \) \))) lt.eq W \( x \) . $

For a symmetric nonnegative kernel this inequality implies
$parallel T parallel_(upright(o p)) lt.eq 1$ by the weighted Schur test. Explicitly, apply
$2 \| f \( x \) f \( y \) \| lt.eq \| f \( x \) \|^2 W \( y \) \/ W \( x \) + \| f \( y \) \|^2 W \( x \) \/ W \( y \)$
to its quadratic form, and use Tonelli and the displayed inequality. The kernel vanishes on the
complementary set, so the estimate holds on all of $L^2$. Thus

#numbered("7.6")[
$ 0 prec.curly.eq T prec.curly.eq I . $
]

We next bound its form energy. For a tangent vector $zeta perp w$, differentiation under the
finite measure gives, writing $q = ⟨ w \, v \( x \) ⟩$,

$ \| D a_n \( w \) \[ zeta \] \| lt.eq 2 n \| zeta \| integral \| q \|^(2 n - 1) sqrt(1 - q^2) thin d mu . $

Cauchy--Schwarz bounds the square of the integral by

$ a_n \( w \) integral \| q \|^(2 n - 2) \( 1 - q^2 \) d mu . $

For $t in \[ 0 \, 1 \]$, $t^(n - 2) \( 1 - t \) lt.eq 1 \/ \( n - 1 \)$: this is immediate when
$n = 2$, and for $n > 2$ follows by maximizing the function at $t = \( n - 2 \) \/ \( n - 1 \)$.
Therefore the last integral is at most $\( n - 1 \)^(- 1) integral q^2 d mu = 1 \/ \( n - 1 \)$.
Since $4 n^2 \/ \( n - 1 \) lt.eq 8 n$,

#numbered("7.7")[
$ \| D a_n \( w \) \[ zeta \] \|^2 lt.eq 8 n a_n \( w \) \| zeta \|^2 . $
]

The derivative of the unit tensor $w^(⊗ 2 n)$ is the sum of $2 n$ mutually orthogonal
tensors with one factor replaced by $zeta$. It has squared norm $2 n \| zeta \|^2$ and is
orthogonal to the original tensor. The derivative of the scalar normalization contributes only
in the radial tensor direction. By (7.7), including the Lipschitz cutoff
$b_n = max \( a_n \, eta \)$, the squared tangential derivative of
$F \( w \) = w^(⊗ 2 n) \/ sqrt(b_n \( w \))$ is bounded by

#numbered("7.8")[
$ \| D F \( w \) \[ zeta \] \|^2 lt.eq (frac(2 n, eta) + frac(2 n, eta^2)) \| zeta \|^2 $
]

almost everywhere along Sobolev compositions. In fact the two terms before replacing $b_n$ by
$eta$ are at most $2 n \/ b_n$ and $2 n a_n \/ b_n^3 lt.eq 2 n \/ b_n^2$. The same bound holds
where $b_n$ is constant, and the maximum operation satisfies the Sobolev chain rule at its
transition level.

By Lemma 7.1, the form energy of $T$, understood as the sum of the energies of its Gram
functions, obeys

#numbered("7.9")[
$ "Tr" \( D_Omega^(1 \/ 2) T D_Omega^(1 \/ 2) \) lt.eq "Tr" T + (frac(2 n, eta) + frac(2 n, eta^2)) cal(E) . $
]

Here the trace notation for the form energy is justified because the Gram functions belong to
$H_0^1$ and their number is finite. The estimate is independent of the dimension of the tensor
space.

== 7.3. A rank-independent mass estimate
<a-rank-independent-mass-estimate>
We may assume $A lt.eq V_d k$, since otherwise the desired concentration lower bound already
holds with zero error. Suppose that

#numbered("7.10")[
$ (frac(2 n, eta) + frac(2 n, eta^2)) delta_1 lt.eq 1 . $
]

By (7.1) and (7.9) the form energy of $T$ is at most $"Tr" T + k$.

We recall the Berezin--Li--Yau estimate for an arbitrary finite-rank positive contraction whose
range lies in $H_0^1 \( Omega \)$:

#numbered("7.11")[
$ "Tr" \( D_Omega^(1 \/ 2) T D_Omega^(1 \/ 2) \) gt.eq frac(d, d + 2) W_d A^(- 2 \/ d) \( "Tr" T \)^(1 + 2 \/ d) . $
]

For completeness, diagonalize $T = sum_j t_j f_j ⊗ f_j$ with $0 < t_j lt.eq 1$ and
orthonormal $f_j$. The density $sum_j t_j \| hat(f)_j \( xi \) \|^2$ is bounded by
$A \/ \( 2 pi \)^d$ by Bessel\'s inequality and has integral $"Tr" T$. Its second moment is the
form energy. Filling the centered frequency ball with that constant cap minimizes the second
moment at fixed mass, giving exactly (7.11).

Writing $Y = "Tr" T \/ k$ and using $A lt.eq V_d k$, the two bounds imply

$ frac(d, d + 2) W_d V_d^(- 2 \/ d) Y^(1 + 2 \/ d) lt.eq Y + 1 . $

Since the left side grows faster than $Y + 1$, this bounds $Y$ by a finite number
$C_d^(\( 0 \))$ depending only on the dimension. In dimension two we may take
$C_2^(\( 0 \)) = 4$: the coefficient is $2 \/ L_2 > 1 \/ 3$, and $\( 2 \/ L_2 \) Y^2 > Y + 1$
for $Y gt.eq 4$. The elementary bound $L_2 < 6$ follows also by testing the unit disk with
$1 - \| x \|^2$, whose Rayleigh quotient is six but which is not an eigenfunction.

By (7.5), the mass of points for which $a_n \( v \) < eta$ is at most $eta "Tr" T$. Thus

#numbered("7.12")[
$ mu { x : a_n \( v \( x \) \) < eta } lt.eq C_d^(\( 0 \)) eta k . $
]

This controls the exceptional set without any dependence on $k$ beyond the normalization by its
total mass.

== 7.4. Projective caps and a padded partition
<projective-caps-and-a-padded-partition>
We now construct disjoint cutoffs on the sphere modulo sign. Use the projective distance

$ d_plus.minus \( v \, w \) = min \( \| v - w \| \, \| v + w \| \) $

on unit vectors, and use $B_plus.minus \( v \, r \)$ for its open caps. The distance is a metric
on projective space and is 1-Lipschitz in either argument with respect to the Euclidean distance
on the sphere. Integrals over caps below mean the pushforward of $mu$ under the direction map.

For $0 < r lt.eq 1 \/ 8$, set

#numbered("7.13")[
$ n = 1 + ⌈r^(- 2) log \( 2 \/ eta \)⌉ . $
]

Outside the cap $B_plus.minus \( w \, r \)$, one has
$\| ⟨ w \, v ⟩ \| lt.eq 1 - r^2 \/ 2$. Consequently, using Parseval to integrate the
remaining quadratic power,

$ a_n \( w \) lt.eq mu \( B_plus.minus \( w \, r \) \) + \( 1 - r^2 \/ 2 \)^(2 n - 2) integral \| ⟨ w \, v ⟩ \|^2 d mu lt.eq mu \( B_plus.minus \( w \, r \) \) + e^(- \( n - 1 \) r^2) . $

It follows that any $w$ with $a_n \( w \) gt.eq eta$ has a cap of mass at least $eta \/ 2$.
Conversely, for $0 < R < sqrt(2)$,

#numbered("7.14")[
$ mu \( B_plus.minus \( w \, R \) \) lt.eq \( 1 - R^2 \/ 2 \)^(- 2) \, $
]

since $\| ⟨ w \, v ⟩ \| gt.eq 1 - R^2 \/ 2$ on the cap and its squared integral over
the whole sphere is one.

Choose a maximal $2 r$-separated family $\( c_i \)$ among the projective directions satisfying
$a_n gt.eq eta$. Such a family is finite, because its open caps of radius $r$ are disjoint and
each has mass at least $eta \/ 2$. Every good direction lies at distance at most $2 r$ from some
center. Moreover, for any direction $v$, at most $4 \/ eta$ centers lie within distance $5 r$:
their disjoint radius-$r$ caps lie in $B_plus.minus \( v \, 6 r \)$, whose mass is at most two
by (7.14) and $r lt.eq 1 \/ 8$.

Choose a uniform random ordering of the centers and an independent uniform random radius
$R in \[ 3 r \, 4 r \]$. If $0 < s lt.eq r$, define

#numbered("7.15")[
$ F_i \( v \) = min (1 \, frac(\( R - d_plus.minus \( v \, c_i \) \)_(+), s) \, min_(j < i) frac(\( d_plus.minus \( v \, c_j \) - R \)_(+), s)) \, $
]

omitting the last term when $i$ is first. These functions are nonnegative, bounded by one, and
$1 \/ s$-Lipschitz. Their positivity sets are disjoint: if $i < j$ and $F_i \( v \) > 0$, then
$d_plus.minus \( v \, c_i \) < R$, forcing $F_j \( v \) = 0$. Each is supported in the
corresponding closed cap of radius $R lt.eq 4 r$.

Let $N_v(t)$ count centers within distance $t$ of $v$. Conditional on $R$, the first center within $R+s$ is uniform among them. If it lies within $R-s$, its cutoff equals one and all others vanish. If there are no centers within $R+s$, every cutoff vanishes. Radius ties have probability zero.

When $N_v \( R - s \) > 0$, the conditional probability of this event is at most

$ 1 - frac(N_v \( R - s \), N_v \( R + s \)) lt.eq log N_v \( R + s \) - log N_v \( R - s \) . $

When $N_v \( R - s \) = 0 < N_v \( R + s \)$ the radius lies within distance $s$ of the
nearest-center distance, a set of length at most $2 s$. For the logarithmic part use the
monotone bounded function $f \( t \) = log max \( 1 \, N_v \( t \) \)$. By shifting the two
integration intervals, its integrated difference over $\[ 3 r \, 4 r \]$ is at most
$2 s log \( 4 \/ eta \)$, since $R + s lt.eq 5 r$. Dividing by the interval length $r$, the
total probability is at most

#numbered("7.16")[
$ frac(2 B s, r) \, #h(2em) B = 1 + log \( 4 \/ eta \) . $
]

For a good direction, a center exists within $2 r lt.eq R - s$, so failure to have a cutoff
equal to one is bounded by the same probability. Choose

#numbered("7.17")[
$ s = frac(eta r, 2 B) . $
]

The failure probability on a good direction is then at most $eta$; the transition probability on
any direction is also at most $eta$.

== 7.5. Disjoint Sobolev components and Faber--Krahn
<disjoint-sobolev-components-and-faberkrahn>
For the random cutoffs just constructed put $g_i \( x \) = h \( x \) F_i \( v \( x \) \)$. By
Lemma 7.1 they are nonnegative functions in $H_0^1 \( Omega \)$, with disjoint positivity sets.
Define

$ M = sum_i m_i \, quad m_i = parallel g_i parallel^2 \, quad E = sum_i parallel nabla g_i parallel^2 . $

By (7.12), (7.16), and (7.17),

#numbered("7.18")[
$ bb(E) M gt.eq \[ 1 - \( C_d^(\( 0 \)) + 1 \) eta \] k \, #h(2em) m_i lt.eq M_0 := \( 1 - 8 r^2 \)^(- 2) \, $
]

where the bound on each mass follows from (7.14) at radius $4 r$. The expectation inequality
follows by integrating the probability that a good direction has a cutoff equal to one, and
using $\( 1 - C_d^(\( 0 \)) eta \) \( 1 - eta \) gt.eq 1 - \( C_d^(\( 0 \)) + 1 \) eta$.

For each realization, at almost every point the derivative of $F_i circle.stroked.tiny v$
vanishes where that function takes either constant value zero or one (the Sobolev derivative
vanishes almost everywhere on any level set). At most one cutoff is strictly positive, and where
a derivative can be nonzero its squared norm is at most $\| nabla v \|^2 \/ s^2$. Applying
Fubini to (7.16) and then (7.3) yields

#numbered("7.19")[
$ bb(E) E lt.eq k + frac(2 B, s r) cal(E) lt.eq k (1 + frac(4 B^2 delta_1, eta r^2)) . $
]

The use of Fubini can be formalized by defining the weak spatial derivatives through limits of
difference quotients on the sets $h > 0$; the cutoffs are jointly measurable in the random
radius and the finite random permutation. The integrable bound is $s^(- 2) h^2 \| nabla v \|^2$.

Let $V_i = \| { g_i > 0 } \|$. The support form of the Faber--Krahn inequality (obtained by
symmetric rearrangement of the Sobolev function) gives, for nonzero $g_i$,

$ parallel nabla g_i parallel^2 gt.eq L_d omega_d^(2 \/ d) m_i V_i^(- 2 \/ d) . $

The positivity sets are disjoint, so $sum_i V_i lt.eq A$. Hölder gives

$ sum_i m_i V_i^(- 2 \/ d) gt.eq frac(\( sum_i m_i^(d \/ \( d + 2 \)) \)^(\( d + 2 \) \/ d), A^(2 \/ d)) gt.eq frac(M^(1 + 2 \/ d), M_0^(2 \/ d) A^(2 \/ d)) . $

The last step uses $m_i^(d \/ \( d + 2 \)) gt.eq m_i M_0^(- 2 \/ \( d + 2 \))$. Taking
expectations, applying Jensen to $M^(1 + 2 \/ d)$, and using (7.18)--(7.19), we obtain, under
(7.10),

#numbered("7.20")[
$ A / k gt.eq V_d frac(\[ 1 - \( C_d^(\( 0 \)) + 1 \) eta \]_(+)^(\( d + 2 \) \/ 2) \( 1 - 8 r^2 \)^2, \( 1 + 4 B^2 delta_1 \/ \( eta r^2 \) \)^(d \/ 2)) . $
]

This is the rank-independent estimate obtained from the tensor partition. In the plane the
exponent in the numerator is two, and $C_2^(\( 0 \)) = 4$ is permissible.

To extract a modulus, for $0 < delta_1$ sufficiently small set

$ Lambda_1 = log \( 2 \/ delta_1 \) \, #h(2em) t = 4 delta_1^(1 \/ 3) Lambda_1^(2 \/ 3) \, #h(2em) eta = r^2 = t . $

Then $r lt.eq 1 \/ 8$ once $t lt.eq 1 \/ 64$. Equations (7.13) and (7.16) give
$n = O \( Lambda_1 \/ t \)$ and $B = O \( Lambda_1 \)$. More explicitly, for sufficiently small
$delta_1$, $t gt.eq delta_1$, $n lt.eq 3 Lambda_1 \/ t$, and $B lt.eq 3 Lambda_1$. Thus the left
side of (7.10) is at most $12 delta_1 Lambda_1 \/ t^3 lt.eq 1$, and
$4 B^2 delta_1 \/ t^2 lt.eq t$. Substituting into (7.20) proves

#numbered("7.21")[
$ frac(A lambda_k^(d \/ 2), k) gt.eq V_d - O_d (delta_1^(1 \/ 3) log^(2 \/ 3) \( 2 \/ delta_1 \)) \, #h(2em) delta_1 = 1 - lambda_1 \/ lambda_k . $
]

In this last expression the original scale has been restored. When $delta_1 = 0$, let $r \, eta$
tend to zero in (7.20), since (7.10) then holds for all parameters. The exact limiting bound
follows. For larger $delta_1$, increase the dimension-dependent constant in (7.21) to make the
lower bound nonpositive; thus the estimate can be used uniformly for all
$delta_1 in \[ 0 \, 1 \)$.

== 7.6. Localization by cubes
<localization-by-cubes>
The estimate (7.21) assumes closeness of $lambda_1$ to $lambda_k$. It is not legitimate to infer
this from $m_k arrow.r 1$ when the rank varies: a small number of very low eigenvalues could be
present. We remove that obstruction by an IMS localization with separate energy and overlap
parameters.

Again normalize $lambda_k = 1$ and let $epsilon = 1 - m_k$. Then

#numbered("7.22")[
$ "Tr" \( 1 - D_Omega \)_(+) = k epsilon . $
]

Fix $0 < x < 1 \/ 8$, $0 < y < 1$, put $w = pi sqrt(d) \/ \( 2 sqrt(x) \)$, and set
$l = w \/ y$. In each coordinate choose an evenly spaced grid with step $l$ and construct
functions on intervals of length $l + w$: the function equals one in the central portion and
transitions from one to zero across an overlap of width $w$ by a cosine, while the neighboring
function transitions by the complementary sine. Thus their squares sum to one. In an overlap,
the sum of squared derivatives is $\( pi \/ \( 2 w \) \)^2$ and elsewhere it is zero. Taking
products in the $d$ coordinates gives Lipschitz cutoffs $chi_i$ supported in the closures of
cubes $Q_i$ of side $\( 1 + y \) l$, such that

$ sum_i chi_i^2 = 1 \, #h(2em) sum_i \| nabla chi_i \|^2 lt.eq x \, $

and each point belongs to at most $2^d$ of the open cubes. Only finitely many cubes intersect
the bounded domain. Set $Omega_i = Omega ∩ Q_i$ and omit empty intersections.

For $u in H_0^1 \( Omega \)$, each $chi_i u$ belongs to $H_0^1 \( Omega_i \)$. To justify the
artificial cube boundary, first approximate $u$ by smooth compactly supported functions in
$Omega$. The cutoff $chi_i$ vanishes on the boundary of $Q_i$ and is bounded by its Lipschitz
constant times the distance to that boundary. Cutting its product with a smooth compactly
supported function off in a shrinking boundary strip therefore converges in $H^1$; inside the
cube one may mollify. Taking the original approximation limit gives the claim.

The map $u arrow.r.bar \( chi_i u \)_i$ is an isometry in $L^2$. By the IMS identity,

$ sum_i parallel nabla \( chi_i u \) parallel^2 = parallel nabla u parallel^2 + integral \| u \|^2 sum_i \| nabla chi_i \|^2 lt.eq parallel nabla u parallel^2 + x parallel u parallel^2 . $

Applying the min--max principle to the image of the first $k$ eigenfunctions in the direct sum
of the localized Dirichlet spaces gives

#numbered("7.23")[
$ sum_i N_(Omega_i) \( 1 + x \) gt.eq k . $
]

Averaging over uniform translations of the grid in a fundamental cube of side $l$ shows that one
translation satisfies

#numbered("7.24")[
$ sum_i \| Omega_i \| lt.eq \( 1 + y \)^d A . $
]

Indeed the expected number of cubes covering each point is their volume divided by the
fundamental volume, namely $\( 1 + y \)^d$.

Call a cube bad if $lambda_1 \( Omega_i \) < 1 - x$. For each bad cube choose a normalized first
Dirichlet eigenfunction $f_i$ of $Omega_i$, extended by zero to $Omega$. The support overlap
bound implies for every $f in L^2 \( Omega \)$ that

$ sum_(i thin upright(b a d)) \| ⟨ f \, f_i ⟩ \|^2 lt.eq sum_i integral_(Omega_i) \| f \|^2 lt.eq 2^d parallel f parallel^2 . $

The spectral theorem for the Dirichlet form gives

$ x lt.eq 1 - frak(a)_Omega \[ f_i \] lt.eq ⟨ f_i \, \( 1 - D_Omega \)_(+) f_i ⟩ . $

Summing and using the frame bound and (7.22) shows that the number of bad cubes is at most
$2^d k epsilon \/ x$.

From (1.1) one obtains $N_E \( Lambda \) lt.eq C_(d') \| E \| Lambda^(d \/ 2)$ for every bounded
open $E$. Each cube here has volume $\( 1 + y \)^d l^d = O_d \( x^(- d \/ 2) y^(- d) \)$
(uniformly for $y < 1$). The total number of counted eigenvalues lost on discarding the bad
cubes is therefore at most

#numbered("7.25")[
$ C_(d'') k epsilon x^(- 1 - d \/ 2) y^(- d) . $
]

For every good cube with $k_i = N_(Omega_i) \( 1 + x \) > 0$, all its first $k_i$ eigenvalues
lie between $1 - x$ and $1 + x$. In particular
$1 - lambda_1 \( Omega_i \) \/ lambda_(k_i) \( Omega_i \) lt.eq 2 x \/ \( 1 + x \) lt.eq 2 x$.
Applying (7.21) and using $lambda_(k_i) \( Omega_i \) lt.eq 1 + x$ gives, uniformly in the cube
and its rank,

$ \| Omega_i \| gt.eq frac(k_i, \( 1 + x \)^(d \/ 2)) [V_d - O_d (x^(1 \/ 3) log^(2 \/ 3) \( 2 \/ x \))] . $

We used monotonicity of the modulus on a sufficiently small interval near zero; the constants
can be enlarged for the remaining bounded range of $x$. Summing over the good cubes and using
(7.23)--(7.25), then expanding the factors $\( 1 + x \)^(- d \/ 2)$ and $\( 1 + y \)^(- d)$,
gives for sufficiently small $x \, y$ and small total loss

#numbered("7.26")[
$ A / k gt.eq V_d - O_d (x^(1 \/ 3) log^(2 \/ 3) \( 2 \/ x \) + y + epsilon x^(- 1 - d \/ 2) y^(- d)) . $
]

If the total loss is not small this statement remains valid after enlarging its constant, since
the right side is then nonpositive.

== 7.7. Choice of localization parameters
<choice-of-localization-parameters>
Let $Lambda = log \( 2 \/ epsilon \)$ and, for $epsilon > 0$ sufficiently small, choose

#numbered("7.27")[
$ x = epsilon^(6 \/ \( 8 + 5 d \)) Lambda^(- 4 \( d + 1 \) \/ \( 8 + 5 d \)) \, #h(2em) y = x^(1 \/ 3) log^(2 \/ 3) \( 2 \/ x \) . $
]

Then $x \, y arrow.r 0$, and $log \( 2 \/ x \) = O_d \( Lambda \)$ with a matching lower bound
of order $Lambda$. The first two terms in (7.26) are therefore of order

$ epsilon^(2 \/ \( 8 + 5 d \)) Lambda^(2 \( d + 2 \) \/ \( 8 + 5 d \)) . $

For the third term the same exponents result: using $y = x^(1 \/ 3) log^(2 \/ 3) \( 2 \/ x \)$,
it is

$ epsilon x^(- \( 1 + 5 d \/ 6 \)) log^(- 2 d \/ 3) \( 2 \/ x \) . $

Substitution of (7.27) gives the exponent
$1 - \( 6 + 5 d \) \/ \( 8 + 5 d \) = 2 \/ \( 8 + 5 d \)$ on $epsilon$ and exponent

$ frac(4 \( d + 1 \) \( 1 + 5 d \/ 6 \), 8 + 5 d) - frac(2 d, 3) = frac(2 \( d + 2 \), 8 + 5 d) $

on $Lambda$. Thus (7.26) yields (1.5) after rescaling. For $epsilon = 0$, the first $k$
eigenvalues coincide, so (7.21) applies with $delta_1 = 0$. For $epsilon$ bounded away from zero
the statement holds after increasing $C_d$. This completes the proof of Theorem 2.

Finally, the leading constant is optimal: for the disjoint union of $k$ congruent balls of
radius $R$, the first $k$ eigenvalues equal $L_d \/ R^2$, so $epsilon = 0$ and
$A lambda_k^(d \/ 2) \/ k = omega_d L_d^(d \/ 2) = V_d$. $square.stroked.tiny$

The ball example determines the leading constant; the optimal rate in $epsilon$ remains open.

= 8. Geometric and spectral rigidity
<geometric-and-spectral-rigidity>
We prove Theorem 3. Throughout this section the domains are normalized by
$lambda_(k_n) \( Omega_n \) = 1$. Write $D_n = D_(Omega_n)$, $A_n = \| Omega_n \|$, and
$B = B_(r_d) \( 0 \)$. The assumptions are

#numbered("8.1")[
$ 1 / k_n sum_(i lt.eq k_n) \( 1 - lambda_i \( Omega_n \) \) arrow.r 0 \, #h(2em) A_n \/ k_n arrow.r V_d . $
]

Start with an arbitrary subsequence and pass to a further subsequence in the next step.

== 8.1. Enlarging the cluster and recovering positivity
<enlarging-the-cluster-and-recovering-positivity>
Introduce the locally finite spectral measures

$ nu_n = 1 / k_n sum_(j gt.eq 1) delta_(lambda_j \( Omega_n \)) . $

By (1.1) and the boundedness of $A_n \/ k_n$, there exists a constant $C$ independent of $n$
such that

#numbered("8.2")[
$ nu_n \( \[ 0 \, E \] \) lt.eq C E^(d \/ 2) quad \( E > 0 \) . $
]

This growth estimate supplies local weak compactness and uniform exponential tail control. Along
a further subsequence, $nu_n$ converges vaguely to a locally finite measure $nu$ on
$\[ 0 \, oo \)$. For every $a < 1$, the number of eigenvalues at most $a$ divided by $k_n$ is
bounded by the first quantity in (8.1) divided by $1 - a$ and hence tends to zero. Thus
$nu \( \[ 0 \, 1 \) \) = 0$. Since $nu_n \( \[ 0 \, 1 \] \) gt.eq 1$, compact-set upper
semicontinuity under vague convergence implies $a_0 := nu \( { 1 } \) gt.eq 1$.

There exist $delta_n > 0$ with $delta_n arrow.r 0$ such that

#numbered("8.3")[
$ P_n = upright(bold(1))_(\[ 0 \, 1 + delta_n \]) \( D_n \) \, #h(2em) K_n = "rank" P_n \, #h(2em) K_n \/ k_n arrow.r a_0 . $
]

Indeed, choose a decreasing sequence of continuity points of $nu$ converging to one from above.
At each of these fixed thresholds the normalized counts converge to the corresponding mass of
$nu$. A diagonal choice, using one threshold for a sufficiently long finite range of indices
before moving to the next, gives (8.3). Necessarily $K_n gt.eq k_n$.

For every fixed $t > 0$, spectral calculus gives

#numbered("8.4")[
$ frac(parallel P_n - e^t e^(- t D_n) parallel_(upright(H S))^2, k_n) =  & integral_(\[ 0 \, 1 + delta_n \]) \( 1 - e^(- t \( s - 1 \)) \)^2 d nu_n \( s \)\
 & + integral_(\( 1 + delta_n \, oo \)) e^(- 2 t \( s - 1 \)) d nu_n \( s \) . $
]

The first integral tends to zero. To see this, split the interval at $1 - eta$: the mass below
$1 - eta$ tends to zero by (8.1), and the continuous integrand is uniformly small on
$\[ 1 - eta \, 1 + delta_n \]$ when $eta$ and $delta_n$ are small. The total mass of the
selected interval remains bounded by (8.3). The second integral converges to
$integral_(\( 1 \, oo \)) e^(- 2 t \( s - 1 \)) d nu \( s \)$. One can equivalently integrate
over the entire half-line and subtract the contribution of the selected cluster, which tends to
$a_0$; (8.2) justifies the unbounded tail of the entire integral. The limiting tail integral
tends to zero as $t arrow.r oo$ by dominated convergence. Consequently

#numbered("8.5")[
$ lim_(t arrow.r oo) limsup_n frac(parallel P_n - e^t e^(- t D_n) parallel_(upright(H S))^2, K_n) = 0 . $
]

Let $p_n$ denote the real kernel of $P_n$, extended by zero to $bb(R)^d times bb(R)^d$. The
Dirichlet heat kernel $H_n \( t \, x \, y \)$ is nonnegative and satisfies

#numbered("8.6")[
$ 0 lt.eq H_n \( t \, x \, y \) lt.eq G_t \( x - y \) \, #h(2em) G_t \( z \) = \( 4 pi t \)^(- d \/ 2) e^(- \| z \|^2 \/ \( 4 t \)) . $
]

These facts hold on arbitrary open sets for the Dirichlet form on $H_0^1$; they follow from the
killed heat semigroup, or the usual positivity and domination of Dirichlet forms \[14\]. In
particular $\( p_n \)_(-) lt.eq \| p_n - e^t H_n \( t \, dot.op \, dot.op \) \|$. Equation (8.5)
gives

#numbered("8.7")[
$ frac(parallel \( p_n \)_(-) parallel_2^2, K_n) arrow.r 0 . $
]

Also, the spectral inequality $P_n prec.curly.eq e^(1 + delta_n) e^(- D_n)$ implies the uniform
density bound $rho_n lt.eq e^(1 + delta_n) \( 4 pi \)^(- d \/ 2)$. The diagonal inequality
follows by localizing with arbitrary measurable indicators and taking traces; the heat kernel
diagonal satisfies (8.6).

Finally define

$ Theta_n \( R \) = 1 / K_n integral.double_(\| x - y \| > R) \| p_n \( x \, y \) \|^2 d x d y . $

For fixed $t > 0$, (8.6) and the triangle inequality in squared norm give

$ Theta_n \( R \) lt.eq 2 / K_n parallel P_n - e^t e^(- t D_n) parallel_(upright(H S))^2 + frac(2 e^(2 t) A_n, K_n) integral_(\| z \| > R) G_t \( z \)^2 d z . $

The area ratio is bounded by (8.1) and $K_n gt.eq k_n$. Letting $R arrow.r oo$ for fixed $t$,
and then using (8.5) as $t arrow.r oo$, gives $lim_(R arrow.r oo) limsup_n Theta_n \( R \) = 0$.
This also implies $lim_(R arrow.r oo) limsup_n E_R \( P_n \) = 0$, since for any $S > 0$,

$ E_R \( P_n \) lt.eq 1 - e^(- S^2 \/ R^2) + Theta_n \( S \) . $

Apply Lemma 6.2 with fixed $R$, let $n arrow.r oo$ using (8.7) and the uniform density bound,
then let $R arrow.r oo$. Together with (5.2) this proves

#numbered("8.8")[
$ cal(Q) \( P_n \) arrow.r 1 \, #h(2em) cal(Q)_(+) \( P_n \) arrow.r 1 . $
]

Using the structural estimate (6.6) for $P_n$ and $lambda_(K_n) lt.eq 1 + delta_n$ gives
$liminf A_n \/ K_n gt.eq V_d$. Equation (8.1) and $K_n gt.eq k_n$ now force

#numbered("8.9")[
$ K_n \/ k_n arrow.r 1 \, #h(2em) A_n \/ K_n arrow.r V_d . $
]

== 8.2. Extraction of disjoint regions carrying nearly all spectral mass
<extraction-of-disjoint-regions-carrying-nearly-all-spectral-mass>
By the determinantal construction in Section 5.2, (8.8) gives a family of normalized real
functions $g_(n \, i) in "Ran" P_n$, $1 lt.eq i lt.eq K_n$, and pairwise disjoint measurable
sets $E_(n \, i) subset Omega_n$ such that

#numbered("8.10")[
$ sum_i integral_(E_(n \, i)) \( g_(n \, i) \)_(+)^2 gt.eq K_n \( 1 - o \( 1 \) \) \, #h(2em) parallel nabla g_(n \, i) parallel^2 lt.eq 1 + delta_n . $
]

Every summand in the first expression is at most one. By Markov\'s inequality, we may discard
$o \( K_n \)$ indices and arrange that

#numbered("8.11")[
$ integral_(E_(n \, i)) \( g_(n \, i) \)_(+)^2 gt.eq 1 - eta_n $
]

uniformly on the retained indices, for some $eta_n arrow.r 0$. If necessary replace $eta_n$ by a
larger positive sequence tending to zero. The gradient bound in (8.10) is unchanged.

For every retained index, apply (6.4) with $a = upright(bold(1))_(E_(n \, i))$ and
$f = g_(n \, i)$:

$ \( 1 + delta_n \) (frac(\| E_(n \, i) \|, omega_d))^(2 \/ d) gt.eq gamma_d \( z \) - z eta_n . $

By first fixing a large $z$ and then taking $n$ large, (6.2) gives
$\| E_(n \, i) \| gt.eq V_d - o \( 1 \)$ uniformly. The sum of the volumes of the disjoint
regions is at most $A_n$, and by (8.9) the available volume per index tends to $V_d$. Thus the
sum of the positive excesses of the retained volumes above $V_d$ is $o \( K_n \)$. Indeed, if
the retained number is $K_n - o \( K_n \)$, the sum of their deficits below $V_d$ is at most
that number times a uniform $o \( 1 \)$, and the total available excess relative to that number
times $V_d$ is also $o \( K_n \)$. Discarding another $o \( K_n \)$ indices by Markov\'s
inequality, we obtain

#numbered("8.12")[
$ \| E_(n \, i) \| = V_d + o \( 1 \) $
]

uniformly over the remaining indices.

== 8.3. Almost minimizing Sobolev functions and Faber--Krahn stability
<almost-minimizing-sobolev-functions-and-faberkrahn-stability>
Choose $t_n > 0$ tending to zero with $eta_n \/ t_n^2 arrow.r 0$, and define

$ w_(n \, i) = \( g_(n \, i) - t_n \)_(+) \, #h(2em) A_(n \, i) = { x in Omega_n : g_(n \, i) \( x \) > t_n } . $

Interior smoothness makes $A_(n,i)$ open. To check the boundary condition, put $w_epsilon=(g_(n,i)-t_n-epsilon)_+$ for $epsilon>0$. Approximate it in $H_0^1(Omega_n)$ by nonnegative compactly supported $psi_m$ (take positive parts of smooth approximants). The minima of $psi_m$ and $w_epsilon$ converge to $w_epsilon$ in $H^1$ and are compactly supported in $A_(n,i)$: on their supports $g_(n,i) gt.eq t_n+epsilon$. Interior mollification and then $epsilon arrow.b 0$ give $w_(n,i) in H_0^1(A_(n,i))$ by continuity of truncation.

By (8.11), the squared mass of $g_(n \, i)$ outside $E_(n \, i)$ and its total negative squared
mass are each at most $eta_n$. Consequently

$ \| A_(n \, i) \\ E_(n \, i) \| lt.eq eta_n \/ t_n^2 = o \( 1 \) \, #h(2em) \| A_(n \, i) \| lt.eq V_d + o \( 1 \) . $

The truncation changes the positive part on $E_(n \, i)$ by at most $t_n$ pointwise, and off
$E_(n \, i)$ the squared mass is small. Hence
$parallel w_(n \, i) - g_(n \, i) parallel_2 = o \( 1 \)$ uniformly. The Sobolev chain rule
gives $parallel nabla w_(n \, i) parallel^2 lt.eq 1 + delta_n$. The classical Faber--Krahn
inequality and the variational principle now imply

$ L_d (frac(omega_d, \| A_(n \, i) \|))^(2 \/ d) lt.eq lambda_1 \( A_(n \, i) \) lt.eq frac(parallel nabla w_(n \, i) parallel^2, parallel w_(n \, i) parallel^2) lt.eq 1 + o \( 1 \) . $

Therefore $\| A_(n \, i) \| arrow.r V_d$ and the scale-invariant Faber--Krahn deficit tends to
zero uniformly. By the quantitative Faber--Krahn theorem \[10\], there exist centers
$z_(n \, i)$ such that

#numbered("8.13")[
$ \| A_(n \, i) triangle.stroked.t B_(r_d) \( z_(n \, i) \) \| = o \( 1 \) $
]

uniformly. More explicitly, the theorem bounds the square of the Fraenkel asymmetry by a
dimension-dependent multiple of the normalized first-eigenvalue deficit; the equal-volume
comparison balls have radii converging uniformly to $r_d$, so replacing them by the latter
radius preserves the $o \( 1 \)$ error. Since $\| A_(n \, i) \\ E_(n \, i) \| = o \( 1 \)$ and
both volumes converge to $V_d$, we also have
$\| A_(n \, i) triangle.stroked.t E_(n \, i) \| = o \( 1 \)$. Thus

#numbered("8.14")[
$ \| E_(n \, i) triangle.stroked.t B_(r_d) \( z_(n \, i) \) \| = o \( 1 \) $
]

uniformly.

The sets $E_(n \, i)$ are disjoint. For any two distinct retained indices, the overlap of their
comparison balls is therefore bounded by twice a uniform $o \( 1 \)$. The intersection volume of
two fixed-radius balls is a continuous function of center distance and strictly positive at
every distance less than $2 r_d$. It follows that the center distances are at least
$2 r_d - o \( 1 \)$ uniformly. Shrink the common radius by a nonnegative amount tending to zero,
obtaining radii $r_n arrow.r r_d$ and pairwise disjoint open balls. If $M_n$ is the number of
retained indices, then $M_n = K_n - o \( K_n \)$ and hence $M_n \/ k_n arrow.r 1$. With $U_n$
the union of the shrunken balls, summation of (8.14) gives $\| U_n \\ Omega_n \| = o \( K_n \)$,
and their total volume is $M_n omega_d r_n^d = V_d K_n + o \( K_n \) = A_n + o \( K_n \)$. Thus
$\| Omega_n triangle.stroked.t U_n \| = o \( K_n \)$, proving (1.9) along the chosen
subsequence.

== 8.4. Strong convergence of the local test functions
<strong-convergence-of-the-local-test-functions>
Let $phi.alt$ be the nonnegative normalized first eigenfunction of $B = B_(r_d) \( 0 \)$
extended by zero. Its eigenvalue is one. We claim that

#numbered("8.15")[
$ parallel g_(n \, i) \( dot.op + z_(n \, i) \) - phi.alt parallel_(H^1 \( bb(R)^d \)) arrow.r 0 $
]

uniformly over the retained indices. Suppose not and choose a sequence of indices along which
the convergence fails. Translate the corresponding functions to put their comparison ball at the
origin. The translated $w_(n \, i)$ are bounded in $H^1 \( bb(R)^d \)$ and have norms tending to
one. By (8.13) their positivity sets outside $B$ have measure tending to zero. Choose any
Sobolev exponent $p > 2$ available from the $H^1 \( bb(R)^d \)$ embedding (for $d > 2$, one may
take $p = 2 d \/ \( d - 2 \)$; for $d = 2$, take $p = 4$). Hölder gives

$ integral_(B^c) \| w_(n \, i) \|^2 lt.eq parallel w_(n \, i) parallel_p^2 \| A_(n \, i) \\ B \|^(1 - 2 \/ p) arrow.r 0 $

after translation. Rellich compactness on a fixed ball containing $B$, plus this exterior mass
estimate, provides a subsequence converging strongly in global $L^2$ and weakly in $H^1$ to a
nonnegative normalized function $w$ supported in $overline(B)$. The zero-extension
characterization for a ball gives $w in H_0^1 \( B \)$. Its gradient energy is at most one by
weak lower semicontinuity, and at least one by the first-eigenvalue variational principle. Thus
$w = phi.alt$ by simplicity and positivity of the ball ground state. Since the upper gradient
energy bounds tend to one, weak convergence and equality of limiting norms imply strong $H^1$
convergence of the translated $w_(n \, i)$.

The translated $g_(n \, i)$ have the same strong $L^2$ limit because their $L^2$ distances from
$w_(n \, i)$ tend to zero. Their energies too have limsup at most one. Every weak $H^1$ limit is
therefore $phi.alt$, and the same norm argument proves strong $H^1$ convergence of the
$g_(n \, i)$. This contradicts the choice of indices, proving uniformity of (8.15).

== 8.5. Lower bound on the full spectral counting measure
<lower-bound-on-the-full-spectral-counting-measure>
Fix $E > 0$ that is not an eigenvalue of $B$ and put $q = N_B \( E \)$. For $q > 0$, choose $q$
functions $psi_j in C_c^oo \( B \)$ whose span has maximal Rayleigh quotient strictly less than
$E$. Such a family is obtained by approximating the first $q$ eigenfunctions in $H_0^1 \( B \)$;
finite-dimensional Gram and energy matrices converge, so their Rayleigh quotients retain a
strict margin below $E$. Because $phi.alt$ is smooth and strictly positive in $B$, each
$psi_j \/ phi.alt$ extends to a smooth compactly supported function $eta_j$ on $bb(R)^d$. Define

$ psi_(n \, i \, j) \( x \) = g_(n \, i) \( x \) eta_j \( x - z_(n \, i) \) . $

These functions belong to $H_0^1 \( Omega_n \)$ by multiplication with smooth compactly
supported functions. By (8.15), their translations converge in $H^1$ to $psi_j$, uniformly over
retained indices. Each block thus has dimension $q$ and maximal Rayleigh quotient below $E$ for
large $n$. The support of every block is contained in a fixed smaller-radius ball centered at
$z_(n \, i)$, because the $eta_j$ have compact supports inside $B$; since $r_n arrow.r r_d$,
these support regions are disjoint. Their direct sum has dimension $M_n q$ and maximal Rayleigh
quotient below $E$, so min--max gives $N_(Omega_n) \( E \) gt.eq M_n q$. When $q = 0$ the same
lower bound is automatic. We obtain

#numbered("8.16")[
$ liminf_n N_(Omega_n) \( E \) \/ k_n gt.eq N_B \( E \) . $
]

The use of the original Sobolev functions rather than the comparison balls alone is essential
here. Removing small-volume sets from a domain can have non-negligible capacity and change its
Dirichlet spectrum.

== 8.6. A uniform upper heat-trace estimate
<a-uniform-upper-heat-trace-estimate>
For a measurable set $U$ of finite volume, a time $t > 0$, and an integer $m gt.eq 1$, set

$ I_m \( U ; t \) = integral_(U^m) product_(ell = 1)^m G_(t \/ m) \( x_ell - x_(ell + 1) \) thin d x_1 dots.h.c d x_m \, #h(2em) x_(m + 1) = x_1 . $

The Brownian bridge representation for the Dirichlet heat semigroup on an open set (with the
Brownian normalization corresponding to $G_t$) gives

#numbered("8.17")[
$ "Tr" \( e^(- t D_Omega) \) lt.eq I_m \( Omega ; t \) . $
]

Indeed, survival throughout the time interval implies membership of the domain at each of the
finitely sampled times. This representation is valid for the Dirichlet form on
$H_0^1 \( Omega \)$, without a smoothness assumption. It may also be obtained by the standard
killed-process construction of the Dirichlet heat kernel. The formula for the discrete event is
simply the product of free transition densities of the bridge, with its normalizing factor
$G_t \( 0 \)$ restored.

A useful estimate, valid for any such measurable sets $U \, V$, is

#numbered("8.18")[
$ \| I_m \( U ; t \) - I_m \( V ; t \) \| lt.eq m G_t \( 0 \) \| U triangle.stroked.t V \| . $
]

Expand the difference of the two products of indicators in a telescoping sum. In each term
restrict one variable to $U triangle.stroked.t V$ and integrate all other variables over
$bb(R)^d$. The free Gaussian convolution law gives $G_t \( 0 \)$ for the remaining integral.
This proves (8.18).

For fixed $m$, (1.9) along the current subsequence and (8.18) imply

#numbered("8.19")[
$ I_m \( Omega_n ; t \) \/ k_n - I_m \( U_n ; t \) \/ k_n arrow.r 0 . $
]

The number of balls may grow, so we need a uniform estimate on the discretely sampled bridges.

Consider radii $r in \[ r_d \/ 2 \, 2 r_d \]$ and locally finite center configurations
$cal(C) subset bb(R)^d$ containing zero and satisfying pairwise separation at least $2 r$. Let
$U \( cal(C) \, r \) = union.big_(c in cal(C)) B_r \( c \)$. For dyadic sampling put

#numbered("8.20")[
$ F_h \( cal(C) \, r \) = G_t \( 0 \) integral_(B_r \( 0 \)) bb(P)_t^(x \, x) { X_(ell t \/ 2^h) in U \( cal(C) \, r \) med upright("for all ") ell = 0 \, dots.h \, 2^h } thin d x . $
]

Here $bb(P)_t^(x \, x)$ is free Brownian bridge law from $x$ to $x$ in time $t$.

These configurations, with the radius, form a compact family in the local topology. Indeed the lower separation bound $r_d$ bounds the number of centers in each fixed ball. A diagonal subsequence of the counting measures has a locally finite limit, still containing zero and satisfying the limiting separation bound.

For fixed $h$, indicators of the unions converge pointwise away from the countably many limiting spheres. Couple bridges by translating a bridge from zero to zero by the starting point $x$. Internal sampling positions have densities, and integration over $x$ handles the endpoints, including the moving initial ball. Dominated convergence on the fixed ball of radius $2r_d$ gives continuity of $F_h$.

Dyadic sampling gives decreasing events. A path passing all these tests stays in the union of the closed balls by continuity and local finiteness. Distinct closures meet only at countably many tangencies. Points are polar for Brownian motion in $d gt.eq 2$ (shrink the inner radius in the annulus hitting formula), and the bridge is locally absolutely continuous with respect to Brownian motion before its endpoint. Almost surely it avoids all tangencies.

At any other first exit from the central ball, a neighborhood meets no other closed ball. By the strong Markov property the outward normal component of the Brownian increment takes positive values arbitrarily soon. The path thus enters the open exterior in that neighborhood, and a dyadic time detects the excursion. Local absolute continuity transfers the argument to the bridge, whose endpoints are interior. Survival in the central ball implies every dyadic test, proving


#numbered("8.21")[
$ F_h \( cal(C) \, r \) arrow.b "Tr" \( e^(- t D_(B_r)) \) . $
]

The limit in (8.21) is continuous in $r$ by scaling and uniform convergence of the ball heat
trace on compact radius intervals. The configuration space is metrizable in the local topology
(equivalently, use vague convergence of the separated counting measures). Compactness,
continuity and monotonicity now give uniform convergence by Dini's theorem.

Now decompose $I_(2^h) \( U_n ; t \)$ by the ball containing its initial point. Each summand is
exactly (8.20) for the corresponding translated center configuration with radius $r_n$. The
uniform convergence and $r_n arrow.r r_d$ imply

$ lim_(h arrow.r oo) limsup_n I_(2^h) \( U_n ; t \) \/ M_n lt.eq "Tr" \( e^(- t D_B) \) . $

Using (8.17), (8.19), and $M_n \/ k_n arrow.r 1$, we obtain

#numbered("8.22")[
$ limsup_n frac("Tr" \( e^(- t D_n) \), k_n) lt.eq "Tr" \( e^(- t D_B) \) quad \( t > 0 \) . $
]

== 8.7. Convergence of the spectral measures
<convergence-of-the-spectral-measures>
The identity

$ "Tr" \( e^(- t D_Omega) \) = t integral_0^oo e^(- t E) N_Omega \( E \) thin d E $

follows by integrating each spectral indicator. Fatou\'s lemma and (8.16), valid off the
countable set of ball eigenvalues, give the opposite heat-trace liminf to (8.22). Hence for
every $t > 0$,

#numbered("8.23")[
$ "Tr" \( e^(- t D_n) \) \/ k_n arrow.r "Tr" \( e^(- t D_B) \) . $
]

By (8.2), the normalized spectral counting measures are locally precompact and their
exponentially weighted tails are uniformly small. Every vaguely convergent subsequence thus has
Laplace transform equal to that of the ball counting measure, by (8.23). Uniqueness of the
Laplace transform for locally finite measures with these exponential moments identifies the
limit. For example, after multiplication by $e^(- t_0 s)$ for a fixed $t_0 > 0$, the resulting
finite measures agree on all functions $e^(- j s)$, $j gt.eq 0$, and their pushforwards under
$s arrow.r.bar e^(- s)$ agree by polynomial approximation on $\[ 0 \, 1 \]$. Thus the original
measures agree. Vague convergence then gives the counting-function limit (1.10) at continuity
points.

Every subsequence has a further subsequence with the counting and heat-trace limits above, so
these limits hold on the full sequence. For (1.9), minimize the error
$\| M \/ k_n - 1 \| + \| r - r_d \| + \| Omega_n triangle.stroked.t U \| \/ A_n$ over disjoint
unions $U$ of $M$ equal balls of radius $r$. Its infimum tends to zero by the same subsequence
criterion. Choosing a union within $1 \/ n$ of the infimum proves the assertion.
$square.stroked.tiny$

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

\[14\] E. B. Davies, #emph[Heat Kernels and Spectral Theory];, Cambridge Tracts in Mathematics
92, Cambridge University Press, 1989.

\[15\] E. H. Lieb and M. Loss, #emph[Analysis];, 2nd ed., Graduate Studies in Mathematics 14,
American Mathematical Society, 2001.

#link("https://arxiv.org/abs/2506.05870v3")[\[16\]] A. de Villeroché, Quantitative stability control of the full spectrum of the Dirichlet
Laplacian by the second eigenvalue, preprint, arXiv:2506.05870v3 (2026).
