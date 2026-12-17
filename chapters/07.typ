#import "@preview/physica:0.9.8": *
#import "../helpers.typ": anticommute, bidir, commute, conjugate, ddp, fd

= Path Integration Case: Harmonic Oscillator

#v(0.5em)

Hamiltonian for harmonic oscillator:
$
  H(P, Q) = frac(P^2, 2 m) + 1/2 m omega^2 Q^2"."
$
Multiplying H with a factor of $(1 - i epsilon)$ results in
$
  (1 - i epsilon) H & = 1/2 frac(1 - i epsilon, m) P^2 + 1/2 (1 - i epsilon) m omega^2 Q^2 \
                    & = 1/2 (frac(1, (1 + i epsilon) m) + O(epsilon^2)) P^2 + 1/2 [(1 - i epsilon) m omega^2] Q^2 \
                    & approx 1/2 frac(P^2, (1 + i epsilon) m) + 1/2 [(1 - i epsilon) m omega^2] Q^2"."
$

The lagrangian from the classical form of the hamiltonian is
$
  L(q, dot(q)) & = p dot(q) - H(p, q) \
               & = m dot(q)^2 - (m dot(q))^2/(2 m) - 1/2 m omega^2 q^2 \
               & = 1/2 m dot(q)^2 - 1/2 m omega^2 q^2"."
$
If $m$ and $m omega^2$ is transformed as before,
$
  L(q, dot(q)) & = 1/2 (1 + i epsilon) m dot(q)^2 - 1/2 (1 - i epsilon) m omega^2 q^2"."
$

To simplify notation, let $m = 1$ from now on.

$
  braket(0)_(f) & = integral ddp(q) exp(i integral_(-infinity)^(infinity) dd(t) (L(q, dot(q)) + f q)) \
  & = integral ddp(q) exp(i integral_(-infinity)^(infinity) dd(t) [1/2 (1 + i epsilon) dot(q)^2 - 1/2 (1 - i epsilon) omega^2 q^2 + f q])"."
$

Define some Fourier variables:
$
  tilde(q)(E) = integral_(- infinity)^(infinity) dd(t) e^(i E t) q(t) quad "and" quad q(t) = integral_(- infinity)^(infinity) frac(dd(E), 2 pi) e^(-i E t) tilde(q)(E)"."
$

Then,
$
  1/2 (1 + i epsilon) dot(q) dot(q) - 1/2 (1 - i epsilon) omega^2 q q + f q & = 1/2 integral frac(d E, 2 pi) frac(d E', 2 pi) e^(- i (E + E') t) \ & quad times [(-(1 + i epsilon) E E' - (1 - i epsilon) omega^2) tilde(q)(E) tilde(q)(E') \ & quad quad + tilde(f)(E) tilde(q)(E') + tilde(f)(E') tilde(q)(E)]"."
$

If we integrate it through time, we would get a Dirac delta function fron the exponential
$
  integral dd(t) exp(-i (E + E') t) & = 2 pi delta(E + E')"."
$

Then action $S$ can be integrated through $E'$ and be written as
$
  S & = 1/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) [((1 + i epsilon) E^2 - (1 - i epsilon) omega^2) tilde(q)(E) tilde(q)(- E) + tilde(f)(E) tilde(q)(-E) + \ & quad quad tilde(f)(-E) tilde(q)(E)] \
  & = 1/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) [(E^2 - omega^2 + i (E^2 + omega^2) epsilon) tilde(q)(E) tilde(q)(- E) + tilde(f)(E) tilde(q)(-E) + \ & quad quad tilde(f)(-E) tilde(q)(E)] \
  & = 1/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) [(E^2 - omega^2 + i epsilon) tilde(q)(E) tilde(q)(- E) + tilde(f)(E) tilde(q)(-E) + tilde(f)(-E) tilde(q)(E)]
$

Define a new parameter:
$
  tilde(x)(E) = tilde(q)(E) + frac(tilde(f)(E), E^2 - omega^2 + i epsilon) comma
