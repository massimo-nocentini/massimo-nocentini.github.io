---
title: "Canonical Transformations"
linkTitle: "Canonical Transformations"
weight: 500
label: "ch:sicm-5"
---

{{< epigraph footer="Cornelius Lanczos, *The Variational Principles of Mechanics* [[29](/book/sicm/references/#bib_29)], p. 229" >}}
We have done considerable mountain climbing. Now we are in the rarefied atmosphere of theories of excessive beauty and we are nearing a high plateau on which geometry, optics, mechanics, and wave mechanics meet on common ground. Only concentrated thinking, and a considerable amount of re–creation, will reveal the beauty of our subject in which the last word has not been spoken.
{{< /epigraph >}}

{{< newthought "One way to simplify" />}} the analysis of a problem is to express it in a form in which the solution has a simple representation. However, it may not be easy to formulate the problem in such a way initially. It is often useful to start by formulating the problem in one way, and then transform it. For example, the formulation of the problem of the motion of a number of gravitating bodies is simple in rectangular coordinates, but it is easier to understand aspects of the motion in terms of orbital elements, such as the semimajor axes, eccentricities, and inclinations of the orbits. The semimajor axis and eccentricity of an orbit depend on both the configuration and the velocity of the body. Such transformations are more general than those that express changes in configuration coordinates. Here we investigate transformations of phase-space coordinates that involve both the generalized coordinates and the generalized momenta.

Suppose we have two different Hamiltonian systems, and suppose the trajectories of the two systems are in one-to-one correspondence. In this case both Hamiltonian systems can be mathematical models of the same physical system. Some questions about the physical system may be easier to answer by reference to one model and others may be easier to answer in the other model. For example, it may be easier to formulate the physical system in one model and to discover a conserved quantity in the other. Canonical transformations are maps between Hamiltonian systems that preserve the dynamics.

A *canonical transformation* is a phase-space coordinate transformation and an associated transformation of the Hamiltonian such that the dynamics given by Hamilton’s equations in the two representations describe the same evolution of the system.

## 5.1 Point Transformations {#h1-29}

A *point transformation* is a canonical transformation that extends a possibly time-dependent transformation of the configuration coordinates to a phase-space transformation. For example, one might want to reexpress motion in terms of polar coordinates, given a description in terms of rectangular coordinates. In order to extend a transformation of the configuration coordinates to a phase-space transformation we must specify how the momenta and Hamiltonian are transformed.

