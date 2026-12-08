---
title: "Rigid Bodies"
linkTitle: "Rigid Bodies"
weight: 200
label: "ch:sicm-2"
---

{{< epigraph footer="Herbert Goldstein, *Classical Mechanics* [[20](/book/sicm/references/#bib_20)], footnote, p. 207." >}}
The polhode rolls without slipping on the herpolhode lying in the invariable plane.
{{< /epigraph >}}

{{< newthought "The motion of rigid" />}} bodies presents many surprising phenomena.

Consider the motion of a top. A top is usually thought of as an axisymmetric body, subject to gravity, with a point on the axis of symmetry that is fixed in space. The top is spun and in general executes some complicated motion. We observe that the top usually settles down into an unusual motion in which the axis of the top slowly precesses about the vertical, apparently moving perpendicular to the direction in which gravity is attempting to accelerate it.

Consider the motion of a book thrown into the air.{{< sidenote label="endnote_1" >}}We put a rubber band or string around the book so that it does not open.{{< /sidenote >}} Books have three main axes. If we idealize a book as a brick with rectangular faces, the three axes are the lines through the centers of opposite faces. Try spinning the book about each axis. The motion of the book spun about the longest and the shortest axis is a simple regular rotation, perhaps with a little wobble depending on how carefully it is thrown. The motion of the book spun about the intermediate axis is qualitatively different: however carefully the book is spun about the intermediate axis, it tumbles.

The rotation of the Moon is peculiar in that the Moon always presents the same face to the Earth, indicating that the rotational period and the orbit period are the same. Considering that the orbit of the Moon is constantly changing because of interactions with the Sun and other planets, and therefore its orbital period is constantly undergoing small variations, we might expect that the face of the Moon that we see would slowly change, but it does not. What is special about the face that is presented to us?

A rigid body may be thought of as a large number of constituent particles with rigid constraints among them. Thus the dynamical principles governing the motion of rigid bodies are the same as those governing the motion of any other system of particles with rigid constraints. What is new here is that the number of constituent particles is very large and we need to develop new tools to handle them effectively.

We have found that a Lagrangian for a system with rigid constraints can be written as the difference of the kinetic and potential energies. The kinetic and potential energies are naturally expressed in terms of the positions and velocities of the constituent particles. To write the Lagrangian in terms of the generalized coordinates and velocities we must specify functions that relate the generalized coordinates to the positions of the constituent particles. In the systems with rigid constraints considered up to now these functions were explicitly given for each of the constituent particles and individually included in the derivation of the Lagrangian. For a rigid body, however, there are too many consituent particles to handle each one of them in this way. We need to find means of expressing the kinetic and potential energies of rigid bodies in terms of the generalized coordinates and velocities, without going through the particle-by-particle details.

The strategy is to first rewrite the kinetic and potential energies in terms of quantities that characterize essential aspects of the distribution of mass in the body and the state of motion of the body. Only later do we introduce generalized coordinates. For the kinetic energy, it turns out a small number of parameters completely specify the state of motion and the relevant aspects of the distribution of mass in the body. For the potential energy, we find that for some specific problems the potential energy can be represented with a small number of parameters, but in general we have to make approximations to obtain a representation with a manageable number of parameters.

## 2.1 Rotational Kinetic Energy {#h1-7}

We consider a rigid body to be made up of a large number of constituent particles with mass *m*$_{\alpha}$, position $\vec{x}_{\alpha}$, and velocities $\dot{\vec{x}}_{\alpha}$, with rigid positional constraints among them. The kinetic energy is

$$
\sum_{\alpha}\frac{1}{2}m_{\alpha}\dot{\vec{x}}_{\alpha}\cdot \dot{\vec{x}}_{\alpha}. \tag{2.1} \label{disp_2.1}
$$

It turns out that the kinetic energy of a rigid body can be separated into two pieces: a kinetic energy of translation and a kinetic energy of rotation. Let’s see how this comes about.

The configuration of a rigid body is fully specified given the location of any point in the body and the orientation of the body. This suggests that it would be useful to decompose the position vectors for the constituent particles as the sum of the vector $\vec{X}$ to some reference position in the body and the vector $\vec{\xi}_{\alpha}$ from the reference position to the particular constituent element with index *α*:

$$
\vec{x}_{\alpha}=\vec{X}+\vec{\xi}_{\alpha}. \tag{2.2} \label{disp_2.2}
$$

Along paths, the velocities are related by

$$
\dot{\vec{x}}_{\alpha}=\dot{\vec{X}}+\dot{\vec{\xi}}_{\alpha}. \tag{2.3} \label{disp_2.3}
$$

So in terms of $\dot{\vec{X}}$ and $\dot{\vec{\xi}}_{\alpha}$ the kinetic energy is

$$
\begin{aligned}
& \sum_{\alpha}\frac{1}{2}m_{\alpha}(\dot{\vec{X}}+\dot{\vec{\xi}}_{\alpha})\cdot (\dot{\vec{X}}+\dot{\vec{\xi}}_{\alpha}) \\
& \,=\sum_{\alpha}\frac{1}{2}m_{\alpha}(\dot{\vec{X}}\cdot \dot{\vec{X}}+2\dot{\vec{X}}\cdot \dot{\vec{\xi}}_{\alpha}+\dot{\vec{\xi}}_{\alpha}\cdot \dot{\vec{\xi}}_{\alpha}).
\end{aligned} \tag{2.4} \label{disp_2.4}
$$

If we select the reference position in the body to be its *center of mass*,

$$
\vec{X}=\frac{1}{M}\sum_{\alpha}m_{\alpha}\vec{x}_{\alpha}, \tag{2.5} \label{disp_2.5}
$$

where $M=\sum_{\alpha}m_{\alpha}$ is the total mass of the body, then

$$
\sum_{\alpha}m_{\alpha}\vec{\xi}_{\alpha}=\sum_{\alpha}m_{\alpha}(\vec{x}_{\alpha}-\vec{X})=0. \tag{2.6} \label{disp_2.6}
$$

So along paths the relative velocities satisfy

$$
\sum_{\alpha}m_{\alpha}\dot{\vec{\xi}}_{\alpha}=0. \tag{2.7} \label{disp_2.7}
$$

The kinetic energy is then

$$
\sum_{\alpha}\frac{1}{2}m_{\alpha}\dot{\vec{X}}\cdot \dot{\vec{X}}+\sum_{\alpha}\frac{1}{2}m_{\alpha}\dot{\vec{\xi}}_{\alpha}\cdot \dot{\vec{\xi}}_{\alpha}. \tag{2.8} \label{disp_2.8}
$$

The kinetic energy is the sum of the kinetic energy of the motion of the total mass at the center of mass

$$
\frac{1}{2}M\dot{\vec{X}}\cdot \dot{\vec{X}}, \tag{2.9} \label{disp_2.9}
$$

and the kinetic energy of rotation about the center of mass

$$
\sum_{\alpha}\frac{1}{2}m_{\alpha}\dot{\vec{\xi}}_{\alpha}\cdot \dot{\vec{\xi}}_{\alpha}. \tag{2.10} \label{disp_2.10}
$$

Written in terms of appropriate generalized coordinates, the kinetic energy is a Lagrangian for a free rigid body. If we choose generalized coordinates so that the center of mass position is entirely specified by some of them and the orientation is entirely specified by others, then the Lagrange equations for a free rigid body will decouple into two groups of equations, one concerned with the motion of the center of mass and one concerned with the orientation.

Such a separation might occur in other problems, such as a rigid body moving in a uniform gravitational field, but in general, potential energies cannot be separated as the kinetic energy separates. So the motion of the center of mass and the rotational motion are usually coupled through the potential. Even in these cases, it is usually an advantage to choose generalized coordinates that separately specify the position of the center of mass and the orientation.

## 2.2 Kinematics of Rotation {#h1-8}

The motion of a rigid body about a center of rotation, a reference position that is fixed with respect to the body, is characterized at each moment by a rotation axis and a rate of rotation. Let’s elaborate.