$
then,
$
  arrow.double tilde(q)(E) tilde(q)(- E) & = (tilde(x)(E) - frac(tilde(f)(E), E^2 - omega^2 + i epsilon)) (tilde(x)(-E) - frac(tilde(f)(-E), E^2 - omega^2 + i epsilon)) \
  & = tilde(x)(E) tilde(x)(-E) - frac(tilde(x)(E) tilde(f)(-E), E^2 - omega^2 + i epsilon) - frac(tilde(x)(-E) tilde(f)(E), E^2 - omega^2 + i epsilon) + frac(tilde(f)(E) tilde(f)(-E), (E^2 - omega^2 + i epsilon)^2) comma \
  arrow.double tilde(f)(E) tilde(q)(-E) & = tilde(f)(E) tilde(x)(-E) - frac(tilde(f)(E) tilde(f)(-E), E^2 - omega^2 + i epsilon) comma \
  arrow.double tilde(f)(-E) tilde(q)(E) & = tilde(f)(-E) tilde(x)(E) - frac(tilde(f)(E) tilde(f)(-E), E^2 - omega^2 + i epsilon)"."
$

The action integrand then becomes
$
  S & = 1/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) (tilde(x)(E) (E^2 - omega^2 + i epsilon) tilde(x)(-E) - frac(tilde(f)(E) tilde(f)(-E), E^2 - omega^2 + i epsilon)) "."
$

The transition amplitude now can be written in the form of
$
  braket(0)_(f) & = exp(- i/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) frac(tilde(f)(E) tilde(f)(-E), E^2 - omega^2 + i epsilon)) \
  & quad quad times integral ddp(x) exp(i/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) tilde(x)(E) (E^2 - omega^2 + i epsilon) tilde(x)(-E))"."
$

Apply boundary conditions where there is no external force
$
  f = 0 quad arrow.double quad braket(0) = 1 \
  "then" quad integral ddp(x) exp(i/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) tilde(x)(E) (E^2 - omega^2 + i epsilon) tilde(x)(-E)) = 1"."
$