We have already seen how coordinate transformations can be carried out in the Lagrangian formulation (see [section 1.6.1](/book/sicm/01-lagrangian-mechanics/#h3_1-6-1)). In that case, we found that if the Lagrangian transforms by composition with the coordinate transformation, then the Lagrange equations are equivalent.

Lagrangians that differ by the addition of a total time derivative have the same Lagrange equations, but may have different momenta conjugate to the generalized coordinates. So there is more than one way to make a canonical extension of a coordinate transformation.

Here, we find the particular canonical extension of a coordinate transformation for which the Lagrangians transform by composition with the transformation, with no extra total time derivative terms added to the Lagrangian.

Let *L* be a Lagrangian for a system. Consider the coordinate transformation *q* = *F* (*t*, *q*′). The velocities transform by

$$
v=\partial_{0}F(t,q')+\partial_{1}F(t,q')v'. \tag{5.1} \label{disp_5.1}
$$

We obtain a Lagrangian *L*′ in the transformed coordinates by composition of *L* with the coordinate transformation. We require that *L*′(*t*, *q*′, *v*′) = *L*(*t*, *q*, *v*), so:

$$
\begin{aligned}
L'(t,q',v')=L(t,F(t,q'),\partial_{0}F(t,q')+\partial_{1}F(t,q')v'). & (5.2)
\end{aligned} \label{disp_5.2}
$$

The momentum conjugate to *q*′ is

$$
\begin{aligned}
p' & =\partial_{2}L'(t,q',v') \\
 & =\partial_{2}L(t,F(t,q'),\partial_{0}F(t,q')+\partial_{1}F(t,q')v')\partial_{1}F(t,q') \\
 & =p\partial_{1}F(t,q'),
\end{aligned} \tag{5.3} \label{disp_5.3}
$$

where we have used

$$
\begin{aligned}
p & =\partial_{2}L(t,q,v) \\
 & =\partial_{2}L(t,F(t,q'),\partial_{0}F(t,q')+\partial_{1}F(t,q')v').
\end{aligned} \tag{5.4} \label{disp_5.4}
$$

So, from equation ([5.3](/book/sicm/05-canonical-transformations/#disp_5-3)),{{< sidenote label="endnote_1" >}}Solving for *p* in terms of *p*′ involves multiplying equation ([5.3](/book/sicm/05-canonical-transformations/#disp_5-3)) on the right by (∂$_{1}$*F*(*t*, *q*′))$^{-1}$. This inverse is the structure that when multiplying ∂$_{1}$*F*(*t*, *q*′) on the right gives an identity structure. Structures representing linear transformations may be represented in terms of matrices. In this case, the matrix representation of the inverse structure is the inverse of the matrix representing the given structure.{{< /sidenote >}}

$$
p=p'{(\partial_{1}F(t,q'))}^{-1}. \tag{5.5} \label{disp_5.5}
$$

We can collect these results to define a canonical phase-space transformation *C*$_{H}$:{{< sidenote label="endnote_2" >}}In chapter 1 the transformation *C* takes a local tuple in one coordinate system and gives a local tuple in another coordinate system. In this chapter *C*$_{H}$ is a phase-space transformation.{{< /sidenote >}}

$$
\begin{aligned}
(t,q,p) & =C_{\text{H}}(t,q',p') \\
 & =(t,F(t,q'),p'{(\partial_{1}F(t,q'))}^{-1}).
\end{aligned} \tag{5.6} \label{disp_5.6}
$$

The Hamiltonian is obtained by the Legendre transform

$$
\begin{aligned}
& H'(t,q',p') \\
& \,\,\,\,\,\,\,=p'v'-L'(t,q',v') \\
& \,\,\,\,\,\,\,=(p\partial_{1}F(t,q'))((\partial_{1}F{(t,q')}^{-1}(v-\partial_{0}F(t,q'))))-L(t,q,v) \\
& \,\,\,\,\,\,\,=pv-L(t,q,v)-p\partial_{0}F(t,q') \\
& \,\,\,\,\,\,\,=H(t,q,p)-p\partial_{0}F(t,q'),
\end{aligned} \tag{5.7} \label{disp_5.7}
$$

using relations ([5.1](/book/sicm/05-canonical-transformations/#disp_5-1)) and ([5.3](/book/sicm/05-canonical-transformations/#disp_5-3)) in the second step. Fully expressed in terms of the transformed coordinates and momenta, the transformed Hamiltonian is

$$
\begin{aligned}
H'(t,q',p')= & H(t,F(t,q'),p'{(\partial_{1}F(t,q'))}^{-1}) \\
 & -(p'{(\partial_{1}F(t,q'))}^{-1})\partial_{0}F(t,q').
\end{aligned} \tag{5.8} \label{disp_5.8}
$$

The Hamiltonians *H*′ and *H* are equivalent because *L* and *L*′ have the same value for a given dynamical state and so have the same paths of stationary action. In general *H* and *H*′ do not have the same values for a given dynamical state, but differ by a term that depends on the coordinate transformation.

For time-independent transformations, ∂$_{0}$*F* = 0, there are a number of simplifications. The relationship of the velocities ([5.1](/book/sicm/05-canonical-transformations/#disp_5-1)) becomes

$$
v=\partial_{1}F(t,q')v'. \tag{5.9} \label{disp_5.9}
$$

Comparing this to the relation ([5.5](/book/sicm/05-canonical-transformations/#disp_5-5)) between the momenta, we see that in this case the momenta transform “oppositely” to the velocities{{< sidenote label="endnote_3" >}}The velocities and the momenta are dual geometric objects with respect to time-independent point transformations. The velocities are coordinates of a vector field on the configuration manifold, and the momenta are coordinates of a covector field on the configuration manifold. The invariance of the inner product *pv* under time-independent point transformations provides a motivation for our use of superscripts for velocity components and subscripts for momentum components.{{< /sidenote >}}

$$
pv=p'{(\partial_{1}F(t,q'))}^{-1}\partial_{1}F(t,q')v'=p'v', \tag{5.10} \label{disp_5.10}
$$

so the product of the momenta and the velocities is not changed by the transformation. This, combined with the fact that by construction *L*(*t*, *q*, *v*) = *L*′(*t*, *q*′, *v*′), shows that

$$
\begin{aligned}
H(t,q,p) & =pv-L(t,q,v) \\
 & =p'v'-L'(t,q',v') \\
 & =H'(t,q',p').
\end{aligned} \tag{5.11} \label{disp_5.11}
$$

For time-independent coordinate transformations the Hamiltonian transforms by composition with the associated phase-space transformation. We can also see this from the general relationship ([5.7](/book/sicm/05-canonical-transformations/#disp_5-7)) between the Hamiltonians.

### Implementing point transformations

The procedure `F->CH` takes a procedure `F` implementing a transformation of configuration coordinates and returns a procedure implementing a transformation of phase-space coordinates:{{< sidenote label="endnote_4" >}}The procedure `solve-linear-right` multiplies its first argument by the inverse of its second argument on the right. So, if *u* = *vM* then *v* = *uM*$^{-1}$; `(solve-linear-right u M)` produces `v`.{{< /sidenote >}}

```scheme
(define ((F->CH F) state)
  (up (time state)
    (F state)
    (solve-linear-right  (momentum state)
                         (((partial 1) F) state))))
```

Consider a particle moving in a central field. In rectangular coordinates a Hamiltonian is

```scheme
(define ((H-central m V) state)
  (let ((x (coordinate state))
        (p (momentum state)))
    (+ (/ (square p) (* 2 m))
        (V (sqrt (square x))))))
```

Let’s look at this Hamiltonian in polar coordinates. The phase-space transformation is obtained by applying `F->CH` to the procedure `p->r` that takes a time and a polar tuple and returns a tuple of rectangular coordinates (see [section 1.6.1](/book/sicm/01-lagrangian-mechanics/#h3_1-6-1)). The transformation is time independent so the Hamiltonian transforms by composition. In polar coordinates the Hamiltonian is

```scheme
(show-expression
((compose  (H-central ’m (literal-function ’V))
           (F->CH p->r))
    (up ’t (up ’r ’phi) (down ’p_r ’p_phi))))
```

$$
V(r)+\frac{\frac{1}{2}p_{r}^{2}}{m}+\frac{\frac{1}{2}p_{\varphi}^{2}}{mr^{2}}
$$

There are three terms. There is the potential energy, which depends on the radius, there is the kinetic energy due to radial motion, and there is the kinetic energy due to tangential motion. As expected, the angle *φ* does not appear and thus the angular momentum is a conserved quantity. By going to polar coordinates we have decoupled one of the two degrees of freedom in the problem.

If the transformation is time varying the Hamiltonian must be adjusted by adding a correction to the composition of the Hamiltonian and the transformation (see equation [5.8](/book/sicm/05-canonical-transformations/#disp_5-8)):

$$
H'=H\circ C_{\text{H}}+K \tag{5.12} \label{disp_5.12}
$$

The correction is computed by

```scheme
(define ((F->K F) state)
(- (* (solve-linear-right  (momentum state)
                           (((partial 1) F) state))
        (((partial 0) F) state))))
```

For example, consider a transformation to coordinates translating with velocity *v*:

```scheme
  (define ((translating v) state)
    (+ (coordinates state) (* v (time state))))
```

We compute the additive adjustment required for the Hamiltonian:

```scheme
((F->K (translating (up ’v^x ’v^y ’v^z)))
  (up ’t (up ’x ’y ’z) (down ’p_x ’p_y ’p_z)))
(+ (* -1 p_x v^x) (* -1 p_y v^y) (* -1 p_z v^z))
```

Notice that this is the negation of the inner product of the momentum and the velocity of the coordinate system.

Let’s see how a simple free-particle Hamiltonian is transformed:

```scheme
(define ((H-free m) s)
  (/ (square (momentum s)) (* 2 m)))
```

The transformed Hamiltonian is:

```scheme
(define H-prime
(+ (compose  (H-free ’m)
             (F->CH (translating (up ’v^x ’v^y ’v^z))))
    (F->K (translating (up ’v^x ’v^y ’v^z)))))
```

```scheme
(H-prime
  (up ’t
      (up ’xprime ’yprime ’zprime)
      (down ’pprime_x ’pprime_y ’pprime_z)))
(+ (* -1 pprime_x v^x)
    (* -1 pprime_y v^y)
    (* -1 pprime_z v^z)
    (/ (* 1/2 (expt pprime_x 2)) m)
    (/ (* 1/2 (expt pprime_y 2)) m)
    (/ (* 1/2 (expt pprime_z 2)) m))
```

#### Exercise 5.1: Galilean invariance {#Exe_5-1}

Is this result what you expected? Let’s investigate.

Recall that in [exercise 1.29](/book/sicm/01-lagrangian-mechanics/#Exe_1-29) we showed that if the kinetic energy is $\frac{1}{2}mv^{2}$ then the translation to a uniformly moving coordinate system introduces extra terms that can be identified as a total time derivative. Since these terms do not affect the Lagrange equations, we can take the kinetic energy in the transformed coordinates to also be $\frac{1}{2}m{(v')}^{2}$.

Let *C*$_{H}$ be the phase space extension of the translation transformation, and *C* be the local tuple extension. The transformed Hamiltonian is *H*′ = *H* ∘ *C*$_{H}$ + *K*; the transformed Lagrangian is *L*′ = *L* ∘ *C*.

**a.** Derive the relationship between *p* and *p*′ both from *C*$_{H}$ and from the Lagrangians. Are they the same? Derive the relationship between *v* and *v*′ by taking the derivative of the Hamiltonians with respect to the momenta (Hamilton’s equation). Show that the Legendre transform of *L*′ gives the same *H*′.

**b.** We have shown that *L* and *L*′ differ by a total time derivative. So for any uniformly moving coordinate system we can write the Lagrangian as $\frac{1}{2}mv^{2}$. Similarly, we would expect to always be able to write the Hamiltonian as *p*$^{2}$/(2*m*). Show that this differs from *H*′ by a total time derivative in the corresponding Lagrangians.

#### Exercise 5.2: Rotations {#Exe_5-2}

Let *q* and *q*′ be rectangular coordinates that are related by a rotation *R*: *q* = *Rq*′. The Lagrangian for the system is $L(t,q,v)=\frac{1}{2}mv^{2}-V(q)$. Find the corresponding phase-space transformation *C*$_{H}$. Compare the transformation equations for the rectangular components of the momenta to those for the rectangular components of the velocities. Are you surprised, considering equation ([5.10](/book/sicm/05-canonical-transformations/#disp_5-10))?

## 5.2 General Canonical Transformations {#h1-29a}

Although we have shown how to extend any coordinate transformation of the configuration space to a canonical transformation, there are other ways to construct canonical transformations. How do we know if we have a canonical transformation? To test if a transformation is canonical we may use the fact that if the transformation is canonical, then Hamilton’s equations of motion for the transformed system and the original system will be equivalent.

Consider a Hamiltonian *H* and a phase-space transformation *C*$_{H}$. Let *D$_{s}$* be the function that takes a Hamiltonian and gives the Hamiltonian state-space derivative:{{< sidenote label="endnote_5" >}}*D$_{s}$* is not a derivative operator. It is not linear because the time component is a nonzero constant.{{< /sidenote >}}

$$
D_{s}H(t,q,p)=(1,\partial_{2}H(t,q,p),-\partial_{1}H(t,q,p)). \tag{5.13} \label{disp_5.13}
$$

Hamilton’s equations are

$$
D\sigma =D_{s}H\circ \sigma, \tag{5.14} \label{disp_5.14}
$$

for any realizable phase-space path *σ*.

The transformation *C*$_{H}$ transforms the phase-space path *σ*′ (*t*) = (*t*, *q*′ (*t*), *p*′ (*t*)) into *σ*(*t*) = (*t*, *q*(*t*), *p*(*t*)):

$$
\sigma =C_{\text{H}}\circ \sigma '. \tag{5.15} \label{disp_5.15}
$$

The rates of change of the phase-space coordinates are transformed by the derivative of the transformation

$$
D\sigma =D(C_{\text{H}}\circ \sigma ')=(DC_{\text{H}}\circ \sigma ')D\sigma '. \tag{5.16} \label{disp_5.16}
$$

The transformation is canonical if the equations of motion obtained from the new Hamiltonian are the same as those that could be obtained by transforming the equations of motion derived from the original Hamiltonian to the new coordinates:

$$
D\sigma =(DC_{\text{H}}\circ \sigma ')D\sigma '=(DC_{\text{H}}\circ \sigma ')(D_{s}H'\circ \sigma '). \tag{5.17} \label{disp_5.17}
$$

Using equation ([5.14](/book/sicm/05-canonical-transformations/#disp_5-14)), we see that

$$
D_{s}H\circ \sigma =(DC_{\text{H}}\circ \sigma ')(D_{s}H'\circ \sigma '). \tag{5.18} \label{disp_5.18}
$$

{{< fig src="images/sicm/Art_P907.jpg" label="fig:Fig_5-1" alt="Figure 5.1 A canonical transformation C H relates the descriptions of a dynamical system in two phase-space coordinate systems. The transformation shows how Hamilton’s equations in one coordinate system may be derived from Hamilton’s equati" short="A canonical transformation C H relates the descriptions of a dynamical system in two phase-spac" >}}A canonical transformation *C*$_{H}$ relates the descriptions of a dynamical system in two phase-space coordinate systems. The transformation shows how Hamilton’s equations in one coordinate system may be derived from Hamilton’s equations in the other coordinate system.{{< /fig >}}

With *σ* = *C*$_{H}$ ∘ *σ*′, we find

$$
D_{s}H\circ C_{\text{H}}\circ \sigma '=(DC_{\text{H}}\circ \sigma ')(D_{s}H'\circ \sigma '). \tag{5.19} \label{disp_5.19}
$$

This condition must hold for any realizable phase-space path *σ*′. Certainly this is true if the following condition holds for every phase-space point:{{< sidenote label="endnote_6" >}}Sometimes we use a center dot to indicate multiplication, to avoid the ambiguity of the use of juxtaposition to indicate both multiplication and function application. This is not to be interpreted as a vector dot product.{{< /sidenote >}}

$$
D_{s}H\circ C_{\text{H}}=DC_{\text{H}}\cdot D_{s}H'. \tag{5.20} \label{disp_5.20}
$$

Any transformation that satisfies equation ([5.20](/book/sicm/05-canonical-transformations/#disp_5-20)) is a canonical transformation among phase-space representations of a dynamical system. In one phase-space representation the system’s dynamics is characterized by the Hamiltonian *H*′ and in the other by *H*. The idea behind this equation is illustrated in [figure 5.1](/book/sicm/05-canonical-transformations/#fig-fig_5-1).

We can formalize this test as a program:

```scheme
(define (canonical? C H Hprime)
  (- (compose (Hamiltonian->state-derivative H) C)
     (* (D C) (Hamiltonian->state-derivative Hprime))))
```

where `Hamiltonian->state-derivative`, which was introduced in chapter 3, implements *D$_{s}$*. The transformation is canonical if these residuals are zero.

For time-independent point transformations an appropriate Hamiltonian can be formed by composition with the corresponding phase-space transformation. For more general canonical transformations, we will see that if a transformation is independent of time, a suitable Hamiltonian for the transformed system can be obtained by composing the Hamiltonian with the phase-space transformation. In this case we obtain a more specific formula:

$$
D_{s}H\circ C_{\text{H}}=DC_{\text{H}}\cdot D_{s}(H\circ C_{\text{H}}). \tag{5.21} \label{disp_5.21}
$$

### Polar-canonical transformation

The analysis of the harmonic oscillator illustrates the use of a general canonical transformation in the solution of a problem. The harmonic oscillator is a mathematical model of a simple spring-mass system. A Hamiltonian for a spring-mass system with mass *m* and spring constant *k* is

$$
H(t,x,p_{x})=\frac{p_{x}^{2}}{2m}+\frac{1}{2}kx^{2}. \tag{5.22} \label{disp_5.22}
$$

Hamilton’s equations of motion are

$$
\begin{aligned}
& Dx=p_{x}/m \\
& Dp_{x}=-kx,
\end{aligned} \tag{5.23} \label{disp_5.23}
$$

giving the second-order system

$$
mD^{2}x+kx=0. \tag{5.24} \label{disp_5.24}
$$

The solution is

$$
x(t)=A\,\sin (\omega t+\varphi), \tag{5.25} \label{disp_5.25}
$$

where

$$
\omega =\sqrt{k/m} \tag{5.26} \label{disp_5.26}
$$

and where *A* and *φ* are determined by initial conditions.

We use the polar-canonical transformation:

$$
(t,x,p_{x})=C_{\alpha}(t,\theta,I) \tag{5.27} \label{disp_5.27}
$$

where

$$
x=\sqrt{\frac{2I}{\alpha}}\sin \,\theta \tag{5.28} \label{disp_5.28}
$$

$$
p_{x}=\sqrt{2\alpha I}\,\cos \,\theta. \tag{5.29} \label{disp_5.29}
$$

Here *α* is an arbitrary parameter. We define:

```scheme
(define ((polar-canonical alpha) state)
  (let ((t (time state))
        (theta (coordinate state))
        (I (momentum state)))
    (let ((x (* (sqrt (/ (* 2 I) alpha)) (sin theta)))
          (p_x (* (sqrt (* 2 alpha I)) (cos theta))))
      (up t x p_x))))
```

And now we just run our test:

```scheme
(define ((H-harmonic m k) s)
  (+ (/ (square (momentum s)) (* 2 m))
      (* 1/2 k (square (coordinate s)))))

((canonical?  (polar-canonical ’alpha)
              (H-harmonic ’m ’k)
              (compose (H-harmonic ’m ’k)
                         (polar-canonical ’alpha)))
(up ’t ’theta ’I))
(up 0 0 0)
```

So the transformation is canonical for the harmonic oscillator.{{< sidenote label="endnote_7" >}}Actually, for *I* = 0 the transform is not well defined and so it is not canonical for that value. This transformation is “locally canonical” in that it is canonical for nonzero values of *I*. We will ignore this essentially topological problem.{{< /sidenote >}}

Let’s use our polar-canonical transformation *C$_{\alpha}$* to help us solve the harmonic oscillator. We substitute expressions ([5.28](/book/sicm/05-canonical-transformations/#disp_5-28)) and ([5.29](/book/sicm/05-canonical-transformations/#disp_5-29)) for *x* and *p$_{x}$* in the Hamiltonian, getting our new Hamiltonian:

$$
H'(t,\theta,I)=\frac{\alpha I}{m}{(\cos \,\theta)}^{2}+\frac{kI}{\alpha}{(\sin \,\theta)}^{2}. \tag{5.30} \label{disp_5.30}
$$

If we choose $\alpha =\sqrt{km}$ then we obtain

$$
H'(t,\theta,I)=\sqrt{\frac{k}{m}}I=\omega I, \tag{5.31} \label{disp_5.31}
$$

and the new Hamiltonian no longer depends on the coordinate. Hamilton’s equation for *I* is

$$
DI(t)=-\partial_{1}H'(t,\theta (t),I(t))=0, \tag{5.32} \label{disp_5.32}
$$

so *I* is constant. The equation for *θ* is

$$
D\theta (t)=\partial_{2}H'(t,\theta (t),I(t))=\omega, \tag{5.33} \label{disp_5.33}
$$

so

$$
\theta (t)=\omega t+\varphi. \tag{5.34} \label{disp_5.34}
$$

In the original variables,

$$
\begin{aligned}
x(t) & =\sqrt{2I(t)/\alpha}\,\sin \,\theta (t) \\
 & =A\,\sin (\omega t+\varphi),
\end{aligned} \tag{5.35} \label{disp_5.35}
$$

with the constant $A=\sqrt{2I(t)/\alpha}$. So we have found the solution to the problem by making a canonical transformation to new phase-space variables for which the solution is easy and then transforming the solutions back to the original variables.

#### Exercise 5.3: Trouble in Lagrangian world {#Exe_5-3}

Is there a Lagrangian *L*′ that corresponds to the harmonic oscillator Hamiltonian *H*′(*t*, *θ*, *I*) = *ωI*? What could this possibly mean?

#### Exercise 5.4: Group properties {#Exe_5-4}

If we say that *C*$_{H}$ is canonical with respect to Hamiltonians *H* and *H*′ if and only if *D*$_{s}$*H* ∘ *C*$_{H}$ = *DC*$_{H}$ · *D*$_{s}$*H*′, then:

**a.** Show that the composition of canonical transformations is canonical.

**b.** Show that composition of canonical transformations is associative.

**c.** Show that the identity transformation is canonical.

**d.** Show that there is an inverse for a canonical transformation and the inverse is canonical.

#### 5.2.1 Time-Dependent Transformations {#h3_5-2-1}

We have seen that for time-dependent point transformations the Hamiltonian appropriate for the transformed system is the original Hamiltonian composed with the transformation and augmented with an additive correction. Here we find a similar decomposition for general time-dependent canonical transformations.

The key to this decomposition is to separate the time part and the phase-space part of the Hamiltonian state derivative:{{< sidenote label="endnote_8" >}}Unlike *D$_{s}$*, $\mathcal{D}$ is linear and can be a derivative operator.{{< /sidenote >}}

$$
\begin{aligned}
D_{s}H(s) & =(1,+\partial_{2}H(s),-\partial_{1}H(s)) \\
 & =T(s)+\mathcal{D}H(s)
\end{aligned} \tag{5.36} \label{disp_5.36}
$$

where

$$
T(s)=(1,0,0), \tag{5.37} \label{disp_5.37}
$$

$$
\mathcal{D}H(s)=(0,+\partial_{2}H(s),-\partial_{1}H(s)), \tag{5.38} \label{disp_5.38}
$$

as code:{{< sidenote label="endnote_9" >}}The procedure `zero-like` produces a structure of zeros with the shape of its argument.{{< /sidenote >}}

```scheme
(define (T-func s)
  (up 1
      (zero-like (coordinates s))
      (zero-like (momenta s))))
(define ((D-phase-space H) s)
  (up 0 (((partial 2) H) s) (- (((partial 1) H) s))))
```

If we assume that *H*′ = *H* ∘ *C*$_{H}$ + *K*, then the canonical condition ([5.20](/book/sicm/05-canonical-transformations/#disp_5-20)) becomes

$$
D_{s}H\circ C_{\text{H}}=DC_{\text{H}}\cdot D_{s}(H\circ C_{\text{H}}+K). \tag{5.39} \label{disp_5.39}
$$

Expanding the state derivative, the canonical condition is

$$
(T+\mathcal{D}H)\circ C_{\text{H}}=DC_{\text{H}}\cdot (T+\mathcal{D}(H\circ C_{\text{H}}+K)). \tag{5.40} \label{disp_5.40}
$$

Equation ([5.40](/book/sicm/05-canonical-transformations/#disp_5-40)) is satisfied if the following conditions are met:

$$
\mathcal{D}H\circ C_{\text{H}}=DC_{\text{H}}\cdot \mathcal{D}(H\circ C_{\text{H}}) \tag{5.41} \label{disp_5.41}
$$

$$
T\circ C_{\text{H}}=DC_{\text{H}}\cdot (T+\mathcal{D}K). \tag{5.42} \label{disp_5.42}
$$

The value of *T* ∘ *C*$_{H}$ does not depend on *C*$_{H}$, so this term is really very simple. Notice that equation ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)) does not depend upon *K* and that equation ([5.42](/book/sicm/05-canonical-transformations/#disp_5-42)) does not depend upon *H*.

These can be implemented as follows:

```scheme
(define (canonical-H? C H)
  (- (compose (D-phase-space H) C)
     (* (D C)
        (D-phase-space (compose H C)))))
(define (canonical-K? C K)
  (- (compose T-func C)
     (* (D C)
        (+ T-func (D-phase-space K)))))
```

### Rotating coordinates

Consider a time-dependent transformation to uniformly rotating coordinates:{{< sidenote label="endnote_10" >}}This is just a rearrangement of the arguments of *R$_{z}$*: *R*(Ω)(*t*, *q*′) = *R$_{z}$*(Ω*t*)(*q*′).{{< /sidenote >}}

$$
q=R(\Omega)(t,q'), \tag{5.43} \label{disp_5.43}
$$

with components

$$
\begin{aligned}
& x=x'\,\cos (\Omega t)-y'\,\sin (\Omega t) \\
& y=x'\,\sin (\Omega t)+y'\,\cos (\Omega t).
\end{aligned} \tag{5.44} \label{disp_5.44}
$$

As a program this is

```scheme
(define ((rotating Omega) state)
  (let ((t (time state)) (qp (coordinate state)))
    (let ((xp (ref qp 0)) (yp (ref qp 1)) (zp (ref qp 2)))
      (up (- (* (cos (* Omega t)) xp)
              (* (sin (* Omega t)) yp))
           (+ (* (sin (* Omega t)) xp)
              (* (cos (* Omega t)) yp))
           zp))))
```

The extension of this transformation to a phase-space transformation is

```scheme
(define (C-rotating Omega) (F->CH (rotating Omega)))
```

We first verify that this time-dependent transformation satisfies equation ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)). We will try it for an arbitrary Hamiltonian with three degrees of freedom:

```scheme
(define H-arbitrary
  (literal-function ’H
    (-> (UP Real (UP Real Real Real) (DOWN Real Real Real))
          Real)))
((canonical-H? (C-rotating ’Omega) H-arbitrary)
  (up ’t (up ’xp ’yp ’zp) (down ’pp_x ’pp_y ’pp_z)))
(up 0 (up 0 0 0) (down 0 0 0))
```

And it works. Note that this result did not depend on any details of the Hamiltonian, suggesting that we might be able to make a test that does not require a Hamiltonian. We will see that shortly.

Since we have a point transformation, we can compute the required adjustment to the Hamiltonian:

```scheme
((F->K (rotating ’Omega))
  (up ’t (up ’xp ’yp ’zp) (down ’pp_x ’pp_y ’pp_z)))
(+ (* Omega pp_x yp) (* -1 Omega pp_y xp))
```

So, for this transformation an appropriate correction to the Hamiltonian is

$$
K(\Omega)(t;x',y',z';p_{x}^{'},p_{y}^{'},p_{z}^{'})=-\Omega (x'p_{y}^{'}-y'p_{x}^{'}), \tag{5.45} \label{disp_5.45}
$$

which is minus the rate of rotation of the coordinate system multiplied by the angular momentum. We implement *K* as a procedure

```scheme
(define ((K Omega) s)
  (let ((qp (coordinate s)) (pp (momentum s)))
    (let ((xp (ref qp 0)) (yp (ref qp 1))
          (ppx (ref pp 0)) (ppy (ref pp 1)))
      (* -1 Omega (- (* xp ppy) (* yp ppx))))))
```

and apply the test. We find:

```scheme
((canonical-K? (C-rotating ’Omega) (K ’Omega))
  (up ’t (up ’xp ’yp ’zp) (down ’pp_x ’pp_y ’pp_z)))
(up 0 (up 0 0 0) (down 0 0 0))
```

The residuals are zero so this *K* correctly completes the canonical transformation.

#### 5.2.2 Abstracting the Canonical Condition {#h3_5-2-2}

We just saw that for the case of rotating coordinates the truth of equation ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)) did not depend on the details of the Hamiltonian. If *C*$_{H}$ satisfies equation ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)) for any *H* then we can derive a condition on *C*$_{H}$ that is independent of *H*.

Let’s start with an expanded version of equation ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)):

$$
\mathcal{D}H\circ C_{\text{H}}=DC_{\text{H}}\cdot ((\mathcal{D}H\circ C_{\text{H}})\cdot DC_{\text{H}}), \tag{5.46} \label{disp_5.46}
$$

using the chain rule.

We introduce a shuffle function:

$$
\tilde{J}([a,b,c])=(0,c,-b). \tag{5.47} \label{disp_5.47}
$$

The argument to $\tilde{J}$ is a down tuple of components of the derivative of a Hamiltonian-like function. The shuffle function is linear. Using $\tilde{J}$ we can write $\mathcal{D}H=\tilde{J}\circ DH$.

Let *J* be the multiplier corresponding to the constant linear function $\tilde{J}$:

$$
J=(D\tilde{J})(s^{\star}), \tag{5.48} \label{disp_5.48}
$$

where *s*$^{\star}$ is an arbitrary argument, shaped like *DH*(*s*), that is compatible for multiplication with *s*. The value of *s*$^{\star}$ is irrelevant because *D*$\tilde{J}$ is a constant function. Then we can rewrite equation ([5.46](/book/sicm/05-canonical-transformations/#disp_5-46)) as

$$
J\cdot DH(C_{\text{H}}(s'))=DC_{\text{H}}(s')\cdot J\cdot (DH(C_{\text{H}}(s'))\cdot DC_{\text{H}}(s')). \tag{5.49} \label{disp_5.49}
$$

We can move the *DC*$_{H}$(*s*′) to the left of *DH*(*C*$_{H}$(*s*′)) by taking its transpose:{{< sidenote label="endnote_11" >}}For each linear transformation *T*: *A* → *A* of incremental phase-space states there is a unique linear transformation $T^{\mathcal{T}}:A^{\star}\to A^{\star}$ of the dual space, called the *transpose* of *T*, such that for every real-valued linear function *g*: *A* → **R** of incremental phase-space states, and for every *a* ∈ *A* we have $(T^{\mathcal{T}}(g))(a)=g(T(a))$. As linear multipliers ${(DT(a))}^{\mathcal{T}}\cdot Dg(a)\cdot a=Dg(a)\cdot DT(a)\cdot a$. But for arbitrary *a* this is ${(DT(a))}^{\mathcal{T}}\cdot Dg(a)=Dg(a)\cdot DT(a)$. In our application, *DT* (*a*) is *DC*$_{H}$(*s*′), and *Dg*(*a*) is *DH*(*C*$_{H}$(*s*′)).{{< /sidenote >}}

$$
\begin{aligned}
& J\cdot DH(C_{\text{H}}(s')) \\
& \,\,\,\,\,\,\,=DC_{\text{H}}(s')\cdot J\cdot ({(DC_{\text{H}}(s'))}^{\mathcal{T}}\cdot DH(C_{\text{H}}(s'))).
\end{aligned} \tag{5.50} \label{disp_5.50}
$$

Since ${(DC_{\mathrm{H}}(s'))}^{\mathcal{T}}$ is a linear transformation and multiplication is associative for the multipliers of linear transformations, we can write

$$
J\cdot DH(C_{\text{H}}(s'))=DC_{\text{H}}(s')\cdot J\cdot {(DC_{\text{H}}(s'))}^{\mathcal{T}}\cdot DH(C_{\text{H}}(s')). \tag{5.51} \label{disp_5.51}
$$

This is true for any *H* if

$$
J=DC_{\text{H}}(s')\cdot J\cdot {(DC_{\text{H}}(s'))}^{\mathcal{T}}. \tag{5.52} \label{disp_5.52}
$$

As a program, this is{{< sidenote label="endnote_12" >}}The procedure `compatible-shape` takes any structure and produces another structure that is guaranteed to multiply with the given structure to produce a numerical quantity. For example, the shape of *DH*(*s*) is a compatible shape to the shape of *s*: if they are multiplied the result is a numerical quantity. This is the *s*$^{\star}$ that appears in equation ([5.48](/book/sicm/05-canonical-transformations/#disp_5-48)).{{< /sidenote >}}{{< sidenote label="endnote_13" >}}The procedure `transpose` is simply defined for traditional matrices, but because structures that specify linear transformations may have arbitrary substructure, the procedure needs to be supplied with a template that specifies this structure. So the procedure `transpose` takes two arguments: `(transpose ms rs)`, where `ms` is the structure to be transposed and the template `rs` is a structure that is appropriate for multiplication with `ms` on the right.{{< /sidenote >}}

```scheme
(define (J-func DHs)
  (up 0 (ref DHs 2) (- (ref DHs 1))))
(define ((canonical-transform? C) s)
  (let ((J ((D J-func) (compatible-shape s)))
        (DCs ((D C) s)))
    (- J (* DCs J (transpose DCs s)))))
```

This condition, equation ([5.52](/book/sicm/05-canonical-transformations/#disp_5-52)), on *C*$_{H}$, called the *canonical condition*, does not depend on the details of *H*. This is a remarkable result: we can decide whether a phase-space transformation preserves the dynamics of Hamilton’s equations without further reference to the details of the dynamical system. If the transformation is time dependent we can add a correction to the Hamiltonian to make it canonical.

### Examples

The polar-canonical transformation satisfies the canonical condition:

```scheme
((canonical-transform? (polar-canonical ’alpha))
  (up ’t ’theta ’I))
(up (up 0 0 0) (up 0 0 0) (up 0 0 0))
```

But not every transformation we might try satisfies the canonical condition. For example, we might try *x* = *p* sin *θ* and *p$_{x}$* = *p* cos *θ*. The implementation is

```scheme
(define (a-non-canonical-transform state)
  (let ((t (time state))
         (theta (coordinate state))
         (p (momentum state)))
    (let ((x (* p (sin theta)))
           (p_x (* p (cos theta))))
      (up t x p_x))))
((canonical-transform? a-non-canonical-transform)
  (up ’t ’theta ’p))
(up (up 0 0 0) (up 0 0 (+ -1 p)) (up 0 (+ 1 (* -1 p)) 0))
```

So this transformation does not satisfy the canonical condition.

### Canonical condition and Poisson brackets

The canonical condition can be written simply in terms of Poisson brackets.

The Poisson bracket can be written in terms of $\tilde{J}$:

$$
\{f,g\}=(Df)\cdot (\tilde{J}\circ (Dg))=(Df)\cdot J\cdot (Dg), \tag{5.53} \label{disp_5.53}
$$

as can be seen by writing out the components.

We break the transformation *C*$_{H}$ into position and momentum parts:

$$
q=A(t,q',p') \tag{5.54} \label{disp_5.54}
$$

$$
p=B(t,q',p'). \tag{5.55} \label{disp_5.55}
$$

In terms of the individual component functions, the canonical condition ([5.52](/book/sicm/05-canonical-transformations/#disp_5-52)) is

$$
\begin{aligned}
& \delta_{j}^{i}=\{A^{i},B_{j}\} \\
& 0=\{A^{i},A^{j}\} \\
& 0=\{B_{i},B_{j}\}
\end{aligned} \tag{5.56} \label{disp_5.56}
$$

where $\delta_{j}^{i}$ is 1 if *i* = *j* and 0 otherwise. These equations are called the *fundamental Poisson brackets*. If a transformation satisfies these Poisson bracket relations then it satisfies the canonical condition.

We have found that a transformation is canonical if its position-momentum part satisfies the canonical condition, but for a time-dependent transformation we may have to modify the Hamiltonian by the addition of a suitable *K*. We can rewrite these conditions in terms of Poisson brackets. If the Hamiltonian is

$$
H'(t,q',p')=H(t,A(t,q',p'),B(t,q',p'))+K(t,q',p'), \tag{5.57} \label{disp_5.57}
$$

the transformation will be canonical if the coordinate-momentum transformation satisfies the fundamental Poisson brackets, and *K* satisfies:

$$
\begin{aligned}
& \{A^{i},K\}+\partial_{0}A^{i}=0 \\
& \{B_{j},K\}+\partial_{0}B_{j}=0.
\end{aligned} \tag{5.58} \label{disp_5.58}
$$

#### Exercise 5.5: Poisson bracket conditions {#Exe_5-5}

Fill in the details to show that the canonical condition ([5.52](/book/sicm/05-canonical-transformations/#disp_5-52)) is equivalent to the fundamental Poisson brackets ([5.56](/book/sicm/05-canonical-transformations/#disp_5-56)) and that the condition on *K* ([5.42](/book/sicm/05-canonical-transformations/#disp_5-42)) is equivalent to the Poisson bracket condition on *K* ([5.58](/book/sicm/05-canonical-transformations/#disp_5-58)).

### Symplectic matrices

It is convenient to reformulate the canonical condition in terms of matrices. We can obtain a matrix representation of a structure with the utility `s->m` that takes a structure that represents a multiplier of a linear transformation and returns a matrix representation of the multiplier. The procedure `s->m` takes three arguments: `(s->m ls A rs)`. The `ls` and `rs` specify the shapes of objects that multiply `A` on the left and right to give a numerical value. These specify the basis. So, the matrix representation of the multiplier corresponding to $\tilde{J}$ is

```scheme
(let* ((s (up ’t (up ’x ’y) (down ’px ’py)))
        (s* (compatible-shape s))
        (J ((D J-func) s*)))
  (s->m s* J s*))
(matrix-by-rows  (list 0 0 0 0 0)
                 (list 0 0 0 1 0)
                 (list 0 0 0 0 1)
                 (list 0 -1 0 0 0)
                 (list 0 0 -1 0 0))
```

This matrix, **J**, is useful, so we supply a procedure `J-matrix` so that `(J-matrix n)` gives this matrix for an *n* degree-of-freedom system.

We can now reexpress the canonical condition ([5.52](/book/sicm/05-canonical-transformations/#disp_5-52)) as a matrix equation:

$$
J=DC_{\text{H}}(s')\cdot J\cdot {(DC_{\text{H}}(s'))}^{\mathcal{T}}. \tag{5.59} \label{disp_5.59}
$$

There is a further simplification available. The elements of the first row and the first column of the matrix representation of $\tilde{J}$ are all zeros. This has simplifying consequences. Consider a general transformation of phase-space states (for two degrees of freedom):

```scheme
(define C-general
  (literal-function ’C
    (-> (UP Real (UP Real Real) (DOWN Real Real))
         (UP Real (UP Real Real) (DOWN Real Real)))))
```

Consider transformations for which the time does not depend on the coordinates or momenta{{< sidenote label="endnote_14" >}}Actually, this is more interesting: we allow transformations that arbitrarily distort time, as `tau` is an arbitrary literal function. The canonical condition is concerned only with the possibly time-dependent transformation of coordinates and momenta.{{< /sidenote >}}

```scheme
(define (C-simple-time s)
  (let ((cs (C-general s)))
    (up ((literal-function ’tau) (time s))
          (coordinates cs)
          (momenta cs))))
```

For this kind of transformation the first row and the first column of the residuals of the `canonical-transform?` test are identically zero:

```scheme
(let* ((s (up ’t (up ’x ’y) (down ’p_x ’p_y)))
        (s* (compatible-shape s)))
  (m:nth-row
    (s->m s* ((canonical-transform? C-simple-time) s) s*)
    0))
(up 0 0 0 0 0)
(let ((s (up ’t (up ’x ’y) (down ’p_x ’p_y)))
        (s* (compatible-shape s)))
  (m:nth-col
    (s->m s* ((canonical-transform? C-simple-time) s) s*)
    0))
(up 0 0 0 0 0)
```

But for `C-general` these are not zero. Since the transformations we are considering at most shift time, we need to consider only the submatrix associated with the coordinates and the momenta.

The *qp* submatrix{{< sidenote label="endnote_15" >}}The *qp* submatrix of a square matrix of dimension 2*n* + 1 is the 2*n*-dimensional matrix obtained by deleting the first row and the first column of the given matrix. This can be computed by: `(define (qp-submatrix m) (m:submatrix m 1 (m:num-rows m) 1 (m:num-cols m)))`{{< /sidenote >}} of dimension 2*n* × 2*n* of the matrix **J** is called the *symplectic unit* for *n* degrees of freedom:

$$
J_{n}=\left( \begin{matrix}
0_{n\times n} & 1_{n\times n} \\
-1_{n\times n} & 0_{n\times n}
\end{matrix} \right). \tag{5.60} \label{disp_5.60}
$$

The matrix **J**$_{n}$ satisfies the following identities:

$$
J_{n}^{\mathcal{T}}=J_{n}^{-1}=-J_{n}. \tag{5.61} \label{disp_5.61}
$$

A 2*n* × 2*n* matrix **A** that satisfies the relation

$$
J_{n}=AJ_{n}A^{\mathcal{T}} \tag{5.62} \label{disp_5.62}
$$

is called a *symplectic matrix*. We can determine whether a matrix is symplectic:

```scheme
(define (symplectic-matrix? M)
  (let ((2n (m:dimension M)))
    (let ((J (symplectic-unit (quotient 2n 2))))
      (- J (* M J (transpose M))))))
```

An appropriate symplectic unit matrix of a given size is produced by the procedure `symplectic-unit`.

If the matrix representation of the derivative of a transformation is a symplectic matrix the transformation is a *symplectic transformation*. Here is a test for whether a transformation is symplectic:{{< sidenote label="endnote_16" >}}The procedure `D-as-matrix` is defined as: `(define ((D-as-matrix F) s) (s->m (compatible-shape (F s)) ((D F) s) s)))`{{< /sidenote >}}

```scheme
(define ((symplectic-transform? C) s)
  (symplectic-matrix? (qp-submatrix ((D-as-matrix C) s))))
```

The procedure `symplectic-transform?` returns a zero matrix if and only if the transformation being tested passes the symplectic matrix test.

For example, the point transformations are symplectic. We can show this for a general possibly time-dependent two-degree-of-freedom point transformation:

```scheme
(define (F s)
  ((literal-function ’F
      (-> (X Real (UP Real Real)) (UP Real Real)))
    (time s) (coordinates s)))
((symplectic-transform? (F->CH F))
  (up ’t (up ’x ’y) (down ’px ’py)))
(matrix-by-rows  (list 0 0 0 0)
                 (list 0 0 0 0)
                 (list 0 0 0 0)
                 (list 0 0 0 0))
```

More generally, the phase-space part of the canonical condition is equivalent to the symplectic condition (for two degrees of freedom) even in the case of an unrestricted phase-space transformation.

```scheme
(let* ((s (up ’t (up ’x ’y) (down ’p_x ’p_y)))
        (s* (compatible-shape s)))
  (- (qp-submatrix
      (s->m s* ((canonical-transform? C-general) s) s*))
    ((symplectic-transform? C-general) s)))
(matrix-by-rows  (list 0 0 0 0)
                 (list 0 0 0 0)
                 (list 0 0 0 0)
                 (list 0 0 0 0))
```

#### Exercise 5.6: Symplectic matrices {#Exe_5-6}

Let **A** be a symplectic matrix: $J_{n}=AJ_{n}A^{\mathcal{T}}$. Show that $A^{\mathcal{T}}$ and **A**$^{-1}$ are symplectic.

#### Exercise 5.7: Polar-canonical transformations {#Exe_5-7}

Let *x*, *p* and *θ*, *I* be two sets of canonically conjugate variables. Consider transformations of the form *x* = *βI$^{\alpha}$* sin *θ* and *p* = *βI$^{\alpha}$* cos *θ*. Determine all *α* and *β* for which this transformation is symplectic.

#### Exercise 5.8: Standard map {#Exe_5-8}

Is the standard map a symplectic transformation? Recall that the standard map is: *I*′ = *I* + *K* sin *θ*, with *θ*′ = *θ* + *I*′, both modulo 2*π*.

#### Exercise 5.9: Whittaker transform {#Exe_5-9}

Shew that the transformation *q* = log ((sin *p*′)/*q*′) with *p* = *q*′ cot *p*′ is symplectic.

## 5.3 Invariants of Canonical Transformations {#h1-30}

Canonical transformations allow us to change the phase-space coordinate system that we use to express a problem, preserving the form of Hamilton’s equations. If we solve Hamilton’s equations in one phase-space coordinate system we can use the transformation to carry the solution to the other coordinate system. What other properties are preserved by a canonical transformation?

### **Noninvariance of** *pv*

We noted in equation ([5.10](/book/sicm/05-canonical-transformations/#disp_5-10)) that point transformations that are canonical extensions of time-independent coordinate transformations preserve the value of *pv*. This does not hold for more general canonical transformations. We can illustrate this with the polar-canonical transformation. Along corresponding paths *x*, *p$_{x}$* and *θ*, *I*

$$
\begin{aligned}
x(t) & =\sqrt{\frac{2I(t)}{\alpha}}\sin \,\theta (t) \\
p_{x}(t) & =\sqrt{2I(t)\alpha}\,\cos \,\theta (t),
\end{aligned} \tag{5.63} \label{disp_5.63}
$$

and so *Dx* is

$$
Dx(t)=D\theta (t)\sqrt{\frac{2I(t)}{\alpha}}\cos \,\theta (t)+DI(t)\frac{1}{\sqrt{2I(t)\alpha}}\sin \,\theta (t). \tag{5.64} \label{disp_5.64}
$$

The difference of *pv* and the transformed *p*′*v*′ is

$$
\begin{aligned}
& P_{x}(t)Dx(t)-I(t)D\theta (t) \\
& \,\,\,\,\,\,\,=I(t)D\theta (t)\,(2\,\cos^{2}\theta (t)-1)+DI(t)\,\sin \,\theta (t)\,\cos \,\theta (t).
\end{aligned} \tag{5.65} \label{disp_5.65}
$$

In general this is not zero. So the product *pv* is not necessarily invariant under general canonical transformations.

### Invariance of Poisson brackets

Here is a remarkable fact: the composition of the Poisson bracket of two phase-space state functions with a canonical transformation is the same as the Poisson bracket of each of the two functions composed with the transformation separately. Loosely speaking, the Poisson bracket is invariant under canonical phase-space transformations.

Let *f* and *g* be two phase-space state functions. Using the $\tilde{J}$ representation of the Poisson bracket (see [section 5.2.2](/book/sicm/05-canonical-transformations/#h3_5-2-2)), we deduce

$$
\begin{aligned}
& \{f\circ C_{\text{H}},g\circ C_{\text{H}}\} \\
& \,\,\,\,\,\,=(D(f\circ C_{\text{H}}))\cdot (\tilde{J}\circ D(g\circ C_{\text{H}})) \\
& \,\,\,\,\,\,=(Df\circ C_{\text{H}})\cdot DC_{\text{H}}\cdot (\tilde{J}\circ ((Dg\circ C_{\text{H}})\cdot DC_{\text{H}})) \\
& \,\,\,\,\,\,=(Df\circ C_{\text{H}})\cdot (\tilde{J}\circ Dg\circ C_{\text{H}}) \\
& \,\,\,\,\,\,=(Df\cdot (\tilde{J}\circ Dg))\circ C_{\text{H}} \\
& \,\,\,\,\,\,=\{f,g\}\circ C_{\text{H}},
\end{aligned} \tag{5.66} \label{disp_5.66}
$$

where the fact that *C*$_{H}$ satisfies equation ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)) was used in the middle. This is

$$
\{f\circ C_{\text{H}},g\circ C_{\text{H}}\}=\{f,g\}\circ C_{\text{H}}. \tag{5.67} \label{disp_5.67}
$$

### Volume preservation

Consider a canonical transformation *C*$_{H}$. Let *Ĉ$_{t}$* be a function with parameter *t* such that (*q*, *p*) = *Ĉ$_{t}$*(*q*′, *p*′) if (*t*, *q*, *p*) = *C*$_{H}$(*t*, *q*′, *p*′). The function *Ĉ$_{t}$* maps phase-space coordinates to alternate phase-space coordinates at a given time. Consider regions *R* in (*q*, *p*) and *R* in (*q*′, *p*′) such that *R* = *Ĉ$_{t}$*(*R*′). The volume of region *R*′ is

$$
V(R)=\int_{R}\hat{1}=\int_{R'}\det (D\hat{C}_{t}), \tag{5.68} \label{disp_5.68}
$$

where $\hat{1}$ is the function whose value is one for every input. Now if *C*$_{H}$ is symplectic then the determinant of *DĈ$_{t}$* is one (see [section 4.2.3](/book/sicm/04-phase-space-structure/#h3_4-2-3)), so

$$
V(R)=V(R'). \tag{5.69} \label{disp_5.69}
$$

Thus, phase-space volume is preserved by symplectic transformations.

Liouville’s theorem shows that time evolution preserves phase-space volume. Here we see that canonical transformations also preserve phase volumes. Later, we will find that time evolution actually generates a canonical transformation.

### The symplectic 2-form

Define

$$
\omega (\zeta_{1},\zeta_{2})=P(\zeta_{2})Q(\zeta_{1})-P(\zeta_{1})Q(\zeta_{2}), \tag{5.70} \label{disp_5.70}
$$

where *Q* = *I*$_{1}$ and *P* = *I*$_{2}$ are the coordinate and momentum selectors, respectively. The arguments *ζ*$_{1}$ and *ζ*$_{2}$ are incremental phase-space states with zero time components.

The *ω* form can also be written as a sum over degrees of freedom:

$$
\omega (\zeta_{1},\zeta_{2})=\sum_{i}(P_{i}(\zeta_{2})Q^{i}(\zeta_{1})-P_{i}(\zeta_{1})Q^{i}(\zeta_{2})). \tag{5.71} \label{disp_5.71}
$$

Notice that the contributions for each *i* do not mix components from different degrees of freedom.

This bilinear form is closely related to the symplectic 2-form of differential geometry. It differs in that the symplectic 2-form is formally a function of the phase-space point as well as the incremental vectors.

Under a canonical transformation *s* = *C*$_{H}$(*s*′), incremental states transform with the derivative

$$
\zeta_{i}=DC_{\text{H}}(s')\zeta_{i}^{'}. \tag{5.72} \label{disp_5.72}
$$

We will show that the 2-form is invariant under this transformation

$$
\omega (\zeta_{1},\zeta_{2})=\omega (\zeta_{1}^{'},\zeta_{2}^{'}), \tag{5.73} \label{disp_5.73}
$$

if the time components of the $\zeta_{i}^{'}$ are both zero.

We have shown that condition ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)) does not depend on the details of the Hamiltonian *H*. So if a transformation satisfies the canonical condition we can use condition ([5.41](/book/sicm/05-canonical-transformations/#disp_5-41)) with *H* replaced by an arbitrary function *f* of phase-space states:

$$
\mathcal{D}f(C_{\text{H}}(s'))=(DC_{\text{H}}(s'))\cdot (\mathcal{D}(f\circ C_{\text{H}})(s')). \tag{5.74} \label{disp_5.74}
$$

In terms of *ω*, the Poisson bracket is

$$
\{f,g\}(s)=\omega (\mathcal{D}f(s),\mathcal{D}g(s)) \tag{5.75} \label{disp_5.75}
$$

as can be seen by writing out the components. We use the fact that Poisson brackets are invariant under canonical transformations:

$$
(\{f,g\}\circ C_{\text{H}})(s')=\{f\circ C_{\text{H}},g\circ C_{\text{H}}\}(s'). \tag{5.76} \label{disp_5.76}
$$

Using the relation ([5.74](/book/sicm/05-canonical-transformations/#disp_5-74)) to expand the left-hand side of equation ([5.76](/book/sicm/05-canonical-transformations/#disp_5-76)) we obtain:

$$
\begin{aligned}
& (\{f,g\}\circ C_{\text{H}})(s') \\
& \,\,\,\,\,\,\,=\omega ((\mathcal{D}f\circ C_{\text{H}})(s'),(\mathcal{D}g\circ C_{\text{H}})(s')) \\
& \,\,\,\,\,\,\,=\omega ((DC_{\text{H}}(s'))\cdot (\mathcal{D}(f\circ C_{\text{H}})(s')), \\
& \,\,\,\,\,\,\,\,\,\,\,\,\,\,(DC_{\text{H}}(s'))\cdot (\mathcal{D}(g\circ C_{\text{H}})(s'))).
\end{aligned} \tag{5.77} \label{disp_5.77}
$$

The right-hand side of equation ([5.76](/book/sicm/05-canonical-transformations/#disp_5-76)) is

$$
\{f\circ C_{\text{H}},g\circ C_{\text{H}}\}(s')=\omega (\mathcal{D}(f\circ C_{\text{H}})(s'),\mathcal{D}(g\circ C_{\text{H}})(s')). \tag{5.78} \label{disp_5.78}
$$

Now the left-hand side must equal the right-hand side for any *f* and *g*, so the equation must also be true for arbitrary $\zeta_{i}^{'}$ of the form

$$
\begin{aligned}
& \zeta_{1}^{'}=\mathcal{D}(f\circ C_{\text{H}})(s') \\
& \zeta_{2}^{'}=\mathcal{D}(g\circ C_{\text{H}})(s').
\end{aligned} \tag{5.79} \label{disp_5.79}
$$

So the $\zeta_{i}^{'}$ are arbitrary incremental states with zero time components.

We have proven that

$$
\omega (\zeta_{1}^{'},\zeta_{2}^{'})=\omega (DC_{\text{H}}(s')\cdot \zeta_{1}^{'},\,DC_{\text{H}}(s')\cdot \zeta_{2}^{'}). \tag{5.80} \label{disp_5.80}
$$

for canonical *C*$_{H}$ and incremental states $\zeta_{i}^{'}$ with zero time components. Using equation ([5.72](/book/sicm/05-canonical-transformations/#disp_5-72)), we have

$$
\omega (\zeta_{1}^{'},\zeta_{2}^{'})=\omega (\zeta_{1},\zeta_{2}). \tag{5.81} \label{disp_5.81}
$$

Thus the bilinear antisymmetric function *ω* is invariant under even time-varying canonical transformations if the increments are restricted to have zero time component.

As a program, *ω* is

```scheme
(define (omega zeta1 zeta2)
  (- (* (momentum zeta2) (coordinate zeta1))
      (* (momentum zeta1) (coordinate zeta2))))
```

On page 356 we showed that point transformations are sym-plectic. Here we can see that the 2-form is preserved under these transformations for two degrees of freedom:

```scheme
(define (F s)
  ((literal-function ’F
    (-> (X Real (UP Real Real)) (UP Real Real)))
  (time s)
  (coordinates s)))
(let ((s (up ’t (up ’x ’y) (down ’p_x ’p_y)))
        (zeta1 (up 0 (up ’dx1 ’dy1) (down ’dp1_x ’dp1_y)))
        (zeta2 (up 0 (up ’dx2 ’dy2) (down ’dp2_x ’dp2_y))))
  (let ((DCs ((D (F->CH F)) s)))
    (- (omega zeta1 zeta2)
        (omega (* DCs zeta1) (* DCs zeta2)))))
  0
```

Alternatively, let **z**$_{1}$ and **z**$_{2}$ be the matrix representations of the *qp* parts of *ζ*$_{1}$ and *ζ*$_{2}$. The matrix representation of *ω* is

$$
\omega (\zeta_{1},\zeta_{2})=z_{1}^{\mathcal{T}}\cdot J_{n}\cdot z_{2}. \tag{5.82} \label{disp_5.82}
$$

Let **A** be the matrix representation of the *qp* part of *DC$_{H}$*(*s*′) Then the invariance of *ω* is equivalent to

$$
z_{1}^{\mathcal{T}}\cdot A^{\mathcal{T}}\cdot \text{J}_{n}\cdot A\cdot z_{2}=z_{1}^{\mathcal{T}}\cdot J_{n}\cdot z_{2}. \tag{5.83} \label{disp_5.83}
$$

But this is true if

$$
A^{\mathcal{T}}\cdot J_{n}\cdot A=J_{n}, \tag{5.84} \label{disp_5.84}
$$

which is equivalent to the condition that **A** is symplectic. (If a matrix is symplectic then its transpose is symplectic. See [exercise 5.6](/book/sicm/05-canonical-transformations/#Exe_5-6)).

The symplectic condition is symmetrical in that if **A** is symplec-tic then $A^{\mathcal{T}}$ is symplectic, because the symplectic unit is invertible. The canonical condition

$$
J=DC_{\text{H}}(s')\cdot J\cdot {(DC_{\text{H}}(s'))}^{\mathcal{T}}, \tag{5.85} \label{disp_5.85}
$$

is satisfied by time-varying canonical transformations, and time-varying canonical transformations are symplectic. But if the transformation is time varying then

$$
J={(DC_{\text{H}}(s'))}^{\mathcal{T}}\cdot J\cdot DC_{\text{H}}(s'), \tag{5.86} \label{disp_5.86}
$$

is not satisfied because **J** is not invertible. Equation ([5.86](/book/sicm/05-canonical-transformations/#disp_5-86)) is satisfied, however, for time-independent transformations.

### Poincaré integral invariant

The invariance of the symplectic 2-form under canonical transformations has a simple interpretation. Consider how the area of an incremental parallelogram in phase space transforms under canonical transformation. Let (Δ*q*, Δ*p*) and (*δq*, *δp*) be small increments in phase space, originating at (*q*, *p*). Consider the incremental parallelogram with vertex at (*q*, *p*) with these two phase-space increments as edges. The sum of the areas of the canonical projections of this incremental parallelogram can be written

$$
\sum_{i}\Delta A_{i}=\sum_{i}(\Delta q^{i}\delta p_{i}-\Delta p_{i}\delta q^{i}). \tag{5.87} \label{disp_5.87}
$$

The right-hand side is the sum of the areas on the canonical planes;{{< sidenote label="endnote_17" >}}The *q$^{i}$*, *p$_{i}$* plane is the *i*th *canonical plane* in these phase-space variables.{{< /sidenote >}} for each *i* the area of a parallelogram is computed from the components of the vectors defining its adjacent sides. Let *ζ*$_{1}$ = (0, Δ*q,* Δ*p*) and *ζ*$_{2}$ = (0, *δq, δp*); then the sum of the areas of the incremental parallelograms is just

$$
\sum_{i}\Delta A_{i}=\omega (\zeta_{1},\zeta_{2}), \tag{5.88} \label{disp_5.88}
$$

where *ω* is the bilinear antisymmetric function introduced in equation ([5.70](/book/sicm/05-canonical-transformations/#disp_5-70)). The function *ω* is invariant under canonical transformations, so the sum of the areas of the incremental parallelograms is invariant under canonical transformations.

There is an integral version of this differential relation. Consider the oriented area of a region *R*′ in phase space (see [figure 5.2](/book/sicm/05-canonical-transformations/#fig-fig_5-2)). Suppose we make a canonical transformation from coordinates (*q*′, *p*′) to (*q*, *p*) taking region *R*′ to region *R*. The boundary of the region in the transformed coordinates is just the image under the canonical transformation of the original boundary. Let $R_{q^{i},p_{i}}$ be the projection of the region *R* onto the *q$^{i}$*, *p$_{i}$* plane of coordinate *q$^{i}$* and conjugate momentum *p$_{i}$*, and let *A$_{i}$* be its area. Similarly, let $R_{q{'}^{i},p_{i}^{'}}^{'}$ be the projection of *R*′ onto the $q{'}^{i},p_{i}^{'}$ plane, and let $A_{i}^{'}$ be its area.

{{< fig src="images/sicm/Art_P988.jpg" label="fig:Fig_5-2" alt="Figure 5.2 A region R ′ in phase space is mapped by a canonical transformation C H to a region R . The projections of region R onto the planes formed by canonical basis pairs q j , p j are R j . The projections of R ′ are R j ′ . In general" short="A region R ′ in phase space is mapped by a canonical transformation C H to a region R " >}}A region *R*′ in phase space is mapped by a canonical transformation *C*$_{H}$ to a region *R*. The projections of region *R* onto the planes formed by canonical basis pairs *q$_{j}$*, *p$_{j}$* are *R$_{j}$*. The projections of *R*′ are $R_{j}^{'}$. In general, the areas of the regions *R* and *R*′ are not the same, but the sums of the areas of the canonical plane projections are the same.{{< /fig >}}

The area of an arbitrary region is just the limit of the sum of the areas of incremental parallelograms that cover the region, so the sum of oriented areas is preserved by canonical transformations:

$$
\sum_{i}A_{i}=\sum_{i}A_{i}^{'}. \tag{5.89} \label{disp_5.89}
$$

That is, the sum of the projected areas on the canonical planes is preserved by canonical transformations. Another way to say this is

$$
\sum_{i}\int_{R_{q^{i},p_{i}}}dq^{i}dp_{i}=\sum_{i}\int_{R_{q{'}^{i},p_{i}^{'}}^{'}}dq{'}^{i}dp_{i}^{'}. \tag{5.90} \label{disp_5.90}
$$

The equality-of-areas relation ([5.90](/book/sicm/05-canonical-transformations/#disp_5-90)) can also be written as an equality of line integrals using Stokes’s theorem, for simply-connected regions $R_{q^{i},p_{i}}$ and $R_{q{'}^{i},p_{i}^{'}}^{'}$:

$$
\sum_{i}\oint_{\partial R_{q^{i},p_{i}}}p_{i}dq^{i}=\sum_{i}\oint_{\partial R_{q{'}^{i},p_{i}^{'}}^{'}}p_{i}^{'}dq{'}^{i}. \tag{5.91} \label{disp_5.91}
$$

The canonical planes are disjoint except at the origin, so the projected areas intersect in at most one point. Thus we may independently accumulate the line integrals around the boundaries of the individual projections of the region onto the canonical planes into a line integral around the unprojected region:

$$
\oint_{\partial R}\sum_{i}p_{i}dq^{i}=\oint_{\partial R'}\sum_{i}p_{i}^{'}dq{'}^{i}. \tag{5.92} \label{disp_5.92}
$$

#### Exercise 5.10: Watch out {#Exe_5-10}

Consider the canonical transformation *C*$_{H}$:

$$
(t,x,p)=C_{\text{H}}(t,\theta,J)=(t,\sqrt{2(J+a)}\,\sin \,\theta,\sqrt{2(J+a)}\,\cos \,\theta).
$$

**a.** Show that the transformation is symplectic for any *a*.

**b.** Show that equation ([5.92](/book/sicm/05-canonical-transformations/#disp_5-92)) is not generally satisfied for the region enclosed by a curve of constant *J*.

## 5.4 Generating Functions {#h1-31}

We have considered a number of properties of general canonical transformations without having a method for coming up with them. Here we introduce the method of *generating functions*. The generating function is a real-valued function that compactly specifies a canonical transformation through its partial derivatives, as follows.

Consider a real-valued function *F*$_{1}$(*t*, *q*, *q*′) mapping configurations expressed in two coordinate systems to the reals. We will use *F*$_{1}$ to construct a canonical transformation from one coordinate system to the other. We will show that the following relations among the coordinates, the momenta, and the Hamiltonians specify a canonical transformation:

$$
p=\partial_{1}F_{1}(t,q,q') \tag{5.93} \label{disp_5.93}
$$

$$
p'=-\partial_{2}F_{1}(t,q,q') \tag{5.94} \label{disp_5.94}
$$

$$
H'(t,q',p')-H(t,q,p)=\partial_{0}F_{1}(t,q,q'). \tag{5.95} \label{disp_5.95}
$$

The transformation will then be explicitly given by solving for one set of variables in terms of the others: To obtain the primed variables in terms of the unprimed ones, let *A* be the inverse of ∂$_{1}$*F*$_{1}$ with respect to the third argument,

$$
q'=A(t,q,\partial_{1}F_{1}(t,q,q')); \tag{5.96} \label{disp_5.96}
$$

then

$$
q'=A(t,q,p) \tag{5.97} \label{disp_5.97}
$$

$$
p'=-\partial_{2}F_{1}(t,q,A(t,q,p)). \tag{5.98} \label{disp_5.98}
$$

Let *B* be the coordinate part of the phase-space transformation *q* = *B*(*t*, *q*′, *p*′). This *B* is an inverse function of ∂$_{2}$*F*$_{1}$, satisfying

$$
q=B(t,q',-\partial_{2}F_{1}(t,q,q')). \tag{5.99} \label{disp_5.99}
$$

Using *B*, we have

$$
q=B(t,q',p') \tag{5.100} \label{disp_5.100}
$$

$$
p=\partial_{1}F_{1}(t,B(t,q',p'),q'). \tag{5.101} \label{disp_5.101}
$$

To put the transformation in explicit form requires that the inverse functions *A* and *B* exist.

We can use the above relations to verify that some given transformation from one set of phase-space coordinates (*q*, *p*) with Hamiltonian function *H*(*t*, *q*, *p*) to another set (*q*′, *p*′) with Hamiltonian function *H*′(*t*, *q*′, *p*′) is canonical by finding an *F*$_{1}$(*t*, *q*, *q*′) such that the above relations are satisfied. We can also use arbitrarily chosen generating functions of type *F*$_{1}$ to generate new canonical transformations.

### The polar-canonical transformation

The polar-canonical transformation ([5.27](/book/sicm/05-canonical-transformations/#disp_5-27)) from coordinate and momentum (*x*, *p$_{x}$*) to new coordinate and new momentum (*θ*, *I*),

$$
x=\sqrt{\frac{2I}{\alpha}}\,\sin \,\theta \tag{5.102} \label{disp_5.102}
$$

$$
p_{x}=\sqrt{2I\alpha}\,\cos \,\theta, \tag{5.103} \label{disp_5.103}
$$

introduced earlier, is canonical. This can also be demonstrated by finding a suitable *F*$_{1}$ generating function. The generating function satisfies a set of partial differential equations, ([5.93](/book/sicm/05-canonical-transformations/#disp_5-93)) and ([5.94](/book/sicm/05-canonical-transformations/#disp_5-94)):

$$
p_{x}=\partial_{1}F_{1}(t,x,\theta) \tag{5.104} \label{disp_5.104}
$$

$$
I=-\partial_{2}F_{1}(t,x,\theta). \tag{5.105} \label{disp_5.105}
$$

Using relations ([5.102](/book/sicm/05-canonical-transformations/#disp_5-102)) and ([5.103](/book/sicm/05-canonical-transformations/#disp_5-103)), which specify the transformation, equation ([5.104](/book/sicm/05-canonical-transformations/#disp_5-104)) can be rewritten

$$
p_{x}=x\alpha \cot \,\theta =\partial_{1}F_{1}(t,x,\theta), \tag{5.106} \label{disp_5.106}
$$

which is easily integrated to yield

$$
F_{1}(t,x,\theta)=\frac{\alpha}{2}x^{2}\,\cot \,\theta +\varphi (t,\theta), \tag{5.107} \label{disp_5.107}
$$

where *φ* is some integration “constant” with respect to the first integration. Substituting this form for *F*$_{1}$ into the second partial differential equation ([5.105](/book/sicm/05-canonical-transformations/#disp_5-105)), we find

$$
I=-\partial_{2}F_{1}(t,x,\theta)=\frac{\alpha}{2}\frac{x^{2}}{{(\sin \,\theta)}^{2}}-\partial_{1}\varphi (t,\theta), \tag{5.108} \label{disp_5.108}
$$

but if we set *φ* = 0 the desired relations are recovered. So the generating function

$$
F_{1}(t,x,\theta)=\frac{\alpha}{2}x^{2}\,\cot \,\theta \tag{5.109} \label{disp_5.109}
$$

generates the polar-canonical transformation. This shows that this transformation is canonical.

#### **5.4.1** *F*$_{1}$ **Generates Canonical Transformations** {#h3_5-4-1}

We can prove directly that the transformation generated by an *F*$_{1}$ is canonical by showing that if Hamilton’s equations are satisfied in one set of coordinates then they will be satisfied in the other set of coordinates. Let *F*$_{1}$ take arguments (*t*, *x*, *y*). The relations among the coordinates are

$$
\begin{aligned}
& p_{x}=\partial_{1}F_{1}(t,x,y) \\
& p_{y}=-\partial_{2}F_{1}(t,x,y)
\end{aligned} \tag{5.110} \label{disp_5.110}
$$

and the Hamiltonians are related by

$$
H'(t,y,p_{y})=H(t,x,p_{x})+\partial_{0}F_{1}(t,x,y). \tag{5.111} \label{disp_5.111}
$$

Substituting the generating function relations ([5.110](/book/sicm/05-canonical-transformations/#disp_5-110)) into this equation, we have

$$
\begin{aligned}
& H'(t,y,-\partial_{2}F_{1}(t,x,y)) \\
& \,\,\,\,\,\,\,=H(t,x,\partial_{1}F_{1}(t,x,y))+\partial_{0}F_{1}(t,x,y).
\end{aligned} \tag{5.112} \label{disp_5.112}
$$

Take the partial derivatives of this equality of expressions with respect to the variables *x* and *y*:{{< sidenote label="endnote_18" >}}The structure ∂$_{2}$∂$_{1}$*F*$_{1}$ is a `down` of `down`s, so it is compatible for contraction with an `up` on either side. But it is not symmetrical, so the associations must be specified. To solve this problem we use index notation (ugh!). So we use indices to select particular components of structured objects. If an index symbol appears both as a superscript and as a subscript in an expression, the value of the expression is the sum over all possible values of the index symbol of the designated components (Einstein summation convention). Thus, for example, if $\dot{q}$ and *p* are of dimension *n* then the indicated product $p_{i}\dot{q}^{i}$ is to be interpreted as $\Sigma_{i=0}^{n-1}p_{i}\dot{q}^{i}$.{{< /sidenote >}}

$$
\begin{aligned}
& -{(\partial_{2}H')}^{j}{(\partial_{1}{(\partial_{2}F_{1})}_{j})}_{i} \\
& \,\,\,\,\,\,\,={(\partial_{1}H)}_{i}+{(\partial_{2}H)}^{j}{(\partial_{1}{(\partial_{1}F_{1})}_{j})}_{i}+{(\partial_{1}\partial_{0}F_{1})}_{i} \\
& {(\partial_{1}H')}_{i}-{(\partial_{2}H')}^{j}{(\partial_{2}{(\partial_{2}F_{1})}_{j})}_{i} \\
& \,\,\,\,\,\,={(\partial_{2}H)}^{j}{(\partial_{2}{(\partial_{1}F_{1})}_{j})}_{i}+{(\partial_{2}\partial_{0}F_{1})}_{i}
\end{aligned} \tag{5.113} \label{disp_5.113}
$$

where the arguments are unambiguous and have been suppressed. On solution paths we can use Hamilton’s equations for the (*x*, *p$_{x}$*) system to replace the partial derivatives of *H* with derivatives of *x* and *p$_{x}$*, obtaining

$$
\begin{aligned}
& -{(\partial_{2}H')}^{j}{(\partial_{1}{(\partial_{2}F_{1})}_{j})}_{i} \\
& \,\,\,\,\,\,\,=-{(Dp_{x})}_{i}+{(Dx)}^{j}{(\partial_{1}{(\partial_{1}F_{1})}_{j})}_{i}+{(\partial_{1}\partial_{0}F_{1})}_{i} \\
& {(\partial_{1}H')}_{i}-{(\partial_{2}H')}^{j}{(\partial_{2}{(\partial_{2}F_{1})}_{j})}_{i} \\
& \,\,\,\,\,\,\,={(Dx)}^{j}{(\partial_{2}{(\partial_{1}F_{1})}_{j})}_{i}+{(\partial_{2}\partial_{0}F_{1})}_{i}.
\end{aligned} \tag{5.114} \label{disp_5.114}
$$

Now compute the derivatives of *p$_{x}$* and *p$_{y}$*, from equations ([5.110](/book/sicm/05-canonical-transformations/#disp_5-110)), along consistent paths:

$$
\begin{aligned}
& {(Dp_{x})}_{i}={(\partial_{1}{(\partial_{1}F_{1})}_{i})}_{j}{(Dx)}^{j}+{(\partial_{2}{(\partial_{1}F_{1})}_{i})}_{j}{(D_{y})}^{j}+\partial_{0}{(\partial_{1}F_{1})}_{i} \\
& {(Dp_{y})}_{i}=-{(\partial_{1}{(\partial_{2}F_{1})}_{i})}_{j}{(Dx)}^{j}-{(\partial_{2}{(\partial_{2}F_{1})}_{i})}_{j}{(D_{y})}^{j}-\partial_{0}{(\partial_{2}F_{1})}_{i}. \\
& \,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,(5.115)
\end{aligned} \label{disp_5.115}
$$

Using the fact that elementary partials commute, (∂$_{2}$(∂$_{1}$*F*$_{1}$)$_{i}$)$_{j}$ = (∂$_{1}$(∂$_{2}$*F*$_{1}$)$_{j}$)$_{i}$, and substituting this expression for (*Dp$_{x}$*)$_{i}$ into the first of equations ([5.114](/book/sicm/05-canonical-transformations/#disp_5-114)) yields

$$
-{(\partial_{2}H')}^{j}{(\partial_{1}{(\partial_{2}F_{1})}_{j})}_{i}=-{(\partial_{1}{(\partial_{2}F_{1})}_{j})}_{i}{(D_{y})}^{j}. \tag{5.116} \label{disp_5.116}
$$

Provided that ∂$_{2}$∂$_{1}$*F*$_{1}$ is nonsingular,{{< sidenote label="endnote_19" >}}A structure is nonsingular if the determinant of the matrix representation of the structure is nonzero.{{< /sidenote >}} we have derived one of Hamilton’s equations for the (*y*, *p$_{y}$*) system:

$$
D_{y}(t)=\partial_{2}H'(t,y(t),p_{y}(t)). \tag{5.117} \label{disp_5.117}
$$

Hamilton’s other equation,

$$
Dp_{y}(t)=-\partial_{1}H'(t,y(t),p_{y}(t)), \tag{5.118} \label{disp_5.118}
$$

can be derived in a similar way. So the generating function relations indeed specify a canonical transformation.

#### 5.4.2 Generating Functions and Integral Invariants {#h3_5-4-2}

Generating functions can be used to specify a canonical transformation by the prescription given above. Here we show how to get a generating function from a canonical transformation, and derive the generating function rules.

The generating function representation of canonical transformations can be derived from the Poincaré integral invariants, as follows. We first show that, given a canonical transformation, the integral invariants imply the existence of a function of phase-space coordinates that can be written as a path-independent line integral. Then we show that partial derivatives of this function, represented in mixed coordinates, give the generating function relations between the old and new coordinates. We need to do this only for time-independent transformations because time-dependent transformations become time independent in the extended phase space (see [section 5.5](/book/sicm/05-canonical-transformations/#h1-32)).

### **Generating functions of type** *F*$_{1}$

Let *C* be a time-independent canonical transformation, and let *C$_{t}$* be the *qp*-part of the transformation. The transformation *C$_{t}$* preserves the integral invariant equation ([5.90](/book/sicm/05-canonical-transformations/#disp_5-90)). One way to express the equality of areas is as a line integral ([5.92](/book/sicm/05-canonical-transformations/#disp_5-92)):

$$
\oint_{\partial R}\sum_{i}p_{i}dq^{i}=\oint_{\partial R'}\sum_{i}p_{i}^{'}dq{'}^{i}, \tag{5.119} \label{disp_5.119}
$$

where *R*′ is a two-dimensional region in (*q*′, *p*′) coordinates at time *t*, *R* = *C$_{t}$*(*R*′) is the corresponding region in (*q*, *p*) coordinates, and ∂*R* indicates the boundary of the region *R*. This holds for any region and its boundary. We will show that this implies there is a function *F* (*t*, *q*′, *p*′) that can be defined in terms of line integrals

$$
\begin{aligned}
& F(t,q',p')-F(t,q_{0}^{'},p_{0}^{'}) \\
& \,\,\,\,\,\,=\int_{\gamma =C_{t}(\gamma ')}\sum_{i}p_{i}dq^{i}-\int_{\gamma '}\sum_{i}p_{i}^{'}dq{'}^{i},
\end{aligned} \tag{5.120} \label{disp_5.120}
$$

where *γ*′ is a curve in phase-space coordinates that begins at $\gamma '(0)=(q_{0}^{'},p_{0}^{'})$ and ends at *γ*′(1) = (*q*′, *p*′), and *γ* is its image under *C$_{t}$*.

Let

$$
G_{t}(\gamma ')=\int_{\gamma =C_{t}(\gamma ')}\sum_{i}p_{i}dq^{i}-\int_{\gamma '}\sum_{i}p_{i}^{'}dq{'}^{i}, \tag{5.121} \label{disp_5.121}
$$

and let $\gamma_{1}^{'}$ and $\gamma_{2}^{'}$ be two paths with the same endpoints. Then

$$
\begin{aligned}
G_{t}(\gamma_{2}^{'})-G_{t}(\gamma_{1}^{'}) & =\oint_{\partial R}\sum p_{i}dq^{i}-\oint_{\partial R'}\sum p_{i}^{'}dq{'}^{i} \\
 & =0.
\end{aligned} \tag{5.122} \label{disp_5.122}
$$

So the value of *G$_{t}$*(*γ*′) depends only on the endpoints of *γ*′.

Let

$$
\bar{G}_{t,q_{0}^{'},p_{0}^{'}}(q',p')=G_{t}(\gamma '), \tag{5.123} \label{disp_5.123}
$$

where *γ*′ is any path from $q_{0}^{'},\,p_{0}^{'}$ to *q*′, *p*′. Changing the initial point from $q_{0}^{'}\,p_{0}^{'}$ to $q_{1}^{'}\,p_{1}^{'}$ changes the value of *Ḡ* by a constant:

$$
\bar{G}_{t,q_{1}^{'},p_{1}^{'}}(q',p')-\bar{G}_{t,q_{0}^{'},p_{0}^{'}}(q',p')=\bar{G}_{t,q_{1}^{'},p_{1}^{'}}(q_{0}^{'},p_{0}^{'}). \tag{5.124} \label{disp_5.124}
$$

If we define *F* so that

$$
F(t,q',p')=\bar{G}_{t,q_{1}^{'},p_{1}^{'}}(q',p'), \tag{5.125} \label{disp_5.125}
$$

then

$$
F(t,q',p')-F(t,q_{0}^{'},p_{0}^{'})=\bar{G}_{t,q_{0}^{'},p_{0}^{'}}(q',p'), \tag{5.126} \label{disp_5.126}
$$

demonstrating equation ([5.120](/book/sicm/05-canonical-transformations/#disp_5-120)).

The phase-space point (*q*, *p*) in unprimed variables corresponds to (*q*′, *p*′) in primed variables, at an arbitrary time *t*. Both *p* and *q* are determined given *q*′ and *p*′. In general, given any two of these four quantities, we can solve for the other two. If we can solve for the momenta in terms of the positions we get a particular class of generating functions.{{< sidenote label="endnote_20" >}}Point transformations are not in this class: we cannot solve for the momenta in terms of the positions for point transformations, because for a point transformation the primed and unprimed coordinates can be deduced from each other, so there is not enough information in the coordinates to deduce the momenta.{{< /sidenote >}} We introduce the functions

$$
\begin{aligned}
p & =f_{p}(t,q,q') \\
p' & =f_{p'}(t,q,q')
\end{aligned} \tag{5.127} \label{disp_5.127}
$$

that solve the transformation equations (*t*, *q*, *p*) = *C*(*t*, *q*′, *p*′) for the momenta in terms of the coordinates at a specified time. With these we introduce a function *F*$_{1}$(*t*, *q*, *q*′) such that

$$
F_{1}(t,q,q')=F(t,q,f_{p}(t,q,q')). \tag{5.128} \label{disp_5.128}
$$

The function *F*$_{1}$ has the same value as *F* but has different arguments. We will show that this *F*$_{1}$ is in fact the generating function for canonical transformations introduced in [section 5.4](/book/sicm/05-canonical-transformations/#h1-31). Let’s be explicit about the definition of *F*$_{1}$ in terms of a line integral:

$$
\begin{aligned}
& F_{1}(t,q,q')-F_{1}(t,q_{0},q_{0}^{'}) \\
& \,\,\,\,\,\,\,=\int_{q_{0},q_{0}^{'}}^{q,q'}(f_{p}(t,q,q')dq-f_{p'}(t,q,q')dq').
\end{aligned} \tag{5.129} \label{disp_5.129}
$$

The two line integrals can be combined into this one because they are both expressed as integrals along a curve in (*q*, *q*′).

We can use the path independence of *F*$_{1}$ to compute the partial derivatives of *F*$_{1}$ with respect to particular components and consequently derive the generating function relations for the momenta.{{< sidenote label="endnote_21" >}}Let *F* be defined as the path-independent line integral $F(x)=\int_{x_{0}}^{x}\sum_{i}f_{i}(x)dx^{i}+F(x_{0});$ then ∂*$_{i}$F*(*x*) = *f$_{i}$*(*x*).{{< /sidenote >}} So we conclude that

$$
{(\partial_{1}F_{1}(t,q,q'))}_{i}=f_{p_{i}}(t,q,q') \tag{5.130} \label{disp_5.130}
$$

$$
{(\partial_{2}F_{1}(t,q,q'))}_{i}=-f_{p_{i}^{'}}(t,q,q'). \tag{5.131} \label{disp_5.131}
$$

These are just the configuration and momentum parts of the generating function relations for canonical transformation. So starting with a canonical transformation, we can find a generating function that gives the coordinate–momentum part of the transformation through its derivatives.

Starting from a general canonical transformation, we have constructed an *F*$_{1}$ generating function from which the canonical transformation may be rederived. So we expect there is a generating function for every canonical transformation.{{< sidenote label="endnote_22" >}}There may be some singular cases and topological problems that prevent this from being rigorously true.{{< /sidenote >}}

### **Generating functions of type** *F*$_{2}$

Point transformations were excluded from the previous argument because we could not deduce the momenta from the coordinates. However, a similar derivation allows us to make a generating function for this case. The integral invariants give us an equality of area integrals. There are other ways of writing the equality-of-areas relation ([5.90](/book/sicm/05-canonical-transformations/#disp_5-90)) as a line integral. We can also write

$$
\oint_{\partial R}\sum_{i}p_{i}dq^{i}=-\oint_{\partial R'}\sum_{i}q_{i}^{'}dp{'}^{i}. \tag{5.132} \label{disp_5.132}
$$

The minus sign arises because by flipping the axes we are traversing the area in the opposite sense. Repeating the argument just given, we can define a function

$$
\begin{aligned}
& F'(t,q',p')-F'(t,q_{0}^{'},p_{0}^{'}) \\
& \,\,\,\,\,\,\,=\int_{\gamma =C(t,\gamma ')}\sum_{i}p_{i}dq^{i}+\int_{\gamma '}\sum_{i}q_{i}^{'}dp{'}^{i}
\end{aligned} \tag{5.133} \label{disp_5.133}
$$

that is independent of the path *γ*′. If we can solve for *q*′ and *p* in terms of *q* and *p*′ we can define the functions

$$
\begin{aligned}
& q'=f_{q'}^{'}(t,q,p') \\
& p=f_{p}^{'}(t,q,p')
\end{aligned} \tag{5.134} \label{disp_5.134}
$$

and define

$$
F_{2}(t,q,p')=F'(t,f_{q'}^{'}(t,q,p'),p'). \tag{5.135} \label{disp_5.135}
$$

Then the canonical transformation is given as partial derivatives of *F*$_{2}$:

$$
{(\partial_{1}F_{2}(t,q,p'))}_{i}=f_{p_{i}}^{'}(t,q,p') \tag{5.136} \label{disp_5.136}
$$

and

$$
{(\partial_{2}F_{2}(t,q,p'))}^{i}=f_{q_{i}^{'}}^{'}(t,q,p'). \tag{5.137} \label{disp_5.137}
$$

### **Relationship between** *F*$_{1}$ **and** *F*$_{2}$

For canonical transformations that can be described by both an *F*$_{1}$ and an *F*$_{2}$, there must be a relation between them. The alternative line integral expressions for the area integral are related. Consider the difference

$$
\begin{aligned}
& (F'(t,q',p')-F'(t,q_{0}^{'},p_{0}^{'}))-(F(t,q',p')-F(t,q_{0}^{'},p_{0}^{'})) \\
& \,\,\,\,\,\,\,\,=\int_{\gamma '}\sum_{i}p_{i}^{'}dq{'}^{i}+\int_{\gamma '}\sum_{i}q_{i}^{'}dp{'}^{i} \\
& \,\,\,\,\,\,\,=\int_{\gamma '}\sum_{i}d(p_{i}^{'}q{'}^{i}) \\
& \,\,\,\,\,\,\,=\sum_{i}(p')_{i}{(q')}^{i}-\sum_{i}{(p_{0}^{'})}_{i}{(q_{0}^{'})}^{i}.
\end{aligned} \tag{5.138} \label{disp_5.138}
$$

The functions *F* and *F*′ are related by an integrated term

$$
F'(t,q',p')-F(t,q',p')=p'q', \tag{5.139} \label{disp_5.139}
$$

as are *F*$_{1}$ and *F*$_{2}$:

$$
F_{2}(t,q,p')-F_{1}(t,q,q')=p'q'. \tag{5.140} \label{disp_5.140}
$$

The generating functions *F*$_{1}$ and *F*$_{2}$ are related by a Legendre transform:

$$
p'=-\partial_{2}F_{1}(t,q,q') \tag{5.141} \label{disp_5.141}
$$

$$
p'q'=-F_{1}(t,q,q')+F_{2}(t,q,p') \tag{5.142} \label{disp_5.142}
$$

$$
q'=\partial_{2}F_{2}(t,q,p'). \tag{5.143} \label{disp_5.143}
$$

We have passive variables *q* and *t*:

$$
-\partial_{1}F_{1}(t,q,q')+\partial_{1}F_{2}(t,q,p')=0 \tag{5.144} \label{disp_5.144}
$$

$$
-\partial_{0}F_{1}(t,q,q')+\partial_{0}F_{2}(t,q,p')=0. \tag{5.145} \label{disp_5.145}
$$

But *p* = ∂$_{1}$*F*$_{1}$(*t*, *q*, *q*′) from the first transformation, so

$$
p=\partial_{1}F_{2}(t,q,p'). \tag{5.146} \label{disp_5.146}
$$

Furthermore, since *H*′(*t*, *q*′, *p*′) − *H*(*t*, *q*, *p*) = ∂$_{0}$*F*$_{1}$(*t*, *q*, *q*′) we can conclude that

$$
H'(t,q',p')-H(t,q,p)=\partial_{0}F_{2}(t,q,p'). \tag{5.147} \label{disp_5.147}
$$

#### 5.4.3 Types of Generating Functions {#h3_5-4-3}

We have used generating functions of the form *F*$_{1}$(*t*, *q*, *q*′) to construct canonical transformations:

$$
p=\partial_{1}F_{1}(t,q,q') \tag{5.148}
$$

$$
p'=-\partial_{2}F_{1}(t,q,q') \tag{5.149} \label{disp_5.149}
$$

$$
H'(t,q',p')-H(t,q,p)=\partial_{0}F_{1}(t,q,q'). \tag{5.150} \label{disp_5.150}
$$

We can also construct canonical transformations with generating functions of the form *F*$_{2}$(*t*, *q*, *p*′), where the third argument of *F*$_{2}$ is the momentum in the primed system.{{< sidenote label="endnote_23" >}}The various generating functions are traditionally known by the names *F*$_{1}$, *F*$_{2}$, *F*$_{3}$, and *F*$_{4}$. Please don’t blame us.{{< /sidenote >}}

$$
p=\partial_{1}F_{2}(t,q,p') \tag{5.151} \label{disp_5.151}
$$

$$
q'=\partial_{2}F_{2}(t,q,p') \tag{5.152} \label{disp_5.152}
$$

$$
H'(t,q',p')-H(t,q,p)=\partial_{0}F_{2}(t,q,p') \tag{5.153} \label{disp_5.153}
$$

As in the *F*$_{1}$ case, to put the transformation in explicit form requires that appropriate inverse functions be constructed to allow the solution of the equations.

Similarly, we can construct two other forms for generating functions, named mnemonically enough *F*$_{3}$ and *F*$_{4}$:

$$
q=-\partial_{1}F_{3}(t,p,q') \tag{5.154}
$$

$$
p'=-\partial_{2}F_{3}(t,p,q') \tag{5.155}
$$

$$
H'(t,q',p')-H(t,q,p)=\partial_{0}F_{3}(t,p,q') \tag{5.156}
$$

and

$$
q=-\partial_{1}F_{4}(t,p,p') \tag{5.157}
$$

$$
q'=\partial_{2}F_{4}(t,p,p') \tag{5.158}
$$

$$
H'(t,q',p')-H(t,q,p)=\partial_{0}F_{4}(t,p,p') \tag{5.159}
$$

These four classes of generating functions are called *mixed-variable generating functions* because the canonical transformations they generate give a mixture of old and new variables in terms of a mixture of old and new variables.

In every case, if the generating function does not depend explicitly on time then the Hamiltonians are obtained from one another purely by composition with the appropriate canonical transformation. If the generating function depends on time, then there are additional terms.

The generating functions presented each treat the coordinates and momenta collectively. One could define more complicated generating functions for which the transformations of different degrees of freedom are specified by generating functions of different types.

#### 5.4.4 Point Transformations {#h3_5-4-4}

Point transformations can be represented in terms of a generating function of type *F*$_{2}$. Equations ([5.6](/book/sicm/05-canonical-transformations/#disp_5-6)), which define a canonical point transformation derived from a coordinate transformation *F*, are

$$
(t,q,p)=C(t,q',p')=(t,F(t,q'),p'{(\partial_{1}F(t,q'))}^{-1}). \tag{5.160} \label{disp_5.160}
$$

Let *S* be the inverse transformation of *F* with respect to the second argument

$$
q'=S(t,q), \tag{5.161} \label{disp_5.161}
$$

so that *q*′ = *S*(*t*, *F* (*t*, *q*′)). The momentum transformation that accompanies this coordinate transformation is

$$
p'=p{(\partial_{1}S(t,q))}^{-1}. \tag{5.162} \label{disp_5.162}
$$

We can find the generating function *F*$_{2}$ that gives this transformation by integrating equation ([5.152](/book/sicm/05-canonical-transformations/#disp_5-152)) to get

$$
F_{2}(t,q,p')=p'S(t,q)+\varphi (t,q). \tag{5.163} \label{disp_5.163}
$$

Substituting this into equation ([5.151](/book/sicm/05-canonical-transformations/#disp_5-151)), we get

$$
p=p'\partial_{1}S(t,q)+\partial_{1}\varphi (t,q). \tag{5.164} \label{disp_5.164}
$$

We do not need the freedom provided by *φ*, so we can set it equal to zero:

$$
F_{2}(t,q,p')=p'S(t,q), \tag{5.165} \label{disp_5.165}
$$

with

$$
p=p'\partial_{1}S(t,q). \tag{5.166} \label{disp_5.166}
$$

So this *F*$_{2}$ gives the canonical transformation of equations ([5.161](/book/sicm/05-canonical-transformations/#disp_5-161)) and ([5.162](/book/sicm/05-canonical-transformations/#disp_5-162)).

The canonical transformation for the coordinate transformation *S* is the inverse of the canonical transformation for *F*. By design *F* and *S* are inverses on the coordinate arguments. The identity function is *q* = *I*(*q*′) = *S*(*t*, *F* (*t*, *q*′)). Differentiating yields

$$
1=\partial_{1}S(t,F(t,q'))\partial_{1}F(t,q'), \tag{5.167} \label{disp_5.167}
$$

so

$$
\partial_{1}F(t,q')={(\partial_{1}S(t,F(t,q')))}^{-1}. \tag{5.168} \label{disp_5.168}
$$

Using this, the relation between the momenta ([5.166](/book/sicm/05-canonical-transformations/#disp_5-166)) is

$$
p=p'{(\partial_{1}F(t,q'))}^{-1}, \tag{5.169} \label{disp_5.169}
$$

showing that *F*$_{2}$ gives a point transformation equivalent to the point transformation ([5.160](/book/sicm/05-canonical-transformations/#disp_5-160)). So from this other point of view the point transformation is canonical.

The *F*$_{1}$ that corresponds to the *F*$_{2}$ for a point transformation is

$$
\begin{aligned}
F_{1}(t,q,q') & =F_{2}(t,q,p')-p'q' \\
 & =p'S(t,q)-p'q' \\
 & =0.
\end{aligned} \tag{5.170} \label{disp_5.170}
$$

This is why we could not use generating functions of type *F*$_{1}$ to construct point transformations.

### Polar and rectangular coordinates

A commonly required point transformation is the transition between polar coordinates and rectangular coordinates:

$$
\begin{aligned}
& x=r\,\cos \,\theta \\
& y=r\,\sin \,\theta.
\end{aligned} \tag{5.171} \label{disp_5.171}
$$

Using the formula for the generating function of a point transformation just derived, we find:

$$
F_{2}(t;r,\theta ;p_{x},p_{y})=[\begin{aligned}
p_{x} & p_{y}]\left( \begin{matrix}
r\,\cos \,\theta \\
r\,\sin \,\theta
\end{matrix} \right).
\end{aligned} \tag{5.172} \label{disp_5.172}
$$

So the full transformation is derived:

$$
\begin{aligned}
(x,y) & =\partial_{2}F_{2}(t;r,\theta ;p_{x},p_{y}) \\
 & =(r\,\cos \,\theta,r\,\sin \,\theta) \\
[p_{r},p_{\theta}] & =\partial_{1}F_{2}(t;r,\theta ;p_{x},p_{y}) \\
 & =[p_{x}\,\cos \,\theta +p_{y}\,\sin \,\theta,-p_{x}r\,\sin \,\theta +p_{y}r\,\cos \,\theta].
\end{aligned} \tag{5.173} \label{disp_5.173}
$$

We can isolate the rectangular coordinates to one side of the transformation and the polar coordinates to the other:

$$
\begin{aligned}
& p_{r}=\frac{1}{r}(p_{x}x+p_{y}y) \\
& p_{\theta}=-p_{x}y+p_{y}x.
\end{aligned} \tag{5.174} \label{disp_5.174}
$$

So, interpreted in terms of Newtonian vectors, $p_{r}=\hat{r}\cdot \vec{p}$ is the radial component of the linear momentum and $p_{\theta}=\|\vec{r}\times \vec{p}\|$ is the magnitude of the angular momentum. The point transformation is time independent, so the Hamiltonian transforms by composition.

### Rotating coordinates

A useful time-dependent point transformation is the transition to a rotating coordinate system. This is most easily accomplished in polar coordinates. Here we have

$$
\begin{aligned}
& r'=r \\
& \theta '=\theta -\Omega t,
\end{aligned} \tag{5.175} \label{disp_5.175}
$$

where Ω is the angular velocity of the rotating coordinate system. The generating function is

$$
F_{2}(t;r,\theta ;p_{r}^{'},p_{\theta}^{'})=[\begin{aligned}
p_{r}^{'} & p_{\theta}^{'}]
\end{aligned}\left( \begin{matrix}
r \\
\theta -\Omega t
\end{matrix} \right). \tag{5.176} \label{disp_5.176}
$$

This yields the transformation equations

$$
\begin{aligned}
r' & =r \\
\theta ' & =\theta -\Omega t \\
p_{r} & =p_{r}^{'} \\
p_{\theta} & =p_{\theta}^{'},
\end{aligned} \tag{5.177} \label{disp_5.177}
$$

which show that the momenta are the same in both coordinate systems. However, here the Hamiltonian is not a simple composition:

$$
H'(t;r',\theta ';p_{r}^{'},p_{\theta}^{'})=H(t;r',\theta '+\Omega t;p_{r}^{'},p_{\theta}^{'})-p_{\theta}^{'}\Omega. \tag{5.178} \label{disp_5.178}
$$

The Hamiltonians differ by the derivative of the generating function with respect to the time argument. In transforming to rotating coordinates, the values of the Hamiltonians differ by the product of the angular momentum and the angular velocity of the coordinate system. Notice that this addition to the Hamiltonian is the same as was found earlier ([5.45](/book/sicm/05-canonical-transformations/#disp_5-45)).

### Reducing the two-body problem to the one-body problem

In this example we illustrate how canonical transformations can be used to eliminate some of the degrees of freedom, leaving a problem with fewer degrees of freedom.

Suppose that only certain combinations of the coordinates appear in the Hamiltonian. We make a canonical transformation to a new set of phase-space coordinates such that these combinations of the old phase-space coordinates are some of the new phase-space coordinates. We choose other independent combinations of the coordinates to complete the set. The advantage is that these other independent coordinates do not appear in the new Hamiltonian, so the momenta conjugate to them are conserved quantities.

Let’s see how this idea enables us to reduce the problem of two gravitating bodies to the simpler problem of the relative motion of the two bodies. In the process we will discover that the momentum of the center of mass is conserved. This simpler problem is an instance of the Kepler problem. The Kepler problem is also encountered in the formulation of the more general *n*-body problem.

Consider the motion of two masses *m*$_{1}$ and *m*$_{2}$, subject only to a mutual gravitational attraction described by the potential *V* (*r*). This problem has six degrees of freedom. The rectangular coordinates of the particles are *x*$_{1}$ and *x*$_{2}$, with conjugate momenta *p*$_{1}$ and *p*$_{2}$. Each of these is a structure of the three rectangular components. The distance between the particles is *r* = ‖*x*$_{1}$ − *x*$_{2}$‖. The Hamiltonian for the two-body problem is

$$
H(t;x_{1},x_{2};p_{1},p_{2})=\frac{p_{1}^{2}}{2m_{1}}+\frac{p_{2}^{2}}{2m_{2}}+V(r). \tag{5.179} \label{disp_5.179}
$$

The gravitational potential energy depends only on the relative positions of the two bodies. We do not need to specify *V* further at this point.

Since the only combination of coordinates that appears in the Hamiltonian is *x*$_{2}$ − *x*$_{1}$, we choose new coordinates so that one of the new coordinates is this combination:

$$
x=x_{2}-x_{1}. \tag{5.180} \label{disp_5.180}
$$

To complete the set of new coordinates we choose another to be some independent linear combination

$$
X=ax_{1}+bx_{2}, \tag{5.181} \label{disp_5.181}
$$

where *a* and *b* are to be determined. We can use an *F*$_{2}$-type generating function

$$
F_{2}(t;x_{1},x_{2};p,P)=(x_{2}-x_{1})p+(ax_{1}+bx_{2})P, \tag{5.182} \label{disp_5.182}
$$

where *p* and *P* will be the new momenta conjugate to *x* and *X*, respectively. We deduce

$$
\begin{aligned}
& \,\,(x,X)=\partial_{2}F_{2}(t;x_{1},x_{2};p,P)=(x_{2}-x_{1},ax_{1}+bx_{2}) \\
& [p_{1},p_{2}]=\partial_{1}F_{2}(t;x_{1},x_{2};p,P)=[-p+aP,p+bP].
\end{aligned} \tag{5.183} \label{disp_5.183}
$$

We can solve these for the new momenta:

$$
P=\frac{p_{1}+p_{2}}{a+b} \tag{5.184} \label{disp_5.184}
$$

$$
p=\frac{ap_{2}-bp_{1}}{a+b}. \tag{5.185} \label{disp_5.185}
$$

The generating function is not time dependent, so the new Hamiltonian is the old Hamiltonian composed with the transformation:

$$
\begin{aligned}
H'(t;x,X;p,P) & =\frac{{(-p+aP)}^{2}}{2m_{1}}+\frac{{(p+bP)}^{2}}{2m_{2}}+V(\|x\|) \\
 & =\frac{p^{2}}{2m}+\frac{P^{2}}{2M}+V(\|x\|) \\
 & \,\,\,\,\,+(\frac{b}{m_{2}}-\frac{a}{m_{1}})pP,
\end{aligned} \tag{5.186} \label{disp_5.186}
$$

with the definitions

$$
\frac{1}{m}=\frac{1}{m_{1}}+\frac{1}{m_{2}} \tag{5.187} \label{disp_5.187}
$$

and

$$
\frac{1}{M}=\frac{a^{2}}{m_{1}}+\frac{b^{2}}{m_{2}}. \tag{5.188} \label{disp_5.188}
$$

We recognize *m* as the “reduced mass.”

Notice that if the term proportional to *pP* were not present then the *x* and *X* degrees of freedom would not be coupled at all, and furthermore, the *X* part of the Hamiltonian would be just the Hamiltonian of a free particle, which is easy to solve. The condition that the “cross terms” disappear is

$$
\frac{b}{m_{2}}-\frac{a}{m_{1}}=0, \tag{5.189} \label{disp_5.189}
$$

which is satisfied by

$$
\begin{aligned}
& a=cm_{1} \\
& b=cm_{2}
\end{aligned} \tag{5.190} \label{disp_5.190}
$$

for any *c*. For a transformation to be defined, *c* must be nonzero. So with this choice the Hamiltonian becomes

$$
H'(t;x,X;p,P)=H_{X}(t,X,P)+H_{x}(t,x,p) \tag{5.191} \label{disp_5.191}
$$

with

$$
H_{x}(t,x,p)=\frac{p^{2}}{2m}+V(r) \tag{5.192} \label{disp_5.192}
$$

and

$$
H_{X}(t,X,P)=\frac{P^{2}}{2M}. \tag{5.193} \label{disp_5.193}
$$

The reduced mass is the same as before, and now

$$
M=\frac{1}{c^{2}(m_{1}+m_{2})}. \tag{5.194} \label{disp_5.194}
$$

Notice that, without further specifying *c*, the problem has been separated into the problem of determining the relative motion of the two masses, and the problem of the other degrees of freedom. We did not need a priori knowledge that the center of mass might be important; in fact, only for a particular choice of *c* = (*m*$_{1}$ + *m*$_{2}$)$^{-1}$ does *X* become the center of mass.

### Epicyclic motion

It is often useful to compose a sequence of canonical transformations to make up the transformation we need for any particular mechanical problem. The transformations we have supplied are especially useful as components in these computations.

We will illustrate the use of canonical transformations to learn about planar motion in a central field. The strategy will be to consider perturbations of circular motion in the central field. The analysis will proceed by transforming to a rotating coordinate system that rides on a circular reference orbit, and then making approximations that restrict the analysis to orbits that differ from the circular orbit only slightly.

In rectangular coordinates we can easily write a Hamiltonian for the motion of a particle of mass *m* in a field defined by a potential energy that is a function only of the distance from the origin as follows:

$$
H(t;\,x,\,y;p_{x},p_{y})=\frac{p_{x}^{2}+p_{y}^{2}}{2m}+V(\sqrt{x^{2}+y^{2}}). \tag{5.195} \label{disp_5.195}
$$

In this coordinate system Hamilton’s equations are easy, and they are exactly what is needed to develop trajectories by numerical integration, but the expressions are not very illuminating:

$$
Dx\begin{aligned}
=\frac{p_{x}}{m} & (5.196)
\end{aligned} \label{disp_5.196}
$$

$$
Dy\begin{aligned}
=\frac{p_{y}}{m} & (5.197)
\end{aligned} \label{disp_5.197}
$$

$$
Dp_{x}\begin{aligned}
=-DV(\sqrt{x^{2}+y^{2}})\frac{x}{\sqrt{x^{2}+y^{2}}} & (5.198)
\end{aligned} \label{disp_5.198}
$$

$$
Dp_{y}\begin{aligned}
=-DV(\sqrt{x^{2}+y^{2}})\frac{y}{\sqrt{x^{2}+y^{2}}}. & (5.199)
\end{aligned} \label{disp_5.199}
$$

We can learn more by converting to polar coordinates centered on the source of our field:

$$
x=r\cos \varphi \tag{5.200} \label{disp_5.200}
$$

$$
y=r\sin \varphi. \tag{5.201} \label{disp_5.201}
$$

This coordinate system explicitly incorporates the geometrical symmetry of the potential energy. Extending this coordinate transformation to a point transformation, we can write the new Hamiltonian as:

$$
H'(t;\,r,\,\varphi ;\,p_{r},\,p_{\varphi})=\frac{p_{r}^{2}}{2m}+\frac{p_{\varphi}^{2}}{2mr^{2}}+V(r). \tag{5.202} \label{disp_5.202}
$$

We can now write Hamilton’s equations in these new coordinates, and they are much more illuminating than the equations expressed in rectangular coordinates:

$$
Dr=\frac{p_{r}}{m} \tag{5.203} \label{disp_5.203}
$$

$$
D\varphi =\frac{p_{\varphi}}{mr^{2}} \tag{5.204} \label{disp_5.204}
$$

$$
Dp_{r}=\frac{p_{\varphi}^{2}}{mr^{3}}-DV(r) \tag{5.205} \label{disp_5.205}
$$

$$
Dp_{\varphi}=0. \tag{5.206} \label{disp_5.206}
$$

The angular momentum *p$_{\varphi}$* is conserved, and we are free to choose its constant value, so *Dφ* depends only on *r*. We also see that we can establish a circular orbit at any radius *R*$_{0}$: we choose *p$_{\varphi}$* = *p*$_{\varphi 0}$ so that $p_{\varphi 0}^{2}/(mR_{0}^{3})-DV(R_{0})=0$. This will ensure that *Dp$_{r}$* = 0, and thus *Dr* = 0. The square of the angular velocity of this circular orbit is

$$
\Omega^{2}\begin{aligned}
=\frac{DV(R_{0})}{mR_{0}}. & (5.207)
\end{aligned} \label{disp_5.207}
$$

It is instructive to consider how orbits that are close to the circular orbit differ from the circular orbit. This is best done in rotating coordinates in which a body moving in the circular orbit is a stationary point at the origin. We can do this by converting to coordinates that are rotating with the circular orbit and centered on the orbiting body. We proceed in three stages. First we will transform to a polar coordinate system that is rotating at angular velocity Ω. Then we will return to rectangular coordinates, and finally, we will shift the coordinates so that the origin is on the reference circular orbit.

We start by examining the system in rotating polar coordinates. This is a time-dependent coordinate transformation:

$$
r'\begin{aligned}
=r & (5.208)
\end{aligned} \label{disp_5.208}
$$

$$
\varphi '\begin{aligned}
=\varphi -\Omega t & (5.209)
\end{aligned} \label{disp_5.209}
$$

$$
p_{r}^{'}\begin{aligned}
=pr & (5.210)
\end{aligned} \label{disp_5.210}
$$

$$
p_{\varphi}^{'}\begin{aligned}
=p_{\varphi}. & (5.211)
\end{aligned} \label{disp_5.211}
$$

Using equation ([5.178](/book/sicm/05-canonical-transformations/#disp_5-178)), we can write the new Hamiltonian directly:

$$
H''(t;r',\,\varphi ';p_{r}^{'},p_{\varphi}^{'})\begin{aligned}
=\frac{p_{r}^{'2}}{2m}+\frac{p_{\varphi}^{'2}}{2mr{'}^{2}}+V(r')-p_{\varphi}^{'}\Omega. & (5.212)
\end{aligned} \label{disp_5.212}
$$

*H*″ is not time dependent, and therefore it is conserved. It is not the sum of the potential energy and the kinetic energy. Energy is not conserved in the moving coordinate system, but what is conserved here is a new quantity, the *Jacobi constant*, that combines the energy with the product of the angular momentum of the particle in the new coordinate and the angular velocity of the coordinate system. We will want to keep track of this term.

Next, we return to rectangular coordinates, but they are rotating with the reference circular orbit:

$$
x'=r'\cos \varphi ' \tag{5.213} \label{disp_5.213}
$$

$$
y'=r'\sin \varphi ' \tag{5.214} \label{disp_5.214}
$$

$$
p_{x}^{'}=p_{r}^{'}\cos \varphi '-\frac{p_{\varphi}^{'}}{r'}\sin \varphi ' \tag{5.215} \label{disp_5.215}
$$

$$
p_{y}^{'}=p_{r}^{'}\sin \varphi '+\frac{p_{\varphi}^{'}}{r'}\cos \varphi '. \tag{5.216} \label{disp_5.216}
$$

The Hamiltonian is

$$
\begin{aligned}
& H'''(t;\,x',\,y';\,p_{x}^{'},\,p_{y}^{'}) \\
& \,\,\,=\frac{p_{x}^{'2}+p_{y}^{'2}}{2m}+\Omega (y'p_{x}^{'}-x'p_{y}^{'})+V(\sqrt{x{'}^{2}+y{'}^{2}}).
\end{aligned} \tag{5.217} \label{disp_5.217}
$$

With one more quick manipulation we shift the coordinate system so that the origin is out on our circular orbit. We define new rectangular coordinates *ξ* and *η* with the following simple canonical transformation of coordinates and momenta:

$$
\xi =x'-R_{0} \tag{5.218} \label{disp_5.218}
$$

$$
\eta =y' \tag{5.219} \label{disp_5.219}
$$

$$
p_{\xi}=p_{x}^{'} \tag{5.220} \label{disp_5.220}
$$

$$
p_{\eta}=p_{y}^{'}. \tag{5.221} \label{disp_5.221}
$$

In this final coordinate system the Hamiltonian is

$$
\begin{aligned}
H''''(t;\,\xi,\,\eta ;p_{\xi},p_{\eta})= & \frac{p_{\xi}^{2}+p_{\eta}^{2}}{2m}+\Omega (\eta p_{\xi}-(\xi +R_{0})p_{\eta}) \\
 & +V(\sqrt{{(\xi +R_{0})}^{2}+\eta^{2}}),
\end{aligned} \tag{5.222} \label{disp_5.222}
$$

and Hamilton’s equations are uselessly complicated, but the next step is to consider only trajectories for which the coordinates *ξ* and *η* are small compared with *R*$_{0}$. Under this assumption we will be able to construct approximate equations of motion for these trajectories that are linear in the coordinates, thus yielding simple analyzable motion. To this point we have made no approximations. The equations above are perfectly accurate for any trajectories in a central field.

The idea is to expand the potential-energy term in the Hamiltonian as a series and to discard any term higher than second-order in the coordinates, thus giving us first-order-accurate Hamilton’s equations:

$$
U(\xi,\eta)=V(\sqrt{{(\xi +R_{0})}^{2}+\eta^{2}}) \tag{5.223} \label{disp_5.223}
$$

$$
=V(R_{0}+\xi +\frac{\eta^{2}}{2R_{0}}+...) \tag{5.224} \label{disp_5.224}
$$

$$
\begin{aligned}
& =V(R_{0})+DV(R_{0})(\xi +\frac{\eta^{2}}{2R_{0}}) \\
& \,\,\,\,\,\,+D^{2}V(R_{0})\frac{\xi^{2}}{2}+\cdots.
\end{aligned} \tag{5.225} \label{disp_5.225}
$$

So the (negated) generalized forces are

$$
\partial_{0}U(\xi,\eta)\begin{aligned}
=DV(R_{0})+D^{2}V(R_{0})\xi +\cdots & (5.226)
\end{aligned} \label{disp_5.226}
$$

$$
\partial_{1}U(\xi,\eta)\begin{aligned}
=DV(R_{0})\frac{\eta}{R_{0}}+\cdots. & (5.227)
\end{aligned} \label{disp_5.227}
$$

With this expansion we obtain the linearized Hamilton’s equations:

$$
D\xi =\frac{p_{\xi}}{m}+\Omega \eta \tag{5.228} \label{disp_5.228}
$$

$$
D\eta =\frac{p_{\eta}}{m}-\Omega (\xi +R_{0}) \tag{5.229} \label{disp_5.229}
$$

$$
Dp_{\xi}=-DV(R_{0})-D^{2}V(R_{0})\xi +\cdots +\Omega p_{\eta} \tag{5.230} \label{disp_5.230}
$$

$$
Dp_{\eta}=-DV(R_{0})\frac{\eta}{R_{0}}+...-\Omega p_{\xi}. \tag{5.231} \label{disp_5.231}
$$

Of course, once we have linear equations we know how to solve them exactly. Because the linearized Hamiltonian is conserved we cannot get exponential expansion or collapse, so the possible solutions are quite limited. It is instructive to convert these equations into a second-order system. We use Ω$^{2}$ = *DV*(*R*$_{0}$)/(*mR*$_{0}$), equation ([5.207](/book/sicm/05-canonical-transformations/#disp_5-207)), to eliminate the *DV* terms:

$$
D^{2}\xi -2\Omega D\eta =(\Omega^{2}-\frac{D^{2}V(R_{0})}{m})\xi \tag{5.232} \label{disp_5.232}
$$

$$
D^{2}\eta +2\Omega D\xi =0. \tag{5.233} \label{disp_5.233}
$$

Combining these, we find

$$
D^{3}\xi +\omega^{2}D\xi =0, \tag{5.234} \label{disp_5.234}
$$

where

$$
\omega^{2}=3\Omega^{2}+\frac{D^{2}V(R_{0})}{m}. \tag{5.235} \label{disp_5.235}
$$

Thus we have a simple harmonic oscillator with frequency *ω* as one of the components of the solution. The general solution has three parts:

$$
\left( \begin{matrix}
\xi (t) \\
\eta (t)
\end{matrix} \right)=\eta_{0}\left( \begin{matrix}
0 \\
1
\end{matrix} \right) \tag{5.236} \label{disp_5.236}
$$

$$
+\xi_{0}\left( \begin{matrix}
1 \\
-2At
\end{matrix} \right) \tag{5.237} \label{disp_5.237}
$$

$$
+C_{0}\left( \begin{matrix}
\sin (\omega t+\varphi_{0}) \\
\frac{2\Omega}{\omega}\cos (\omega t+\varphi_{0})
\end{matrix} \right) \tag{5.238} \label{disp_5.238}
$$

where

$$
A=\frac{\Omega^{2}m-D^{2}V(R_{0})}{4\Omega m}. \tag{5.239} \label{disp_5.239}
$$

The constants *η*$_{0}$, *ξ*$_{0}$, *C*$_{0}$, and *φ*$_{0}$ are determined by the initial conditions. If *C*$_{0}$ = 0, the particle of interest is on a circular trajectory, but not necessarily the same one as the reference trajectory. If *C*$_{0}$ = 0 and *ξ*$_{0}$ = 0, we have a “fellow traveler,” a particle in the same circular orbit as the reference orbit but with different phase. If *C*$_{0}$ = 0 and *η*$_{0}$ = 0, we have a particle in a circular orbit that is interior or exterior to the reference orbit and shearing away from the reference orbit. The shearing is due to the fact that the angular velocity for a circular orbit varies with the radius. The constant *A* gives the rate of shearing at each radius. If both *η*$_{0}$ = 0 and *ξ*$_{0}$ = 0 but *C*$_{0}$ ≠ 0, then we have “epicyclic motion.” A particle in a nearly circular orbit may be seen to move in an ellipse around the circular reference orbit. The ellipse will be elongated in the direction of circular motion by the factor 2Ω/*ω*, and it will rotate in the direction opposite to the direction of the circular motion. The initial phase of the epicycle is *φ*$_{0}$. Of course, any combination of these solutions may exist.

The epicyclic frequency *ω* and the shearing rate *A* are determined by the force law (the radial derivative of the potential energy). For a force law proportional to a power of the radius,

$$
F\propto r^{1-n}, \tag{5.240} \label{disp_5.240}
$$

the epicyclic frequency is related to the orbital frequency by

$$
\frac{\omega}{\Omega}=2\sqrt{1-\frac{n}{4}} \tag{5.241} \label{disp_5.241}
$$

and the shearing rate is

$$
\frac{A}{\Omega}=\frac{n}{4}. \tag{5.242} \label{disp_5.242}
$$

For a few particular integer force laws we see:

{{< fig src="images/sicm/Art_P1145.jpg" alt="Figure" >}}{{< /fig >}}

We can get some insight into the kinds of orbits produced by the epicyclic approximation by looking at a few examples. For some force laws we have integer ratios of epicyclic frequency to orbital frequency. In those cases we have closed orbits. For an inverse-square force law (*n* = 3) we get elliptical orbits with the center of the field at a focus of the ellipse. [Figure 5.3](#fig-fig_5-3) shows how an approximation to such an orbit can be constructed by superposition of the motion on an elliptical epicycle with the motion of the same frequency on a circle. If the force is proportional to the radius (*n* = 0) we get a two-dimensional harmonic oscillator. Here the epicyclic frequency is twice the orbital frequency. [Figure 5.4](#fig-fig_5-4) shows how this yields elliptical orbits that are centered on the source of the central force. An orbit is closed when *ω*/Ω is a rational fraction. If the force is proportional to the −3/4 power of the radius, the epicyclic frequency is 3/2 the orbital frequency. This yields the three-lobed pattern seen in [figure 5.5](/book/sicm/05-canonical-transformations/#fig-fig_5-5). For other force laws the orbits predicted by this analysis are multi-lobed patterns produced by precessing approximate ellipses. Most of the cases have incommensurate epicyclic and orbital frequencies, leading to orbits that do not close in finite time.

{{< fig src="images/sicm/Art_P1146.jpg" label="fig:Fig_5-3" alt="Figure 5.3 Epicyclic construction of an approximate orbit for F ∝ r −2 . The large dotted circle is the reference circular orbit and the dotted ellipses are the epicycles. The epicycles are twice as long as they are wide. The solid ellipse " short="Epicyclic construction of an approximate orbit for F ∝ r −2 " >}}Epicyclic construction of an approximate orbit for *F* ∝ *r*$^{-2}$. The large dotted circle is the reference circular orbit and the dotted ellipses are the epicycles. The epicycles are twice as long as they are wide. The solid ellipse is the approximate trajectory produced by a particle moving on the epicycles. The sense of orbital motion is counterclockwise, and the epicycles are rotating clockwise. The arrows represent the increment of velocity contributed by the epicycle to the circular reference orbit.{{< /fig >}}

{{< fig src="images/sicm/Art_P1147.jpg" label="fig:Fig_5-4" alt="Figure 5.4 Epicyclic construction of an approximate orbit for F ∝ r . The large dotted circle is the reference circular orbit and the small dotted circles are the epicycles. The solid ellipse is the approximate trajectory produced by a part" short="Epicyclic construction of an approximate orbit for F ∝ r " >}}Epicyclic construction of an approximate orbit for *F* ∝ *r*. The large dotted circle is the reference circular orbit and the small dotted circles are the epicycles. The solid ellipse is the approximate trajectory produced by a particle moving on the epicycles. The sense of orbital motion is counterclockwise, and the epicycles are rotating clockwise. The arrows represent the increment of velocity contributed by the epicycle to the circular reference orbit.{{< /fig >}}

{{< fig src="images/sicm/Art_P1148.jpg" label="fig:Fig_5-5" alt="Figure 5.5 Epicyclic construction of an approximate orbit for F ∝ r −3/4 . The large dotted circle is the reference circular orbit and the dotted ellipses are the epicycles. The epicycles have a 4:3 ratio of length to width. The solid trefo" short="Epicyclic construction of an approximate orbit for F ∝ r −3/4 " >}}Epicyclic construction of an approximate orbit for *F* ∝ *r*$^{-3/4}$. The large dotted circle is the reference circular orbit and the dotted ellipses are the epicycles. The epicycles have a 4:3 ratio of length to width. The solid trefoil is the approximate trajectory produced by a particle moving on the epicycles. The sense of orbital motion is counterclockwise, and the epicycles are rotating clockwise. The arrows represent the increment of velocity contributed by the epicycle to the circular reference orbit.{{< /fig >}}

{{< fig src="images/sicm/Art_P1149.jpg" label="fig:Fig_5-6" alt="Figure 5.6 The numerically integrated orbit of a particle with a force law F ∝ r −2.3 . For this law the ratio of the epicyclic frequency to the orbital frequency is about .83666—close to 5/6, but not quite. This is manifest in the nearly f" short="The numerically integrated orbit of a particle with a force law F ∝ r −2.3 " >}}The numerically integrated orbit of a particle with a force law *F* ∝ *r*$^{-2.3}$. For this law the ratio of the epicyclic frequency to the orbital frequency is about .83666—close to 5/6, but not quite. This is manifest in the nearly five-fold symmetry of the rosette-like shape and the fact that one must cross approximately six orbits to get from the inside to the outside of the rosette.{{< /fig >}}

The epicyclic approximation gives a very good idea of what actual orbits look like. [Figure 5.6](#fig-fig_5-6), drawn by numerical integration of the orbit produced by integrating the original rectangular equations of motion for a particle in the field, shows the rosette-type picture characteristic of incommensurate epicyclic and orbital frequencies for an *F* = −*r*$^{-2.3}$ force law.

We can directly compare a numerically integrated system with one of our epicyclic approximations. For example, the result of numerically integrating our *F* ∝ *r*$^{-3/4}$ system is very similar to the picture we obtained by epicycles. (See [figure 5.7](/book/sicm/05-canonical-transformations/#fig-fig_5-7) and compare it with [figure 5.5](/book/sicm/05-canonical-transformations/#fig-fig_5-5).)

#### Exercise 5.11: Collapsing orbits {#Exe_5-11}

What exactly happens as the force law becomes steeper? Investigate this by sketching the contours of the Hamiltonian in *r*, *p$_{r}$* space for various values of the force-law exponent, *n*. For what values of *n* are there stable circular orbits? In the case that there are no stable circular orbits, what happens to circular and other noncircular orbits? How are these results consistent with Liouville’s theorem and the nonexistence of attractors in Hamiltonian systems?

{{< fig src="images/sicm/Art_P1150.jpg" label="fig:Fig_5-7" alt="Figure 5.7 The numerically integrated orbit of a particle with a force law F ∝ r −3/4 . For this law the ratio of the epicyclic frequency to the orbital frequency is exactly 3/2. This is manifest in the three-fold symmetry of the rosette-li" short="The numerically integrated orbit of a particle with a force law F ∝ r −3/4 " >}}The numerically integrated orbit of a particle with a force law *F* ∝ *r*$^{-3/4}$. For this law the ratio of the epicyclic frequency to the orbital frequency is exactly 3/2. This is manifest in the three-fold symmetry of the rosette-like shape and the fact that one must cross two orbits to get from the inside to the outside of the rosette.{{< /fig >}}

#### 5.4.5 Total Time Derivatives {#h3_5-4-5}

The addition of a total time derivative to a Lagrangian leads to the same Lagrange equations. However, the two Lagrangians have different momenta, and they lead to different Hamilton’s equations. Here we find out how to represent the corresponding canonical transformation with a generating function.

Let’s restate the result about total time derivatives and Lagrangians from the first chapter. Consider some function *G*(*t*, *q*) of time and coordinates. We have shown that if *L* and *L*′ are related by

$$
L'(t,q,\dot{q})=L(t,q,\dot{q})+\partial_{0}G(t,q)+\partial_{1}G(t,q)\dot{q} \tag{5.243} \label{disp_5.243}
$$

then the Lagrange equations of motion are the same. The generalized coordinates used in the two Lagrangians are the same, but the momenta conjugate to the coordinates are different. In the usual way, define

$$
\mathcal{P}\begin{aligned}
(t,q,\dot{q})=\partial_{2}L(t,q,\dot{q}) & (5.244)
\end{aligned} \label{disp_5.244}
$$

and

$$
\mathcal{P}'\begin{aligned}
(t,q,\dot{q})=\partial_{2}L'(t,q,\dot{q}). & (5.245)
\end{aligned} \label{disp_5.245}
$$

So we have

$$
\mathcal{P}'\begin{aligned}
(t,q,\dot{q})=\mathcal{P}(t,q,\dot{q})+\partial_{1}G(t,q). & (5.246)
\end{aligned} \label{disp_5.246}
$$

Evaluated on a trajectory, we have

$$
p'\begin{aligned}
(t)=p(t)+\partial_{1}G(t,q(t)). & (5.247)
\end{aligned} \label{disp_5.247}
$$

This transformation is a special case of an *F*$_{2}$-type transformation. Let

$$
F_{2}\begin{aligned}
(t,q,p')=qp'-G(t,q); & (5.248)
\end{aligned} \label{disp_5.248}
$$

then the associated transformation is

$$
q'=\partial_{2}F_{2}(t,\,q,\,\,p')=q \tag{5.249} \label{disp_5.249}
$$

$$
p=\partial_{1}F_{2}(t,q,p')=p'-\partial_{1}G(t,q) \tag{5.250} \label{disp_5.250}
$$

$$
\begin{aligned}
H'(t,q',p') & =H(t,q,p)+\partial_{0}F_{2}(t,q,p') \\
 & =H(t,q,p)-\partial_{0}G(t,q).
\end{aligned} \tag{5.251} \label{disp_5.251}
$$

Explicitly, the new Hamiltonian is

$$
H'(t,q',p')=H(t,q',p'-\partial_{1}G(t,q'))-\partial_{0}G(t,q'), \tag{5.252} \label{disp_5.252}
$$

where we have used the fact that *q* = *q*′. The transformation is interesting in that the coordinate transformation is the identity transformation, but the new and old momenta are not the same, even in the case in which *G* has no explicit time dependence. Suppose we have a Hamiltonian of the form

$$
H(t,x,p)=\frac{p^{2}}{2m}+V(x); \tag{5.253} \label{disp_5.253}
$$

then the transformed Hamiltonian is

$$
H'(t,x',p')=\frac{{(p'-\partial_{1}G(t,x'))}^{2}}{2m}+V(x')-\partial_{0}G(t,x'). \tag{5.254} \label{disp_5.254}
$$

We see that this transformation may be used to modify terms in the Hamiltonian that are linear in the momenta. Starting from *H*, the transformation introduces linear momentum terms; starting from *H*′, the transformation eliminates the linear terms.

### Driven pendulum

We illustrate the use of this transformation with the driven pendulum. The Hamiltonian for the driven pendulum derived from the *T* − *V* Lagrangian (see [section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2)) is

$$
\begin{aligned}
& H(t,\theta,p_{\theta}) \\
& \,\,\,\,\,\,\,=\frac{p_{\theta}^{2}}{2ml^{2}}-glm\cos \theta \\
& \,\,\,\,\,\,\,\,\,\,\,\,+gmy_{s}(t)-\frac{p_{\theta}}{l}\sin \theta Dy_{s}(t)-\frac{m}{2}{(\cos \theta)}^{2}{(Dy_{s}(t))}^{2},
\end{aligned} \tag{5.255} \label{disp_5.255}
$$

where *y$_{s}$* is the drive function. The Hamiltonian is rather messy, and includes a term that is linear in the angular momentum with a coefficient that depends on both the angular coordinate and the time. Let’s see what happens if we apply our transformation to the problem to eliminate the linear term. We can identify the transformation function *G* by requiring that the linear term in momentum be killed:

$$
G(t,\theta)=-ml\cos \theta Dy_{s}(t). \tag{5.256} \label{disp_5.256}
$$

The transformed momentum is

$$
p_{\theta}^{'}=p_{\theta}\begin{aligned}
+ml\sin \theta Dy_{s}(t), & (5.257)
\end{aligned} \label{disp_5.257}
$$

and the transformed Hamiltonian is

$$
\begin{aligned}
H'(t,\theta,p_{\theta}^{'})= & \frac{{(p_{\theta}^{'})}^{2}}{2ml^{2}}-ml(g+D^{2}y_{s})\cos \theta \\
 & +gmy_{s}(t)-\frac{m}{2}{(y_{s}(t))}^{2}.
\end{aligned} \tag{5.258} \label{disp_5.258}
$$

Dropping the last two terms, which do not affect the equations of motion, we find

$$
H'(t,\theta,p_{\theta}^{'})=\frac{{(p_{\theta}^{'})}^{2}}{2ml^{2}}-ml(g+D^{2}y_{s})\cos \theta. \tag{5.259} \label{disp_5.259}
$$

So we have found, by a straightforward canonical transformation, a Hamiltonian for the driven pendulum with the rather simple form of a pendulum with gravitational acceleration that is modified by the acceleration of the pivot. It is, in fact, the Hamiltonian that corresponds to the alternative form of the Lagrangian for the driven pendulum that we found earlier by inspection (see equation [1.120](/book/sicm/01-lagrangian-mechanics/#disp_1-120)). Here the derivation is by a simple canonical transformation, motivated by a desire to eliminate unwanted terms that are linear in the momentum.

#### Exercise 5.12: Construction of generating functions {#Exe_5-12}

Suppose that canonical transformations

$$
(t,q,p)=C_{a}(t,q',p')\,\text{and}\,(t,q',p')=C_{b}(t,q'',p'')
$$

are generated by two *F*$_{1}$-type generating functions, *F*$_{1a}$(*t*, *q*, *q*′) and *F*$_{1b}$(*t*, *q*′, *q*″).

**a.** Show that the generating function for the inverse transformation of *C$_{a}$* is *F*$_{1c}$(*t*, *q*′, *q*) = −*F*$_{1a}$(*t*, *q*, *q*′).

**b.** Define a new kind of generating function,

*F$_{x}$*(*t*, *q*, *q*′, *q*″) = *F*$_{1a}$(*t*, *q*, *q*′) + *F*$_{1b}$(*t*, *q*′, *q*″).

We see that

*p* = ∂$_{1}$*F*$_{x}$(*t*, *q*, *q*′, *q*″) = ∂$_{1}$*F*$_{1a}$(*t*, *q*, *q*′)

*p*″ = −∂$_{3}$*F$_{x}$*(*t*, *q*, *q*′, *q*″) = −∂$_{2}$*F*$_{1b}$(*t*, *q*′, *q*″)

Show that ∂$_{2}$*F*$_{x}$ = 0, allowing a solution to eliminate *q*′.

**c.** Using the formulas for *p* and *p*″ above, and the result from part **b**, Show that *F$_{x}$* is an appropriate generating function for the composition transformation *C*$_{a}$ ∘ *C*$_{b}$.

#### Exercise 5.13: Linear canonical transformations {#Exe_5-13}

We consider systems with two degrees of freedom and transformations for which the Hamiltonian transforms by composition.

**a.** Consider the linear canonical transformations that are generated by

$$
F_{2}(t;x_{1},x_{2};p_{1}^{'},p_{2}^{'})=p_{1}^{'}ax_{1}+p_{1}^{'}bx_{2}+p_{2}^{'}cx_{1}+p_{2}^{'}dx_{2}.
$$

Show that these transformations are just the point transformations, and that the corresponding *F*$_{1}$ is zero.

**b.** Other linear canonical transformations can be generated by

$$
F_{1}(t;x_{1},x_{2};x_{1}^{'},x_{2}^{'})=x_{1}^{'}ax_{1}+x_{1}^{'}bx_{2}+x_{2}^{'}cx_{1}+x_{2}^{'}dx_{2}.
$$

Surely we can make even more generators by constructing *F*$_{3}$- and *F*$_{4}$-type transformations analogously. Are all of the linear canonical transformations obtainable in this way? If not, show one that cannot be so generated.

**c.** Can all linear canonical transformations be generated by compositions of transformations generated by the functions shown in parts **a** and **b** above?

**d.** How many independent parameters are necessary to specify all possible linear canonical transformations for systems with two degrees of freedom?

#### Exercise 5.14: Integral invariants {#Exe_5-14}

Consider the linear canonical transformation for a system with two degrees of freedom generated by the function

$$
F_{1}(t;x_{1},x_{2};x_{1}^{'},x_{2}^{'})=x_{1}^{'}ax_{1}+x_{1}^{'}bx_{2}+x_{2}^{'}cx_{1}+x_{2}^{'}dx_{2},
$$

and the general parallelogram with a vertex at the origin and with adjacent sides starting at the origin and extending to the phase-space points (*x*$_{1a}$, *x*$_{2a}$, *p*$_{1a}$, *p*$_{2a}$) and (*x*$_{1b}$, *x*$_{2b}$, *p*$_{1b}$, *p*$_{2b}$).

**a.** Find the area of the given parallelogram and the area of the target parallelogram under the canonical transformation. Notice that the area of the parallelogram is not preserved.

**b.** Find the areas of the projections of the given parallelogram and the areas of the projections of the target under canonical transformation. Show that the sum of the areas of the projections on the action-like planes is preserved.

#### Exercise 5.15: Standard-map generating function {#Exe_5-15}

Find a generating function for the standard map (see [exercise 5.8](/book/sicm/05-canonical-transformations/#Exe_5-8) on page 357).

## 5.5 Extended Phase Space {#h1-32}

In this section we show that we can treat time as just another coordinate if we wish. Systems described by a time-dependent Hamiltonian may be recast in terms of a time-independent Hamiltonian with an extra degree of freedom. An advantage of this view is that what was a time-dependent canonical transformation can be treated as a time-independent transformation, where there are no additional conditions for adjusting the Hamiltonian.

Suppose that we have some system characterized by a time-dependent Hamiltonian, for example, a periodically driven pendulum. We may imagine that there is some extremely massive oscillator, unperturbed by the motion of the relatively massless pendulum, that produces the drive. Indeed, we may think of time itself as the coordinate of an infinitely massive particle moving uniformly and driving everything else. We often consider the rotation of the Earth as exactly such a stable time reference when performing short-time experiments in the laboratory.

More formally, consider a dynamical system with *n* degrees of freedom, whose behavior is described by a possibly time-dependent Lagrangian *L* with corresponding Hamiltonian *H*. We make a new dynamical system with *n* + 1 degrees of freedom by extending the generalized coordinates to include time and introducing a new independent variable. We also extend the generalized velocities to include a velocity for the time coordinate. In this new *extended state space* the coordinates are redundant, so there is a constraint relating the time coordinate to the new independent variable.

We relate the original dynamical system to the extended dynamical system as follows: Let *q* be a coordinate path. Let (*q$_{e}$*, *t*) : *τ* ↦ (*q$_{e}$*(*τ*), *t*(*τ*)) be a coordinate path in the extended system where *τ* is the new independent variable. Then *q$_{e}$* = *q* ∘ *t*, or *q$_{e}$*(*τ*) = *q*(*t*(*τ*)). Consequently, if *v* = *Dq* is the velocity along a path then *v$_{e}$*(*τ*) = *Dq$_{e}$*(*τ*) = *Dq*(*t*(*τ*)) · *Dt*(*τ*) = *v*(*t*(*τ*)) · *v$_{t}$*(*τ*).

We can find a Lagrangian for the extended system by requiring that the value of the action be unchanged. Introduce the extended Lagrangian action

$$
S_{e}[q_{e},t](\tau_{1},\tau_{2})=\int_{\tau_{1}}^{\tau_{2}}(L_{e}\circ \Gamma [q_{e},t]), \tag{5.260} \label{disp_5.260}
$$

with

$$
L_{e}(\tau ;q_{e},t;v_{e},v_{t})=L(t,q_{e},v_{e}/v_{t})v_{t}. \tag{5.261} \label{disp_5.261}
$$

We have

$$
S[q](t(\tau_{1}),t(\tau_{2}))=S_{e}[q\circ t,t](\tau_{1},\tau_{2}). \tag{5.262} \label{disp_5.262}
$$

The extended system is subject to a constraint that relates the time to the new independent variable. We assume the constraint is of the form *φ*(*τ*; *q$_{e}$*, *t*; *v$_{e}$*, *v$_{t}$*) = *t* − *f*(*τ*) = 0. The constraint is a holonomic constraint involving the coordinates and time, so we can incorporate this constraint by augmenting the Lagrangian:{{< sidenote label="endnote_24" >}}We augment the Lagrangian with the total time derivative of the constraint so that the Legendre transform will be well defined.{{< /sidenote >}}

$$
\begin{aligned}
& L_{e}^{'}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,\,=L_{e}(\tau ;q_{e},t;v_{e},v_{t})+v_{\lambda}(v_{t}-Df(\tau)) \\
& \,\,\,\,\,\,\,=L(t,q_{e},v_{e}/v_{t})v_{t}+v_{\lambda}(v_{t}-Df(\tau)).
\end{aligned} \tag{5.263} \label{disp_5.263}
$$

The Lagrange equations of $L_{e}^{'}$ for *q$_{e}$* are satisfied for the paths *q* ∘ *t* where *q* is any path that satisfies the original Lagrange equations of *L*.

The momenta conjugate to the coordinates are

$$
\begin{aligned}
& \mathcal{P}_{e}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,\,=\partial_{2,0}L_{e}^{'}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,\,=\partial_{2}L(t,q_{e},v_{e}/v_{t}) \\
& \,\,\,\,\,\,\,=\mathcal{P}(t,q_{e},v_{e}/v_{t})
\end{aligned} \tag{5.264} \label{disp_5.264}
$$

$$
\begin{aligned}
& \mathcal{P}_{t}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,=\partial_{2,1}L_{e}^{'}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,\,=L(t,q_{e},v_{e}/v_{t})-\partial_{2}L(t,q_{e},v_{e}/v_{t})(v_{e}/v_{t})+v_{\lambda} \\
& \,\,\,\,\,\,\,=-\mathcal{E}(t,q_{e},v_{e}/v_{t})+v_{\lambda}
\end{aligned} \tag{5.265} \label{disp_5.265}
$$

$$
\begin{aligned}
& \mathcal{P}_{\lambda}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,\,=\partial_{2,2}L_{e}^{'}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,\,=v_{t}-Df(\tau).
\end{aligned} \tag{5.266} \label{disp_5.266}
$$

So the extended momenta have the same values as the original momenta at the corresponding states. The momentum conjugate to the time coordinate is the negation of the energy plus *v$_{\lambda}$*. The momentum conjugate to *λ* is the constraint, which must be zero.

Next we carry out the transformation to the corresponding Hamiltonian formulation. First, note that the Lagrangian *L$_{e}$* is a homogeneous form of degree one in the velocities. Thus, by Euler’s theorem,

$$
\partial_{2}L_{e}(\tau ;q_{e},t;v_{e},v_{t})\cdot (v_{e},v_{t})=L_{e}(\tau ;q_{e},t;v_{e},v_{t}). \tag{5.267} \label{disp_5.267}
$$

The $p\dot{q}\text{-part}$ of the Legendre transform of $L_{e}^{'}$ is

$$
\begin{aligned}
& \partial_{2}L_{e}^{'}(\tau ;q_{e},t,\lambda ;v_{e},v_{t},v_{\lambda})\cdot (v_{e},v_{t},v_{\lambda}) \\
& \,\,\,\,\,\,\,\,=\partial_{2}L_{e}(\tau ;q_{e},t;v_{e},v_{t})\cdot (v_{e},v_{t})+v_{\lambda}v_{t}+(v_{t}-Df(\tau))v_{\lambda} \\
& \,\,\,\,\,\,\,\,=L_{e}(\tau ;q_{e},t;v_{e},v_{t})+v_{\lambda}v_{t}+(v_{t}-Df(\tau))v_{\lambda}.
\end{aligned} \tag{5.268} \label{disp_5.268}
$$

So the Hamiltonian $H_{e}^{'}$ corresponding to $L_{e}^{'}$ is

$$
\begin{aligned}
H_{e}^{'}(\tau ;q_{e},t,\lambda ;p_{e},p_{t},p_{\lambda}) & =v_{\lambda}v_{t} \\
 & =(p_{t}+H(t,q_{e},p_{e}))(p_{\lambda}+Df(\tau)).
\end{aligned} \tag{5.269} \label{disp_5.269}
$$

We have used the fact that at corresponding states the momenta have the same values, so on paths *p$_{e}$* = *p* ∘ *t*, and

$$
\mathcal{E}(t,q_{e},v_{e}/v_{t})=H(t,q_{e},p_{e}). \tag{5.270} \label{disp_5.270}
$$

The Hamiltonian $H_{e}^{'}$ does not depend on *λ* so we deduce that *p$_{\lambda}$* is constant. In fact, *p$_{\lambda}$* must be given the value zero, because it is the constraint. When there is a cyclic coordinate we can form a reduced Hamiltonian for the remaining degrees of freedom by substituting the constant value of conserved momentum conjugate to the cyclic coordinate into the Hamiltonian. The resulting Hamiltonian is

$$
H_{e}(\tau ;q_{e},t;p_{e},p_{t})=(p_{t}+H(t,q_{e},p_{e}))Df(\tau). \tag{5.271} \label{disp_5.271}
$$

This extended Hamiltonian governs the evolution of the extended system, for arbitrary *f*.{{< sidenote label="endnote_25" >}}Once we have made this reduction, taking *p$_{\lambda}$* to be zero, we can no longer perform a Legendre transform back to the extended Lagrangian system; we cannot solve for *p$_{t}$* in terms of *v$_{t}$*. However, the Legendre transform in the extended system from $H_{e}^{'}$ to $L_{e}^{'}$, with associated state variables, is well defined.{{< /sidenote >}}

Hamilton’s equations reduce to

$$
\begin{aligned}
Dq_{e}(\tau) & =\partial_{2}H(t(\tau),q_{e}(\tau),p_{e}(\tau))Df(\tau) \\
Dt(\tau) & =Df(\tau) \\
Dp_{e}(\tau) & =-\partial_{1}H(t(\tau),q_{e}(\tau),p_{e}(\tau))Df(\tau) \\
Dp_{t}(\tau) & =-\partial_{0}H(t(\tau),q_{e}(\tau),p_{e}(\tau))Df(\tau).
\end{aligned} \tag{5.272} \label{disp_5.272}
$$

The second equation gives the required relation between *t* and *τ*. The first and third equations are equivalent to Hamilton’s equations in the original coordinates, as we can see by using *q$_{e}$* = *q* ∘ *t* to rewrite them:

$$
\begin{aligned}
& Dq(t(\tau))Dt(\tau)=\partial_{2}H(t(\tau),q(t(\tau)),p(t(\tau)))Df(\tau) \\
& Dp(t(\tau))Dt(\tau)=-\partial_{1}H(t(\tau),q(t(\tau)),p(t(\tau)))Df(\tau).
\end{aligned} \tag{5.273} \label{disp_5.273}
$$

Using *Dt*(*τ*) = *Df*(*τ*) and dividing these factors out, we recover Hamilton’s equations.{{< sidenote label="endnote_26" >}}If *f* is strictly increasing then *Df* is never zero.{{< /sidenote >}}

Now consider the special case for which the time is the same as the independent variable: *f*(*τ*) = *τ*, *Df*(*τ*) = 1. In this case *q* = *q$_{e}$* and *p* = *p$_{e}$*. The extended Hamiltonian becomes

$$
H_{e}^{'}(\tau ;q_{e},t;p_{e},p_{t})=p_{t}+H(t,q_{e},p_{e}). \tag{5.274} \label{disp_5.274}
$$

Hamilton’s equation for *t* becomes *Dt*(*τ*) = 1, restating the constraint. Hamilton’s equations for *Dq$_{e}$* and *Dp$_{e}$* are directly Hamilton’s equations:

$$
\begin{aligned}
& Dq(\tau)=\partial_{2}H(\tau,q(\tau),p(\tau)) \\
& Dp(\tau)=-\partial_{1}H(\tau,q(\tau),p(\tau)).
\end{aligned} \tag{5.275} \label{disp_5.275}
$$

The extended Hamiltonian ([5.274](/book/sicm/05-canonical-transformations/#disp_5-274)) does not depend on the independent variable, so it is a conserved quantity. Thus, up to an additive constant *p$_{t}$* is equal to minus the energy. The Hamilton’s equation for *Dp$_{t}$* relates the change of the energy to ∂$_{0}$*H*. Note that in the more general case, the momentum conjugate to the time is not the negation of the energy. This choice, *t*(*τ*) = *τ*, is useful for a number of applications.

The extension transformation is canonical in the sense that the two sets of equations of motion describe equivalent dynamics. However, the transformation is not symplectic; in fact, it does not even have the same number of input and output variables.

#### Exercise 5.16: Homogeneous extended Lagrangian {#Exe_5-16}

Verify that *L$_{e}$* is homogeneous of degree one in the velocities.

#### Exercise 5.17: Lagrange equations {#Exe_5-17}

**a.** Verify that the Lagrange equations for *q$_{e}$* are satisfied for exactly the same trajectories that satisfy the original Lagrange equations for *q*.

**b.** Verify that the Lagrange equation for *t* relates the rate of change of energy to ∂$_{0}$*L*.

#### Exercise 5.18: Lorentz transformations {#Exe_5-18}

Investigate Lorentz transformations as point transformations in the extended phase space.

### Restricted three-body problem

An example that shows the utility of reformulating a problem in the extended phase space is the restricted three-body problem: the motion of a low-mass particle subject to the gravitational attraction of two other massive bodies that move in some fixed orbit. The problem is an idealization of the situation where a body with very small mass moves in the presence of two bodies with much larger masses. Any effects of the smaller body on the larger bodies are neglected. In the simplest version, the motion of all three bodies is assumed to be in the same plane, and the orbits of the two massive bodies are circular.

The motion of the bodies with larger masses is not influenced by the small mass, so we model this situation as the small body moving in a time-varying field of the larger bodies undergoing a prescribed motion. This situation can be captured as a time-dependent Hamiltonian:

$$
H(t;x,y;p_{x},p_{y})=\frac{p_{x}^{2}+p_{y}^{2}}{2m}-\frac{Gmm_{1}}{r_{1}(t)}-\frac{Gmm_{2}}{r_{2}(t)}, \tag{5.276} \label{disp_5.276}
$$

where *r*$_{1}$(*t*) and *r*$_{2}$(*t*) are the distances of the small body to the larger bodies, *m* is the mass of the small body, and *m*$_{1}$ and *m*$_{2}$ are the masses of the larger bodies. Note that *r*$_{1}$(*t*) and *r*$_{2}$(*t*) are quantities that depend both on the position of the small particle and the time-varying position of the massive particles.

The massive bodies are in circular orbits and maintain constant distance from the center of mass. Let *a*$_{1}$ and *a*$_{2}$ be the distances to the center of mass; then the distances satisfy *m*$_{1}$*a*$_{1}$ = *m*$_{2}$*a*$_{2}$. The angular frequency is $\Omega =\sqrt{G(m_{1}+m_{2})/a^{3}}$ where *a* is the distance between the masses.

In polar coordinates, with the center of mass of the subsystem of massive particles at the origin and with *r* and *θ* describing the position of the low-mass particle, the positions of the two massive bodies are *a*$_{2}$ = *m*$_{1}$*a*/(*m*$_{1}$+*m*$_{2}$) with *θ*$_{2}$ = Ω*t*, *a*$_{1}$ = *m*$_{2}$*a*/(*m*$_{1}$+*m*$_{2}$) with *θ*$_{1}$ = Ω*t* + *π*. The distances to the point masses are

$$
\begin{aligned}
& {(r_{2}(t))}^{2}=r^{2}+a_{2}^{2}-2a_{2}r\,\cos (\theta -\Omega t) \\
& {(r_{1}(t))}^{2}=r^{2}+a_{1}^{2}-2a_{1}r\,\cos (\theta -\Omega t-\pi).
\end{aligned} \tag{5.277} \label{disp_5.277}
$$

In polar coordinates, the Hamiltonian is

$$
H(t;r,\theta ;p_{r},p_{\theta})=\frac{1}{2m}(p_{r}^{2}+\frac{p_{\theta}^{2}}{r^{2}})-\frac{Gmm_{1}}{r_{1}(t)}-\frac{Gmm_{2}}{r_{2}(t)}. \tag{5.278} \label{disp_5.278}
$$

The Hamiltonian can be written in terms of some function *f* such that

$$
H(t;r,\theta ;p_{r},p_{\theta})=f(r,\theta -\Omega t,p_{r},p_{\theta}). \tag{5.279} \label{disp_5.279}
$$

The essential feature is that *θ* and *t* appear in the Hamiltonian only in the combination *θ* − Ω*t*.

One way to get rid of the time dependence is to choose a new set of variables with one coordinate equal to this combination *θ* − Ω*t*, by making a point transformation to a rotating coordinate system. We have shown that

$$
r'=r \tag{5.280} \label{disp_5.280}
$$

$$
\theta '=\theta -\Omega t \tag{5.281} \label{disp_5.281}
$$

$$
p_{r}^{'}=p_{r} \tag{5.282} \label{disp_5.282}
$$

$$
p_{\theta}^{'}=p_{\theta} \tag{5.283} \label{disp_5.283}
$$

with

$$
\begin{aligned}
H'(t;r',\theta ';p_{r}^{'},p_{\theta}^{'}) & =H(t;r',\theta '+\Omega t;p_{r}^{'},p_{\theta}^{'})-\Omega p_{\theta}^{'} \\
 & =f(r',\theta ',p_{r}^{'},p_{\theta}^{'})-\Omega p_{\theta}^{'}
\end{aligned} \tag{5.284} \label{disp_5.284}
$$

is a canonical transformation. The new Hamiltonian, which is not the energy, is conserved because there is no explicit time dependence. It is a useful conserved quantity—the Jacobi constant.{{< sidenote label="endnote_27" >}}Actually, the traditional Jacobi constant is *C* = −2*H*′.{{< /sidenote >}}

We can also eliminate the dependence on the independent time-like variable from the Hamiltonian for the restricted problem by going to the extended phase space, choosing *t* = *τ*. The Hamiltonian

$$
\begin{aligned}
H_{e}(\tau ;r,\theta,t;p_{r},p_{\theta},p_{t}) & =H(t;r,\theta ;p_{r},p_{\theta})+p_{t} \\
 & =f(r,\theta -\Omega t,p_{r},p_{\theta})+p_{t}
\end{aligned} \tag{5.285} \label{disp_5.285}
$$

is autonomous and is consequently a conserved quantity. Again, we see that *θ* and *t* occur only in the combination *θ* − Ω*t*, which suggests a point transformation to a new coordinate *θ*′ = *θ* − Ω*t*. This point transformation is independent of the new independent variable *τ*. The transformation is specified in equations ([5.280](/book/sicm/05-canonical-transformations/#disp_5-280)–[5.283](/book/sicm/05-canonical-transformations/#disp_5-283)), augmented by relations specifying how the time coordinate and its conjugate momentum are handled:

$$
t=t' \tag{5.286} \label{disp_5.286}
$$

$$
p_{t}=-\Omega p_{\theta}^{'}+p_{t}^{'}. \tag{5.287} \label{disp_5.287}
$$

The new Hamiltonian is obtained by composing the old Hamiltonian with the transformation:

$$
\begin{aligned}
& H_{e}^{'}(\tau ;r',\theta ',t';p_{r}^{'},p_{\theta}^{'},p_{t}^{'}) \\
& \,\,\,\,\,\,\,=H_{e}(\tau ;r',\theta '+\Omega t',t';p_{r}^{'},p_{\theta}^{'},p_{t}^{'}-\Omega p_{\theta}^{'}) \\
& \,\,\,\,\,\,\,=f(r',\theta ',p_{r}^{'},p_{\theta}^{'})+p_{t}^{'}-\Omega p_{\theta}^{'}.
\end{aligned} \tag{5.288} \label{disp_5.288}
$$

We recognize that the new Hamiltonian in the extended phase space, which has the same value as the original Hamiltonian in the extended phase space, is just the Jacobi constant plus $p_{t}^{'}$. The new Hamiltonian does not depend on *t*′, so $p_{t}^{'}$ is a constant of the motion. In fact, its value is irrelevant to the rest of the dynamical evolution, so we may set the value of $p_{t}^{'}$ to zero if we like. Thus, we have found that the Hamiltonian in the extended phase space, which is conserved, is just the Jacobi constant plus an additive arbitrary constant. We have two routes to the Jacobi constant: (1) transform the original system to a rotating coordinate system to eliminate the time dependence, but in the process add extra terms to the Hamiltonian, and (2) go to the extended phase space and immediately get a conserved quantity, and by going to rotating coordinates recognize that this Hamiltonian is the same as the Jacobi constant. So sometimes the Hamiltonian in the extended phase space is a useful conserved quantity.

#### Exercise 5.19: Transformations in the extended phase space {#Exe_5-19}

In [section 5.2.1](/book/sicm/05-canonical-transformations/#h3_5-2-1) we found that time-dependent transformations for which the derivative of the coordinate–momentum part is symplectic are canonical only if the Hamiltonian is modified by adding a function *K* subject to certain constraints (equation [5.42](/book/sicm/05-canonical-transformations/#disp_5-42)). Show that the constraints on *K* follow from the symplectic condition in the extended phase space, using the choice *t* = *τ*.

#### 5.5.1 Poincaré–Cartan Integral Invariant {#h3_5-5-1}

The Poincaré invariant ([section 5.3](/book/sicm/05-canonical-transformations/#h1-30)) is especially useful in the extended phase space with *t* = *τ*. In the extended phase space the extended Hamiltonian does not depend on the independent variable. In the extended phase space canonical transformations are symplectic and the Hamiltonian transforms by composition.

For the special choice of *t* = *τ*, equation ([5.90](/book/sicm/05-canonical-transformations/#disp_5-90)) can be rephrased in an interesting way. Let *E* be the value of the Hamiltonian in the original unextended phase space. Using *q$^{n}$* = *t* and *p$_{n}$* = *p$_{t}$* = −*E*, we can write

$$
\sum_{i=0}^{n-1}\int_{R_{i}}dq^{i}dp_{i}-\int_{R_{n}}dtdE=\sum_{i=0}^{n-1}\int_{R_{i}^{'}}dq{'}^{i}dp_{i}^{'}-\int_{R_{n}^{'}}dt'dE' \tag{5.289} \label{disp_5.289}
$$

and

$$
\oint_{\partial R}(\sum_{i=0}^{n-1}p_{i}dq^{i}-Edt)=\oint_{\partial R'}(\sum_{i=0}^{n-1}p_{i}^{'}dq{'}^{i}-E'dt'). \tag{5.290} \label{disp_5.290}
$$

The relations ([5.289](/book/sicm/05-canonical-transformations/#disp_5-289)) and ([5.290](/book/sicm/05-canonical-transformations/#disp_5-290)) are two formulations of the *Poincaré–Cartan integral invariant*.

## 5.6 Reduced Phase Space {#h1-33}

Suppose we have a system with *n*+1 degrees of freedom described by a time-independent Hamiltonian in a (2*n* + 2)-dimensional phase space. Here we can play the converse game: we can choose any generalized coordinate to play the role of “time” and the negation of its conjugate momentum to play the role of a new *n*-degree-of-freedom time-dependent Hamiltonian in a *reduced phase space* of 2*n* dimensions.

More precisely, let

$$
\begin{aligned}
& q=(q^{0},\ldots,q^{n}) \\
& p=[p_{0},\ldots,p_{n}],
\end{aligned} \tag{5.291} \label{disp_5.291}
$$

and suppose we have a system described by a time-independent Hamiltonian

$$
H(t,q,p)=f(q,p)=E. \tag{5.292} \label{disp_5.292}
$$

For each solution path there is a conserved quantity *E*. Let’s choose a coordinate *q$^{n}$* to be the time in a reduced phase space. We define the dynamical variables for the *n*-degree-of-freedom reduced phase space:

$$
\begin{aligned}
& q_{r}=(q_{r}^{0},\ldots,q_{r}^{n-1}) \\
& p^{r}=[p_{0}^{r},\ldots,p_{n-1}^{r}].
\end{aligned} \tag{5.293} \label{disp_5.293}
$$

In the original phase space a coordinate such as *q$^{n}$* maps time to a coordinate. In the formulation of the reduced phase space we will have to use the inverse function *τ* = (*q$^{n}$*)$^{-1}$ to map the coordinate to the time, giving the new coordinates in terms of the new time

$$
\begin{aligned}
& q_{r}^{i}=q^{i}\circ \tau \\
& p_{i}^{r}=p_{i}\circ \tau,
\end{aligned} \tag{5.294} \label{disp_5.294}
$$

and thus

$$
\begin{aligned}
& Dq_{r}^{i}=D(q^{i}\circ \tau)=(Dq^{i}\circ \tau)(D\tau)=(Dq^{i}\circ \tau)/(Dq^{n}\circ \tau) \\
& Dp_{i}^{r}=D(p_{i}\circ \tau)=(Dp_{i}\circ \tau)(D\tau)=(Dp_{i}\circ \tau)/(Dq^{n}\circ \tau).
\end{aligned} \tag{5.295} \label{disp_5.295}
$$

We propose that a Hamiltonian in the reduced phase space is the negative of the inverse of *f*(*q*$^{0}$, …, *q$^{n}$*; *p*$_{0}$, …, *p$_{n}$*) = *E* with respect to the *p$_{n}$* argument:

$$
H_{r}(x,q_{r},p^{r})=-(\text{the}\,p_{x}\,\text{such that}\,f(q_{r},x;p^{r},p_{x})=E). \tag{5.296} \label{disp_5.296}
$$

Note that in the reduced phase space we will have indices for the structured variables in the range 0 … *n*−1, whereas in the original phase space the indices are in the range 0 … *n*. We will show that *H$_{r}$* is an appropriate Hamiltonian for the given dynamical system in the reduced phase space. To compute Hamilton’s equations we must expand the implicit definition of *H$_{r}$*. We define an auxiliary function

$$
g(x,q_{r},p^{r})=f(q_{r},x;p^{r},-H_{r}(x,q_{r},p^{r})). \tag{5.297} \label{disp_5.297}
$$

Note that *by construction* this function is identically a constant *g* = *E*. Thus all of its partial derivatives are zero:

$$
\begin{aligned}
\partial_{0}g & ={(\partial_{0}f)}^{n}-{(\partial_{1}f)}^{n}\partial_{0}H_{r}=0 \\
{(\partial_{1}g)}_{i} & ={(\partial_{0}f)}_{i}-{(\partial_{1}f)}^{n}{(\partial_{1}H_{r})}_{i}=0 \\
{(\partial_{2}g)}^{i} & ={(\partial_{1}f)}^{i}-{(\partial_{1}f)}^{n}{(\partial_{2}H_{r})}^{i}=0,
\end{aligned} \tag{5.298} \label{disp_5.298}
$$

where we have suppressed the arguments. Solving for partials of *H$_{r}$*, we get

$$
\begin{aligned}
& {(\partial_{1}H_{r})}_{i}={(\partial_{0}f)}_{i}/{(\partial_{1}f)}^{n}={(\partial_{1}H)}_{i}/{(\partial_{2}H)}^{n} \\
& {(\partial_{2}H_{r})}^{i}={(\partial_{1}f)}^{i}/{(\partial_{1}f)}^{n}={(\partial_{2}H)}^{i}/{(\partial_{2}H)}^{n}.
\end{aligned} \tag{5.299} \label{disp_5.299}
$$

Using these relations, we can deduce the Hamilton’s equations in the reduced phase space from the Hamilton’s equations in the original phase space:

$$
\begin{aligned}
Dq_{r}^{i}(x) & =\frac{Dq^{i}(\tau (x))}{Dq^{n}(\tau (x))} \\
 & =\frac{{(\partial_{2}H(\tau (x),q(\tau (x)),p(\tau (x))))}^{i}}{{(\partial_{2}H(\tau (x),q(\tau (x)),p(\tau (x))))}^{n}} \\
 & ={(\partial_{2}H_{r}(x,q_{r}(x),p^{r}(x)))}^{i}
\end{aligned} \tag{5.300} \label{disp_5.300}
$$

$$
\begin{aligned}
Dp_{i}^{r}(x) & =\frac{Dp_{i}(\tau (x))}{Dq^{n}(\tau (x))} \\
 & =\frac{-{(\partial_{1}H(\tau (x),q(\tau (x)),p(\tau (x))))}_{i}}{{(\partial_{2}H(\tau (x),q(\tau (x)),p(\tau (x))))}^{n}} \\
 & =-{(\partial_{1}H_{r}(x,q_{r}(x),p^{r}(x)))}_{i}.
\end{aligned} \tag{5.301} \label{disp_5.301}
$$

### Orbits in a central field

Consider planar motion in a central field. We have already seen this expressed in polar coordinates in equation ([3.100](/book/sicm/03-hamiltonian-mechanics/#disp_3-100)):

$$
H(t;r,\varphi ;p_{r},p_{\varphi})=\frac{p_{r}^{2}}{2m}+\frac{p_{\varphi}^{2}}{2mr^{2}}+V(r). \tag{5.302} \label{disp_5.302}
$$

There are two degrees of freedom and the Hamiltonian is time independent. Thus the energy, the value of the Hamiltonian, is conserved on realizable paths. Let’s forget about time and reparameterize this system in terms of the orbital radius *r*.{{< sidenote label="endnote_28" >}}We could have chosen to reparameterize in terms of *φ*, but then both *p$_{r}$* and *r* would occur in the resulting time-independent Hamiltonian. The path we have chosen takes advantage of the fact that *φ* does not appear in our Hamiltonian, so *p$_{\varphi}$* is a constant of the motion. This structure suggests that to solve this kind of problem we need to look ahead, as in playing chess.{{< /sidenote >}} To do this we solve

$$
H(t;r,\varphi ;p_{r},p_{\varphi})=E \tag{5.303} \label{disp_5.303}
$$

for *p$_{r}$*, obtaining

$$
H'(r,\varphi,p_{\varphi})=-p_{r}=-{(2m(E-V(r))-\frac{p_{\varphi}^{2}}{r^{2}})}^{\frac{1}{2}}, \tag{5.304} \label{disp_5.304}
$$

which is the Hamiltonian in the reduced phase space.

Hamilton’s equations are now quite simple:

$$
\frac{d\varphi}{dr}=\frac{\partial H'}{\partial p_{\varphi}}=\frac{p_{\varphi}}{r^{2}}{(2m(E-V(r))-\frac{p_{\varphi}^{2}}{r^{2}})}^{-\frac{1}{2}} \tag{5.305} \label{disp_5.305}
$$

$$
\frac{dp_{\varphi}}{dr}=-\frac{\partial H'}{\partial \varphi}=0. \tag{5.306} \label{disp_5.306}
$$

The momentum *p$_{\varphi}$* is independent of *r* (as it was with *t*), so for any particular orbit we may define a constant angular momentum *L*. Thus our problem ends up as a simple quadrature:

$$
\varphi (r)=\int_{}^{r}\frac{L}{r^{2}}{(2m(E-V(r))-\frac{L^{2}}{r^{2}})}^{-\frac{1}{2}}dr+\varphi_{0}. \tag{5.307} \label{disp_5.307}
$$

To see the utility of this procedure, we continue our example with a definite potential energy—a gravitating point mass:

$$
V(r)=-\frac{\mu}{r}. \tag{5.308} \label{disp_5.308}
$$

When we substitute this into equation ([5.307](/book/sicm/05-canonical-transformations/#disp_5-307)) we obtain a mess that can be simplified to

$$
\varphi (r)=L\,\int_{}^{r}\frac{dr}{r\sqrt{2mEr^{2}+2m\mu r-L^{2}}}+\varphi_{0}. \tag{5.309} \label{disp_5.309}
$$

Integrating this, we obtain another mess, which can be simplified and rearranged to obtain the following:

$$
\frac{1}{r}=\frac{m\mu}{L^{2}}(1-\sqrt{1+\frac{2EL^{2}}{m\mu^{2}}}\,\sin \,(\varphi (r)-\varphi_{0})). \tag{5.310} \label{disp_5.310}
$$

This can be recognized as the polar-coordinate form of the equation of a conic section with eccentricity *e* and parameter *p*:

$$
\frac{1}{r}=\frac{1+e\,\cos \,\theta}{p} \tag{5.311} \label{disp_5.311}
$$

where

$$
\begin{array}{llll}
e=\sqrt{1+\frac{2EL^{2}}{m\mu^{2}}}, & p=\frac{L^{2}}{m\mu} & \text{and} & \theta =\varphi_{0}-\varphi (r)-\frac{\pi}{2}.
\end{array} \tag{5.312} \label{disp_5.312}
$$

In fact, if the orbit is an ellipse with semimajor axis *a*, we have

$$
p=a(1-e^{2}) \tag{5.313} \label{disp_5.313}
$$

and so we can identify the role of energy and angular momentum in shaping the ellipse:

$$
\begin{array}{lll}
E=-\frac{\mu}{2a} & \text{and} & L=\sqrt{m\mu a(1-e^{2})}.
\end{array} \tag{5.314} \label{disp_5.314}
$$

What we get from analysis in the reduced phase space is the geometry of the trajectory, but we lose the time-domain behavior. The reduction is often worth the price.

Although we have treated time in a special way so far, we have found that time is not special. It can be included in the coordinates to make a driven system autonomous. And it can be eliminated from any autonomous system in favor of any other coordinate. This leads to numerous strategies for simplifying problems, by removing time variation and then performing canonical transforms on the resulting conservative autonomous system to make a nice coordinate that we can then dump back into the role of time.

### Generating functions in extended phase space

We can represent canonical transformations with mixed-variable generating functions. We can extend these to represent transformations in the extended phase space. Let *F*$_{2}$ be a generating function with arguments (*t*, *q*, *p*′). Then, the corresponding $F_{2}^{e}$ in the extended phase space can be taken to be

$$
F_{2}^{e}(\tau ;q,t;p',p_{t}^{'})=tp_{t}^{'}+F_{2}(t,q,p). \tag{5.315} \label{disp_5.315}
$$

The relations between the coordinates and the momenta are the same as before. We also have

$$
\begin{aligned}
p_{t} & ={(\partial_{1}F_{2}^{e})}_{n}(\tau ;q,t;p',p_{t}^{'})=p_{t}^{'}+\partial_{0}F_{2}(t,q,p) \\
t' & ={(\partial_{2}F_{2}^{e})}^{n}(\tau ;q,t;p',p_{t}^{'})=t.
\end{aligned} \tag{5.316} \label{disp_5.316}
$$

The first equation gives the relationship between the original Hamiltonians:

$$
H'(t,q',p')=H(t,q,p)+\partial_{0}F_{2}(t,q,p), \tag{5.317} \label{disp_5.317}
$$

as required. Time-independent canonical transformations, where *H*′ = *H* ∘ *C*$_{H}$, have symplectic *qp* part. The generating-function representation of a time-dependent transformation does not depend on the independent variable in the extended phase space. So, in extended phase space the *qp* part of the transformation, which includes the time and the momentum conjugate to time, is symplectic.

#### Exercise 5.20: Rotating coordinates in extended phase space {#Exe_5-20}

In the extended phase space the time is one of the coordinates. Carry out the transformation to rotating coordinates using an *F*$_{2}$-type generating function in the extended phase space. Compare Hamiltonian ([5.178](/book/sicm/05-canonical-transformations/#disp_5-178)) to the Hamiltonian obtained by composition with the transformation.

## 5.7 Summary {#h1-34}

Canonical transformations can be used to reformulate a problem in coordinates that are easier to understand or that expose some symmetry of a problem.

In this chapter we have investigated different representations of a dynamical system. We have found that different representations will be equivalent if the coordinate–momentum part of the transformation has a symplectic derivative, and if the Hamiltonian transforms in a specified way. If the phase-space transformation is time independent, then the Hamiltonian transforms by composition with the phase-space transformation. The symplectic condition can be equivalently expressed in terms of the fundamental Poisson brackets. The Poisson bracket and the *ω* function are invariant under canonical transformations. The invariance of *ω* implies that the sum of the areas of the projections onto fundamental coordinate–momentum planes is preserved (Poincaré integral invariant) by canonical transformations.

A generating function is a real-valued function of the phase-space coordinates and time that represents a canonical transformation through its partial derivatives. We found that every canonical transformation can be represented by a generating function. The proof depends on the Poincaré integral invariant.

We can formulate an extended phase space in which time is treated as another coordinate. Time-dependent transformations are simple in the extended phase space. In the extended phase space the Poincaré integral invariant is the Poincaré–Cartan integral invariant. We can also reformulate a time-independent problem as a time-dependent problem with fewer degrees of freedom, with one of the original coordinates taking on the role of time; this is the reduced phase space.

## 5.8 Projects {#h1-35}

#### Exercise 5.21: Hierarchical Jacobi coordinates {#Exe_5-21}

A Hamiltonian for the *n*-body problem is

$$
H=T+V \tag{5.318} \label{disp_5.318}
$$

with

$$
T(t;x_{0,}x_{1},\ldots,x_{n-1};p_{0},p_{1},\ldots,p_{n-1})=\sum_{i=0}^{n-1}\frac{p_{i}^{2}}{2m_{i}} \tag{5.319} \label{disp_5.319}
$$

and

$$
V(t;x_{0},x_{1},\ldots,x_{n-1};p_{0},p_{1},\ldots,p_{n-1})=\sum_{i<j}f_{ij}(\|x_{i}-x_{j}\|), \tag{5.320} \label{disp_5.320}
$$

where *x$_{i}$* is the tuple of rectangular coordinates for body *i* and *p$_{i}$* is the tuple of conjugate linear momenta for body *i*.

The potential energy of the system depends only on the relative positions of the bodies, so the relative motion decouples from the center of mass motion. In this problem we explore canonical transformations that achieve this decoupling.

**a.** Canonical heliocentric coordinates. The coordinates transform as follows:

$$
x_{0}^{'}=X, \tag{5.321} \label{disp_5.321}
$$

where *X* is the center of mass of the system, and

$$
x_{i}^{'}=x_{i}-x_{0}, \tag{5.322} \label{disp_5.322}
$$

for *i* > 0, the differences of the position of body *i* and the body with index 0 (which might be the Sun). Find the associated canonical momenta using an *F*$_{2}$-type generating function. Show that the potential energy can be written solely in terms of the coordinates for *i* > 0. Show that the kinetic energy is not in the form of a sum of squares of momenta divided by mass constants.

**b.** Jacobi coordinates. The Jacobi coordinates isolate the center of mass motion, without spoiling the usual diagonal quadratic form of the kinetic energy. Define *X$_{i}$* to be the center of mass of the bodies with indices less than or equal to *i*:

$$
X_{i}=\frac{\sum_{j=0}^{i}m_{j}x_{j}}{\sum_{j=0}^{i}m_{j}}. \tag{5.323} \label{disp_5.323}
$$

The Jacobi coordinates are defined by

$$
x_{i-1}^{'}=x_{i}-X_{i-1}, \tag{5.324} \label{disp_5.324}
$$

for 0 < *i* < *n*, and

$$
x_{n-1}^{'}=X_{n-1}. \tag{5.325} \label{disp_5.325}
$$

The coordinates $x_{i}^{'}$ for 0 < *i* < *n* are the difference of the position of body *i* − 1 and the center of mass of bodies with lower indices; the coordinate $x_{n-1}^{'}$ is the center of mass of the system. Complete the canonical transformation by finding the conjugate momenta using an *F*$_{2}$-type generating function. Show that the kinetic energy can still be written in the form

$$
T(t;x_{0}^{'},x_{1}^{'},\ldots,x_{n-1}^{'};p_{0}^{'},p_{1}^{'},\ldots,p_{n-1}^{'})=\sum_{i=0}^{n-1}\frac{{p_{i}^{'}}^{2}}{2m_{i}^{'}}, \tag{5.326} \label{disp_5.326}
$$

for some constants $m_{i}^{'}$, and that the potential *V* can be written solely in terms of the Jacobi coordinates $x_{i}^{'}$ with indices *i* > 0.

**c.** Hierarchical Jacobi coordinates. Define a “body” as a tuple of a mass and a rectangular position tuple. An *n*-body “system” is a tuple of *n* bodies: (*b*$_{0}$, *b*$_{1}$, …, *b*$_{n-1}$). Define a “linking” transformation $\mathcal{\mathcal{L}}_{jk}$ for bodies *j* and *k* that takes an *n*-body system and returns a new linked system:

$$
(b_{0}^{'},\ldots,b_{n-1}^{'})=\mathcal{\mathcal{L}}_{jk}(b_{0},\ldots,b_{n-1}). \tag{5.327} \label{disp_5.327}
$$

The bodies in the new system are the same as the bodies in the old system $b_{i}^{'}=b_{i}$ except for bodies *j* and *k*:

$$
\begin{aligned}
& (m_{j}^{'},x_{j}^{'})=(m_{j}m_{k}/(m_{j}+m_{k}),x_{k}-x_{j}) \\
& (m_{k}^{'},x_{k}^{'})=(m_{j}+m_{k},(m_{j}x_{j}+m_{k}x_{k})/(m_{j}+m_{k})).
\end{aligned} \tag{5.328} \label{disp_5.328}
$$

This is a transformation to relative coordinates and center of mass for bodies *j* and *k*. Extend this transformation to phase space and show that it preserves the form of the kinetic energy

$$
\sum_{i}\frac{{(p_{i})}^{2}}{2m_{i}}=\sum_{i}\frac{{(p_{i}^{'})}^{2}}{2m_{i}^{'}}. \tag{5.329} \label{disp_5.329}
$$

Show that the transformation to Jacobi coordinates of part **b** is generated by a composition of linking transformations:

$$
\mathcal{\mathcal{L}}_{n-2,n-1}\circ \cdots \circ \mathcal{\mathcal{L}}_{1,2}\circ \mathcal{\mathcal{L}}_{0,1}. \tag{5.330} \label{disp_5.330}
$$

Interpret the coordinate transformation produced by such a succession of linking transformations; why do we call this a “linking” transformation? What requirement has to be satisfied for a composition of linking transformations to isolate the center of mass of the system (make it one of the coordinates)? Taking this constraint into account, find hierarchical Jacobi coordinates for a system with six bodies, arranged as two triple systems, each of which is a binary plus a third body. Verify that one of the coordinates is the center of mass of the system, and that the kinetic energy remains a sum of squares of the momenta divided by an appropriate mass constant.