We can get from any orientation of a body to any other orientation of the body by a rotation of the body. That this is true is called Euler’s theorem on rotations about a point.{{< sidenote label="endnote_2" >}}For an elementary geometric proof see Whittaker [[46](/book/sicm/references/#bib_46)], p. 2.{{< /sidenote >}} We know that rotations have the property that they do not commute: the composition of successive rotations in general depends on the order of operation. Rotating a book about the $\hat{x}$ axis and then about the *ẑ* axis puts the book in a different orientation than rotating the book about the *ẑ* axis and then about the $\hat{x}$ axis. Nevertheless, Euler’s theorem states that however many rotations have been composed to reach a given orientation, the orientation could have been reached with a single rotation. Try it! We take a book, rotate it this way, then that, and then some other way—then find the rotation that does the job in one step. So a rotation can be specified by an axis of rotation and the angular amount of the rotation.

We can specify the orientation of a body by specifying the rotation that takes the body to its actual orientation from some reference orientation. As the body moves, the rotation that does this changes.

Let *q* be the coordinate path that we will use to describe the motion of the body. Let $\mathcal{M}(q(t))$ be the rotation that takes the body from the reference orientation to the orientation specified by *q*(*t*) (see [figure 2.1](/book/sicm/02-rigid-bodies/#fig-fig_2-1)). Let $\vec{\xi}_{\alpha}(t)$ be the vector to some constituent particle with the body in the orientation specified by *q*(*t*), and let $\vec{\xi_{\alpha}^{'}}$ be the vector to the same constituent with the body in the reference orientation. Then

$$
\vec{\xi}_{\alpha}(t)=\mathcal{M}(q(t))\vec{\xi_{\alpha}^{'}}. \tag{2.11} \label{disp_2.11}
$$

The constituent vectors $\vec{\xi_{\alpha}^{'}}$ do not depend on the configuration, because they are the vectors to the positions of the constituents with the body in a fixed reference orientation.

To compute the kinetic energy we will accumulate the contributions from all of the constituent mass elements. So we need the velocities of the constituents. The positions of the constituent particles, at a given time *t*, are

$$
\vec{\xi}_{\alpha}(t)=\mathcal{M}(q(t))\vec{\xi_{\alpha}^{'}}=M(t)\vec{\xi_{\alpha}^{'}}, \tag{2.12} \label{disp_2.12}
$$

where $M=\mathcal{M}\circ q$. The velocity is the time derivative

$$
D\vec{\xi}_{\alpha}(t)=DM(t)\vec{\xi_{\alpha}^{'}}. \tag{2.13} \label{disp_2.13}
$$

Using equation ([2.12](/book/sicm/02-rigid-bodies/#disp_2-12)), we can write

$$
D\vec{\xi}_{\alpha}(t)=DM(t){(M(t))}^{-1}\vec{\xi}_{\alpha}(t). \tag{2.14} \label{disp_2.14}
$$

So we have a time-varying linear differential equation that describes the motion of the constituents. Let’s look at the multiplier *DM*(*t*)(*M*(*t*))$^{-1}$. Since *M*(*t*) is a rotation its matrix representation is an orthogonal matrix **M**(*t*), with the property ${(\mathbf{M}(t))}^{-1}={(\mathbf{M}(t))}^{\mathcal{T}}$. Because $M(t){(M(t))}^{\mathcal{T}}=I$, its derivative is:

$$
0=D(MM^{\mathcal{T}})=DM\,M^{\mathcal{T}}+M\,DM^{\mathcal{T}}. \tag{2.15} \label{disp_2.15}
$$

So

$$
DM\,M^{\mathcal{T}}=-{(DM\,M^{\mathcal{T}})}^{\mathcal{T}}. \tag{2.16} \label{disp_2.16}
$$

We can conclude that $DMM^{\mathcal{T}}$ is antisymmetric.

Let **u** have components (*x*, *y*, *z*). Every 3 × 3 antisymmetric matrix is of the following form:

$$
\mathcal{A}(u)=\left( \begin{matrix}
0 & -z & y \\
z & 0 & -x \\
-y & x & 0
\end{matrix} \right). \tag{2.17} \label{disp_2.17}
$$

Multiplication by this matrix can be interpreted as the operation of cross product with the vector $\vec{u}$. The vector $\vec{u}$ has a matrix representation **u**.

The inverse of the function $\mathcal{A}$ can be applied to any skew-symmetric matrix: we can use $\mathcal{A}^{-1}$ to extract the components of **u**.

We can interpret multiplication by $DM\,M^{\mathcal{T}}$ as a cross product with a vector that we call $\vec{\omega}$, the *angular velocity vector* with components ***ω***. So we can write

$$
\mathbf{\omega}=\mathcal{A}^{-1}(DM\,M^{\mathcal{T}}). \tag{2.18} \label{disp_2.18}
$$

{{< fig src="images/sicm/Art_P400.jpg" label="fig:Fig_2-1" alt="Figure 2.1 The rotation M ( q ( t ) ) rotates the body from a reference orientation to its orientation at time t . Vectors attached to the body, such as ξ α ′ are rotated with the body to the position ξ α ( t ). Axes attached to the body, l" short="The rotation M ( q ( t ) ) rotates the body from a reference orientation to its orientation at " >}}The rotation $\mathcal{M}(q(t))$ rotates the body from a reference orientation to its orientation at time *t*. Vectors attached to the body, such as $\xi_{\alpha}^{'}$ are rotated with the body to the position *ξ*$_{\alpha}$(*t*). Axes attached to the body, labeled by *â*′, $\hat{b}'$, and *ĉ*′, specify a right-handed orthonormal coordinate system. In the reference orientation the body axes are aligned with the spatial axes, labeled by $\hat{x}$, *ŷ*, and *ẑ*. At time *t* the body axes are rotated to *â*(*t*), $\hat{b}(t)$, and *ĉ*(*t*).{{< /fig >}}

In terms of the angular velocity vector, the differential equations for the motion of the constituents (see equation [2.14](/book/sicm/02-rigid-bodies/#disp_2-14)) are

$$
D\vec{\xi}_{\alpha}(t)=\vec{\omega}(t)\times \vec{\xi}_{\alpha}(t). \tag{2.19} \label{disp_2.19}
$$

If the angular velocity vector for a body is $\vec{\omega}$ then the velocities of the constituent particles are perpendicular to the vectors to the constituent particles and proportional to the rate of rotation of the body and the distance of the constituent particle from the instantaneous rotation axis:

$$
\dot{\vec{\xi}}_{\alpha}=\vec{\omega}\times \vec{\xi}_{\alpha}. \tag{2.20} \label{disp_2.20}
$$

The components ***ω*′** of the angular velocity vector on the body axes are $\mathbf{\omega}'=M^{\mathcal{T}}\mathbf{\omega}$, so

$$
\mathbf{\omega}'=M^{\mathcal{T}}\mathcal{A}^{-1}(DM\,M^{\mathcal{T}}). \tag{2.21} \label{disp_2.21}
$$

The relationship of the angular velocity vector to the path is a kinematic relationship; it is valid for any path. Thus we can abstract it to obtain the components of the angular velocity at a moment given the configuration and velocity at that moment.

### Implementation of angular velocity functions

The following procedure gives the components of the angular velocity as a function of time along the path:

```scheme
(define (((M-of-q->omega-of-t M-of-q) q) t)
  (define M-on-path (compose M-of-q q))
  (define (omega-cross t)
    (* ((D M-on-path) t)
        (transpose (M-on-path t))))
  (antisymmetric->column-matrix (omega-cross t)))
```

The procedure `omega-cross` produces the matrix representation of $\vec{\omega}\times$. The procedure `antisymmetric->column-matrix`, which corresponds to the function $\mathcal{A}^{-1}$, is used to extract the components of the angular velocity vector from the skew-symmetric $\vec{\omega}\times$ matrix.

The components of the angular velocity vector on a basis fixed in the body, as a function of time, along the path are

```scheme
(define (((M-of-q->omega-body-of-t M-of-q) q) t)
  (* (transpose (M-of-q (q t)))
    (((M-of-q->omega-of-t M-of-q) q) t)))
```

We can get the procedures of local state that give the angular velocity components by abstracting these procedures along arbitrary paths that have given coordinates and velocities. The abstraction of a procedure of a path to a procedure of state is accomplished by `Gamma-bar` (see [section 1.9](/book/sicm/01-lagrangian-mechanics/#h1-6d)):

```scheme
(define (M->omega M-of-q)
  (Gamma-bar
    (M-of-q->omega-of-t M-of-q)))
(define (M->omega-body M-of-q)
  (Gamma-bar
    (M-of-q->omega-body-of-t M-of-q)))
```

These procedures give the angular velocities as a function of state. We will see them in action after we get some `M-of-q`’s to work with, starting in [section 2.7](/book/sicm/02-rigid-bodies/#h1-11).

## 2.3 Moments of Inertia {#h1-8a}

The rotational kinetic energy is the sum of the kinetic energy of each of the constituents of the rigid body. We can rewrite the rotational kinetic energy in terms of the angular velocity vector and certain aggregate quantities determined by the distribution of mass in the rigid body.

Substituting our representation of the relative velocity vectors into the rotational kinetic energy, we obtain

$$
\sum_{\alpha}\frac{1}{2}m_{\alpha}\dot{\vec{\xi}}_{\alpha}\cdot \dot{\vec{\xi}}_{\alpha}=\sum_{\alpha}\frac{1}{2}m_{\alpha}(\vec{\omega}\times \vec{\xi}_{\alpha})\cdot (\vec{\omega}\times \vec{\xi}_{\alpha}). \tag{2.22} \label{disp_2.22}
$$

We introduce an arbitrary spatially fixed rectangular coordinate system with origin at the center of rotation and with basis vectors *ê*$_{0}$, *ê*$_{1}$, and *ê*$_{2}$, with the property that *ê*$_{0}$ × *ê*$_{1}$ = *ê*$_{2}$. The components of $\vec{\omega}$ on this coordinate system are *ω*$^{0}$, *ω*$^{1}$, and *ω*$^{2}$. Rewriting $\vec{\omega}$ in terms of its components, the rotational kinetic energy becomes

$$
\begin{aligned}
\sum_{\alpha}\frac{1}{2}m_{\alpha}((\sum_{i}\hat{e}_{i}\omega^{i})\times \vec{\xi}_{\alpha})\cdot ((\sum_{j}\hat{e}_{j}\omega^{j})\times \vec{\xi}_{\alpha}) & \\
\,\,\,\,\,\,\,\,\,=\frac{1}{2}\sum_{ij}\omega^{i}\omega^{j}\sum_{\alpha}m_{\alpha}(\hat{e}_{i}\times \vec{\xi}_{\alpha})\cdot (\hat{e}_{j}\times \vec{\xi}_{\alpha}) & \\
\,\,\,\,\,\,\,\,\,=\frac{1}{2}\sum_{ij}\omega^{i}\omega^{j}I_{ij}, & (2.23)
\end{aligned} \label{disp_2.23}
$$

with

$$
I_{ij}=\sum_{\alpha}m_{\alpha}(\hat{e}_{i}\times \vec{\xi}_{\alpha})\cdot (\hat{e}_{j}\times \vec{\xi}_{\alpha}). \tag{2.24} \label{disp_2.24}
$$

The nine time-dependent quantities *I$_{ij}$* are the components of the *inertia tensor* with respect to the chosen coordinate system.

Note what a remarkable form the kinetic energy has taken. All we have done is interchange the order of summations, but now the kinetic energy is written as a sum of products of components of the angular velocity vector, which completely specify how the orientation of the body is changing, and the quantity *I$_{ij}$*, which depends solely on the distribution of mass in the body relative to the chosen coordinate system.

We will deduce a number of properties of the inertia tensor. First, we find a somewhat simpler expression for it. The components of the vector $\vec{\xi}_{\alpha}$ are $(\xi_{\alpha}^{0},\xi_{\alpha}^{1},\xi_{\alpha}^{2})$. If we rewrite $\vec{\xi}_{\alpha}$ as a sum over its components and simplify the elementary vector products of basis vectors, we can obtain the components of the inertia tensor. We can arrange the components of the inertia tensor to form the *inertia matrix*:

$$
I=\left( \begin{matrix}
I_{00} & I_{01} & I_{02} \\
I_{10} & I_{11} & I_{12} \\
I_{20} & I_{21} & I_{22}
\end{matrix} \right)\,\,\,, \tag{2.25} \label{disp_2.25}
$$

where

$$
\begin{aligned}
I_{00} & =\sum_{\alpha}m_{\alpha}({(\xi_{\alpha}^{1})}^{2}+{(\xi_{\alpha}^{2})}^{2}) \\
I_{11} & =\sum_{\alpha}m_{\alpha}({(\xi_{\alpha}^{0})}^{2}+{(\xi_{\alpha}^{2})}^{2}) \\
I_{22} & =\sum_{\alpha}m_{\alpha}({(\xi_{\alpha}^{0})}^{2}+{(\xi_{\alpha}^{1})}^{2}) \\
I_{ij} & =-\sum_{\alpha}m_{\alpha}\xi_{\alpha}^{i}\xi_{\alpha}^{j}\,\,\,\,\text{for}\,\,i\neq j
\end{aligned} \tag{2.26} \label{disp_2.26}
$$

Note that the inertia tensor has real components and is symmetric: *I$_{jk}$* = *I$_{kj}$*.

We define the *moment of inertia* about a line by

$$
\sum_{\alpha}m_{\alpha}{(\xi_{\alpha}^{\perp})}^{2}, \tag{2.27} \label{disp_2.27}
$$

where $\xi_{\alpha}^{\perp}$ is the perpendicular distance from the line to the constituent with index *α*. The diagonal components of the inertia tensor *I$_{ii}$* are recognized as the moments of inertia about the lines coinciding with the coordinate axes *ê$_{i}$*. The off-diagonal components of the inertia tensor are called *products of inertia*.

The rotational kinetic energy of a body depends on the distribution of mass of the body solely through the inertia tensor. Remarkably, the inertia tensor involves only second-order moments of the mass distribution with respect to the center of mass. We might have expected the kinetic energy to depend in a complicated way on all the moments of the mass distribution, interwoven in some complicated way with the components of the angular velocity vector, but this is not the case. This fact has a remarkable consequence: for the motion of a free rigid body the detailed shape of the body does not matter. If a book and a banana have the same inertia tensor, that is, the same second-order mass moments, then if they are thrown in the same way the subsequent motion will be the same, however complicated that motion is. The facts that the book has corners and the banana has a stem do not affect the motion except for their contributions to the inertia tensor. In general, the potential energy of an extended body is not so simple and does indeed depend on all moments of the mass distribution, but for the kinetic energy the second moments are all that matter!

#### Exercise 2.1: Rotational kinetic energy {#Exe_2-1}

Show that the rotational kinetic energy can also be written

$$
T_{\mathrm{R}}=\frac{1}{2}I\omega^{2}, \tag{2.28} \label{disp_2.28}
$$

where *I* is the moment of inertia about the line through the center of mass with direction $\hat{\omega}$, and *ω* is the instantaneous rate of rotation.

#### Exercise 2.2: Steiner’s theorem {#Exe_2-2}

Let *I* be the moment of inertia of a body with respect to some given line through the center of mass. Show that the moment of inertia *I*′ with respect to a second line parallel to the first is

$$
I'=I+MR^{2} \tag{2.29} \label{disp_2.29}
$$

where *M* is the total mass of the body and *R* is the distance between the lines.

#### Exercise 2.3: Some useful moments of inertia {#Exe_2-3}

Show that the moments of inertia of the following objects are as given:

**a.** The moment of inertia of a sphere of uniform density with mass *M* and radius *R* about any line through the center is $\frac{2}{5}M\,R^{2}$.

**b.** The moment of inertia of a spherical shell with mass *M* and radius *R* about any line through the center is $\frac{2}{3}M\,R^{2}$.

**c.** The moment of inertia of a cylinder of uniform density with mass *M* and radius *R* about the axis of the cylinder is $\frac{1}{2}M\,R^{2}$.

**d.** The moment of inertia of a thin rod of uniform density per unit length with mass *M* and length *L* about an axis perpendicular to the rod through the center of mass is $\frac{1}{12}M\,L^{2}$.

#### Exercise 2.4: Jupiter {#Exe_2-4}

**a.** The density of a planet increases toward the center. Provide an argument that the moment of inertia of a planet is less than that of a sphere of uniform density of the same mass and radius.

**b.** The density as a function of radius inside Jupiter is well approximated by

$$
\rho (r)=\frac{M}{R^{3}}\frac{\sin (\pi r/R)}{4r/R},
$$

where *M* is the mass and *R* is the radius of Jupiter. Find the moment of inertia of Jupiter in terms of *M* and *R*.

## 2.4 Inertia Tensor {#h1-9}

The representation of the rotational kinetic energy in terms of the inertia tensor was derived with the help of a rectangular coordinate system with basis vectors *ê$_{i}$*. There was nothing special about this particular rectangular basis. So, the kinetic energy must have the same form in any rectangular coordinate system. We can use this fact to derive how the inertia tensor changes if the body or the coordinate system is rotated.

Let’s talk a bit about *active* and *passive* rotations. The rotation of the vector $\vec{x}$ by the rotation *R* produces a new vector $\vec{x}'=R\vec{x}$. We may write $\vec{x}$ in terms of its components with respect to some arbitrary rectangular coordinate system with orthonormal basis vectors *ê$_{i}$*: $\vec{x}$ = *x*$^{0}$*ê*$_{0}$ + *x*$^{1}$*ê*$_{1}$ + *x*$^{2}$*ê*$_{2}$. Let **x** indicate the column matrix of components *x*$^{0}$, *x*$^{1}$, and *x*$^{2}$ of $\vec{x}$, and **R** be the matrix representation of *R* with respect to the same basis. In these terms the rotation can be written **x′** = **Rx**. The rotation matrix **R** is a real orthogonal matrix.{{< sidenote label="endnote_3" >}}Remember, an orthogonal matrix **R** satisfies $\mathbf{R}^{\mathcal{T}}$ = **R**$^{-1}$ and det **R** = 1.{{< /sidenote >}} A rotation that carries vectors to new vectors is called an *active* rotation.

Alternatively, we can rotate the coordinate system by rotating the basis vectors, but leave other vectors that might be represented in terms of them unchanged. If a vector is unchanged but the basis vectors are rotated, then the components of the vector on the rotated basis vectors are not the same as the components on the original basis vectors. Denote the rotated basis vectors by $\hat{e}_{i}^{'}=R\hat{e}_{i}$. The component of a vector along a basis vector is the dot product of the vector with the basis vector. So the components of the vector $\vec{x}$ along the rotated basis $\hat{e}_{i}^{'}$ are ${(x')}^{i}=\vec{x}\cdot \hat{e}_{i}^{'}=\vec{x}\cdot (R\hat{e}_{i})=(R^{-1}\vec{x})\cdot \hat{e}_{i}$.{{< sidenote label="endnote_4" >}}The last equality follows from the fact that the rotation of two vectors preserves the dot product: $\vec{x}\cdot \vec{y}=(R\vec{x})\cdot (R\vec{y})$, or $(R^{-1}\vec{x})\cdot \vec{y}=\vec{x}\cdot (R\vec{y})$.{{< /sidenote >}} Thus the components with respect to the rotated basis elements are the same as the components of the rotated vector $R^{-1}\vec{x}$ with respect to the original basis. In terms of components, if the vector $\vec{x}$ has components **x** with respect to the original basis vectors *ê$_{i}$*, then the components **x′** of the same vector with respect to the rotated basis vectors $\hat{e}_{i}^{'}$ are **x′** = **R**$^{-1}$**x**, or equivalently **x** = **Rx′**. A rotation that actively rotates the basis vectors, leaving other vectors unchanged, is called a *passive* rotation. For a passive rotation the components of a fixed vector change as if the vector were actively rotated by the inverse rotation.

With respect to the rectangular basis *ê$_{i}$* the rotational kinetic energy is written

$$
\frac{1}{2}\sum_{ij}\omega^{i}\omega^{j}I_{ij}. \tag{2.30} \label{disp_2.30}
$$

In terms of matrix representations, the kinetic energy is

$$
\frac{1}{2}\mathbf{\omega}^{\mathcal{T}}\mathbf{I}\mathbf{\omega}, \tag{2.31} \label{disp_2.31}
$$

where ***ω*** is the column of components representing $\vec{\omega}$.{{< sidenote label="endnote_5" >}}We take a 1-by-1 matrix as a number.{{< /sidenote >}} If we rotate the coordinate system by the passive rotation *R* about the center of rotation, the new basis vectors are $\hat{e}_{i}^{'}=R\hat{e}_{i}$. The components ***ω*′** of the vector $\vec{\omega}$ with respect to the rotated coordinate system satisfy

$$
\mathbf{\omega}=R\mathbf{\omega}', \tag{2.32} \label{disp_2.32}
$$

where **R** is the matrix representation of *R*. The kinetic energy is

$$
\frac{1}{2}{(\mathbf{\omega}')}^{\mathcal{T}}R^{\mathcal{T}}IR\mathbf{\omega}'. \tag{2.33} \label{disp_2.33}
$$

However, if we had started with the basis $\hat{e}_{i}^{'}$, we would have written the kinetic energy directly as

$$
\frac{1}{2}{(\mathbf{\omega}')}^{\mathcal{T}}I'\mathbf{\omega}', \tag{2.34} \label{disp_2.34}
$$

where the components are taken with respect to the $\hat{e}_{i}^{'}$ basis. Comparing the two expressions, we see that

$$
I'=R^{\mathcal{T}}IR. \tag{2.35} \label{disp_2.35}
$$

Thus the inertia matrix transforms by a similarity transformation.{{< sidenote label="endnote_6" >}}That the inertia tensor transforms in this manner could have been deduced from its definition ([2.24](/book/sicm/02-rigid-bodies/#disp_2-24)). However, it seems that the argument based on the coordinate-system independence of the kinetic energy provides insight.{{< /sidenote >}}

## 2.5 Principal Moments of Inertia {#h1-9a}

We can use the transformation properties of the inertia tensor ([2.35](/book/sicm/02-rigid-bodies/#disp_2-35)) to show that there are special rectangular coordinate systems for which the inertia tensor *I*′ is diagonal, that is, $I_{ij}^{'}=0$ for *i* ≠ *j*. Let’s assume that **I′** is diagonal and solve for the rotation matrix **R** that does the job. Multiplying both sides of ([2.35](/book/sicm/02-rigid-bodies/#disp_2-35)) on the left by **R**, we have

$$
RI'=IR. \tag{2.36} \label{disp_2.36}
$$

We can examine pieces of this matrix equation by multiplying on the right by a trivial column vector that picks out a particular column. So we multiply on the right by the column matrix representation **e**$_{i}$ of each of the coordinate unit vectors *ê$_{i}$*. These column matrices have a one in the *i*th row and zeros otherwise. Using $e_{i}^{'}=Re_{i}$, we find

$$
RI'e_{i}=IRe_{i}=Ie_{i}^{'}. \tag{2.37} \label{disp_2.37}
$$

On the other hand, the matrix **I′** is diagonal, so

$$
RI'e_{i}=Re_{i}I_{ii}^{'}=I_{ii}^{'}e_{i}^{'}. \tag{2.38} \label{disp_2.38}
$$

So, from equations ([2.37](/book/sicm/02-rigid-bodies/#disp_2-37)) and ([2.38](/book/sicm/02-rigid-bodies/#disp_2-38)), we have

$$
Ie_{i}^{'}=I_{ii}^{'}e_{i}^{'}, \tag{2.39} \label{disp_2.39}
$$

which we recognize as an equation for the eigenvalue $I_{ii}^{'}$ and $e_{i}^{'}$, the column matrix of components of the associated eigenvector.

From $e_{i}^{'}$ = **Re**$_{i}$, we see that the $e_{i}^{'}$ are the columns of the rotation matrix **R**. Now, rotation matrices are orthogonal, so $R^{\mathcal{T}}R=1$; thus the columns of the rotation matrix must be orthonormal—that is, ${(e_{i}^{'})}^{\mathcal{T}}e_{j}^{'}=\delta_{ij}$, where *δ$_{ij}$* is one if *i* = *j* and zero otherwise. But the eigenvectors that are solutions of equation ([2.39](/book/sicm/02-rigid-bodies/#disp_2-39)) are not necessarily even orthogonal. So we are not done yet.

If a matrix is real and symmetric then the eigenvalues are real. Furthermore, if the eigenvalues are distinct then the eigenvectors are orthogonal. However, if the eigenvalues are not distinct then the directions of the eigenvectors for the degenerate eigenvalues are not uniquely determined—we have the freedom to choose particular $e_{i}^{'}$ that are orthogonal.{{< sidenote label="endnote_7" >}}If two eigenvalues are not distinct then linear combinations of the associated eigenvectors are eigenvectors. This gives us the freedom to find linear combinations of the eigenvectors that are orthonormal.{{< /sidenote >}} The linearity of equation ([2.39](/book/sicm/02-rigid-bodies/#disp_2-39)) implies that the $e_{i}^{'}$ can be normalized. Thus whether or not the eigenvalues are distinct we can obtain an orthonormal set of $e_{i}^{'}$. This is enough to reconstruct a rotation matrix **R** that does the job we asked of it: to rotate the coordinate system to a configuration such that the inertia tensor is diagonal. If the eigenvalues are not distinct, the rotation matrix **R** is not uniquely defined—there is more than one rotation matrix **R** that does the job.

The eigenvectors and eigenvalues are determined by the requirement that the inertia tensor be diagonal with respect to the rotated coordinate system. Thus the rotated coordinate system has a special orientation with respect to the body. The basis vectors $\hat{e}_{i}^{'}$ therefore actually point along particular directions in the body. We define the axes in the body through the center of mass with these directions to be the *principal axes*. With respect to the coordinate system defined by $\hat{e}_{i}^{'}$, the inertia tensor is diagonal, by construction, with the eigenvalues $I_{ii}^{'}$ on the diagonal. Thus the moments of inertia about the principal axes are the eigenvalues $I_{ii}^{'}$. We call the moments of inertia about the principal axes the *principal moments of inertia*.

For convenience, we often label the principal moments of inertia according to their size: *A* ≤ *B* ≤ *C*, with principal axis unit vectors *â*, $\hat{b}$, *ĉ*, respectively. The positive direction along the principal axes can be chosen so that *â*, $\hat{b}$, *ĉ* form a right-handed rectangular coordinate basis.

Let **x** represent the matrix of components of a vector $\vec{x}$ with respect to the basis vectors *ê$_{i}$*. Recall that the components **x′** of a vector $\vec{x}$ with respect to the principal axis unit vectors $\hat{e}_{i}^{'}$ satisfy

$$
x'=R^{\mathcal{T}}x. \tag{2.40} \label{disp_2.40}
$$

The components of a vector on the principal axis basis are sometimes called the *body components* of the vector.

If we choose the reference orientation of the body so that the principal axes are aligned with the spatial axes $\hat{x}$, *ŷ*, *ẑ*, then the rotation **R** that diagonalizes the inertia matrix becomes the rotation **M** shown in [figure 2.1](/book/sicm/02-rigid-bodies/#fig-fig_2-1). The axes *â*′, $\hat{b}'$, *ĉ*′ then become the principal axes. The rotation matrix **M** multiplies the column of components of a vector on the principal axes to make a column of components of the vector in space.

Now let’s rewrite the kinetic energy in terms of the principal moments of inertia. If we choose our rectangular coordinate system so that it coincides with the principal axes then the calculation is simple. Let the components of the angular velocity vector on the principal axes be (*ω$^{a}$*, *ω$^{b}$*, *ω$^{c}$*). Then, keeping in mind that the inertia tensor is diagonal with respect to the principal axis basis, the kinetic energy is just

$$
T_{\mathrm{R}}=\frac{1}{2}[A{(\omega^{a})}^{2}+B{(\omega^{b})}^{2}+C{(\omega^{c})}^{2}]. \tag{2.41} \label{disp_2.41}
$$

Or as a program:

```scheme
(define ((T-body A B C) omega-body)
  (* 1/2
    (+ (* A (square (ref omega-body 0)))
        (* B (square (ref omega-body 1)))
        (* C (square (ref omega-body 2))))))
```

#### Exercise 2.5: A constraint on the moments of inertia {#Exe_2-5}

Show that the sum of any two of the moments of inertia is greater than or equal to the third moment of inertia. You may assume the moments of inertia are with respect to orthogonal axes.

#### Exercise 2.6: Principal moments of inertia {#Exe_2-6}

For each of the configurations described below find the principal moments of inertia with respect to the center of mass, and find the corresponding principal axes.

**a.** A regular tetrahedron consisting of four equal point masses tied together with rigid massless wire.

**b.** A cube of uniform density.

**c.** Five equal point masses rigidly connected by massless stuff. The point masses are at the rectangular coordinates

(−1, 0, 0), (1, 0, 0), (1, 1, 0), (0, 0, 0), (0, 0, 1).

#### Exercise 2.7: This book {#Exe_2-7}

Measure this book. You will admit that it is pretty dense. Don’t worry, you will get to throw it later. Show that the principal axes are the lines connecting the centers of opposite faces of the idealized brick approximating the book. Compute the corresponding principal moments of inertia.

## 2.6 Vector Angular Momentum {#h1-10}

The vector angular momentum of a particle is the cross product of its position vector and its linear momentum vector. For a rigid body the vector angular momentum is the sum of the vector angular momentum of each of the constituents. Here we find an expression for the vector angular momentum of a rigid body in terms of the inertia tensor and the angular velocity vector.

The vector angular momentum of a rigid body is

$$
\sum_{\alpha}\vec{x}_{\alpha}\times (m_{\alpha}\dot{\vec{x}}_{\alpha}), \tag{2.42} \label{disp_2.42}
$$

where $\vec{x}_{\alpha}$, $\dot{\vec{x}}_{\alpha}$, and *m$_{\alpha}$* are the positions, velocities, and masses of the constituent particles. It turns out that the vector angular momentum decomposes into the sum of the angular momentum of the center of mass and the rotational angular momentum about the center of mass, just as the kinetic energy separates into the kinetic energy of the center of mass and the kinetic energy of rotation. As in the kinetic energy demonstration ([section 2.1](/book/sicm/02-rigid-bodies/#h1-7)), decompose the position into the vector to the center of mass $\vec{X}$ and the vectors from the center of mass to the constituent mass elements $\vec{\xi}_{\alpha}$:

$$
\vec{x}_{\alpha}=\vec{X}+\vec{\xi}_{\alpha}, \tag{2.43} \label{disp_2.43}
$$

with velocities

$$
\dot{\vec{x}}_{\alpha}=\dot{\vec{X}}+\dot{\vec{\xi}}_{\alpha}. \tag{2.44} \label{disp_2.44}
$$

Substituting, the angular momentum is

$$
\sum_{\alpha}m_{\alpha}(\vec{X}+\vec{\xi}_{\alpha})\times (\dot{\vec{X}}+\dot{\vec{\xi}}_{\alpha}). \tag{2.45} \label{disp_2.45}
$$

Multiplying out the product, and using the fact that $\vec{X}$ is the center of mass and $M=\sum_{\alpha}m_{\alpha}$ is the total mass of the body, the angular momentum is

$$
\vec{X}\times (M\,\dot{\vec{X}})+\sum_{\alpha}\vec{\xi}_{\alpha}\times (m_{\alpha}\dot{\vec{\xi}}_{\alpha}). \tag{2.46} \label{disp_2.46}
$$

The angular momentum of the center of mass is

$$
\vec{X}\times (M\,\dot{\vec{X}}), \tag{2.47} \label{disp_2.47}
$$

and the rotational angular momentum is

$$
\sum_{\alpha}\vec{\xi}_{\alpha}\times (m_{\alpha}\dot{\vec{\xi}}_{\alpha}). \tag{2.48} \label{disp_2.48}
$$

Using $\dot{\vec{\xi}}_{\alpha}=\vec{\omega}\times \vec{\xi}_{\alpha}$, we get the rotational angular momentum vector

$$
\vec{L}=\sum_{\alpha}m_{\alpha}\vec{\xi}_{\alpha}\times (\vec{\omega}\times \vec{\xi}_{\alpha}). \tag{2.49} \label{disp_2.49}
$$

We can also reexpress the rotational angular momentum in terms of the angular velocity vector and the inertia tensor, as we did for the kinetic energy. In terms of components with respect to the basis {*ê*$_{0}$, *ê*$_{1}$, *ê*$_{2}$}, this is

$$
L_{j}=\sum_{k}I_{jk}\omega^{k}, \tag{2.50} \label{disp_2.50}
$$

where *I$_{jk}$* are the components of the inertia tensor ([2.24](/book/sicm/02-rigid-bodies/#disp_2-24)). The angular momentum and the kinetic energy are expressed in terms of the same inertia tensor.

With respect to the principal-axis basis, the components of the angular momentum have a particularly simple form:

$$
\begin{aligned}
L_{a} & =A\omega^{a} \\
L_{b} & =B\omega^{b} \\
L_{c} & =C\omega^{c}
\end{aligned} \tag{2.51} \label{disp_2.51}
$$

Since the angular momenta are the partial derivatives of *T$_{R}$* (see equation [2.41](/book/sicm/02-rigid-bodies/#disp_2-41)) with respect to the angular velocities, they must be grouped as a down tuple (in matrix language, a row matrix): *L*′ = [*L$_{a}$*, *L$_{b}$*, *L$_{c}$*]. As a program:

```scheme
(define ((L-body A B C) omega-body)
  (down (* A (ref omega-body 0))
         (* B (ref omega-body 1))
         (* C (ref omega-body 2))))
```

If **M** is the matrix representation of the rotation that takes an angular-velocity vector $\vec{\omega}'$ to a rotated vector $\vec{\omega}$, the components transform as ***ω*** = **M*ω*′**.

When working with matrices it is more convenient to work with a column matrix of the angular momentum components, so we introduce $\bar{L}=L^{\mathcal{T}}$. Using ***ω*** = **M*ω*′** and equation ([2.35](/book/sicm/02-rigid-bodies/#disp_2-35)) with **R** replaced by **M** we derive an expression for the angular momentum

$$
\bar{L}=I\mathbf{\omega}=MI'\mathbf{\omega}'=M\bar{L}'. \tag{2.52} \label{disp_2.52}
$$

Transposing this result, we see that the angular momentum components must transform as $L=L'M^{\mathcal{T}}$:

```scheme
(define (((L-space M) A B C) omega-body)
  (* ((L-body A B C) omega-body)
      (transpose M)))
```

#### Exercise 2.8: Rotational angular momentum {#Exe_2-8}

Verify that expression ([2.50](/book/sicm/02-rigid-bodies/#disp_2-50)) for the components of the rotational angular momentum ([2.49](/book/sicm/02-rigid-bodies/#disp_2-49)) in terms of the inertia tensor is correct.

## 2.7 Euler Angles {#h1-11}

To go further we must finally specify a set of generalized coordinates. We first do this using the traditional *Euler angles*. Later, we find other ways of describing the orientation of a rigid body.

We are using an intermediate representation of the orientation in terms of the function $\mathcal{M}$ of the generalized coordinates that gives the rotation that takes the body from some reference orientation and rotates it to the orientation specified by the generalized coordinates. Here we take the reference orientation so that principal-axis unit vectors *â*, $\hat{b}$, *ĉ* are coincident with the basis vectors *ê$_{i}$*, labeled here by $\hat{x}$, *ŷ*, *ẑ*.

We define the Euler angles in terms of simple rotations about the coordinate axes. Let *R$_{x}$*(*ψ*) be a right-handed rotation about the $\hat{x}$ axis by the angle *ψ*, and let *R$_{z}$*(*ψ*) be a right-handed rotation about the *ẑ* axis by the angle *ψ*. The function $\mathcal{M}$ for Euler angles is written as a composition of three of these simple coordinate axis rotations:

$$
\mathcal{M}(\theta,\varphi,\psi)=R_{z}(\varphi)\circ R_{x}(\theta)\circ R_{z}(\psi), \tag{2.53} \label{disp_2.53}
$$

for the Euler angles *θ*, *φ*, *ψ*.

The Euler angles can specify any orientation of the body, but the orientation does not always correspond to a unique set of Euler angles. In particular, if *θ* = 0 then the orientation is dependent only on the sum *φ* + *ψ*, so the orientation does not uniquely determine either *φ* or *ψ*.

#### Exercise 2.9: Euler angles {#Exe_2-9}

It is not immediately obvious that all orientations can be represented in terms of the Euler angles. To show that the Euler angles are adequate to represent all orientations, solve for the Euler angles that give an arbitrary rotation *R*. Keep in mind that some orientations do not correspond to a unique representation in terms of Euler angles.

Though the Euler angles allow us to specify all orientations and thus can be used as generalized coordinates, the definition of Euler angles is pretty arbitrary. In fact no reasoning has led us to them. This is reflected in our presentation of them by just saying “here they are.” Euler angles are well suited for some problems, but cumbersome for others.

There are other ways of defining similar sets of angles. For instance, we could also take our generalized coordinates to satisfy

$$
\mathcal{M}'(\theta,\varphi,\psi)=R_{x}(\varphi)\circ R_{y}(\theta)\circ R_{z}(\psi). \tag{2.54} \label{disp_2.54}
$$

Such alternatives to the Euler angles sometimes come in handy.

Each of the fundamental rotations can be represented as a matrix. The rotation matrix representing a right-handed rotation about the *ẑ* axis by the angle *ψ* is

$$
R_{z}(\psi)=\left( \begin{matrix}
\cos \psi & -\sin \,\psi & 0 \\
\sin \,\psi & \cos \,\psi & 0 \\
0 & 0 & 1
\end{matrix} \right) \tag{2.55} \label{disp_2.55}
$$

and a right-handed rotation about the *x* axis by the angle *ψ* is represented by the matrix

$$
R_{x}(\psi)=\left( \begin{matrix}
1 & 0 & 0 \\
0 & \cos \psi & -\sin \psi \\
0 & \sin \psi & \cos \psi
\end{matrix} \right). \tag{2.56} \label{disp_2.56}
$$

The matrix that represents the rotation that carries the body from its reference orientation to the actual orientation is

$$
M(\theta,\varphi,\psi)=R_{z}(\varphi)R_{x}(\theta)R_{z}(\psi). \tag{2.57} \label{disp_2.57}
$$

The rotation matrices and their product can be constructed by simple programs:

```scheme
(define (Rz-matrix angle)
  (matrix-by-rows
    (list  (cos angle)  (- (sin angle))  0)
    (list  (sin angle)  (cos angle)  0)
    (list  0  0  1)))
(define (Rx-matrix angle)
  (matrix-by-rows
    (list  1  0  0)
    (list  0  (cos angle)  (- (sin angle)))
    (list  0  (sin angle)  (cos angle))))
(define (Euler->M angles)
  (let ((theta (ref angles 0))
         (phi  (ref angles 1))
         (psi  (ref angles 2)))
    (* (Rz-matrix phi)
        (Rx-matrix theta)
        (Rz-matrix psi))))
```

Now that we have a procedure that implements a sample $\mathcal{M}$, we can find the components of the angular velocity vector and the body components of the angular velocity vector using the procedures `M-of-q->omega-of-t` and `M-of-q->omega-body-of-t` from [section 2.2](/book/sicm/02-rigid-bodies/#h1-8). For example,

```scheme
(show-expression
  (((M-of-q->omega-body-of-t Euler->M)
    (up (literal-function ’theta)
         (literal-function ’phi)
         (literal-function ’psi)))
    ’t))
```

$$
\left( \begin{matrix}
D\varphi (t)\sin (\theta (t))\sin (\psi (t))+\cos (\psi (t))D\theta (t) \\
D\varphi (t)\sin (\theta (t))\cos (\psi (t))-\sin (\psi (t))D\theta (t) \\
\cos (\theta (t))D\varphi (t)+D\psi (t)
\end{matrix} \right)
$$

To construct the kinetic energy we need the procedure of state that gives the body components of the angular velocity vector:

```scheme
(show-expression
  ((M->omega-body Euler->M)
    (up ’t
        (up ’theta ’phi ’psi)
        (up ’thetadot ’phidot ’psidot))))
```

$$
\left( \begin{matrix}
\dot{\varphi}\sin (\psi)\sin (\theta)+\dot{\theta}\cos (\psi) \\
\dot{\varphi}\sin (\theta)\cos (\psi)-\dot{\theta}\sin (\psi) \\
\dot{\varphi}\cos (\theta)+\dot{\psi}
\end{matrix} \right)
$$

We capture this result as a procedure:

```scheme
(define (Euler-state->omega-body local)
  (let ((q (coordinate local)) (qdot (velocity local)))
    (let ((theta (ref q 0))
           (psi (ref q 2))
           (thetadot (ref qdot 0))
           (phidot (ref qdot 1))
           (psidot (ref qdot 2)))
      (let ((omega-a (+   (* thetadot (cos psi))
                          (* phidot (sin theta) (sin psi))))
             (omega-b (+  (* -1 thetadot (sin psi))
                          (* phidot (sin theta) (cos psi))))
             (omega-c (+  (* phidot (cos theta)) psidot)))
        (up omega-a omega-b omega-c)))))
```

The kinetic energy can now be written:

```scheme
(define ((T-body-Euler A B C) local)
  ((T-body A B C)
    (Euler-state->omega-body local)))
```

We can define procedures to calculate the components of the angular momentum on the principal axes:

```scheme
(define ((L-body-Euler A B C) local)
  ((L-body A B C)
    (Euler-state->omega-body local)))
```

We then transform the components of the angular momentum on the principal axes to the components on the fixed basis *ê$_{i}$*:

```scheme
(define ((L-space-Euler A B C) local)
  (let ((angles (coordinate local)))
    (* ((L-body-Euler A B C) local)
        (transpose (Euler->M angles)))))
```

These procedures are local state functions, like Lagrangians.

## 2.8 Motion of a Free Rigid Body {#h1-12}

The kinetic energy, expressed in terms of a suitable set of generalized coordinates, is a Lagrangian for a free rigid body. In [section 2.1](/book/sicm/02-rigid-bodies/#h1-7) we found that the kinetic energy of a rigid body can be written as the sum of the rotational kinetic energy and the translational kinetic energy. If we choose one set of coordinates to specify the position and another set to specify the orientation, the Lagrangian becomes a sum of a translational Lagrangian and a rotational Lagrangian. The Lagrange equations for translational motion are not coupled to the Lagrange equations for the rotational motion. For a free rigid body the translational motion is just that of a free particle: uniform motion. Here we concentrate on the rotational motion of the free rigid body. We can adopt the Euler angles as the coordinates that specify the orientation; the rotational kinetic energy was expressed in terms of Euler angles in the previous section.

### Conserved quantities

The Lagrangian for a free rigid body has no explicit time dependence, so we can deduce that the energy, which is just the kinetic energy, is conserved by the motion.

The Lagrangian does not depend on the Euler angle *φ*, so we can deduce that the momentum conjugate to this coordinate is conserved. An explicit expression for the momentum conjugate to *φ* is

```scheme
  (define Euler-state
    (up ’t
      (up ’theta ’phi ’psi)
      (up ’thetadot ’phidot ’psidot)))
(show-expression
  (ref (((partial 2) (T-body-Euler ’A ’B ’C)) Euler-state)
        1))
```

$$
\begin{aligned}
& A\dot{\varphi}{(\sin (\theta))}^{2}{(\sin (\psi))}^{2}+A\dot{\theta}\cos (\psi)\sin (\theta)\sin (\psi) \\
& \,\,\,\,+B\dot{\varphi}{(\cos (\psi))}^{2}{(\sin (\theta))}^{2}-B\dot{\theta}\cos (\psi)\sin (\theta)\sin (\psi) \\
& \,\,\,\,+C\dot{\varphi}{(\cos (\theta))}^{2}+C\dot{\psi}\cos (\theta)
\end{aligned}
$$

We know that this complicated quantity is conserved by the motion of the rigid body because of the symmetries of the Lagrangian.

If there are no external torques, then we expect that the vector angular momentum will be conserved. We can verify this using the Lagrangian formulation of the problem. First, we note that *L$_{z}$* is the same as *p$_{\varphi}$*. We can check this by direct calculation:

```scheme
(- (ref ((L-space-Euler ’A ’B ’C) Euler-state)
          2)
    (ref (((partial 2) (T-body-Euler ’A ’B ’C)) Euler-state)
          1))
  0
```

We know that *p$_{\varphi}$* is conserved because the Lagrangian for the free rigid body did not mention *φ*, so now we know that *L$_{z}$* is conserved. Since the orientation of the coordinate axes is arbitrary, we know that if any rectangular component is conserved then all of them are. So the vector angular momentum is conserved for the free rigid body.

We could have seen this with the help of Noether’s theorem (see [section 1.8.5](/book/sicm/01-lagrangian-mechanics/#h3_1-8-5)). There is a continuous family of rotations that can transform any orientation into any other orientation. The orientation of the coordinate axes we used to define the Euler angles is arbitrary, and the kinetic energy (the Lagrangian) is the same for any choice of coordinate system. Thus the situation meets the requirements of Noether’s theorem, which tells us that there is a conserved quantity. In particular, the family of rotations around each coordinate axis gives us conservation of the angular momentum component on that axis. We construct the vector angular momentum by combining these contributions.

#### Exercise 2.10: Uniformly accelerated rigid body {#Exe_2-10}

Show that a rigid body subject to a uniform acceleration rotates as a free rigid body, while the center of mass has a parabolic trajectory.

#### Exercise 2.11: Conservation of angular momentum {#Exe_2-11}

Fill in the details of the argument that Noether’s theorem implies that vector angular momentum is conserved by the motion of the free rigid body.

#### 2.8.1 Computing the Motion of Free Rigid Bodies {#h3_2-8-1}

Lagrange’s equations for the motion of a free rigid body in terms of Euler angles are quite disgusting, so we will not show them here. However, we will use the Lagrange equations to explore the motion of the free rigid body.

Before doing this it is worth noting that the equations of motion in Euler angles are singular for some configurations, because for these configurations the Euler angles are not uniquely defined. If we set *θ* = 0 then an orientation does not correspond to a unique value of *φ* and *ψ*; only their sum determines the orientation.

The singularity arises in the explicit Lagrange equations when we attempt to solve for the second derivative of the generalized coordinates in terms of the generalized coordinates and the generalized velocities (see [section 1.7](/book/sicm/01-lagrangian-mechanics/#h1-6b)). The isolation of the second derivative requires multiplying by the inverse of ∂$_{2}$∂$_{2}$*L*. The determinant of this quantity becomes zero when the Euler angle *θ* is zero:

```scheme
(show-expression
  (determinant
    (((square (partial 2)) (T-body-Euler ’A ’B ’C))
      Euler-state)))
```

$$
ABC{(\sin (\theta))}^{2}
$$

So when *θ* is zero, we cannot solve for the second derivatives. When *θ* is small, the Euler angles can move very rapidly, and thus may be difficult to compute reliably. Of course, the motion of the rigid body is perfectly well behaved for any orientation. This is a problem of the representation of that motion in Euler angles; it is a “coordinate singularity.”

One solution to this problem is to use another set of Euler-like coordinates for which Lagrange’s equations have singularities for different orientations, such as those defined in equation ([2.54](/book/sicm/02-rigid-bodies/#disp_2-54)). So if as the calculation proceeds the trajectory comes close to a singularity in one set of coordinates, we can switch coordinate systems and use another set for a while until the trajectory encounters another singularity. This solves the problem, but it is cumbersome. For the moment we will ignore this problem and compute some trajectories, being careful to limit our attention to trajectories that avoid the singularities.

We will compute some trajectories by numerical integration and check our integration process by seeing how well energy and angular momentum are conserved. Then, we will investigate the evolution of the components of angular momentum on the principal axis basis. We will discover that we can learn quite a bit about the qualitative behavior of rigid bodies by combining the information we get from the energy and angular momentum.

To develop a trajectory from initial conditions we integrate the Lagrange equations, as we did in chapter 1. The system derivative is obtained from the Lagrangian:

```scheme
(define (rigid-sysder A B C)
  (Lagrangian->state-derivative (T-body-Euler A B C)))
```

The following program monitors the errors in the energy and in the components of the angular momentum:

```scheme
(define ((monitor-errors win A B C L0 E0) state)
  (let ((t (time state))
        (L ((L-space-Euler A B C) state))
        (E ((T-body-Euler A B C) state)))
    (plot-point win t (relative-error (ref L 0) (ref L0 0)))
    (plot-point win t (relative-error (ref L 1) (ref L0 1)))
    (plot-point win t (relative-error (ref L 2) (ref L0 2)))
    (plot-point win t (relative-error E E0))))
(define (relative-error value reference-value)
  (if (zero? reference-value)
        (error “Zero reference value -- RELATIVE-ERROR”)
        (/ (- value reference-value) reference-value)))
```

We make a plot window to display the errors:

```scheme
(define win (frame 0.0 100.0 -1.0e-12 1.0e-12))
```

The default integration method used by the system is Bulirsch–Stoer (`bulirsch-stoer`), but here we set the integration method to be quality-controlled Runge–Kutta (`qcrk4`), because the error plot is more interesting:

```scheme
(set-ode-integration-method! ’qcrk4)
```

We use `evolve` to investigate the evolution:

`(up 1.0 0.0 0.0)`

`(up 0.1 0.1 0.1))))`

`(let ((L0 ((L-space-Euler A B C) state0))`

`(E0 ((T-body-Euler A B C) state0)))`

`((evolve rigid-sysder A B C)`

`state0`

`(monitor-errors win A B C L0 E0)`

The plot that is developed of the relative errors in the components of the angular momenta and the energy (see [figure 2.2](/book/sicm/02-rigid-bodies/#fig-fig_2-2)) shows that we have been successful in controlling the error in the conserved quantities. This should give us some confidence in the trajectory that is evolved.

{{< fig src="images/sicm/Art_P474.jpg" label="fig:Fig_2-2" alt="Figure 2.2 The relative error in energy and in the three spatial components of the angular momentum versus time. It is interesting to note that the energy error is one of the three falling curves." short="The relative error in energy and in the three spatial components of the angular momentum versus" >}}The relative error in energy and in the three spatial components of the angular momentum versus time. It is interesting to note that the energy error is one of the three falling curves.{{< /fig >}}

#### 2.8.2 Qualitative Features of Free Rigid Body Motion {#h3_2-8-2}

The evolution of the components of the angular momentum on the principal axes has a remarkable property. For almost every initial condition the body components of the angular momentum periodically trace a simple closed curve.

We can see this by investigating a number of trajectories and plotting the components of angular momentum of the body on the principal axes (see [figure 2.3](/book/sicm/02-rigid-bodies/#fig-fig_2-3)). To make this figure a number of trajectories of equal energy were computed. The three-dimensional space of body components is projected onto a two-dimensional plane for display. Points on the back of this projection of the ellipsoid of constant energy are plotted with lower density than points on the front of the ellipsoid. For most initial conditions we find a one-dimensional simple closed curve. Some trajectories on the front side appear to cross trajectories on the back side, but this is an artifact of projection. There is also a family of trajectories that appear to intersect in two points, one on the front side and one on the back side. The curve that is the union of these trajectories is called a *separatrix*; it separates different types of motion.

{{< fig src="images/sicm/Art_P475.jpg" label="fig:Fig_2-3" alt="Figure 2.3 Trajectories of the components of the angular momentum vector on the principal axes, projected onto a plane. Each closed curve, except for the separatrix, is a different trajectory. All the trajectories shown here have the same e" short="Trajectories of the components of the angular momentum vector on the principal axes, projected " >}}Trajectories of the components of the angular momentum vector on the principal axes, projected onto a plane. Each closed curve, except for the separatrix, is a different trajectory. All the trajectories shown here have the same energy.{{< /fig >}}

What is going on? The state space for a free rigid body is six-dimensional: the three Euler angles and their time derivatives. We know four constants of the motion—the three spatial components of the angular momentum, *L$_{x}$*, *L$_{y}$*, and *L$_{z}$*, and the energy, *E*. Thus, the motion is restricted to a two-dimensional region of the state space.{{< sidenote label="endnote_8" >}}We expect that for each constant of the motion we reduce by one the dimension of the region of the state space explored by a trajectory. This is because a constant of the motion can be used locally to solve for one of the state variables in terms of the others.{{< /sidenote >}} Our experiment shows that the components of the angular momentum trace one-dimensional closed curves in the angular-momentum subspace, so there is something more going on here.

The total angular momentum is conserved if all of the components are, so we also have the constant

$$
L^{2}=L_{x}^{2}+L_{y}^{2}+L_{z}^{2}. \tag{2.58} \label{disp_2.58}
$$

The spatial components of the angular momentum do not change, but of course the projections of the angular momentum onto the principal axes do change because the axes move as the body moves. However, the magnitude of the angular momentum vector is the same whether it is computed from components on the fixed basis or components on the principal axis basis. So, the combination

$$
L^{2}=L_{a}^{2}+L_{b}^{2}+L_{c}^{2}, \tag{2.59} \label{disp_2.59}
$$

is conserved.

Using the expressions ([2.51](/book/sicm/02-rigid-bodies/#disp_2-51)) for the components of the angular momentum in terms of the components of the angular velocity vector on the principal axes, the kinetic energy ([2.41](/book/sicm/02-rigid-bodies/#disp_2-41)) can be rewritten in terms of the angular momentum components on the principal axes:

$$
E=\frac{1}{2}(\frac{L_{a}^{2}}{A}+\frac{L_{b}^{2}}{B}+\frac{L_{c}^{2}}{C}). \tag{2.60} \label{disp_2.60}
$$

The two conserved quantities ([2.59](/book/sicm/02-rigid-bodies/#disp_2-59) and [2.60](/book/sicm/02-rigid-bodies/#disp_2-60)) provide constraints on how the components of the angular momentum vector on the principal axes can change. We recognize the conservation of angular momentum constraint ([2.59](/book/sicm/02-rigid-bodies/#disp_2-59)) as the equation of a sphere, and the conservation of kinetic energy constraint ([2.60](/book/sicm/02-rigid-bodies/#disp_2-60)) as the equation for a triaxial ellipsoid. For every trajectory both constraints are satisfied, so the components of the angular momentum move on the intersection of these two surfaces, the energy ellipsoid and the angular momentum sphere. The intersection of an ellipsoid and a sphere with the same center is typically two closed curves, so an orbit is confined to one of these curves. This sheds light on the puzzle posed at the beginning of this section.

Because of our ordering *A* ≤ *B* ≤ *C*, the longest axis of this triaxial ellipsoid coincides with the *ĉ* direction (all the angular momentum is along the axis of largest principal moment of inertia) and the shortest axis of the energy ellipsoid coincides with the *â* axis (all the angular momentum is along the smallest moment of inertia). Without actually solving the Lagrange equations, we have found strong constraints on the evolution of the components of the angular momentum on the principal axes.

To determine how the system evolves along these intersection curves we have to use the equations of motion. We observe that the evolution of the components of the angular momentum on the principal axes depends only on the components of the angular momentum on the principal axes, even though the values of these components are not enough to completely specify the dynamical state. Apparently the dynamics of these components is self-contained, and we will see that it can be described in terms of a set of differential equations whose only dynamical variables are the components of the angular momentum on the principal axes (see [section 2.9](/book/sicm/02-rigid-bodies/#h1-12a)).

We note that there are two axes for which the intersection curves shrink to a point if we hold the energy constant and vary the magnitude of the angular momentum. If the angular momentum starts at these points, the conserved quantities constrain the angular momentum to stay there. These points are *equilibrium* points for the body components of the angular momentum. However, they are not equilibrium points for the system as a whole. At these points the body is still rotating even though the body components of the angular momentum are not changing. This kind of equilibrium is called a *relative equilibrium*. We can also see that if the angular momentum is initially slightly displaced from one of these relative equilibria, then the angular momentum is constrained to stay near it on one of the intersection curves. The angular momentum vector is fixed in space, so the principal axis of the equilibrium point of the body rotates stably about the angular momentum vector.

At the principal axis with intermediate moment of inertia, the $\hat{b}$ axis, the intersection curves appear to cross. As we observed, the dynamics of the components of the angular momentum on the principal axes forms a self-contained dynamical system. Trajectories of a dynamical system cannot cross,{{< sidenote label="endnote_9" >}}Systems of ODEs that satisfy a Lipschitz condition have unique solutions.{{< /sidenote >}} so the most that can happen is that if the equations of motion carry the system along the intersection curve then the system can approach the crossing point only asymptotically. So without solving any equations we can deduce that the point of crossing is another relative equilibrium. If the angular momentum is initially aligned with the intermediate axis, then it stays aligned. If the system is slightly displaced from the intermediate axis, then the evolution along the intersection curve will take the system far from the relative equilibrium. So rotation about the axis of intermediate moment of inertia is unstable—initial displacements of the angular momentum, however small initially, become large. Again, the angular momentum vector is fixed in space, but now the principal axis with the intermediate principal moment does not stay close to the angular momentum, so the body executes a complicated tumbling motion.

This gives some insight into the mystery of the thrown book mentioned at the beginning of the chapter. If one throws a book so that it is initially rotating about either the axis with the largest moment of inertia or the axis with the smallest moment of inertia (the shortest and longest physical axes, respectively), the book rotates regularly about that axis. However, if the book is thrown so that it is initially rotating about the axis of intermediate moment of inertia (the intermediate physical axis), then it tumbles, however carefully it is thrown. You can try it with this book (but put a rubber band or string around it first).

Before moving on, we can make some further physical deductions. Suppose a freely rotating body is subject to some sort of internal friction that dissipates energy but conserves the angular momentum. For example, real bodies flex as they spin. If the spin axis moves with respect to the body then the flexing changes with time, and this changing distortion converts kinetic energy of rotation into heat. Internal processes do not change the total angular momentum of the system. If we hold the magnitude of the angular momentum fixed but gradually decrease the energy, then the curve of intersection on which the system moves gradually deforms. For a given angular momentum there is a lower limit on the energy: the energy cannot be so low that there are no intersections. For this lowest energy the intersection of the angular momentum sphere and the energy ellipsoid is a pair of points on the axis of maximum moment of inertia. With energy dissipation, a freely rotating physical body eventually ends up with the lowest energy consistent with the given angular momentum, which is rotation about the principal axis with the largest moment of inertia (typically the shortest physical axis).

Thus, we expect that given enough time all freely rotating physical bodies will end up rotating about the axis of largest moment of inertia. You can demonstrate this to your satisfaction by twirling a small bottle containing some viscous fluid, such as correction fluid. What you will find is that, whatever spin you try to put on the bottle, it will reorient itself so that the axis of the largest moment of inertia is aligned with the spin axis. Remarkably, this is very nearly true of almost every body in the solar system for which there is enough information to decide. The deviations from principal axis rotation for the Earth are tiny: the angle between the angular momentum vector and the *ĉ* axis for the Earth is less than one arc-second.{{< sidenote label="endnote_10" >}}The deviation of the angular momentum from the principal axis may be due to a number of effects: earthquakes, atmospheric tides, ….{{< /sidenote >}} In fact, the evidence is that all of the planets, the Moon and all the other natural satellites, and almost all of the asteroids rotate very nearly about the largest moment of inertia. We have deduced that this is to be expected using an elementary argument. There are exceptions. Comets typically do not rotate about the largest moment. As they are heated by the sun, material spews out from localized jets, and the back reaction from these jets changes the rotation state. Among the natural satellites, the only known exception is Saturn’s satellite Hyperion, which is tumbling chaotically. Hyperion is especially out of round and subject to strong gravitational torques from Saturn.

## 2.9 Euler’s Equations {#h1-12a}

For a free rigid body we have seen that the components of the angular momentum on the principal axes comprise a self-contained dynamical system: the variation of the principal axis components depends only on the principal axis components. Here we derive equations that govern the evolution of these components.

The starting point for the derivation is the conservation of the vector angular momentum. The components of the angular momentum on the principal axes are{{< sidenote label="endnote_11" >}}Here we are using the column-matrix version of the components of the angular momentum, as in equation ([2.52](/book/sicm/02-rigid-bodies/#disp_2-52)).{{< /sidenote >}}

$$
\bar{L}'=I'\mathbf{\omega}', \tag{2.61} \label{disp_2.61}
$$

where ***ω*′** is composed of the components of the angular velocity vector on the principal axes and **I′** is the matrix representation of the inertia tensor with respect to the principal axis basis:

$$
I'=\left( \begin{matrix}
A & 0 & 0 \\
0 & B & 0 \\
0 & 0 & C
\end{matrix} \right). \tag{2.62} \label{disp_2.62}
$$

The body components of the angular momentum **L′** are related to the components **L** on the fixed rectangular basis *ê$_{i}$* by

$$
\bar{L}=\mathbf{M}\bar{L}', \tag{2.63} \label{disp_2.63}
$$

where **M** is the matrix representation of the rotation that carries the body and all vectors attached to the body from the reference orientation of the body to the actual orientation.

The vector angular momentum is conserved for free rigid-body motion, and so are its components on a fixed rectangular basis. So, along solution paths,

$$
0=D\bar{L}=DM\,\bar{L}'+M\,D\bar{L}'. \tag{2.64} \label{disp_2.64}
$$

Solving, we find

$$
D\bar{L}'=-M^{\mathcal{T}}DM\,\bar{L}'. \tag{2.65} \label{disp_2.65}
$$

In terms of ***ω*′** this is

$$
\begin{aligned}
I'D\mathbf{\omega}' & =-M^{\mathcal{T}}DM\,I'\mathbf{\omega}' \\
 & =-M^{\mathcal{T}}\mathcal{A}(M\mathbf{\omega}')\,M\,I'\mathbf{\omega}',
\end{aligned} \tag{2.66} \label{disp_2.66}
$$

where we have used equation ([2.21](/book/sicm/02-rigid-bodies/#disp_2-21)) to write *D***M** in terms of $\mathcal{A}$. The function $\mathcal{A}$ has the property{{< sidenote label="endnote_12" >}}Rotating the cross product of two vectors gives the same vector as is obtained by taking the cross product of two rotated vectors: $R(\vec{u}\times \vec{\upsilon})=(R\vec{u})\times (R\vec{\upsilon})$.{{< /sidenote >}}

$$
R^{\mathcal{T}}\,\mathcal{A}(Rv)R=\mathcal{A}(v) \tag{2.67} \label{disp_2.67}
$$

for any vector with components **v** and any rotation with matrix representation **R**. Using this property of $\mathcal{A}$, we find *Euler’s equations*:

$$
I'D\mathbf{\omega}'=-\mathcal{A}(\mathbf{\omega}')I'\mathbf{\omega}'. \tag{2.68} \label{disp_2.68}
$$

Euler’s equations give the time derivative of the body components of the angular velocity vector entirely in terms of the angular velocity components and the principal moments of inertia. Let *ω$^{a}$*, *ω$^{b}$*, and *ω$^{c}$* denote the components of the angular velocity vector on the principal axes. Then Euler’s equations can be written as the component equations

$$
\begin{aligned}
& A\,D\omega^{a}=(B-C)\omega^{b}w^{c} \\
& B\,D\omega^{b}=(C-A)\omega^{c}\omega^{a} \\
& C\,D\omega^{c}=(A-B)\omega^{a}\omega^{b}.
\end{aligned} \tag{2.69} \label{disp_2.69}
$$

Alternatively, we can rewrite Euler’s equations in terms of the components of the angular momentum on the principal axes

$$
\begin{aligned}
& D\,L_{a}=(\frac{1}{C}-\frac{1}{B})L_{b}L_{c} \\
& D\,L_{b}=(\frac{1}{A}-\frac{1}{C})L_{a}L_{c} \\
& D\,L_{a}=(\frac{1}{B}-\frac{1}{A})L_{a}L_{b}.
\end{aligned} \tag{2.70} \label{disp_2.70}
$$

These equations confirm that the time derivatives of the components of the angular momentum on the principal axes depend only on the components of the angular momentum on the principal axes.

Euler’s equations are very simple, but they do not completely determine the evolution of a rigid body—they do not give the spatial orientation of the body. However, equation ([2.21](/book/sicm/02-rigid-bodies/#disp_2-21)) and property ([2.67](/book/sicm/02-rigid-bodies/#disp_2-67)) can be used to relate the derivative of the orientation matrix to the body components of the angular velocity vector:

$$
DM=M\mathcal{A}(\mathbf{\omega}'). \tag{2.71} \label{disp_2.71}
$$

A straightforward method of using these equations is to integrate them componentwise as a set of nine first-order ordinary differential equations, with initial conditions determining the initial configuration matrix. Together with Euler’s equations, which describe how the body components of the angular velocity vector change with time, this system of equations governing the motion of a rigid body is complete. However, the reader will no doubt have noticed that this approach is rather wasteful. The fact that the orientation matrix can be specified with only three parameters has not been taken into account. We should be integrating three equations for the orientation, given ***ω*′**, not nine. To accomplish this we once again need to parameterize the configuration matrix.

For example, we can use Euler angles to parameterize the orientation:

$$
\mathcal{M}(\theta,\varphi,\psi)=R_{z}(\varphi)R_{x}(\theta)R_{z}(\psi). \tag{2.72} \label{disp_2.72}
$$

We form **M** by composing $\mathcal{M}$ with an Euler coordinate path. Equation ([2.71](/book/sicm/02-rigid-bodies/#disp_2-71)) can then be used to solve for *Dθ*, *Dφ*, and *Dψ*. We find

$$
\left( \begin{matrix}
D\theta \\
D\varphi \\
D\psi
\end{matrix} \right)=\frac{1}{\sin \theta}\left( \begin{matrix}
\cos \psi \sin \theta & -\sin \psi \sin \theta & 0 \\
\sin \psi & \cos \psi & 0 \\
-\sin \psi \cos \theta & -\cos \psi \cos \theta & \sin \theta
\end{matrix} \right)\,\,\,\left( \begin{matrix}
\omega^{a} \\
\omega^{b} \\
\omega^{c}
\end{matrix} \right). \tag{2.73} \label{disp_2.73}
$$

This gives us the desired equation for the orientation. Note that it is singular for *θ* = 0, as are Lagrange’s equations. So Euler’s equations using Euler angles for the configuration have the same problem as did the Lagrange equations using Euler angles. Again, this is a manifestation of the fact that for *θ* = 0 the orientation depends only on *φ*+*ψ*. The singularity in the equations of motion for *θ* = 0 does not correspond to anything funny in the motion of the rigid body. A practical solution to the singularity problem is to choose another set of Euler-like angles that have a singularity in a different place, and switch from one to the other when the going gets tough.

#### Exercise 2.12: {#Exe_2-12}

Fill in the details of the derivation of equation ([2.73](/book/sicm/02-rigid-bodies/#disp_2-73)). You may want to use the computer to help with the algebra.

### Euler’s equations for forced rigid bodies

Euler’s equations were derived for a free rigid body. In general, we must be able to deal with external forcing. How do we do this? First, we derive expressions for the vector torque. Then we include the vector torque in the Euler equations.

We derive the vector torque in a manner analogous to the derivation of the vector angular momentum. That is, we derive one component and then argue that since the coordinate system is arbitrary, all components have the same form.

Suppose we have a rigid body subject to some potential energy that depends only on time and the configuration. A Lagrangian is *L* = *T* − *V*. If we use the Euler angles as generalized coordinates, the last of the three active Euler rotations that define the orientation is a rotation about the *ẑ* axis by the angle *φ*. The Lagrange equation for *φ* gives{{< sidenote label="endnote_13" >}}In this equation we have a partial derivative with respect to a component of the coordinate argument of the potential energy function. The first subscript on the ∂ symbol indicates the coordinate argument. The second one selects the *φ* component.{{< /sidenote >}}

$$
Dp_{\varphi}(t)=-\partial_{1,1}V(t;\theta (t),\varphi (t),\psi (t)). \tag{2.74} \label{disp_2.74}
$$

If we define *T$_{z}$*, the component of the torque about the *z* axis, to be minus the derivative of the potential energy with respect to the angle of rotation of the body about the *z* axis,

$$
T_{z}(t)=-\partial_{1,1}V(t;\theta (t),\varphi (t),\psi (t)), \tag{2.75} \label{disp_2.75}
$$

then we see that

$$
Dp_{\varphi}(t)=T_{z}(t). \tag{2.76} \label{disp_2.76}
$$

We have already identified the momentum conjugate to *φ* as one component, *L$_{z}$*, of the vector angular momentum $\vec{L}$ (see [section 2.8](/book/sicm/02-rigid-bodies/#h1-12)), so

$$
DL_{z}(t)=T_{z}. \tag{2.77} \label{disp_2.77}
$$

Since the orientation of the reference rectangular basis vectors is arbitrary, we may choose them any way that we please. Thus if we want any component of the vector torque, we may choose the *z*-axis so that we can compute it in this way. We can conclude that the vector torque gives the rate of change of the vector angular momentum

$$
D\vec{L}=\vec{T}. \tag{2.78} \label{disp_2.78}
$$

Having obtained a general prescription for the vector torque, we address how the vector torque may be included in Euler’s equations. Euler’s equations expressed the fact that the vector angular momentum is conserved. Let’s return to that calculation, but now include a torque with components **T** arranged as a column matrix:

$$
D\bar{L}=\bar{T}=DM\,\bar{L}'+M\,D\bar{L}'. \tag{2.79} \label{disp_2.79}
$$

Carrying out the same steps as before, we find

$$
\begin{aligned}
& T_{a}=D\,L_{a}-(\frac{1}{C}-\frac{1}{B})L_{b}L_{c} \\
& T_{b}=D\,L_{b}-(\frac{1}{A}-\frac{1}{C})L_{a}L_{c} \\
& T_{c}=D\,L_{a}-(\frac{1}{B}-\frac{1}{A})L_{a}L_{b},
\end{aligned} \tag{2.80} \label{disp_2.80}
$$

where the components of the torque on the principal axes are

$$
\bar{T}'=M^{-1}\bar{T}. \tag{2.81} \label{disp_2.81}
$$

In terms of ***ω*′** this is

$$
I'D\mathbf{\omega}'+\mathcal{A}(\mathbf{\omega}')I'\mathbf{\omega}'=\bar{T}'; \tag{2.82} \label{disp_2.82}
$$

in components,

$$
\begin{aligned}
& A\,D\omega^{a}-(B-C)\omega^{b}\omega^{c}=T_{a} \\
& B\,D\omega^{b}-(C-A)\omega^{c}\omega^{a}=T_{b} \\
& C\,D\omega^{c}-(A-B)\omega^{a}\omega^{b}=T_{c}.
\end{aligned} \tag{2.83} \label{disp_2.83}
$$

Note that the torque entered only the equations for the body angular momentum and for the body angular velocity vector. The equations that relate the derivative of the orientation to the angular velocity vector are not modified by the torque. In a sense, Euler’s equations contain the dynamics, and the equations governing the orientation are kinematic. Of course, Lagrange’s equations must be modified by the potential that gives rise to the torques; in this sense Lagrange’s equations contain both dynamics and kinematics.

#### Exercise 2.13: Bicycle wheel {#Exe_2-13}

**a.** Imagine that you are holding a bicycle wheel by the axle (in both hands) and the wheel is spinning so that the top edge is going away from your face. If you torque the wheel by pushing down with your right hand and pulling up with your left hand the wheel will precess. Which way does it try to turn?

**b.** A free bicycle wheel rolls on a horizontal surface. If it starts to tilt, the torque from gravity will cause the wheel to turn. Which way will it turn? The reasoning that applied to part **a** does not directly apply to the rolling bicycle wheel, which is not a holonomic system. However, it is interesting to think about whether the behavior of the two systems is related.

## 2.10 Axisymmetric Tops {#h1-12b}

We have all played with a top at one time or another. For the purposes of analysis we will consider an idealized top that does not wander around. Thus, an ideal top is a rotating rigid body, one point of which is fixed in space. Furthermore, the center of mass of the top is not at the fixed point, which is the center of rotation, and there is a uniform gravitational acceleration.

For our top we can take the Lagrangian to be the difference of the kinetic energy and the potential energy. We already know how to write the kinetic energy—what is new here is that we must express the potential energy in terms of the configuration. In the case of a body in a uniform gravitational field this is easy. The potential energy is the sum of “*mgh*” for all the constituent particles:

$$
\sum_{\alpha}m_{\alpha}gh_{\alpha}, \tag{2.84} \label{disp_2.84}
$$

where *g* is the gravitational acceleration, *h$_{\alpha}$* = $\vec{x}_{\alpha}$ · *ẑ*, and the unit vector *ẑ* indicates which way is up. Rewriting the vector to the constituents in terms of the vector $\vec{X}$ to the center of mass, the potential energy is

$$
\begin{aligned}
& \sum_{\alpha}m_{\alpha}g(\vec{X}+\vec{\xi}_{\alpha})\cdot \hat{z} \\
& \,\,\,\,\,\,\,\,=gM\,\vec{X}\cdot \hat{z}+g(\sum_{\alpha}m_{\alpha}\vec{\xi}_{\alpha})\cdot \hat{z} \\
& \,\,\,\,\,\,\,\,=gM\,\vec{X}\cdot \hat{z},
\end{aligned} \tag{2.85} \label{disp_2.85}
$$

where the last sum is zero because the center of mass is the origin of $\vec{\xi}_{\alpha}$. So the potential energy of a body in a gravitational field with uniform acceleration is very simple: it is just *M gh*, where *M* is the total mass and $h=\vec{X}\cdot \hat{z}$ is the height of the center of mass.

{{< fig src="images/sicm/Art_P508.jpg" label="fig:Fig_2-4" alt="Figure 2.4 An axisymmetric top is a symmetrical rigid body in a uniform gravitational field with one point of the body fixed in space. The Euler angles used to specify the configuration are indicated." short="An axisymmetric top is a symmetrical rigid body in a uniform gravitational field with one point" >}}An axisymmetric top is a symmetrical rigid body in a uniform gravitational field with one point of the body fixed in space. The Euler angles used to specify the configuration are indicated.{{< /fig >}}

Here we consider an axisymmetric top (see [figure 2.4](/book/sicm/02-rigid-bodies/#fig-fig_2-4)). Such a top has an axis of symmetry of the mass distribution, so the center of mass is on the symmetry axis and the fixed point is also on the axis of symmetry.

In order to write the Lagrangian we need to choose a set of generalized coordinates. If we choose them well we can take advantage of the symmetries of the problem. If the Lagrangian does not depend on a particular coordinate, the conjugate momentum is conserved, and the complexity of the system is reduced.

The axisymmetric top has two apparent symmetries. The fact that the mass distribution is axisymmetric implies that neither the kinetic nor the potential energy is sensitive to the orientation of the top about that symmetry axis. Additionally, the kinetic and potential energy are insensitive to a rotation of the physical system about the vertical axis, because the gravitational field is uniform.

We can take advantage of these symmetries by choosing appropriate coordinates, and we already have a coordinate system that does the job—the Euler angles.{{< sidenote label="endnote_14" >}}That the axisymmetric top can be solved in Euler angles is, no doubt, the reason for the traditional choice of the definition of these. For other problems, the Euler angles may offer no particular advantage.{{< /sidenote >}} We choose the reference orientation so that the symmetry axis is vertical. The first Euler angle, *ψ*, expresses a rotation about the symmetry axis. The next Euler angle, *θ*, is the tilt of the symmetry axis of the top from the vertical. The third Euler angle, *φ*, expresses a rotation of the top about the *ẑ* axis. The symmetries of the problem imply that the first and third Euler angles do not appear in the Lagrangian. As a consequence the momenta conjugate to these angles are conserved quantities. Let’s work out the details.

First, we develop the Lagrangian explicitly. The general form of the kinetic energy about a fixed point is given by equation [2.41](/book/sicm/02-rigid-bodies/#disp_2-41). The top is constrained so that it pivots about a fixed point that is not at the center of mass. So the moments of inertia that enter the kinetic energy are the moments of inertia of the top with respect to the pivot point, not with respect to the center of mass. If we know the moments of inertia about the center of mass we can write the moments of inertia about the pivot in terms of them (see [exercise 2.2](/book/sicm/02-rigid-bodies/#Exe_2-2) on Steiner’s theorem). So let’s assume the principal moments of inertia of the top about the pivot are *A*, *B*, and *C*, and *A* = *B* because of the symmetry.{{< sidenote label="endnote_15" >}}Here, we do not require that *C* be larger than *A* = *B*, because they are not measured with respect to the center of mass.{{< /sidenote >}} We can use the computer to help us figure out the Lagrangian for this special case:

```scheme
(show-expression
  ((T-body-Euler ’A ’A ’C)
    (up ’t
        (up ’theta ’phi ’psi)
        (up ’thetadot ’phidot ’psidot))))
```

$$
\frac{1}{2}{(\sin (\theta))}^{2}A\dot{\varphi}^{2}+\cos (\theta)(\frac{1}{2}\cos (\theta)C\dot{\varphi}^{2}+C\dot{\varphi}\dot{\psi})+\frac{1}{2}A\dot{\theta}^{2}+\frac{1}{2}C\dot{\psi}^{2}
$$

We can rearrange this a bit to get

$$
\begin{aligned}
& T(t;\theta,\varphi,\psi ;\dot{\theta},\dot{\varphi},\dot{\psi}) \\
& \,\,\,\,\,\,\,\,\,\,\,=\frac{1}{2}A(\dot{\theta}^{2}+\dot{\varphi}^{2}\sin^{2}\theta)+\frac{1}{2}C{(\dot{\psi}+\dot{\varphi}\cos \theta)}^{2}.
\end{aligned} \tag{2.86} \label{disp_2.86}
$$

In terms of Euler angles, the potential energy is

$$
V(t;\theta,\varphi,\psi ;\dot{\theta},\dot{\varphi},\dot{\psi})=M\,gR\cos \theta, \tag{2.87} \label{disp_2.87}
$$

where *R* is the distance of the center of mass from the pivot. The Lagrangian is *L* = *T* − *V*. We see that the Lagrangian is indeed independent of *ψ* and *φ*, as expected.

There is no particular reason to look at the Lagrange equations. We can assign that job to the computer when needed. However, we have already seen that it may be useful to examine the conserved quantities associated with the symmetries.

The energy is conserved, because the Lagrangian has no explicit time dependence. Also, the energy is the sum of the kinetic and potential energy *E* = *T* + *V*, because the kinetic energy is a homogeneous quadratic form in the generalized velocities. The energy is

$$
E=\frac{1}{2}A(\dot{\theta}^{2}+\dot{\varphi}^{2}\sin^{2}\theta)+\frac{1}{2}C{(\dot{\psi}+\dot{\varphi}\cos \theta)}^{2}+M\,gR\cos \theta. \tag{2.88} \label{disp_2.88}
$$

Two of the generalized coordinates do not appear in the Lagrangian, so there are two conserved momenta. The momentum conjugate to *φ* is

$$
p_{\varphi}=(A{(\sin \theta)}^{2}+C{(\cos \theta)}^{2})\,\,\dot{\varphi}+C\dot{\psi}\cos \theta. \tag{2.89} \label{disp_2.89}
$$

The momentum conjugate to *ψ* is

$$
p_{\psi}=C(\dot{\psi}+\dot{\varphi}\cos \theta). \tag{2.90} \label{disp_2.90}
$$

The state of the system at a moment is specified by the tuple $(t;\theta,\varphi,\psi ;\dot{\theta},\dot{\varphi},\dot{\psi})$. Because the two coordinates *φ* and *ψ* do not appear in the Lagrangian, they do not appear in the Lagrange equations or the conserved momenta. So the evolution of the remaining four state variables, *θ*, $\dot{\theta}$, $\dot{\varphi}$, and $\dot{\psi}$, depends only on those remaining state variables. This subsystem for the top has a four-dimensional state space. The variables that did not appear in the Lagrangian can be determined by integrating the derivatives of these variables, which are determined separately by solving the independent subsystem.

The evolution of the top is described by a four-dimensional subsystem and two auxiliary quadratures.{{< sidenote label="endnote_16" >}}Traditionally, evaluating a definite integral is known as performing a quadrature.{{< /sidenote >}} This subdivision is a consequence of choosing generalized coordinates that incorporate the symmetries. However, the choice of generalized coordinates that incorporate the symmetries also gives conserved momenta. We can make use of these momenta to simplify the formulation of the problem further. Each conserved quantity can be used to locally eliminate one dimension of the subsystem. In this case the subsystem has four dimensions and there are three conserved quantities, so the system can be completely reduced to quadratures. For the top, this can be done analytically, but we think it is a waste of time to do so. Rather, we are interested in extracting interesting features of the motion. We concentrate on the energy and use the two conserved momenta to eliminate $\dot{\varphi}$ and $\dot{\psi}$. After a bit of algebra we find:

$$
E=\frac{1}{2}A\dot{\theta}^{2}+\frac{{(p_{\varphi}-p_{\psi}\cos \theta)}^{2}}{2A{(\sin \theta)}^{2}}+\frac{p_{\psi}^{2}}{2C}+M\,gR\cos \theta. \tag{2.91} \label{disp_2.91}
$$

Along a path *θ*, where *Dθ*(*t*) is substituted for $\dot{\theta}$, this is an ordinary differential equation for *θ*. This differential equation involves various constants, some of which are set by the initial conditions of the other state variables. The solution of the differential equation for *θ* involves no more than ordinary integrals. So the top is essentially solved. We could continue this argument to obtain the qualitative behavior of *θ*: Using the energy ([2.91](/book/sicm/02-rigid-bodies/#disp_2-91)), we can plot the trajectories in the plane of $\dot{\theta}$ versus *θ* and see that the motion of *θ* is simply periodic. However, we will defer this until chapter 3, when we have developed more tools for analysis.

Let’s get real. Let’s make a top out of an aluminum disk with a steel rod through the center to make the pivot. Measuring the top very carefully, we find that the moment of inertia of the top about the symmetry axis is about 1.32 × 10$^{-4}$ kg m$^{2}$, and the moment of inertia about the pivot point is about 6.96 × 10$^{-4}$ kg m$^{2}$. The combination *gM R* is about 0.112kg m$^{2}$ s$^{-2}$. We spin the top up with an initial angular velocity of $\dot{\psi}$ = 200 rad s$^{-1}$ (about 1910 rpm).

{{< fig src="images/sicm/Art_P517.jpg" label="fig:Fig_2-5" alt="Figure 2.5 The tilt angle π − θ of the top versus time. The tilt of the top varies periodically. This motion is called nutation ." short="The tilt angle π − θ of the top versus time" >}}The tilt angle *π* − *θ* of the top versus time. The tilt of the top varies periodically. This motion is called *nutation*.{{< /fig >}}

{{< fig src="images/sicm/Art_P518.jpg" label="fig:Fig_2-6" alt="Figure 2.6 The precession angle φ of the top versus time. The top precesses nonuniformly—the rate of precession varies as the tilt varies." short="The precession angle φ of the top versus time" >}}The precession angle *φ* of the top versus time. The top precesses nonuniformly—the rate of precession varies as the tilt varies.{{< /fig >}}

{{< fig src="images/sicm/Art_P519.jpg" label="fig:Fig_2-7" alt="Figure 2.7 The rate of rotation ψ ˙ of the top versus time. The rate of rotation of the top changes periodically, as the tilt of the top varies." short="The rate of rotation ψ ˙ of the top versus time" >}}The rate of rotation $\dot{\psi}$ of the top versus time. The rate of rotation of the top changes periodically, as the tilt of the top varies.{{< /fig >}}

The top initially has $\dot{\theta}$ = *φ* = *ψ* = 0 and is initially tilted with *θ* = 0.4 rad. We then kick it so that $\dot{\varphi}$ = −10 rad s$^{-1}$. [Figures 2.5](#fig-fig_2-5)–[2.8](#fig-fig_2-8) display aspects of the evolution of the top for 2 seconds. The tilt of the top (measured by *θ*) varies in a periodic manner. The orientation about the vertical is measured by *φ*: we see that the top also precesses, and the rate of precession varies with *θ*. We also see that as the top bobs up and down the rate of rotation of the top oscillates—the top spins faster when it is more vertical. The plot of tilt versus precession angle shows that in this case the top executes a looping motion. If we do not kick it but just let it drop, then the loop disappears, leaving just a cusp. If we kick it in the other direction, then there is no cusp nor any looping motion.

#### Exercise 2.14: Kinetic energy of the top {#Exe_2-14}

The rotational kinetic energy of the top can be written in terms of the principal moments of inertia with respect to the pivot point and the angular velocity vector of rotation with respect to the pivot point. Show that this formulation of the kinetic energy yields the same value that one would obtain by computing the sum of the rotational kinetic energy about its center of mass and the kinetic energy of the motion of the center of mass.

{{< fig src="images/sicm/Art_P520.jpg" label="fig:Fig_2-8" alt="Figure 2.8 An idea of the actual motion of the top is obtained by plotting the tilt angle π − θ versus the precession angle φ . This is a “latitude-longitude” map showing the path of the center of mass of the top. We see that, though the to" short="An idea of the actual motion of the top is obtained by plotting the tilt angle π − θ versus the" >}}An idea of the actual motion of the top is obtained by plotting the tilt angle *π* − *θ* versus the precession angle *φ*. This is a “latitude-longitude” map showing the path of the center of mass of the top. We see that, though the top has a net precession, it executes a looping motion as it precesses.{{< /fig >}}

#### Exercise 2.15: Nutation of the top {#Exe_2-15}

**a.** Carry out the algebra to obtain the energy ([2.91](/book/sicm/02-rigid-bodies/#disp_2-91)) in terms of *θ* and $\dot{\theta}$.

**b.** Numerically integrate the Lagrange equations for the top to obtain [figure 2.5](/book/sicm/02-rigid-bodies/#fig-fig_2-5), *θ* versus time.

**c.** Note that the energy is a differential equation for $\dot{\theta}$ in terms of *θ*, with conserved quantities *p*$_{\varphi}$, *p$_{\psi}$*, and *E* determined by initial conditions. Can we use this differential equation to obtain *θ* as a function of time? Explain.

#### Exercise 2.16: Precession of the top {#Exe_2-16}

Consider a top that is rotating so that *θ* is constant.

**a.** Using conservation of angular momentum, compute the rate of precession $\dot{\varphi}$ as a function of the conserved angular momenta and the equilibrium value of *θ*.

**b.** For *θ* to be at an equilibrium the acceleration *D*$^{2}$*θ* must be zero. Use the Lagrange equation for *θ* to find the rate of precession $\dot{\varphi}$ at the equilibrium in terms of the equilibrium *θ* and $\dot{\psi}$.

**c.** Find an approximate expression for the precession rate in the limit that $\dot{\psi}$ is large.

**d.** The Newtonian rule is that the rate of change of the angular momentum is the torque. Assume the top is spinning so fast that the angular momentum is nearly the same as the angular momentum of rotation about the symmetry axis. By equating the rate of change of this vector angular momentum to the gravitational torque on the center of mass develop an approximate formula for the precession rate.

**e.** Numerically integrate the top to check your deductions.

## 2.11 Spin-Orbit Coupling {#h1-12c}

The rotation of planets and natural satellites is affected by the gravitational forces from other celestial bodies. As an extended application of the Lagrangian method for forced rigid bodies, we consider the rotation of celestial objects subject to gravitational forces.

We first develop the form of the potential energy for the gravitational interaction of an extended body with an external point mass. With this potential energy and the usual rigid-body kinetic energy we can form Lagrangians that model a number of systems. We will take an initial look at the rotation of the Moon and Mercury; later, after we have developed more tools, we will return to study these systems.

#### 2.11.1 Development of the Potential Energy {#h3_2-11-1}

The first task is to develop convenient expressions for the gravitational potential energy of the interaction of a rigid body with a distant point mass. A rigid body can be thought of as made of a large number of mass elements, subject to rigid coordinate constraints. We have seen that the kinetic energy of a rigid body is conveniently expressed in terms of the moments of inertia of the body and the angular velocity vector, which in turn can be represented in terms of a suitable set of generalized coordinates. The potential energy can be developed in a similar manner. We first represent the potential energy in terms of moments of the mass distribution and later introduce generalized coordinates as particular parameters of the potential energy.

{{< fig src="images/sicm/Art_P521.jpg" label="fig:Fig_2-9" alt="Figure 2.9 The gravitational potential energy of a point mass and a rigid body is the sum of the gravitational potential energy of the point mass with each constituent mass element of the rigid body." short="The gravitational potential energy of a point mass and a rigid body is the sum of the gravitati" >}}The gravitational potential energy of a point mass and a rigid body is the sum of the gravitational potential energy of the point mass with each constituent mass element of the rigid body.{{< /fig >}}

The gravitational potential energy of a point mass and a rigid body (see [figure 2.9](/book/sicm/02-rigid-bodies/#fig-fig_2-9)) is the sum of the potential energy of the point mass with each mass element of the body:

$$
-\sum_{\alpha}\frac{GM'm_{\alpha}}{r_{\alpha}}, \tag{2.92} \label{disp_2.92}
$$

where *M*′ is the mass of the external point mass, *r$_{\alpha}$* is the distance between the point mass and the constituent mass element with index *α*, *m$_{\alpha}$* is the mass of this constituent element, and *G* is the gravitational constant. Let *R* be the distance of the center of mass of the rigid body from the point mass. The distance from the center of mass to the constituent with index *α* is *ξ$_{\alpha}$*. The distance *r$_{\alpha}$* is then given by the law of cosines as $r_{\alpha}^{2}=R^{2}+\xi_{\alpha}^{2}-2\xi_{\alpha}R\cos \theta_{\alpha}$, where *θ$_{\alpha}$* is the angle between the lines from the center of mass to the constituent and to the point mass.

Because this is a three-dimensional body the distance *ξ$_{\alpha}$* and angle *θ$_{\alpha}$* do not completely specify the position of the constituent mass element; to do that one must also specify the angle of rotation about the line between the center of mass and the external point mass. But the potential energy does not depend on this angle.

The potential energy is then

$$
-GM'\sum_{\alpha}\frac{m_{\alpha}}{{(R^{2}+\xi_{\alpha}^{2}-2\xi_{\alpha}R\cos \,\theta_{\alpha})}^{1/2}}. \tag{2.93} \label{disp_2.93}
$$

This is complete, but we need to find a representation that does not mention each constituent.

Typically, the size of celestial bodies is small compared to the distance between them. We can make use of this to find a more compact representation of the potential energy. If we expand the potential energy in the small ratio *ξ$_{\alpha}$*/*R* we find

$$
-GM'\sum_{\alpha}m_{\alpha}\frac{1}{R}\sum_{l}\frac{\xi_{\alpha}^{l}}{R^{l}}P_{l}(\cos \theta_{\alpha}), \tag{2.94} \label{disp_2.94}
$$

where *P$_{l}$* is the *l*th Legendre polynomial.{{< sidenote label="endnote_17" >}}The Legendre polynomials *P$_{l}$* may be obtained by expanding the expression (1 + *y*$^{2}$ − 2*yx*)$^{-1/2}$ as a power series in *y*. The coefficient of *y$^{l}$* is *P$_{l}$*(*x*). The first few Legendre polynomials are: *P*$_{0}$(*x*) = 1, *P*$_{1}$(*x*) = *x*, $P_{2}(x)=\frac{3}{2}x^{2}-\frac{1}{2}$, and so on. The rest satisfy the recurrence relation *lP$_{l}$*(*x*) = (2*l* − 1)*xP*$_{l-1}$(*x*) − (*l* − 1)*P*$_{l-2}$(*x*).{{< /sidenote >}} Interchanging the order of the summations yields:

$$
-\frac{GM'}{R}\sum_{l}\sum_{\alpha}m_{\alpha}\frac{\xi_{\alpha}^{l}}{R^{l}}P_{l}(\cos \theta_{\alpha}). \tag{2.95} \label{disp_2.95}
$$

Successive terms in this expansion of the potential energy typically decrease very rapidly because celestial bodies are small compared to the distance between them. We can compute an upper bound to the size of these terms by replacing each factor in the sum over *α* by an upper bound. The Legendre polynomials all have magnitudes less than one for arguments in the range −1 to 1. The distances *ξ$_{\alpha}$* are all less than some maximum extent of the body *ξ*$_{max}$. The sum over *m$_{\alpha}$* times these upper bounds is just the total mass *M* times the upper bounds. Thus

$$
|\sum_{\alpha}m_{\alpha}\frac{\xi_{\alpha}^{l}}{R^{l}}P_{l}(\cos \theta_{\alpha})|\le M\frac{\xi_{\max}^{l}}{R^{l}}. \tag{2.96} \label{disp_2.96}
$$

We see that the upper bound on successive terms decreases by a factor *ξ*$_{max}$/*R*. Successive terms may be smaller still. For large bodies the gravitational force is strong enough to overcome the internal material strength of the body, so the body, over time, becomes nearly spherical. Successive terms in the expansion of the potential are measures of the deviation of the mass distribution from a spherical mass distribution. Thus for large bodies the higher-order terms are small because the bodies are nearly spherical.

Consider the first few terms in *l*. For *l* = 0 the sum over *α* just gives the total mass *M* of the rigid body. For *l* = 1 the sum over *α* is zero, as a consequence of choosing the origin of the $\vec{\xi}_{\alpha}$ to be the center of mass. For *l* = 2 we have to do a little more work. The sum involves second moments of the mass distribution, and can be written in terms of moments of inertia of the rigid body:

$$
\begin{aligned}
\sum_{\alpha}m_{\alpha}\xi_{\alpha}^{2}P_{2}(\cos \theta_{\alpha}) & =\sum_{\alpha}m_{\alpha}\xi_{\alpha}^{2}(\frac{3}{2}{(\cos \theta_{\alpha})}^{2}-\frac{1}{2}) \\
 & =\sum_{\alpha}m_{\alpha}\xi_{\alpha}^{2}(1-\frac{3}{2}{(\sin \theta_{\alpha})}^{2}) \\
 & =\frac{1}{2}(A+B+C-3I),
\end{aligned} \tag{2.97} \label{disp_2.97}
$$

where *A*, *B*, and *C* are the principal moments of inertia, and *I* is the moment of inertia of the rigid body about the line between the center of mass of the body and the external point mass. The moment *I* depends on the orientation of the rigid body relative to the line between the bodies. The contributions to the potential energy up to *l* = 2 are then{{< sidenote label="endnote_18" >}}This approximate representation of the potential energy is sometimes called MacCullagh’s formula.{{< /sidenote >}}

$$
-\frac{GM\,M'}{R}-\frac{G\,M'}{2R^{3}}(A+B+C-3I). \tag{2.98} \label{disp_2.98}
$$

Let *c$_{a}$* = cos *θ$_{a}$*, *c$_{b}$* = cos *θ$_{b}$*, and *c$_{c}$* = cos *θ$_{c}$* be the direction cosines of the angles *θ$_{a}$*, *θ$_{b}$* and *θ$_{c}$* between the principal axes *â*, $\hat{b}$, and *ĉ* and the line between the center of mass and the point mass. (See [figure 2.10](/book/sicm/02-rigid-bodies/#fig-fig_2-10).) A little algebra shows that $I=c_{a}^{2}A+c_{b}^{2}B+c_{c}^{2}C$. The potential energy is then

$$
-\frac{GM\,M'}{R}-\frac{G\,M'}{2R^{3}}[(1-3c_{a}^{2})A+(1-3c_{b}^{2})B+(1-3c_{c}^{2})C]. \tag{2.99} \label{disp_2.99}
$$

{{< fig src="images/sicm/Art_P533.jpg" label="fig:Fig_2-10" alt="Figure 2.10 The orientation of the rigid body is specified by the three angles from the line between the centers and the principal axes." short="The orientation of the rigid body is specified by the three angles from the line between the ce" >}}The orientation of the rigid body is specified by the three angles from the line between the centers and the principal axes.{{< /fig >}}

This is a good first approximation to the potential energy of interaction for most situations in the solar system; if we intended to land on the Moon we probably would want to take into account higher-order terms in the expansion.

#### Exercise 2.17: {#Exe_2-17}

**a.** Fill in the details that show that the sum over constituents in equation ([2.97](/book/sicm/02-rigid-bodies/#disp_2-97)) can be expressed as written in terms of moments of inertia. In particular, show that

$$
\begin{aligned}
& \sum_{\alpha}m_{\alpha}\xi_{\alpha}\cos \theta_{\alpha}=0, \\
& 2\sum_{\alpha}m_{\alpha}\xi_{\alpha}^{2}=A+B+C,
\end{aligned}
$$

and that

$$
\sum_{\alpha}m_{\alpha}\xi_{\alpha}^{2}{(\sin \theta_{\alpha})}^{2}=I.
$$

**b.** Show that if the principal moments of inertia of a rigid body are *A*, *B*, and *C*, then the moment of inertia about an axis that goes through the center of mass of the body with angles *θ$_{a}$*, *θ$_{b}$*, and *θ$_{c}$* to the principal axes is

$$
I={(\cos \theta_{a})}^{2}A+{(\cos \theta_{b})}^{2}B+{(\cos \theta_{c})}^{2}C.
$$

#### 2.11.2 Rotation of the Moon and Hyperion {#h3_2-11-2}

The approximation to the potential energy that we have derived can be used for a number of different problems. It can be used to investigate the effect of oblateness on the motion of an artificial satellite about the Earth, or to incorporate the effect of planetary oblateness on the evolution of the orbits of natural satellites, such as the Moon or the Galilean satellites of Jupiter. However, as the principal application here, we will use it to investigate the rotational dynamics of natural satellites and planets.

The potential energy depends on the position of the point mass relative to the rigid body and on the orientation of the rigid body. Thus the changing orientation is coupled to the orbital evolution; each affects the other. However, in many situations the effect of the orientation of the body on the evolution of the orbit may be ignored. One way to see this is to look at the relative magnitudes of the two terms in the potential energy ([2.99](/book/sicm/02-rigid-bodies/#disp_2-99)). We already know that the second term is guaranteed to be smaller than the first by a factor of (*ξ*$_{max}$/*R*)$^{2}$, but often it is much smaller still because the body involved is nearly spherical. For example, the radius of the Moon is about a third the radius of the Earth and the distance to the Moon is about 60 Earth-radii. So the second term is smaller than the first by a factor of order 10$^{-4}$ due to the size factors. In addition, the Moon is roughly spherical and for any orientation the combination *A* + *B* + *C* − 3*I* is of order 10$^{-4}$*C*. Now *C* is itself of order $\frac{2}{5}M\,R^{2}$, because the density of the Moon does not vary strongly with radius. So for the Moon the second term is of order 10$^{-8}$ relative to the first. Even radical changes in the orientation of the Moon would have little dynamical effect on its orbit.

We can learn some important qualitative aspects of the orientation dynamics by studying a simplified model problem. First, we assume that the body is rotating about its largest moment of inertia. This is a natural assumption. Remember that for a free rigid body the loss of energy while conserving angular momentum leads to rotation about the largest moment of inertia. This is observed for most bodies in the solar system. Next, we assume that the spin axis is perpendicular to the orbital motion. This is a good approximation for the rotation of natural satellites, and is a natural consequence of tidal friction—dissipative solid-body tides raised on the satellite by the gravitational interaction with the planet. Finally, for simplicity we take the rigid body to be moving on a fixed elliptic orbit. This may approximate the motion of some physical systems, provided the time scale of the evolution of the orbit is large compared to any time scale associated with the rotational dynamics we are investigating. So we have a nice toy problem, one that has been used to investigate the rotational dynamics of Mercury, the Moon, and other natural satellites. It makes specific predictions concerning the rotation of Phobos, a satellite of Mars, that can be compared with observations. It provides a basic explanation of the fact that Mercury rotates precisely three times for every two orbits it completes, and is the starting point for understanding the chaotic tumbling of Saturn’s satellite Hyperion.

{{< fig src="images/sicm/Art_P538.jpg" label="fig:Fig_2-11" alt="Figure 2.11 The spin-orbit model problem in which the spin axis is constrained to be perpendicular to the orbit plane has a single degree of freedom, the orientation of the body in the orbit plane. Here the orientation is specified by the g" short="The spin-orbit model problem in which the spin axis is constrained to be perpendicular to the o" >}}The spin-orbit model problem in which the spin axis is constrained to be perpendicular to the orbit plane has a single degree of freedom, the orientation of the body in the orbit plane. Here the orientation is specified by the generalized coordinate *θ*.{{< /fig >}}

We are assuming that the orbit does not change or precess. The orbit is an ellipse with the point mass at a focus of the ellipse. The angle *f* (see [figure 2.11](/book/sicm/02-rigid-bodies/#fig-fig_2-11)) measures the position of the rigid body in its orbit relative to the point in the orbit at which the two bodies are closest.{{< sidenote label="endnote_19" >}}Traditionally, the point in the orbit at which the two bodies are closest is called the *pericenter* and the angle *f* is called the *true anomaly*.{{< /sidenote >}} We assume the orbit is a fixed ellipse, so the angle *f* and the distance *R* are periodic functions of time, with period equal to the orbit period. With the spin axis constrained to be perpendicular to the orbit plane, the orientation of the rigid body is specified by a single degree of freedom: the orientation of the body about the spin axis. We specify this orientation by the generalized coordinate *θ* that measures the angle to the *â* principal axis from the same line from which we measure *f*, the line through the point of closest approach.

Having specified the coordinate system, we can work out the details of the kinetic and potential energies, and thus find the Lagrangian. The kinetic energy is

$$
T(t,\theta,\dot{\theta})=\frac{1}{2}C\dot{\theta}^{2}, \tag{2.100} \label{disp_2.100}
$$

where *C* is the moment of inertia about the spin axis and the angular velocity of the body about the *ĉ* axis is $\dot{\theta}$. There is no component of angular velocity on the other principal axes.

To get an explicit expression for the potential energy, write the direction cosines in terms of *θ* and *f*: cos *θ$_{a}$* = − cos(*θ* − *f*), cos *θ$_{b}$* = sin(*θ* − *f*), and cos *θ$_{c}$* = 0 because the *ĉ* axis is perpendicular to the orbit plane. The potential energy is then

$$
\begin{aligned}
& -\frac{GMM'}{R} \\
& \,\,\,\,\,\,\,-\frac{1}{2}\frac{GM'}{R^{3}}[(1-3\,\cos^{2}(\theta -f))A+(1-3\,\sin^{2}(\theta -f))B+C].
\end{aligned}
$$

Since we are assuming that the orbit is given, we need keep only terms that depend on *θ*. Expanding the squares of the cosine and the sine in terms of the double angles and dropping all the terms that do not depend on *θ*, we find the potential energy for the orientation{{< sidenote label="endnote_20" >}}The given potential energy differs from the actual potential energy in that non-constant terms that do not depend on *θ* and consequently do not affect the evolution of *θ* have been dropped.{{< /sidenote >}}

$$
V(t,\theta,\dot{\theta})=-\frac{3}{4}\frac{GM'}{R^{3}(t)}(B-A)\cos \,2(\theta -f(t)). \tag{2.101} \label{disp_2.101}
$$

A Lagrangian for the model spin-orbit coupling problem is then *L* = *T* − *V* :

$$
L(t,\theta,\dot{\theta})=\frac{1}{2}C\dot{\theta}^{2}+\frac{3}{4}\frac{GM'}{R^{3}(t)}(B-A)\cos \,2(\theta -f(t)). \tag{2.102} \label{disp_2.102}
$$

We introduce the dimensionless “out-of-roundness” parameter

$$
\epsilon =\sqrt{\frac{3(B-A)}{C},} \tag{2.103} \label{disp_2.103}
$$

and use the fact that the orbital frequency *n* and the semimajor axis *a* satisfy Kepler’s third law, *n*$^{2}$*a*$^{3}$ = *G*(*M* + *M*′), which is approximately *n*$^{2}$*a*$^{3}$ = *GM*′ for a small body in orbit around a much more massive one (*M* ≪ *M*′). In terms of *ϵ* and *n* the spin-orbit Lagrangian is

$$
L(t,\theta,\dot{\theta})=\frac{1}{2}C\dot{\theta}^{2}+\frac{n^{2}\epsilon^{2}C}{4}\frac{a^{3}}{R^{3}(t)}\cos \,2(\theta -f(t)). \tag{2.104} \label{disp_2.104}
$$

This is a problem with one degree of freedom with terms that vary periodically with time.

The Lagrange equations are derived in the usual manner:

$$
C\,D^{2}\theta (t)=-\frac{n^{2}\epsilon^{2}C}{2}\frac{a^{3}}{R^{3}(t)}\sin \,2(\theta (t)-f(t)). \tag{2.105} \label{disp_2.105}
$$

The equation of motion is very similar to that of the periodically driven pendulum. The main difference here is that not only is the strength of the acceleration changing periodically, but in the spin-orbit problem the center of attraction is also varying periodically.

We can give a physical interpretation of this equation of motion. It states that the rate of change of the angular momentum is equal to the applied torque. The torque on the body arises because the body is out of round and the gravitational force varies as the inverse square of the distance. Thus the force per unit mass on the near side of the body is a little more than the acceleration of the body as a whole, and the force per unit mass on the far side of the body is a little less than the acceleration of the body as a whole. Thus, relative to the acceleration of the body as a whole, the far side is forced outward while the inner part of the body is forced inward. The net effect is a torque on the body that tries to align the long axis of the body with the line to the external point mass. If *θ* is a bit larger than *f* then there is a negative torque, and if *θ* is a bit smaller than *f* then there is a positive torque, both of which would align the long axis with the point mass if given a fair chance. The torque arises because of the difference of the inverse *R*$^{2}$ force across the body, so the torque is proportional to *R*$^{-3}$. There is a torque only if the body is out of round, for otherwise there is no handle to pull on. This is reflected in the factor *B* − *A* in the expression for the torque. The potential depends on the mass distribution as described by the moments of inertia, and thus the body has the same dynamics if it is rotated by 180°. The factor of 2 in the argument of sine reflects this symmetry. This torque is called the “gravity gradient torque.”

To compute the evolution requires a lot of detailed preparation similar to what has been done for other problems. There are many interesting phenomena to explore. We can take parameters appropriate for the Moon and find that Mr. Moon does not steadily point the same face to the Earth, but instead constantly shakes his head in dismay at what goes on here. If we nudge the Moon a bit, say by hitting it with an asteroid, we find that the long axis oscillates back and forth with respect to the direction that points to the Earth. For the Moon, the orbital eccentricity is currently about 0.05, and the out-of-roundness parameter is about *ϵ* = 0.026. [Figure 2.12](#fig-fig_2-12) shows the angle *θ* − *f* as a function of time for two different values of the “lunar” eccentricity. The plot spans 50 lunar orbits, or a little under four years. This Moon has been kicked by a large asteroid and has initial rotational angular velocity $\dot{\theta}$ equal to 1.01 times the orbit frequency. The initial orientation is *θ* = 0. The smooth trace shows the evolution if the orbital eccentricity is set to zero. We see an oscillation with a period of about 40 lunar orbits or about three years. The more wiggly trace shows the evolution of *θ* − *f* with an orbital eccentricity of 0.05, near the current lunar eccentricity. The lunar eccentricity superimposes an apparent shaking of the face of the Moon back and forth with the period of the lunar orbit. Though the Moon does slightly change its rate of rotation during the course of its orbit, most of this shaking is due to the nonuniform motion of the Moon in its elliptical orbit. This oscillation, called the “optical libration of the Moon,” allows us to see a bit more than half of the Moon’s surface. The longer-period oscillation induced by the kick is called the “free libration of the Moon.” It is “free” because we are free to excite it by choosing appropriate initial conditions. The mismatch of the orientation of the Moon caused by the optical libration actually produces a periodic torque on the Moon, which slightly speeds it up and slows it down during every orbit. The resulting oscillation is called the “forced libration of the Moon,” but it is too small to see in this plot.

{{< fig src="images/sicm/Art_P546.jpg" label="fig:Fig_2-12" alt="Figure 2.12 The angle θ − f versus time for 50 orbit periods. The ordinate scale is ±1 radian. The Moon has been kicked so that the initial rotational angular velocity is 1.01 times the orbital frequency. The trace with fewer wiggles was co" short="The angle θ − f versus time for 50 orbit periods" >}}The angle *θ* − *f* versus time for 50 orbit periods. The ordinate scale is ±1 radian. The Moon has been kicked so that the initial rotational angular velocity is 1.01 times the orbital frequency. The trace with fewer wiggles was computed with zero lunar orbital eccentricity; the other trace was computed with lunar orbital eccentricity of 0.05. The period of the rapid oscillations is the lunar orbit period. These oscillations are due mostly to the nonuniform motion of *f*.{{< /fig >}}

The oscillation period of the free libration is easily calculated. We see that the eccentricity of the orbit does not substantially affect the period, so we consider the special case of zero eccentricity. In this case *R* = *a*, a constant, and *f*(*t*) = *nt*, where *n* is the orbital frequency.{{< sidenote label="endnote_21" >}}Traditionally, the orbital angular frequency is called the *mean motion*.{{< /sidenote >}} The equation of motion becomes

$$
D^{2}\theta (t)=-\frac{n^{2}\epsilon^{2}}{2}\sin \,2(\theta (t)-nt). \tag{2.106} \label{disp_2.106}
$$

Let *φ*(*t*) = *θ*(*t*) − *nt*, and consequently *Dφ*(*t*) = *Dθ*(*t*) − *n*, and *D*$^{2}$*φ* = *D*$^{2}$*θ*. Substituting these, the equation governing the evolution of *φ* is

$$
D^{2}\varphi =-\frac{n^{2}\epsilon^{2}}{2}\sin \,2\varphi. \tag{2.107} \label{disp_2.107}
$$

For small deviations from synchronous rotation (small *φ*) this is

$$
D^{2}\varphi =-n^{2}\epsilon^{2}\varphi, \tag{2.108} \label{disp_2.108}
$$

so we see that the small-amplitude oscillation frequency of *φ* is *nϵ*. For the Moon, *ϵ* is about 0.026, so the period is about 1/0.026 orbit periods or about 40 lunar orbit periods, which is what we observed.

It is perhaps more fun to see what happens if the out-of-roundness parameter is large. After our experience with the driven pendulum it is no surprise that we find abundant chaos in the spin-orbit problem when the system is strongly driven by having large *ϵ* and significant orbital eccentricity *e*. There is indeed one body in the solar system that exhibits chaotic rotation—Hyperion, a small satellite of Saturn. Though our toy model is not adequate for a complete account of Hyperion, we can show that it exhibits chaotic behavior for parameters appropriate for Hyperion. We take *ϵ* = 0.89 and *e* = 0.1. [Figure 2.13](#fig-fig_2-13) shows *θ* − *f* for 50 orbits, starting with *θ* = 0 and $\dot{\theta}$ = 1.05. We see that sometimes one face of the body oscillates facing the planet, sometimes the other face oscillates facing the planet, and sometimes the body rotates relative to the planet in either direction.

If we relax our restriction that the spin axis be fixed perpendicular to the orbit, then we find that the Moon maintains this orientation of the spin axis even if nudged a bit, but for Hyperion the spin axis almost immediately falls away from this configuration. The state in which Hyperion on average points one face to Saturn is dynamically unstable to chaotic tumbling. Observations of Hyperion are consistent with the deduction that it is chaotically tumbling.

#### Exercise 2.18: Precession of the equinox {#Exe_2-18}

The Earth spins very nearly about the largest moment of inertia, and the spin axis is tilted by about 23° to the orbit normal. There is a gravity-gradient torque on the Earth from the Sun that causes the spin axis of the Earth to precess. Investigate this precession in the approximation that the orbit of the Earth is circular and the Earth is axisymmetric. Determine the rate of precession in terms of the moments of inertia of the Earth.

{{< fig src="images/sicm/Art_P550.jpg" label="fig:Fig_2-13" alt="Figure 2.13 The angle θ − f versus time for 50 orbit periods. The ordinate scale is ± π radian. The out-of-roundness parameter is large ϵ = 0.89, with an orbital eccentricity of e = 0.1. The system is strongly driven. The rotation is appare" short="The angle θ − f versus time for 50 orbit periods" >}}The angle *θ* − *f* versus time for 50 orbit periods. The ordinate scale is ±*π* radian. The out-of-roundness parameter is large *ϵ* = 0.89, with an orbital eccentricity of *e* = 0.1. The system is strongly driven. The rotation is apparently chaotic.{{< /fig >}}

#### 2.11.3 Spin-Orbit Resonances {#h3_2-11-3}

Consider the motion of the Moon in synchronous rotation. We have seen that if we give the Moon a kick so that it is not exactly pointing one face to the Earth, then the face will oscillate back and forth relative to the direction to the Earth. If we give it a really big kick, then instead of oscillating it will spin relative to the direction to the Earth. How do we understand this?

Let’s look again at the equations of motion for the rotation of the Moon when the orbit is circular (equation [2.106](/book/sicm/02-rigid-bodies/#disp_2-106)):

$$
C\,D^{2}\theta (t)=-\frac{C}{2}n^{2}\epsilon^{2}\,\sin \,2(\theta (t)-n)t). \tag{2.109} \label{disp_2.109}
$$

Changing variables to *φ*(*t*) = *θ*(*t*) − *nt* this equation becomes

$$
C\,D^{2}\varphi (t)=-\frac{C}{2}n^{2}\epsilon^{2}\,\sin \,2\varphi (t). \tag{2.110} \label{disp_2.110}
$$

{{< fig src="images/sicm/Art_P553.jpg" label="fig:Fig_2-14" alt="Figure 2.14 Trajectories of φ and φ ˙ in the spin-orbit problem when the orbital eccentricity is zero." short="Trajectories of φ and φ ˙ in the spin-orbit problem when the orbital eccentricity is zero" >}}Trajectories of *φ* and $\dot{\varphi}$ in the spin-orbit problem when the orbital eccentricity is zero.{{< /fig >}}

This equation can be solved; it has an “energy-like” conserved quantity

$$
E(\varphi,\dot{\varphi})=\frac{C}{2}\dot{\varphi}^{2}-\frac{C}{4}n^{2}\epsilon^{2}\,\cos (2\varphi). \tag{2.111} \label{disp_2.111}
$$

The solutions are just contours of this conserved quantity (see [figure 2.14](/book/sicm/02-rigid-bodies/#fig-fig_2-14)). There are two centers of oscillation corresponding to the two different faces of the Moon that could point towards Earth. There are also trajectories that rotate relative to the Earth. And there are separating trajectories that divided the oscillating trajectories from the circulating trajectories. Where these separating trajectories appear to cross, the system is at an unstable equilibrium. The separating trajectories are asymptotic to the unstable equilibria (a system on that trajectory takes an infinite time to get to the equilibrium point). These asymptotic trajectories are analogous to the trajectories of the simple pendulum that are asymptotic to the vertical.

The extent of the oscillation region can be evaluated with the help of the conserved quantity *E*. Let’s evaluate it on the separating trajectory:

$$
\begin{aligned}
E(\pi /2,0) & =\frac{C}{4}n^{2}\epsilon^{2}, \\
E(0,\Delta \dot{\varphi}) & =\frac{C}{2}\Delta \dot{\varphi}^{2}-\frac{C}{4}n^{2}\epsilon^{2}.
\end{aligned} \tag{2.112} \label{disp_2.112}
$$

Equating these and solving, we find the maximum extent of the oscillating region:

$$
\Delta \dot{\varphi}=n\epsilon. \tag{2.113} \label{disp_2.113}
$$

So we see that the out-of-roundness parameter *ϵ* not only gives the frequency of small-amplitude oscillations, but also gives the extent of the oscillation region.

Mercury rotates exactly three times for every two times it goes around the Sun, as discovered by Pettengill and Dyce in 1965, using Arecibo radar. We can understand this spin-orbit resonance using our simple spin-orbit model problem.

Let’s first use qualitative reasoning to understand how the resonance comes about. The spin-orbit equation of motion, equation ([2.105](/book/sicm/02-rigid-bodies/#disp_2-105)), equates the rate of change of the angular momentum to the gravity gradient torque. The torque is proportional to the inverse cube of the distance, so it is largest when the distance is smallest, at pericenter. For the purpose of qualitative reasoning, consider the torque only at pericenter. Suppose Mercury is rotating exactly three times for every two orbits. Then if the long axis of Mercury is pointed at the Sun at one pericenter, it will point the other end of this long axis the next time it passes pericenter (it will have rotated one and a half times). Now, suppose Mercury is rotating a little faster. Then if the long axis is aligned at one pericenter passage, on the next pericenter passage it will have rotated a little too much and the long axis will no longer point to the Sun. In this case *θ* − *f* will be positive and there will be a negative torque, slowing down the rotation a bit. Over many orbits the rotation of Mercury is reduced. A similar argument shows that if Mercury is rotating slower than three times for every two orbits, then the torques at succesive pericenter passages will tend to increase the rotation rate. An oscillation ensues.

We can also understand this spin-orbit resonance analytically. The right-hand side of the equation of motion (equation [2.105](/book/sicm/02-rigid-bodies/#disp_2-105)) has factors that vary periodically with the orbit period:

$$
C\,D^{2}\theta (t)=-\frac{C}{2}n^{2}\epsilon^{2}{(\frac{a}{R(t)})}^{3}\sin \,2(\theta (t)-f(t)), \tag{2.114} \label{disp_2.114}
$$

where both *f*(*t*) and *R*(*t*) are periodic with period 2*π*/*n*. We can expand this as a Fourier series:

$$
C\,D^{2}\theta (t)=-\frac{C}{2}n^{2}\epsilon^{2}\sum_{m=-\infty}^{\infty}A_{m}(e)\sin (2\theta (t)-mnt), \tag{2.115} \label{disp_2.115}
$$

where the coefficients *A$_{m}$*(*e*) are functions of the orbital eccentricity *e*. The coefficients are proportional to *e*$^{|m-2|}$ and so for small eccentricity we need to consider only a few of them.{{< sidenote label="endnote_22" >}}Deriving the coefficients is a matter of celestial mechanics; $A_{m}(e)=X_{2}^{-3,2}(e)$ where $X_{k}^{i,j}(e)$ are called Hansen functions. They are written as power series in eccentricity.{{< /sidenote >}} We have

$$
\begin{aligned}
A_{1}(e) & =-\frac{e}{2}+o(e^{3}) \\
A_{2}(e) & =1-\frac{5e^{2}}{2}+o(e^{4}) \\
A_{3}(e) & =\frac{7e}{2}+o(e^{3}).
\end{aligned} \tag{2.116} \label{disp_2.116}
$$

All other terms are of higher order in *e*. With just the terms of order *e* or less, the equation of motion becomes

$$
\begin{aligned}
C\,D^{2}\theta (t) & =-\frac{C}{2}n^{2}\epsilon^{2}[\sin (2\theta (t)-2nt) \\
 & \,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,+\frac{7e}{2}\sin (2\theta (t)-3nt) \\
 & \,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,-\frac{e}{2}\sin (2\theta (t)-nt) \\
 & \,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,+\cdots].
\end{aligned} \tag{2.117} \label{disp_2.117}
$$

Suppose we are close to the 3:2 Mercury resonance. Then $\dot{\theta}$ is close to (3/2)*n*. So the combination *θ*(*t*) − (3/2)*nt* is slowly varying compared to the other two arguments: *θ*(*t*)−*nt* and *θ*(*t*)− (1/2)*nt*. The rapidly varying torques due to these other terms tend to average out, leaving a slowly varying torque that controls the motion.{{< sidenote label="endnote_23" >}}This method of *averaging* is rather vague; we will justify it later when we study perturbation theory.{{< /sidenote >}} The averaged equation of motion for motion near the 3:2 resonance is then

$$
C\,D^{2}\theta (t)=-\frac{C}{2}n^{2}\epsilon^{2}(\frac{7e}{2})\,\sin (2\theta (t)-3nt). \tag{2.118} \label{disp_2.118}
$$

We can solve this by changing variables to

$$
\varphi (t)=\theta (t)-(3/2)nt. \tag{2.119} \label{disp_2.119}
$$

The equation of motion becomes

$$
C\,D^{2}\varphi (t)=\frac{C}{2}n^{2}\epsilon^{2}(\frac{7e}{2})\sin (2\varphi (t)). \tag{2.120} \label{disp_2.120}
$$

This has the “energy-like” conserved quantity

$$
E(\varphi,\dot{\varphi})=\frac{C}{2}\dot{\varphi}^{2}-\frac{C}{4}n^{2}\epsilon^{2}(\frac{7e}{2})\cos (2\varphi), \tag{2.121} \label{disp_2.121}
$$

which is very similar to the conserved quantity we found for the zero-eccentricity synchronous rotation case considered earlier; see equation ([2.111](/book/sicm/02-rigid-bodies/#disp_2-111)). Indeed the trajectories are contours of the conserved quantity and look just like those in [figure 2.14](/book/sicm/02-rigid-bodies/#fig-fig_2-14). Using analogous reasoning we can determine the extent of the oscillation region and find

$$
\Delta \dot{\varphi}=n\epsilon \sqrt{\frac{7e}{2}.} \tag{2.122} \label{disp_2.122}
$$

This gives the approximate range of rotation rate over which Mercury can oscillate stably in the 3:2 resonance.

## 2.12 Nonsingular Coordinates and Quaternions {#h1-12d}

The Euler angles provide a convenient way to parameterize the orientation of a rigid body. However, the equations of motion derived for them have singularities. Though we can avoid the singularities by using other Euler-like combinations with different singularities, this kludge is not very satisfying. Let’s brainstorm a bit and see if we can come up with something better.

What does it take to specify an orientation? Perhaps we can take a hint from Euler’s theorem. Recall that Euler’s theorem states that any orientation can be reached with a single rotation. So one idea to specify the orientation of a body is to parameterize this single rotation that does the job. To specify this rotation we need to specify the rotation axis and the amount of rotation. We contrast this with the Euler angles, which specify three successive rotations. These three rotations need not have any relation to the single composite rotation that gives the orientation. Isn’t it curious that the Euler angles make no use of Euler’s theorem?

We can think of several ways of specifying a rotation. One way would be to specify the rotation axis by the latitude and the longitude at which the rotation axis pierces a sphere. The amount of rotation needed to take the body from the reference position could be specified by one more angle. We can predict, though, that this choice of coordinates will have similar problems to those of the Euler angles: if the amount of rotation is zero, then the latitude and longitude of the rotation axis are undefined. So the Lagrange equations for these angles are probably singular. Another idea, without this defect, is to represent the rotation by the rectangular components of an orientation vector $\vec{o}$; we take the direction of the orientation vector to be the same as the axis of rotation that takes the body from the reference orientation to the present orientation, and the length of the orientation vector to be the angle by which the body must be rotated, in a right-hand sense, about the orientation vector. With this choice of coordinates, if the angle of rotation is zero then the length of the vector is zero and has no unwanted direction. This choice looks promising, but there is another problem: a rotation by 2*π* is equivalent to no rotation at all, so it will not have a well-defined rotation vector. This can be fixed by making the length of the orientation vector be the sine of half of the angle of rotation rather than the angle of rotation. With this choice a rotation by zero angle will have the same orientation vector as a rotation by 2*π*. But there is still another problem: rotations by *θ* and 2*π* − *θ* are not distinguished. We can solve this by keeping track of the cosine of half the angle of rotation. (Actually we need to know only the sign of the cosine, but the cosine is convenient.) Wrapping this all up into 4-tuples gives us Hamilton’s *quaternions*.

Let *θ* be the angle of rotation about the axis $\hat{n}$. The components of a quaternion representing this rotation are:

$$
(\cos (\theta /2),\,\,\sin (\theta /2)\hat{n}_{x},\,\,\sin (\theta /2)\hat{n}_{y},\,\,\sin (\theta /2)\hat{n}_{z}), \tag{2.123} \label{disp_2.123}
$$

where $(\hat{n}_{x},\hat{n}_{y},\hat{n}_{z})$ are rectangular components of $\hat{n}$. The sum of the squares of the components of this quaternion is 1: it is a *unit quaternion*. So there is a unit quaternion associated with every rotation.

We can invert this: given a quaternion we can compute the angle and the axis. Let (*r*, *x*, *y*, *z*) be the components of a quaternion *q*. We separate the first component (called the *real part*) and the tuple *v* = (*x*, *y*, *z*) (called the *3-vector*) of the remaining components. The Euclidean norm of the tuple ‖*v*‖ = | sin(*θ*/2)|. The first component *r* = cos(*θ*/2). So the angle *θ* = 2 arctan(‖*v*‖, *r*) and the axis is *v*/‖*v*‖. This process is independent of the scale of the quaternion.

By taking the absolute value of sin(*θ*/2) we have lost information about the quadrant, but this is not a real problem because the rotation represented by a quaternion is not changed by reversing the sign of all its components: changing the sign of *v* reverses the axis but does not change the angle; changing the sign of the first component changes the angle *θ* to 2*π* − *θ*, so the actual rotation is unchanged.

Given the four elements of a quaternion, we need to find the corresponding rotation matrix. We can get the angle and axis given a quaternion. We can get a rotation matrix given the angle *θ* and the axis given by a unit vector $\hat{n}$. We rotate by *θ* around the *ẑ* axis, and then transform this rotation to the axis specified by colatitude *φ* and longitude *λ*:

$$
R(\theta,\hat{n})=R_{z}(\lambda)R_{y}(\varphi)R_{z}(\theta){(R_{y}(\varphi))}^{\mathcal{T}}{(R_{z}(\lambda))}^{\mathcal{T}}, \tag{2.124} \label{disp_2.124}
$$

where *φ* = arccos($\hat{n}_{z}$) and *λ* = arctan($\hat{n}_{y},\hat{n}_{x}$).

A procedure for making the rotation matrix is:

```scheme
(define (angle-axis->rotation-matrix theta n)
  (let ((nx (ref n 0)) (ny (ref n 1)) (nz (ref n 2)))
    (let ((colatitude (acos nz)) (longitude (atan ny nx)))
      (* (Rz-matrix longitude)
          (Ry-matrix colatitude)
          (Rz-matrix theta)
          (transpose (Ry-matrix colatitude))
          (transpose (Rz-matrix longitude))))))
```

And a procedure for obtaining the angle and axis of a quaternion is

```scheme
(define (quaternion->angle-axis q)
  (let* ((v (quaternion->3vector q))
          (theta (* 2 (atan (euclidean-norm v)
                                (quaternion->real-part q))))
          (axis (/ v (euclidean-norm v))))
    (list theta axis)))
```

Combining these, we can compute the rotation matrix associated with a quaternion:

```scheme
(define (quaternion->RM q)
  (let ((aa (quaternion->angle-axis q)))
    (let ((theta (ref aa 0)) (n (ref aa 1)))
      (angle-axis->rotation-matrix theta n))))
```

The resulting matrix has the square of the magnitude of the quaternion dividing each term. For a unit quaternion this denominator has no effect, but the expression looks simpler if we multiply through:

```scheme
(show-expression
  (let ((v (up ’q_0 ’q_1 ’q_2 ’q_3)))
    (let ((m^2 (dot-product v v)))
      (* m^2 (quaternion->RM (make-quaternion v))))))
```

$$
\left( \begin{matrix}
q_{0}^{2}+q_{1}^{2}-q_{2}^{2}-q_{3}^{2} & -2q_{0}q_{3}+2q_{1}q_{2} & 2q_{0}q_{2}+2q_{1}q_{3} \\
2q_{0}q_{3}+2q_{1}q_{2} & q_{0}^{2}-q_{1}^{2}+q_{2}^{2}-q_{3}^{2} & -2q_{0}q_{1}+2q_{2}q_{3} \\
-2q_{0}q_{2}+2q_{1}q_{3} & 2q_{0}q_{1}+2q_{2}q_{3} & q_{0}^{2}-q_{1}^{2}-q_{2}^{2}+q_{3}^{2}
\end{matrix} \right)
$$

We then capture this result as a useful procedure (dividing through by the square of the magnitude). The resulting matrix is homogeneous of degree zero in the quaternion components, so the result is insensitive to the scale.

```scheme
(define (quaternion->rotation-matrix q)
  (let ((q0 (quaternion-ref q 0)) (q1 (quaternion-ref q 1))
        (q2 (quaternion-ref q 2)) (q3 (quaternion-ref q 3)))
    (let ((m^2
          (+ (expt q0 2) (expt q1 2)
             (expt q2 2) (expt q3 2))))
      (/ (matrix-by-rows
          (list (- (+ (expt q0 2) (expt q1 2))
                     (+ (expt q2 2) (expt q3 2)))
                 (* 2 (- (* q1 q2) (* q0 q3)))
                 (* 2 (+ (* q1 q3) (* q0 q2))))
          (list (* 2 (+ (* q1 q2) (* q0 q3)))
                 (- (+ (expt q0 2) (expt q2 2))
                     (+ (expt q1 2) (expt q3 2)))
                 (* 2 (- (* q2 q3) (* q0 q1))))
          (list (* 2 (- (* q1 q3) (* q0 q2)))
                 (* 2 (+ (* q2 q3) (* q0 q1)))
                 (- (+ (expt q0 2) (expt q3 2))
                     (+ (expt q1 2) (expt q2 2)))))
        m^2))))
```

Next we determine the components of the angular velocity on the body using this result and the `M->omega-body` of [section 2.2](/book/sicm/02-rigid-bodies/#h1-8):

```scheme
(show-expression
  ((M->omega-body
    (compose quaternion->rotation-matrix make-quaternion))
    (up ’t
        (up ’q_0 ’q_1 ’q_2 ’q_3)
        (up ’qdot_0 ’qdot_1 ’qdot_2 ’qdot_3))))
```

$$
\left( \begin{matrix}
\frac{2q_{0}\dot{q}_{1}-2q_{1}\dot{q}_{0}-2q_{2}\dot{q}_{3}+2q_{3}\dot{q}_{2}}{q_{0}^{2}+q_{1}^{2}+q_{2}^{2}+q_{3}^{2}} \\
\frac{2q_{0}\dot{q}_{2}+2q_{1}\dot{q}_{3}-2q_{2}\dot{q}_{0}-2q_{3}\dot{q}_{1}}{q_{0}^{2}+q_{1}^{2}+q_{2}^{2}+q_{3}^{2}} \\
\frac{2q_{0}\dot{q}_{3}-2q_{1}\dot{q}_{2}+2q_{2}\dot{q}_{1}-2q_{3}\dot{q}_{0}}{q_{0}^{2}+q_{1}^{2}+q_{2}^{2}+q_{3}^{2}}
\end{matrix} \right)
$$

The result is simple (ignoring the denominators, which have value 1 for unit quaternions). Note that this result is not, on the surface, independent of the scale of the quaternion. But since the quaternion is representing the orientation of a rotating body it is a function of time. So the time derivative of the quaternion must scale as the quaternion scales: in this sense the formula is independent of scale.

But we can write this in an even simpler way. Notice that the numerators are linear in both the $\dot{q}_{i}$ and *q$_{j}$*. We can invent matrices that perform the relevant combinations. Introduce

$$
\begin{aligned}
& i=\left( \begin{matrix}
0 & +1 & 0 & 0 \\
-1 & 0 & 0 & 0 \\
0 & 0 & 0 & -1 \\
0 & 0 & +1 & 0
\end{matrix} \right) \\
& j=\left( \begin{matrix}
0 & 0 & +1 & 0 \\
0 & 0 & 0 & +1 \\
-1 & 0 & 0 & 0 \\
0 & -1 & 0 & 0
\end{matrix} \right) \\
& k=\left( \begin{matrix}
0 & 0 & 0 & +1 \\
0 & 0 & -1 & 0 \\
0 & +1 & 0 & 0 \\
-1 & 0 & 0 & 0
\end{matrix} \right).
\end{aligned} \tag{2.125} \label{disp_2.125}
$$

In terms of these matrices, we can write the angular velocity on the body more simply, given a unit quaternion

$$
\begin{aligned}
& \omega^{a}=2\mathcal{q}^{\mathcal{T}}i\dot{\mathcal{q}}/\|\mathcal{q}\|^{2} \\
& \omega^{b}=2\mathcal{q}^{\mathcal{T}}j\dot{\mathcal{q}}/\|\mathcal{q}\|^{2} \\
& \omega^{c}=2\mathcal{q}^{\mathcal{T}}k\dot{\mathcal{q}}/\|\mathcal{q}\|^{2},
\end{aligned} \tag{2.126} \label{disp_2.126}
$$

where $\mathcal{q}$ is a column matrix of the components of *q*. As a program:

```scheme
(define (quaternion-state->omega-body s)
  (let ((q (coordinates s)) (qdot (velocities s)))
    (let ((m^2 (dot-product q q)))
      (let ((omega^a
            (/ (* 2 (dot-product q (* q:i qdot))) m^2))
            (omega^b
            (/ (* 2 (dot-product q (* q:j qdot))) m^2))
            (omega^c
            (/ (* 2 (dot-product q (* q:k qdot))) m^2)))
        (up omega^a omega^b omega^c)))))
```

where `q:i`, `q:j`, and `q:k` implement **i**, **j**, and **k**.

The antisymmetric matrices **i**, **j**, and **k** have interesting algebraic properties:

$$
i^{2}=j^{2}=k^{2}=ijk=-1, \tag{2.127} \label{disp_2.127}
$$

where **1** is the 4 × 4 unit matrix.

If we forget that these are matrices, and just use the algebraic properties of **i**, **j**, and **k** we get the “imaginary number” representation invented by Hamilton.

### Composition of rotations

What is the quaternion that represents the composition of two rotations?

```scheme
(let ((q (quaternion ’q_0 ’q_1 ’q_2 ’q_3))
        (p (quaternion ’p_0 ’p_1 ’p_2 ’p_3)))
  (let ((Mq (quaternion->rotation-matrix q))
         (Mp (quaternion->rotation-matrix p)))
    (rotation-matrix->quaternion (* Mq Mp))))
```

Unfortunately, the result is messy because each component is scaled by a factor of ‖*q*‖‖*p*‖, which is 1 for unit quaternions. For each rotation matrix there are many quaternions that can represent it. Indeed, a quaternion scaled by any nonzero number represents the same rotation matrix. So the process of choosing a quaternion to represent that matrix picks a unit quaternion. Here are the components of the chosen quaternion, eliminating the normalizing factor ‖*q*‖‖*p*‖:

$$
\left( \begin{matrix}
p_{0}q_{0}-p_{1}q_{1}-p_{2}q_{2}-p_{3}q_{3} \\
p_{0}q_{1}+p_{1}q_{0}-p_{2}q_{3}+p_{3}q_{2} \\
p_{0}q_{2}+p_{1}q_{3}+p_{2}q_{0}-p_{3}q_{1} \\
p_{0}q_{3}-p_{1}q_{2}+p_{2}q_{1}+p_{3}q_{0}
\end{matrix} \right). \tag{2.128} \label{disp_2.128}
$$

The first component, the real part of the resulting quaternion, can be interpreted as

$$
r_{0}=q_{0}p_{0}-\upsilon_{q}\cdot \upsilon_{p}, \tag{2.129} \label{disp_2.129}
$$

where *v$_{p}$* = (*p*$_{1}$, *p*$_{2}$, *p*$_{3}$) and *v$_{q}$* = (*q*$_{1}$, *q*$_{2}$, *q*$_{3}$) are the 3-vector parts of the quaternions *p* and *q*. The remaining three components can be interpreted as:

$$
v_{r}=q_{0}v_{p}+p_{0}v_{q}+v_{q}\times v_{p}. \tag{2.130} \label{disp_2.130}
$$

We take this to specify the product of two quaternions, whether or not they are unit quaternions. This extension of multiplicaton to non-unit quaternions works because we did not include the normalization factors.

Each quaternion has a matrix representation in terms of the matrices **i**, **j**, **k**, and **1**, the *quaternion units*:

$$
q=q_{0}1+q_{1}i+q_{2}j+q_{3}k. \tag{2.131} \label{disp_2.131}
$$

We can use this representation to write our result as a matrix product:

$$
r=qp. \tag{2.132} \label{disp_2.132}
$$

The elements of the top row of the matrix **r** are the components of the quaternion *r*.

It turns out that the rotation matrix corresponding to a unit quaternion can also be written in terms of **i**, **j**, and **k**. Let **M** be a rotation matrix corresponding to the unit quaternion *p*. A vector with component 3-tuple **w** can be rotated by multiplication by **M** on the left. We can perform the same operation using the quaternion units. Let *q$_{w}$* be the quaternion whose real part is 0 and whose 3-vector part is **w**, then the product *pq$_{w}$p*$^{*}$ is a quaternion whose 3-vector part is the rotated vector and whose real part is zero. The conjugate *p*$^{*}$ is obtained from *p* by reversing the sign of the 3-vector part. As an equation: $Mw=\upsilon_{pq_{w}p*}.$

#### Exercise 2.19: Quaternions {#Exe_2-19}

Verify equations ([2.129](/book/sicm/02-rigid-bodies/#disp_2-129)) and ([2.130](/book/sicm/02-rigid-bodies/#disp_2-130)) using only the algebraic properties given in equation ([2.127](/book/sicm/02-rigid-bodies/#disp_2-127)).

#### 2.12.1 Motion in Terms of Quaternions {#h3_2-12-1}

Quaternions give us nice coordinates that do not suffer from the singularities of Euler angles. So we can make use of them to compute motions of a rigid body without needing to worry about the singularities.

We have computed the body components of the angular velocities from a state consisting of quaternion components and the rates of change of those components (see equation [2.126](/book/sicm/02-rigid-bodies/#disp_2-126)). We can invert these to find the rates of change of the quaternion components in terms of the angular velocities and the quaternion components. The result of this inversion is:

$$
\dot{q}=-\frac{1}{2}(\omega^{a}i+\omega^{b}j+\omega^{c}k)\mathcal{q}. \tag{2.133} \label{disp_2.133}
$$

This set of differential equations is driven by Euler’s equations for the motion of the body components of the angular velocity (see equations [2.69](/book/sicm/02-rigid-bodies/#disp_2-69) on page 153).{{< sidenote label="endnote_24" >}}We could incorporate external torques by using the augmented Euler’s equations ([2.83](/book/sicm/02-rigid-bodies/#disp_2-83)).{{< /sidenote >}}

We construct a system derivative for the free rigid body with mixed coordinates. The configuration is represented by a quaternion that specifies the rotation that takes the body from the reference orientation to the actual orientation. The rate of change of the configuration is specified by the components of the angular velocities on the body.

```scheme
(define (qw-sysder A B C)
  (let ((B-C/A (/ (- B C) A))
         (C-A/B (/ (- C A) B))
         (A-B/C (/ (- A B) C)))
    (define (the-deriv qw-state)
      (let ((t (time qw-state))
            (q (coordinates qw-state))
            (omega-body (ref qw-state 2)))
        (let ((omega^a (ref omega-body 0))
              (omega^b (ref omega-body 1))
              (omega^c (ref omega-body 2)))
          (let ((tdot 1)
                (qdot      ;driven quaternion
                (* -1/2
                  (+   (* omega^a q:i)
                       (* omega^b q:j)
                       (* omega^c q:k))
                  q))  
              (omegadot ;Euler’s equations
                (up  (* B-C/A omega^b omega^c)
                     (* C-A/B omega^c omega^a)
                     (* A-B/C omega^a omega^b))))
          (up tdot qdot omegadot)))))
      the-deriv))
```

Note that this system derivative is not constructed by an automatic process: this was not derived from a Lagrangian. This is part of the price we pay for using redundant coordinates (the four quaternion components) to represent the configuration of a system with only three degrees of freedom. By using Euler’s equations we avoid having to eliminate the constraint. However, the computations with quaternions are easier than the ones using Euler angles, because they do not involve evaluating transcendental functions or avoiding the singularities.

Since we will monitor the errors in the conserved quantities, angular momentum and energy, we need to compute these quantites from the state. The kinetic energy and the angular momentum components on the body are exactly the same as we used before, because they depend on only the components of the angular velocities on the body. However, to get the components of the angular momentum on spatial axes we need the rotation computed from the quaternion coordinates:

```scheme
(define ((qw-state->L-space A B C) qw-state)
  (let ((q (coordinates qw-state)))
    (let ((Lbody ((L-body A B C) (ref qw-state 2)))
           (M (quaternion->rotation-matrix
              (make-quaternion q))))
      (* Lbody (transpose M)))))
```

From the initial angular momentum and energy we can compute the relative error of these quantities, as we did in [section 2.8.1](/book/sicm/02-rigid-bodies/#h3_2-8-1):

```scheme
(define ((monitor-errors win A B C L0 E0) qw-state)
  (let ((t (time qw-state))
        (L ((qw-state->L-space A B C) qw-state))
        (E ((T-body A B C) (ref qw-state 2))))
    (plot-point win t (relative-error (ref L 0) (ref L0 0)))
    (plot-point win t (relative-error (ref L 1) (ref L0 1)))
    (plot-point win t (relative-error (ref L 2) (ref L0 2)))
    (plot-point win t (relative-error E E0))
    qw-state))
```

Below we set up the initial conditions and use `monitor-errors` to plot the errors. We use the same initial conditions that we did for Euler angles. We get the rotation matrix `M` that transforms the reference position to the initial Euler state and use that to construct the equivalent quaternion state for this evolution.

```scheme
(define win (frame 0.0 100.0 -1.0e-13 1.0e-13))

(let* ((A 1.0) (B (sqrt 2.0)) (C 2.0)                             ; moments of inertia
        (Euler-state (up 0.0                                      ; initial state
                    (up 1.0 0.0 0.0)                              
                    (up 0.1 0.1 0.1)))                            
        (M (Euler->M (coordinates Euler-state)))                  
        (q (quaternion->vector (rotation-matrix->quaternion M)))  
        (qw-state0                                                
        (up (time Euler-state)                                    
          q                                                       
          (Euler-state->omega-body Euler-state))))                
(let ((L0 ((qw-state->L-space A B C) qw-state0))                  
      (E0 ((T-body A B C) (ref qw-state0 2))))                    
    ((evolve qw-sysder A B C)                                     
      qw-state0                                                   
      (monitor-errors win A B C L0 E0)                            
      0.1                                                         ; step between plotted points
      100.0                                                       ; final time
      1.0e-12)))                                                  
```

[Figure 2.15](#fig-fig_2-15) shows the relative errors in the energy and the spatial components of the angular momentum that arise in this integration. It is interesting to note that the errors incurred by integrating using Euler angles and quaternions are about a factor of ten smaller than the ones that appear when the coordinates are Euler angles.

## 2.13 Summary {#h1-13}

A rigid body is an example of a mechanical system with constraints. Thus, in a sense this chapter on rigid bodies was nothing but an extended example of the application of the ideas developed in the first chapter. The equations of motion are just the Lagrange equations.

The kinetic energy for a rigid body separates into a translational kinetic energy and a rotational kinetic energy. The center of mass plays a special role in this separation. The rotational kinetic energy is simply expressed in terms of the inertia tensor and the angular velocity vector. We developed the expressions for the kinetic energy that take into account the body constraints, and we expressed the remaining degrees of freedom in terms of suitable generalized coordinates.

{{< fig src="images/sicm/Art_P581.jpg" label="fig:Fig_2-15" alt="Figure 2.15 The relative errors in energy and in the three spatial components of the angular momentum versus time. The equations were integrated with quality-controlled 4th-order Runge–Kutta." short="The relative errors in energy and in the three spatial components of the angular momentum versu" >}}The relative errors in energy and in the three spatial components of the angular momentum versus time. The equations were integrated with quality-controlled 4th-order Runge–Kutta.{{< /fig >}}

The vector angular momentum is conserved if there are no external torques. The time derivative of the body components of the angular momentum can be written entirely in terms of the body components of the angular momentum, and the three principal moments of inertia. The body components of angular momentum form a self-contained dynamical subsystem.

One choice for generalized coordinates is the Euler angles. They form suitable generalized coordinates, but are otherwise not special or well motivated. The Lagrange equations for the Euler angles are singular for some Euler angles. Other choices of generalized coordinates like the Euler angles have similar problems. Equations of motion using quaternions are nonsingular.

In general the potential energy depends on the details of the mass distribution, and does not separate as the kinetic energy separated into center of mass and relative contributions.

For an axisymmetric top with uniform gravitational acceleration, the potential energy is exactly the potential energy due to elevation of the center of mass. Aspects of the motion of the top are deduced from the conserved quantities. Euler angles are just the right thing for this problem.

For other problems, such as the rotational motion of an out-of-round satellite near a planet, the potential energy cannot be written in finite terms, and judicious approximations must be made. The essential character of such diverse systems as the rotation of the Moon, Hyperion, and Mercury are captured by a simple model problem.

## 2.14 Projects {#h1-14}

#### Exercise 2.20: Free rigid body {#Exe_2-20}

Write and demonstrate a program that reproduces diagrams like [figure 2.3](/book/sicm/02-rigid-bodies/#fig-fig_2-3) ([section 2.8.2](/book/sicm/02-rigid-bodies/#h3_2-8-2)). Can you find trajectories that are asymptotic to the unstable relative equilibrium on the intermediate principal axis?

#### Exercise 2.21: Rotation of Mercury {#Exe_2-21}

In the ’60s it was discovered that Mercury has a rotation period that is precisely 2/3 times its orbital period. We can see this resonant behavior in the spin-orbit model problem, and we can also play with nudging Mercury a bit to see how far off the rotation rate can be and still be trapped in this spin-orbit resonance. If the mismatch in angular velocity is too great, Mercury’s rotation is no longer resonantly locked to its orbit. Set *ϵ* = 0.026 and *e* = 0.2.

**a.** Write a program for the spin-orbit problem so this resonance dynamics can be investigated numerically. You will need to know (or, better, show!) that *f* satisfies the equation

$$
Df(t)=n{(1-e^{2})}^{1/2}{(\frac{a}{R(t)})}^{2}, \tag{2.134} \label{disp_2.134}
$$

with

$$
\frac{a}{R(t)}=\frac{1+e\,\cos \,f(t)}{1-e^{2}}. \tag{2.135} \label{disp_2.135}
$$

Notice that *n* disappears from the equations if they are written in terms of a new independent variable *τ* = *nt*. Also notice that *a* and *R*(*t*) appear only in the combination *a/R*(*t*).

**b.** Show that the 3:2 resonance is stable by numerically integrating the system when the rotation is not exactly in resonance and observing that the angle $\theta -\frac{3}{2}nt$ oscillates.

**c.** Find the range of initial $\dot{\theta}$ for which this resonance angle oscillates.