The remaining term in the amplitude is
$
  braket(0)_(f) & = exp(- i/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) frac(tilde(f)(E) tilde(f)(-E), E^2 - omega^2 + i epsilon)) \
  & = exp(- i/2 integral_(- infinity)^(infinity) frac(dd(E), 2 pi) frac({integral dd(t') exp(i E t') f(t')} { integral dd(t) exp(-i E t) f(t)}, E^2 - omega^2 + i epsilon)) \
  & = exp(- i/2 integral_(- infinity)^(infinity) dd(t) dd(t') frac(dd(E), 2 pi) frac(e^(-i E (t - t')), E^2 - omega^2 + i epsilon) f(t') f(t)) \
  & = exp(- i/2 integral_(- infinity)^(infinity) dd(t) dd(t') f(t') G(t, t') f(t))"."
$

We can solve $G(t,t')$ integral directly by using residue theorem.
$
  integral.cont_(C) f(z) dd(z) = i 2 pi sum "of all residues inside" C"."
$

First, we separate the quadratic denominator.
$
  G(t, t') & = integral_(- infinity)^(infinity) frac(dd(E), 2 pi) frac(e^(-i E (t - t')), E^2 - omega^2 + i epsilon) \
  & = integral_(- infinity)^(infinity) frac(dd(E), 2 pi) frac(e^(-i E (t - t')), (E - macron(omega)) (E + macron(omega))) comma
$
where
$
  macron(omega) & equiv sqrt(omega^2 - i epsilon) \
                & = omega sqrt(1 - i frac(epsilon, omega^2)) \
                & = omega (1 - i frac(epsilon, 2 omega^2) + O(epsilon^2)) \
                & approx omega - i eta"."
$

Now, we obtained that there are two poles in this integral,
$
  E = omega - i eta "(right-lower half)" comma \
  E = - omega + i eta "(left-upper half)."
$

Here, we are using a semi circular path for the integration, so
$
  integral.cont_(C) frac(e^(-i b z), (z - a)(z + a)) dd(z) & = integral_(- rho)^(rho) frac(e^(-i b x), (x - a)(x + a)) dd(x) + integral_(C') frac(e^(-i b z), (z - a) (z + a)) dd(z) \
  & = integral_(- rho)^(rho) frac(e^(-i b x), (x - a)(x + a)) dd(x) + integral_(C') e^(-i b z) frac(dd(z), z^2 + a^2) \
$
where $a$ is some complex number $a_1 - i a_2$, $z$ is $rho e^(i theta)$, and $C'$ is the path for semicircular arc. To make sure that the second term integral is $0$ when we take the limit of $rho arrow infinity$, we examine both parts of the integrand.
$
  frac(dd(z), z^2 + a^2) & = frac(i rho exp(i theta) dd(theta), rho^2(exp(i 2 theta) + frac(a^2, rho^2, style: "horizontal"))) \
  & = frac(i, rho) frac(e^(i theta) dd(theta), e^(i 2 theta) + frac(a^2, rho^2, style: "horizontal")) comma \
$
this part will be $0$ when the limit is taken. For the exponential part, we can expand $z$ in terms of $x$ and $y$ and then find the absolute value of it.
$
  abs(e^(-i b z))^2 & = e^(-i b x + b y) e^(i b x + b y) \
                    & = e^(2 b y) \
     abs(e^(i b z)) & = e^(b y) comma
$
for the exponential of $y$ to vanish when $rho$ is taken to $infinity$, $b y$ must be negative. If we take $C'$ as the upper arc for the semicircle path, that means $y$ is then positive and $b$ must be *negative* in order for the exponential to be negative. On the other hand, if $C'$ is the lower arc, $y$ is then negative, and $b$ must be *positive*. In another words, there are two cases of $b$,
$
  integral_(- infinity)^(infinity) frac(e^(-i b x), (x - a)(x + a)) dd(x) & = cases(
                                                                              i 2 pi R(-a) & "where" b < 0,
                                                                              - i 2 pi R(a) & "where" b >= 0
                                                                            ) \
                                                                          & = cases(
                                                                              - i pi frac(exp(+ i b a), a) & "where" b < 0,
                                                                              - i pi frac(exp(- i b a), a) & "where" b >= 0
                                                                            ) \
                                                                          & = - frac(i pi, a) exp(- i abs(b) a)"."
$

Applying the result to our Green's function,
$
  G(t, t') & = frac(1, 2 pi) integral_(- infinity)^(infinity) dd(E) frac(e^(-i E (t - t')), (E - (omega - i eta)) (E + (omega - i eta))) \
  & = - frac(i, 2 (omega - i eta)) exp(- i (omega - i eta) abs(t - t')) \
  & approx - frac(i, 2 omega) exp(- i omega abs(t - t')) comma
$
or, adopting the Green's function definition from the book (times $- 1$),
$
  G(t, t') = frac(i, 2 omega) exp(- i omega abs(t - t'))"."
$

Let us now examine
$
  braket(0, T Q(t_1) Q(t_2), 0) & = lr(1/i fd(, f(t_1)) 1/i fd(, f(t_2)) braket(0)_(f) |)_(f = 0)"."
$

Functional derivatives working on the transition amplitude would result in
$
  1/i fd(, f(t_n)) braket(0)_(f) & = 1/i fd(, f(t_n)) exp(frac(i, 2) integral_(- infinity)^(infinity) dd(t) dd(t') f(t) G(t, t') f(t')) \
  & = 1/i fd(, f(t_n)) [frac(i, 2) integral_(- infinity)^(infinity) dd(t) dd(t') f(t) G(t, t') f(t')] exp(dots) \
  & = {1/2 integral dd(t) dd(t') [fd(f(t), f(t_n)) G(t, t') f(t') + f(t) G(t, t') fd(f(t'), f(t_n))]} exp(dots) \
  & = [integral_(- infinity)^(infinity) dd(t') G(t_2, t') f(t')] braket(0, 0)_(f) comma
$
then,
$
  braket(0, T Q(t_1) Q(t_2), 0) & = lr(1/i fd(, f(t_1)) integral_(- infinity)^(infinity) dd(t') G(t_2, t') f(t') braket(0, 0)_(f) |)_(f = 0) \
  & = lr( 1/i [integral_(- infinity)^(infinity) dd(t') G(t_2, t') fd(f(t'), f(t_1))] braket(0)_f |)_(f = 0) \
  & = 1/i G(t_2, t_1)"."
$

We can generalize that if the number of $Q$ operator is odd, the result would be 0. If the number of $Q$ operator is even, it would result in a combination of Green's function.

$
  braket(0, T Q(t_1) dots Q(2n)) & = 1/(i^n) sum_("pair") G(t_1, t_2) dots G(t_(2n - 1), t_(2n))
$
