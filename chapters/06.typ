#import "@preview/physica:0.9.8": *
#import "../helpers.typ": anticommute, bidir, commute, conjugate, ddp, fd

= Path Integration

#v(0.5em)

Let us go back to the non-relativistic realm and write the Schrodinger equation as
$
  H(P, Q) = 1/(2m) P^2 + V(Q) comma
$
where $P$ and $Q$ are operators satisfying the commutator relation $commute(Q, P) = i$.

Probability amplitude for particle with initial state $(q', t')$ ends up in final state $(q'', t'')$ is written as
$
  braket(q'' comma t'', q' comma t') & = braket(q'', e^(- i H t'') e^(i H t'), q') \
                                     & = braket(q'', e^(-i H (t'' - t')), q') "."
$

Let us divide $T equiv t'' - t'$ into $N+1$ equal pieces $delta t equiv T/(N + 1)$, then the probability amplitude can be written as
$
  braket(q'' comma t'', q' comma t') & = braket(q'', e^(-i H delta t) e^(-i H delta t) dots e^(-i H delta t), q') \
  & = braket(q'', e^(-i H delta t) integral dd(q_N) ketbra(q_N) e^(-i H delta t) dots integral dd(q_1) ketbra(q_1) e^(-i H delta t), q') \
  & = integral product_(j = 1)^(N) dd(q_j) braket(q'', e^(-i H delta t), q_N) braket(q_N, e^(-i H delta t), q_(N - 1)) dots braket(q_1, e^(-i H delta t), q')"."
$

Before further analysis, let us expand the exponential of summation of two non-commuting operators using Campbell-Baker-Hausdorf formula.
$
  exp(A + B) = exp(A) exp(B) exp(- 1/2 [A, B] + ...)"."
$
We then can rewrite the exponential of $(- i H delta t)$ as
$
  exp(- i H delta t) = exp(-i frac(delta t, 2 m) P^2) exp(- i delta t V(Q)) exp(O(delta t^2))"."
$

Let us consider $braket(q_2, e^(-i H delta t), q_1)$ replacing the exponential with the form above.
$
  braket(q_2, e^(-i H delta t), q_1) & = braket(q_2, e^(-i (frac(delta t, 2m, style: "horizontal")) P^2) e^(-i delta t V(Q)), q_1) \
  & = integral dd(p_1) braket(q_2, e^(-i (delta t"/"2 m) P^2) ketbra(p_1) e^(-i delta t V(Q)), q_1) \
  & = integral dd(p_1) e^(-i (delta t"/"2 m) p_1^2) e^(-i delta t V(q_1)) braket(q_2, p_1) braket(p_1, q_1) comma
$
using the fact that
$
  braket(x, p) = 1/sqrt(2 pi hbar) exp(frac(i p x, hbar)) comma
$
then
$
  braket(q_2, e^(-i H delta t), q_1) & = integral dd(p_1)/(2 pi) exp(-i (frac(p_1^2, 2 m) + V(q_1)) delta t) exp(i p_1 (q_2 - q_1)) \
  & = integral dd(p_1)/(2 pi) exp(-i H(p_1, q_1) delta t) exp(i p_1 (q_2 - q_1))
$

If we use Weyl quantization, the $q_1$ on the hamiltonian exponential function would be replaced by $macron(q)_1$. Using
$
  macron(q)_(j) = (q_(j) + q_(j + 1))/2 comma \
  q_(0) = q' comma \
  q_(N + 1) = q'' comma
$
the general case for transition amplitude is then
$
  braket(q'' comma t'', q' comma t') & = integral product_(k = 1)^(N) dd(q_k) product_(j = 0)^(N) frac(dd(p_j), 2 pi) e^(i p_j (q_(j + 1) - q_(j))) e^(-i H(p_(j), macron(q)_(j)) delta t)"."
$
We can define a new parameter
$
  dot(q)_j equiv frac(q_(j + 1) - q_(j), delta t) comma
$
then, substituting it to the transition amplitude
$
  braket(q'' comma t'', q' comma t') & = integral product_(k = 1)^(N) dd(q_k) product_(j = 0)^(N) frac(dd(p_j), 2 pi) e^(i p_j dot(q)_(j) delta t) e^(-i H(p_(j), macron(q)_(j)) delta t) \
  & = integral product_(k = 1)^(N) dd(q_k) product_(j = 0)^(N) frac(dd(p_j), 2 pi) exp(i (p_j dot(q)_(j) - H(p_(j), macron(q)_(j))) delta t) \
  & = integral product_(k = 1)^(N) dd(q_k) product_(j = 0)^(N) frac(dd(p_j), 2 pi) exp(
    i(p_1 dot(q)_1 delta t + p_2 dot(q)_2 delta t + dots +p_N dot(q)_N delta t \
      & quad quad - H(p_1, macron(q)_1) delta t - H(p_2, macron(q)_2) delta t - dots H(p_N, macron(q)_N) delta t)
  ) \
  & = integral product_(k = 1)^(N) dd(q_k) product_(j = 0)^(N) frac(dd(p_j), 2 pi) exp(i integral_(t')^(t'') p(t) dot(q)(t) - H(p(t), q(t))) comma
$
where we have used the definition of definite integral
$
  integral_a^b f(x) dd(x) = lim_(n arrow infinity) sum_(i = 1)^(n) f(x_i) delta x comma quad "where" delta x = frac(b - a, n)"."
$
Define the products of $dd(q)_k$ as $dd(q, d: cal(D))$ and products of $dd(p_j)$ as $dd(p, d: cal(D))$. If the momentum in $H$ is quadratic then, using square completion in the exponential, the integration over $p$ becomes a gaussian integration.
$
  braket(q'' comma t'', q' comma t') & = integral dd(q, d: cal(D)) exp(i integral_(t')^(t'') dd(t) L(dot(q)(t), q(t)))"."
$

Let us examine now $braket(q'' comma t'', Q(t_1), q' comma t')$ by defining $S = integral_(t')^(t'') p dot(q) - H$.
$
  braket(q'' comma t'', Q(t_1), q' comma t') & = integral ddp(q) ddp(p) q(t_1) e^(i S)"."
$
For two operators, say $Q(t_1)$ and $Q(t_2)$, we would need to use the time-ordering operator so that the equation would look like
$
  braket(q'' comma t'', T Q(t_1) Q(t_2), q' comma t') & = integral ddp(q) ddp(p) q(t_1) q(t_2) e^(i S)"."
$

Define functional derivative as
$
  fd(, f(t_1)) f(t_2) = delta(t_1 - t_2)"."
$
Modified hamiltonian/lagrangian:
$
  H(p, q) arrow H(p, q) - f(t) q(t) - h(t) p(t) comma
$
the transition amplitude then can be written as
$
  braket(q'' comma t'', q' comma t')_(f comma h) = integral ddp(p) ddp(q) exp(i integral_(t')^(t'') dd(t) (p dot(q) - H + f q + h p))"."
$
Let us then take functional derivatives on the transition amplitude,
$
  1/i fd(, f(t_1)) braket(q'' comma t'', q' comma t')_(f comma h) & = integral ddp(p) ddp(q) exp(i integral_(t')^(t'') dd(t) (p dot(q) - H + h p)) \
  & quad quad times 1/i fd(, f(t_1)) exp(i integral_(t')^(t'') dd(t) f(t)q(t)) \
  & = integral ddp(p) ddp(q) exp(i integral_(t')^(t'') dd(t) (p dot(q) - H + f q + h p)) \
  & quad quad times integral_(t')^(t'') dd(t) fd(f(t), f(t_1)) q(t) \
  & = integral ddp(p) ddp(q) thick q(t_1) exp(i integral_(t')^(t'') dd(t) (p dot(q) - H + f q + h p)) comma
$
if we take another functional derivative with respect to $f(t_2)$,
$
  1/i fd(, f(t_1)) 1/i fd(, f(t_2)) braket(q'' comma t'', q' comma t')_(f comma h) & = integral ddp(p) ddp(q) thick q(t_1) q(t_2) exp(i integral_(t')^(t'') dd(t) (p dot(q) - H + f q + h p)) comma
$
and if we take derivative with respect to $h(t_1)$ instead,
$
  1/i fd(, h(t_2)) braket(q'' comma t'', q' comma t')_(f comma h) & = integral ddp(p) ddp(q) thick p(t_1) exp(i integral_(t')^(t'') dd(t) (p dot(q) - H + f q + h p))"."
$

Looking back at the path integral formula for operator $Q$ at certain time $t_i$, we can generalize it using the functional derivative convention and set $f$ and $h$ to 0 so that the original hamiltonian returns.
$
  braket(q'' comma t'', T Q(t_1) dots & P(t_n) dots, q' comma t') \
  & = 1/i fd(, f(t_1)) dots 1/i fd(, h(t_n)) dots braket(q'' comma t'', q' comma t')_(f comma h) bar_(f = h = 0)"."
$

If we are interested in another state than the position states,
$
  braket(n, m)_(f, h) & = integral dd(q') dd(q'') braket(n, q'') braket(q'' comma t'', q' comma t')_(f comma h) braket(q', m) \
  & = integral dd(q') dd(q'') psi^(*)_(n)(q'') braket(q'' comma t'', q' comma t')_(f comma h) psi_(m)(q')"."
$

Let's say that $ket(n)$ is the eigenstate of hamiltonian, we can state the $ket(q' comma t')$ in terms of $ket(n)$.
$
  ket(q' comma t') & = exp(i H t') ket(q') \
                   & = sum_(n = 0)^(infinity) exp(i H t') ket(n) braket(n, q') \
                   & = sum_(n = 0)^(infinity) psi^(*)_(n)(q') exp(i E_(n) t') ket(n)"."
$

Suppose that $E_0 = 0$ and hamiltonian is replaced with $(1 - i epsilon.alt) H$ where $epsilon.alt$ satisfies $0 < epsilon.alt << 1$. If we take limit $t' arrow - infinity$, then for $n >= 1$, exponential vanishes leaving only the ground state.
$
      lim_(t' arrow - infinity) ket(q' comma t') & = psi^(*)_(0)(q') ket(0) \
  integral dd(q') chi(q') ket(q' comma infinity) & = [integral dd(q') chi(q') psi^(*)_(0)(q')] ket(0) \
                                                 & = C ket(0) comma
$
where constant $C$ can be absorbed into the normalization for path integral.

Suppose that $H = H_0 + H_1$ where $H_1$ is the perturbing hamiltonian.
$
  braket(0)_(f, h) & = integral ddp(p) ddp(q) exp(i integral_(- infinity)^(infinity) dd(t) (p dot(q) - H_0(p, q) - H_1(p, q) + f q + h p)) "."
$
We can examine the functional derivatives of only the exponential.
$
  F = exp(i integral_(- infinity)^(infinity) dd(t') (p dot(q) - H_0 + f q + h p)) comma
$
so,
$
   1/i fd(F, h(t)) & = {integral_(- infinity)^(infinity) dd(t') delta(t' - t) p(t')} F \
  1/i fd(, h(t)) F & = p(t) F quad arrow.double quad 1/i fd(, h(t)) = p(t) \
  1/i fd(, f(t)) F & = q(t) F quad arrow.double quad 1/i fd(, f(t)) = q(t)"."
$
We then can rewrite perturbed transition amplitude as
$
  braket(0)_(f, h) & = exp(-i integral dd(t) H_(1)(1/i fd(, h(t)), 1/i fd(, f(t)))) \
  & quad times integral ddp(p) ddp(q) exp(i integral_(- infinity)^(infinity) dd(t) (p dot(q) - H_0(p, q) + f q + h p))"."
$

If perturbation hamiltonian only depends on $q$ and unperturbed hamiltonian only depends on $p^2$,
$
  braket(0)_(f) & = exp(-i integral dd(t) L_(1)(1/i fd(, f(t)))) integral ddp(q) exp(i integral_(- infinity)^(infinity) dd(t) (L_(0)(q, dot(q))+ f q)) "."
$

Let us say that we have a classical hamiltonian that depends on both $p$ and $q$ in the form of
$
  H(p, q) = p q^2"."
$
By Weyl quantization,
$
  H(P, Q) & = integral dd(x)/(2 pi) dd(k)/(2 pi) dd(p) dd(q) e^(i x P + i k Q) e^(- i x p - i k q) H(p, q)"."
$
Then by using Campbell-Baker-Hausdorf formula, we can expand the exponential prefactor containing operators $P$ and $Q$
$
  exp(i x P + i k Q) & = exp(i x P) exp(i k Q) exp(-1/2 commute(i x P, i k Q)) \
                     & = exp(i x P) exp(i k Q) exp(frac(x k, 2) commute(P, Q)) \
                     & = exp(i x P) exp(i k Q) exp(- frac(i x k, 2)) "."
$
Going back to Weyl integral,
$
  H(P, Q) & = integral dd(x)/(2 pi) dd(k)/(2 pi) dd(p) dd(q) e^(i x P) e^(i k Q) e^(- frac(i x k, 2)) e^(- i x p - i k q) (p q^2) \
  & = integral dd(k)/(2 pi) dd(p) dd(q) {dd(x)/(2 pi) e^(i x (P - k/2 - p))} e^(i k (Q - q)) (p q^2) \
  & = integral dd(k)/(2 pi) dd(p) dd(q) delta((P - k/2) - p) e^(i k (Q - q)) (p q^2) \
  & = integral dd(k)/(2 pi) dd(q) e^(i k (Q - q)) ((P - k/2) q^2) \
  & = integral dd(k)/(2 pi) dd(q) e^(i k (Q - q)) (P q^2) - integral dd(k)/(2 pi) dd(q) e^(i k (Q - q)) (k/2 q^2) \
  & = integral dd(q) delta(Q - q) (P q^2) - integral dd(q) frac(q^2, 2) integral dd(k)/(2 pi) k e^(i k (Q - q)) \
  & = P Q^2 - i integral dd(q) q^2/2 delta'(Q - q) \
  & = P Q^2 + i Q \
  & = P Q^2 + (frac(Q^2 P, 2) - frac(P Q^2, 2)) \
  & = 1/2 (P Q^2 + Q^2 P)"."
$
