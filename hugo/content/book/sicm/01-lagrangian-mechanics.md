---
title: "Lagrangian Mechanics"
linkTitle: "Lagrangian Mechanics"
weight: 100
label: "ch:sicm-1"
---

{{< epigraph footer="Albert Einstein, *Relativity, the Special and General Theory* [[16](/book/sicm/references/#bib_16)], p. 9" >}}
The purpose of mechanics is to describe how bodies change their position in space with “time.” I should load my conscience with grave sins against the sacred spirit of lucidity were I to formulate the aims of mechanics in this way, without serious reflection and detailed explanations. Let us proceed to disclose these sins.
{{< /epigraph >}}

{{< newthought "The subject of this" />}} book is motion and the mathematical tools used to describe it.

Centuries of careful observations of the motions of the planets revealed regularities in those motions, allowing accurate predictions of phenomena such as eclipses and conjunctions. The effort to formulate these regularities and ultimately to understand them led to the development of mathematics and to the discovery that mathematics could be effectively used to describe aspects of the physical world. That mathematics can be used to describe natural phenomena is a remarkable fact.

A pin thrown by a juggler takes a rather predictable path and rotates in a rather predictable way. In fact, the skill of juggling depends crucially on this predictability. It is also a remarkable discovery that the same mathematical tools used to describe the motions of the planets can be used to describe the motion of the juggling pin.

Classical mechanics describes the motion of a system of particles, subject to forces describing their interactions. Complex physical objects, such as juggling pins, can be modeled as myriad particles with fixed spatial relationships maintained by stiff forces of interaction.

There are many conceivable ways a system could move that never occur. We can imagine that the juggling pin might pause in midair or go fourteen times around the head of the juggler before being caught, but these motions do not happen. How can we distinguish motions of a system that can actually occur from other conceivable motions? Perhaps we can invent some mathematical function that allows us to distinguish realizable motions from among all conceivable motions.

The motion of a system can be described by giving the position of every piece of the system at each moment. Such a description of the motion of the system is called a *configuration path*; the configuration path specifies the configuration as a function of time. The juggling pin rotates as it flies through the air; the configuration of the juggling pin is specified by giving the position and orientation of the pin. The motion of the juggling pin is specified by giving the position and orientation of the pin as a function of time.

The path-distinguishing function that we seek takes a configuration path as an input and produces some output. We want this function to have some characteristic behavior when its input is a realizable path. For example, the output could be a number, and we could try to arrange that this number be zero only on realizable paths. Newton’s equations of motion are of this form; at each moment Newton’s differential equations must be satisfied.

However, there is an alternate strategy that provides more insight and power: we could look for a path-distinguishing function that has a minimum on the realizable paths—on nearby unrealizable paths the value of the function is higher than it is on the realizable path. This is the *variational strategy*: for each physical system we invent a path-distinguishing function that distinguishes realizable motions of the system by having a stationary point for each realizable path.{{< sidenote label="endnote_1" >}}A *stationary point* of a function is a point where the function’s value does not vary as the input is varied. Local maxima or minima are stationary points.{{< /sidenote >}} For a great variety of systems realizable motions of the system can be formulated in terms of a variational principle.{{< sidenote label="endnote_2" >}}The variational formulation successfully describes all of the Newtonian mechanics of particles and rigid bodies. The variational formulation has also been usefully applied in the description of many other systems such as classical electrodynamics, the dynamics of inviscid fluids, and the design of mechanisms such as four-bar linkages. In addition, modern formulations of quantum mechanics and quantum field theory build on many of the same concepts. However, it appears that not all dynamical systems have a variational formulation. For example, there is no simple prescription to apply the variational apparatus to systems with dissipation, though in special cases variational methods can still be used.{{< /sidenote >}}

Mechanics, as invented by Newton and others of his era, describes the motion of a system in terms of the positions, velocities, and accelerations of each of the particles in the system. In contrast to the Newtonian formulation of mechanics, the variational formulation of mechanics describes the motion of a system in terms of aggregate quantities that are associated with the motion of the system as a whole.

In the Newtonian formulation the forces can often be written as derivatives of the potential energy of the system. The motion of the system is determined by considering how the individual component particles respond to these forces. The Newtonian formulation of the equations of motion is intrinsically a particle-by-particle description.

In the variational formulation the equations of motion are formulated in terms of the difference of the kinetic energy and the potential energy. The potential energy is a number that is characteristic of the arrangement of the particles in the system; the kinetic energy is a number that is determined by the velocities of the particles in the system. Neither the potential energy nor the kinetic energy depends on how those positions and velocities are specified. The difference is characteristic of the system as a whole and does not depend on the details of how the system is specified. So we are free to choose ways of describing the system that are easy to work with; we are liberated from the particle-by-particle description inherent in the Newtonian formulation.

The variational formulation has numerous advantages over the Newtonian formulation. The equations of motion for those parameters that describe the state of the system are derived in the same way regardless of the choice of those parameters: the method of formulation does not depend on the choice of coordinate system. If there are positional constraints among the particles of a system the Newtonian formulation requires that we consider the forces maintaining these constraints, whereas in the variational formulation the constraints can be built into the coordinates. The variational formulation reveals the association of conservation laws with symmetries. The variational formulation provides a framework for placing any particular motion of a system in the context of all possible motions of the system. We pursue the variational formulation because of these advantages.

## 1.1 Configuration Spaces {#h1-2}

Let us consider mechanical systems that can be thought of as composed of constituent point particles, with mass and position, but with no internal structure.{{< sidenote label="endnote_3" >}}We often refer to a point particle with mass but no internal structure as a *point mass*.{{< /sidenote >}} Extended bodies may be thought of as composed of a large number of these constituent particles with specific spatial relationships among them. Extended bodies maintain their shape because of spatial constraints among the constituent particles. Specifying the position of all the constituent particles of a system specifies the *configuration* of the system. The existence of constraints among parts of the system, such as those that determine the shape of an extended body, means that the constituent particles cannot assume all possible positions. The set of all configurations of the system that can be assumed is called the *configuration space* of the system. The *dimension* of the configuration space is the smallest number of parameters that have to be given to completely specify a configuration. The dimension of the configuration space is also called the number of *degrees of freedom* of the system.{{< sidenote label="endnote_4" >}}Strictly speaking, the dimension of the configuration space and the number of degrees of freedom are not the same. The number of degrees of freedom is the dimension of the space of configurations that are “locally accessible.” For systems with integrable constraints the two are the same. For systems with non-integrable constraints the configuration dimension can be larger than the number of degrees of freedom. For further explanation see the discussion of systems with non-integrable constraints in [section 1.10.3](/book/sicm/01-lagrangian-mechanics/#h3_1-10-3). Apart from that discussion, all of the systems we consider have integrable constraints (they are “holonomic”). This is why we have chosen to blur the distinction between the number of degrees of freedom and the dimension of the configuration space.{{< /sidenote >}}

For a single unconstrained particle it takes three parameters to specify the configuration; a point particle has a three-dimensional configuration space. If we are dealing with a system with more than one point particle, the configuration space is more complicated. If there are *k* separate particles we need 3*k* parameters to describe the possible configurations. If there are constraints among the parts of a system the configuration is restricted to a lower-dimensional space. For example, a system consisting of two point particles constrained to move in three dimensions so that the distance between the particles remains fixed has a five-dimensional configuration space: thus with three numbers we can fix the position of one particle, and with two others we can give the position of the other particle relative to the first.

Consider a juggling pin. The configuration of the pin is specified if we give the positions of the atoms making up the pin. However, there exist more economical descriptions of the configuration. In the idealization that the juggling pin is truly rigid, the distances among all the atoms of the pin remain constant. So we can specify the configuration of the pin by giving the position of a single atom and the orientation of the pin. Using the constraints, the positions of all the other constituents of the pin can be determined from this information. The dimension of the configuration space of the juggling pin is six: the minimum number of parameters that specify the position in space is three, and the minimum number of parameters that specify an orientation is also three.

As a system evolves with time, the constituent particles move subject to the constraints. The motion of each constituent particle is specified by describing the changing configuration. Thus, the motion of the system may be described as evolving along a path in configuration space. The configuration path may be specified by a function, the configuration-path function, which gives the configuration of the system at any time.

#### Exercise 1.1: Degrees of freedom {#Exe_1-1}

For each of the mechanical systems described below, give the number of degrees of freedom of the configuration space.

**a.** Three juggling pins.

**b.** A spherical pendulum, consisting of a point mass (the pendulum bob) hanging from a rigid massless rod attached to a fixed support point. The pendulum bob may move in any direction subject to the constraint imposed by the rigid rod. The point mass is subject to the uniform force of gravity.

**c.** A spherical double pendulum, consisting of one point mass hanging from a rigid massless rod attached to a second point mass hanging from a second massless rod attached to a fixed support point. The point masses are subject to the uniform force of gravity.

**d.** A point mass sliding without friction on a rigid curved wire.

**e.** A top consisting of a rigid axisymmetric body with one point on the symmetry axis of the body attached to a fixed support, subject to a uniform gravitational force.

**f.** The same as **e**, but not axisymmetric.

## 1.2 Generalized Coordinates {#h1-3}

In order to be able to talk about specific configurations we need to have a set of parameters that label the configurations. The parameters used to specify the configuration of the system are called the *generalized coordinates*. Consider an unconstrained free particle. The configuration of the particle is specified by giving its position. This requires three parameters. The unconstrained particle has three degrees of freedom. One way to specify the position of a particle is to specify its rectangular coordinates relative to some chosen coordinate axes. The rectangular components of the position are generalized coordinates for an unconstrained particle. Or consider an ideal planar double pendulum: a point mass constrained to be a given distance from a fixed point by a rigid rod, with a second mass constrained to be at a given distance from the first mass by another rigid rod, all confined to a vertical plane. The configuration is specified if the orientation of the two rods is given. This requires at least two parameters; the planar double pendulum has two degrees of freedom. One way to specify the orientation of each rod is to specify the angle it makes with a vertical plumb line. These two angles are generalized coordinates for the planar double pendulum.

The number of coordinates need not be the same as the dimension of the configuration space, though there must be at least that many. We may choose to work with more parameters than necessary, but then the parameters will be subject to constraints that restrict the system to possible configurations, that is, to elements of the configuration space.

For the planar double pendulum described above, the two angle coordinates are enough to specify the configuration. We could also take as generalized coordinates the rectangular coordinates of each of the masses in the plane, relative to some chosen coordinate axes. These are also fine coordinates, but we would have to explicitly keep in mind the constraints that limit the possible configurations to the actual geometry of the system. Sets of coordinates with the same dimension as the configuration space are easier to work with because we do not have to deal with explicit constraints among the coordinates. So for the time being we will consider only formulations where the number of configuration coordinates is equal to the number of degrees of freedom; later we will learn how to handle systems with redundant coordinates and explicit constraints.

In general, the configurations form a space *M* of some dimension *n*. The *n*-dimensional configuration space can be parameterized by choosing a coordinate function *χ* that maps elements of the configuration space to *n*-tuples of real numbers.{{< sidenote label="endnote_5" >}}A tuple is an ordered list of elements. An element may itself be a tuple.{{< /sidenote >}} If there is more than one dimension, the function *χ* is a tuple of *n* independent coordinate functions{{< sidenote label="endnote_6" >}}A tuple of functions that all have the same domain is itself a function on that domain: Given a point in the domain, the value of the tuple of functions is a tuple of the values of the component functions at that point.{{< /sidenote >}} *χ$^{i}$, i* = 0, …, *n* − 1, where each *χ$^{i}$* is a real-valued function defined on some region of the configuration space.{{< sidenote label="endnote_7" >}}The use of superscripts to index the coordinate components is traditional, even though there is potential confusion with exponents. We use zero-based indexing.{{< /sidenote >}} For a given configuration *m* in the configuration space *M* the values *χ$^{i}$*(*m*) of the coordinate functions are the generalized coordinates of the configuration. These generalized coordinates permit us to identify points of the *n*-dimensional configuration space with *n*-tuples of real numbers.{{< sidenote label="endnote_8" >}}More precisely, the generalized coordinates identify open subsets of the configuration space with open subsets of **R**$^{n}$. It may require more than one set of generalized coordinates to cover the entire configuration space. For example, if the configuration space is a two-dimensional sphere, we could have one set of coordinates that maps (a little more than) the northern hemisphere to a disk, and another set that maps (a little more than) the southern hemisphere to a disk, with a strip near the equator common to both coordinate systems. A space that can be locally parameterized by smooth coordinate functions is called a *differentiable manifold*.{{< /sidenote >}} For any given configuration space, there are a great variety of ways to choose generalized coordinates. Even for a single point moving without constraints, we can choose rectangular coordinates, polar coordinates, or any other coordinate system that strikes our fancy.

The motion of the system can be described by a configuration path *γ* mapping time to configuration-space points. Corresponding to the configuration path is a *coordinate path q* = *χ* ∘ *γ* mapping time to tuples of generalized coordinates.{{< sidenote label="endnote_9" >}}Here ∘ denotes composition of functions: (*f* ∘ *g*)(*t*) = *f*(*g*(*t*)).{{< /sidenote >}} If there is more than one degree of freedom the coordinate path is a structured object: *q* is a tuple of component coordinate path functions *q$^{i}$* = *χ$^{i}$* ∘ *γ*. At each instant of time *t*, the values *q*(*t*) = (*q*$^{0}$(*t*), …, *q*$^{n-1}$(*t*)) are the generalized coordinates of a configuration.

The derivative *Dq* of the coordinate path *q* is a function{{< sidenote label="endnote_10" >}}The derivative of a function *f* is a function, denoted *Df*. Our notational convention is that *D* is a high-precedence operator. Thus *D* operates on the adjacent function before any other application occurs: *Df*(*x*) is the same as (*Df*)(*x*).{{< /sidenote >}} that gives the rate of change of the configuration coordinates at a given time: *Dq*(*t*) = (*Dq*$^{0}$(*t*), …, *Dq*$^{n-1}$(*t*)). The rate of change of a generalized coordinate is called a *generalized velocity*.

#### Exercise 1.2: Generalized coordinates {#Exe_1-2}

For each of the systems in [exercise 1.1](/book/sicm/01-lagrangian-mechanics/#Exe_1-1), specify a system of generalized coordinates that can be used to describe the behavior of the system.

## 1.3 The Principle of Stationary Action {#h1-4}

Let us suppose that for each physical system there is a path-distinguishing function that is stationary on realizable paths. We will try to deduce some of its properties.

### Experience of motion

Our ordinary experience suggests that physical motion can be described by configuration paths that are continuous and smooth.{{< sidenote label="endnote_11" >}}Experience with systems on an atomic scale suggests that at this scale systems do not travel along well-defined configuration paths. To describe the evolution of systems on the atomic scale we employ quantum mechanics. Here, we restrict attention to systems for which the motion is well described by a smooth configuration path.{{< /sidenote >}} We do not see the juggling pin jump from one place to another. Nor do we see the juggling pin suddenly change the way it is moving.

Our ordinary experience suggests that the motion of physical systems does not depend upon the entire history of the system. If we enter the room after the juggling pin has been thrown into the air we cannot tell when it left the juggler’s hand. The juggler could have thrown the pin from a variety of places at a variety of times with the same apparent result as we walk through the door.{{< sidenote label="endnote_12" >}}Extrapolation of the orbit of the Moon backward in time cannot determine the point at which it was placed on this trajectory. To determine the origin of the Moon we must supplement dynamical evidence with other physical evidence such as chemical compositions.{{< /sidenote >}} So the motion of the pin does not depend on the details of the history.

Our ordinary experience suggests that the motion of physical systems is deterministic. In fact, a small number of parameters summarize the important aspects of the history of the system and determine its future evolution. For example, at any moment the position, velocity, orientation, and rate of change of the orientation of the juggling pin are enough to completely determine the future motion of the pin.

### Realizable paths

From our experience of motion we develop certain expectations about realizable configuration paths. If a path is realizable, then any segment of the path is a realizable path segment. Conversely, a path is realizable if every segment of the path is a realizable path segment. The realizability of a path segment depends on all points of the path in the segment. The realizability of a path segment depends on every point of the path segment in the same way; no part of the path is special. The realizability of a path segment depends only on points of the path within the segment; the realizability of a path segment is a local property.

So the path-distinguishing function aggregates some local property of the system measured at each moment along the path segment. Each moment along the path must be treated in the same way. The contributions from each moment along the path segment must be combined in a way that maintains the independence of the contributions from disjoint subsegments. One method of combination that satisfies these requirements is to add up the contributions, making the path-distinguishing function an integral over the path segment of some local property of the path.{{< sidenote label="endnote_13" >}}We suspect that this argument can be promoted to a precise constraint on the possible ways of making this path-distinguishing function.{{< /sidenote >}}

So we will try to arrange that the path-distinguishing function, constructed as an integral of a local property along the path, assumes a stationary value for any realizable path. Such a path-distinguishing function is traditionally called an *action* for the system. We use the word “action” to be consistent with common usage. Perhaps it would be clearer to continue to call it “path-distinguishing function,” but then it would be more difficult for others to know what we were talking about.{{< sidenote label="endnote_14" >}}Historically, Huygens was the first to use the term “action” in mechanics, referring to “the effect of a motion.” This is an idea that came from the Greeks. In his manuscript “Dynamica” (1690) Leibniz enunciated a “Least Action Principle” using the “harmless action,” which was the product of mass, velocity, and the distance of the motion. Leibniz also spoke of a “violent action” in the case where things collided.{{< /sidenote >}}

In order to pursue the agenda of variational mechanics, we must invent action functions that are stationary on the realizable trajectories of the systems we are studying. We will consider actions that are integrals of some local property of the configuration path at each moment. Let *q* = *χ* ∘ *γ* be a coordinate path in the configuration space; *q*(*t*) are the coordinates of the configuration at time *t*. Then the action of a segment of the path in the time interval from *t*$_{1}$ to *t*$_{2}$ is{{< sidenote label="endnote_15" >}}A definite integral of a real-valued function *f* of a real argument is written $\int_{a}^{b}f$. This can also be written $\int_{a}^{b}f(x)dx$. The first notation emphasizes that a function is being integrated.{{< /sidenote >}}

$$
S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}F[q]. \tag{1.1} \label{disp_1.1}
$$

where *F*[*q*] is a function of time that measures some local property of the path. It may depend upon the value of the function *q* at that time and the value of any derivatives of *q* at that time.{{< sidenote label="endnote_16" >}}Traditionally, square brackets are put around functional arguments. In this case, the square brackets remind us that the value of *S* may depend on the function *q* in complicated ways, such as through its derivatives.{{< /sidenote >}}

The configuration path can be locally described at a moment in terms of the coordinates, the rate of change of the coordinates, and all the higher derivatives of the coordinates at the given moment. Given this information the path can be reconstructed in some interval containing that moment.{{< sidenote label="endnote_17" >}}In the case of a real-valued function, the value of the function and its derivatives at some point can be used to construct a power series. For sufficiently nice functions (real analytic), the power series constructed in this way converges in some interval containing the point. Not all functions can be locally represented in this way. For example, the function *f*(*x*) = exp(−1*/x*$^{2}$), with *f*(0) = 0, is zero and has all derivatives zero at *x* = 0, but this infinite number of derivatives is insufficient to determine the function value at any other point.{{< /sidenote >}} Local properties of paths can depend on no more than the local description of the path.

The function *F* measures some local property of the coordinate path *q*. We can decompose *F* [*q*] into two parts: a part that measures some property of a local description and a part that extracts a local description of the path from the path function. The function that measures the local property of the system depends on the particular physical system; the method of construction of a local description of a path from a path is the same for any system. We can write *F*[*q*] as a composition of these two functions:{{< sidenote label="endnote_18" >}}In our notation the application of a path-dependent function to its path is of higher precedence than the composition, so *L* ∘ Γ[*q*] = *L* ∘ (Γ[*q*]).{{< /sidenote >}}

$$
F[q]=L\circ \Gamma [q]. \tag{1.2} \label{disp_1.2}
$$

The function Γ takes the coordinate path and produces a function of time whose value is an ordered tuple containing the time, the coordinates at that time, the rate of change of the coordinates at that time, and the values of higher derivatives of the coordinates evaluated at that time. For the path *q* and time *t*:

$$
\Gamma [q](t)=(t,q(t),Dq(t),\ldots). \tag{1.3} \label{disp_1.3}
$$

We refer to this tuple, which includes as many derivatives as are needed, as the *local tuple*. The function Γ[*q*] depends only on the coordinate path *q* and its derivatives; the function Γ[*q*] does not depend on *χ* or the fact that *q* is made by composing *χ* with *γ*.

The function *L* depends on the specific details of the physical system being investigated, but does not depend on any particular configuration path. The function *L* computes a real-valued local property of the path. We will find that *L* needs only a finite number of components of the local tuple to compute this property: The path can be locally reconstructed from the full local description; that *L* depends on a finite number of components of the local tuple guarantees that it measures a local property.{{< sidenote label="endnote_19" >}}We will later discover that an initial segment of the local tuple is sufficient to determine the future evolution of the system. That a configuration and a finite number of derivatives determine the future means that there is a way of determining all of the rest of the derivatives of the path from the initial segment.{{< /sidenote >}}

The advantage of this decomposition is that the local description of the path is computed by a uniform process from the configuration path, independent of the system being considered. All of the system-specific information is captured in the function *L*.

The function *L* is called a *Lagrangian*{{< sidenote label="endnote_20" >}}The classical Lagrangian plays a fundamental role in the path-integral formulation of quantum mechanics (due to Dirac and Feynman), where the complex exponential of the classical action yields the relative probability amplitude for a path. The Lagrangian is the starting point for the Hamiltonian formulation of mechanics (discussed in chapter 3), which is also essential in the Schrödinger and Heisenberg formulations of quantum mechanics and in the Boltzmann–Gibbs approach to statistical mechanics.{{< /sidenote >}} for the system, and the resulting action,

$$
S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}L\circ \Gamma [q], \tag{1.4} \label{disp_1.4}
$$

is called the *Lagrangian action*. For Lagrangians that depend only on time, positions, and velocities the action can also be written

$$
S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}L(t,q(t),Dq(t))\,dt. \tag{1.5} \label{disp_1.5}
$$

Lagrangians can be found for a great variety of systems. We will see that for many systems the Lagrangian can be taken to be the difference between kinetic and potential energy. Such Lagrangians depend only on the time, the configuration, and the rate of change of the configuration. We will focus on this class of systems, but will also consider more general systems from time to time.

A realizable path of the system is to be distinguished from others by having stationary action with respect to some set of nearby unrealizable paths. Now some paths near realizable paths will also be realizable: for any motion of the juggling pin there is another that is slightly different. So when addressing the question of whether the action is stationary with respect to variations of the path we must somehow restrict the set of paths we are considering to contain only one realizable path. It will turn out that for Lagrangians that depend only on the configuration and rate of change of configuration it is enough to restrict the set of paths to those that have the same configuration at the endpoints of the path segment.

The *principle of stationary action* asserts that for each dynamical system we can cook up a Lagrangian such that a realizable path connecting the configurations at two times *t*$_{1}$ and *t*$_{2}$ is distinguished from all conceivable paths by the fact that the action *S*[*q*](*t*$_{1}$, *t*$_{2}$) is stationary with respect to variations of the path.{{< sidenote label="endnote_21" >}}The principle becomes the “principle of least action” if the path is sufficiently short. In the more general case the action is stationary. The term “principle of least action” is also commonly used to refer to a result, due to Maupertuis, Euler, and Lagrange, which says that free particles move along paths for which the integral of the kinetic energy is minimized among all paths with the given endpoints. Correspondingly, the term “action” is sometimes used to refer specifically to the integral of the kinetic energy. (Actually, Euler and Lagrange used the *vis viva*, or twice the kinetic energy.){{< /sidenote >}} For Lagrangians that depend only on the configuration and rate of change of configuration, the variations are restricted to those that preserve the configurations at *t*$_{1}$ and *t*$_{2}$.{{< sidenote label="endnote_22" >}}Other ways of stating the principle of stationary action make it sound teleological and mysterious. For instance, one could imagine that the system considers all possible paths from its initial configuration to its final configuration and then chooses the one with the smallest action. Indeed, the underlying vision of a purposeful, economical, and rational universe played no small part in the philosophical considerations that accompanied the initial development of mechanics. The earliest action principle that remains part of modern physics is Fermat’s principle, which states that the path traveled by a light ray between two points is the path that takes the least amount of time. Fermat formulated this principle around 1660 and used it to derive the laws of reflection and refraction. Motivated by this, the French mathematician and astronomer Pierre-Louis Moreau de Maupertuis enunciated the principle of least action as a grand unifying principle in physics. In his *Essai de cosmologie* (1750) Maupertuis appealed to this principle of “economy in nature” as evidence of the existence of God, asserting that it demonstrated “God’s intention to regulate physical phenomena by a general principle of the highest perfection.” For a historical perspective on Maupertuis’s, Euler’s, and Lagrange’s roles in the formulation of the principle of least action, see [[28](/book/sicm/references/#bib_28)].{{< /sidenote >}}

#### Exercise 1.3: Fermat optics {#Exe_1-3}

Fermat observed that the laws of reflection and refraction could be accounted for by the following facts: Light travels in a straight line in any particular medium with a velocity that depends upon the medium. The path taken by a ray from a source to a destination through any sequence of media is a path of least total time, compared to neighboring paths. Show that these facts imply the laws of reflection and refraction.{{< sidenote label="endnote_23" >}}For reflection the angle of incidence is equal to the angle of reflection. Refraction is described by Snell’s law: when light passes from one medium to another, the ratio of the sines of the angles made to the normal to the interface is the inverse of the ratio of the refractive indices of the media. The refractive index is the ratio of the speed of light in the vacuum to the speed of light in the medium.{{< /sidenote >}}

## 1.4 Computing Actions {#h1-5}

To illustrate the above ideas, and to introduce their formulation as computer programs, we consider the simplest mechanical system—a free particle moving in three dimensions. Euler and Lagrange discovered that for a free particle the time integral of the kinetic energy over the particle’s actual path is smaller than the same integral along any alternative path between the same points: a free particle moves according to the principle of stationary action, provided we take the Lagrangian to be the kinetic energy. The kinetic energy for a particle of mass *m* and velocity $\vec{v}$ is $\frac{1}{2}mv^{2}$, where *v* is the magnitude of $\vec{v}$. In this case we can choose the generalized coordinates to be the ordinary rectangular coordinates.

Following Euler and Lagrange, the Lagrangian for the free particle is{{< sidenote label="endnote_24" >}}Here we are making a function definition. A definition specifies the value of the function for arbitrarily chosen formal parameters. One may change the name of a formal parameter, so long as the new name does not conflict with any other symbol in the definition. For example, the following definition specifies exactly the same free-particle Lagrangian: $L(a,b,c)=\frac{1}{2}m(c\cdot c).${{< /sidenote >}}

$$
L(t,x,v)=\frac{1}{2}m(v\cdot v), \tag{1.6} \label{disp_1.6}
$$

where the formal parameter *x* names a tuple of components of the position with respect to a given rectangular coordinate system, and the formal parameter *v* names a tuple of velocity components.{{< sidenote label="endnote_25" >}}The Lagrangian is formally a function of the local tuple, but any particular Lagrangian depends only on a finite initial segment of the local tuple. We define functions of local tuples by explicitly declaring names for the elements of the initial segment of the local tuple that includes the elements upon which the function depends.{{< /sidenote >}}

We can express this formula as a procedure:

```scheme
(define ((L-free-particle mass) local)
  (let ((v (velocity local)))
    (* 1/2 mass (dot-product v v))))
```

The definition indicates that `L-free-particle` is a procedure that takes mass as an argument and returns a procedure that takes a local tuple local, extracts the generalized velocity with the procedure `velocity`, and uses the velocity to compute the value of the Lagrangian.{{< sidenote label="endnote_26" >}}We represent the local tuple as a composite data structure, the components of which are the time, the generalized coordinates, the generalized velocities, and possibly higher derivatives. We do not want to be bothered by the details of packing and unpacking the components into these structures, so we provide utilities for doing this.{{< /sidenote >}}

Suppose we let *q* denote a coordinate path function that maps time to position components:{{< sidenote label="endnote_27" >}}Be careful. The *x* in the definition of *q* is not the same as the *x* that was used as a formal parameter in the definition of the free-particle Lagrangian above. There are only so many letters in the alphabet, so we are forced to reuse them. We will be careful to indicate where symbols are given new meanings.{{< /sidenote >}}

$$
q(t)=(x(t),y(t),z(t)). \tag{1.7} \label{disp_1.7}
$$

We can make this definition{{< sidenote label="endnote_28" >}}A tuple of coordinate or velocity components is made with the procedure up. Component `i` of the tuple `q` is (`ref q i`). All indexing is zero based. The word `up` is to remind us that in mathematical notation these components are indexed by superscripts. There are also `down` tuples of components that are indexed by subscripts. See the appendix on notation. The constructor `up` is also used to package the time, the coordinates, and the velocities into a data structure representing a local tuple. The selectors `time`, `coordinate`, and `velocity` extract the appropriate pieces from the local structure. The procedure `time` is the same as the procedure `(component 0)`, and similarly `coordinate` is `(component 1)` and `velocity` is `(component 2)`.{{< /sidenote >}}

```scheme
(define q
  (up (literal-function ’x)
       (literal-function ’y)
       (literal-function ’z)))
```

where `literal-function` makes a procedure that represents a function of one argument that has no known properties other than the given symbolic name. The symbol q now names a procedure of one real argument (time) that produces a tuple of three components representing the coordinates at that time. For example, we can evaluate this procedure for a symbolic time `t` as follows:

```scheme
(q ’t)
(up (x t) (y t) (z t))
```

The derivative of the coordinate path *Dq* is the function that maps time to velocity components:

$$
Dq(t)=(Dx(t),Dy(t),Dz(t)).
$$

We can make and use the derivative of a function.{{< sidenote label="endnote_29" >}}Derivatives of functions yield functions. For example, `((D cube) 2) => 12` and `((D cube) ’a) => (* 3 (expt a 2))`.{{< /sidenote >}} For example, we can write:

```scheme
((D q) ’t)
(up ((D x) t) ((D y) t) ((D z) t))
```

The function Γ takes a coordinate path and returns a function of time that gives the local tuple (*t, q*(*t*), *Dq*(*t*), …). We implement this Γ with the procedure `Gamma.`{{< sidenote label="endnote_30" >}}Although Γ produces an arbitrarily long local tuple, our procedure `Gamma` produces by default only the first three elements. If a longer local tuple is needed, `Gamma` can be given the length of the required tuple as an extra argument.{{< /sidenote >}} Here is what `Gamma` does:

```scheme
((Gamma q) ’t)
(up t
    (up (x t) (y t) (z t))
    (up ((D x) t) ((D y) t) ((D z) t)))
```

So the composition *L* ∘ Γ is a function of time that returns the value of the Lagrangian for this point on the path:{{< sidenote label="endnote_31" >}}In our system, arithmetic operators are generic over symbolic expressions as well as numeric values; arithmetic procedures can work uniformly with numbers or expressions. For example, given the procedure `(define (cube x) (* x x x))` we can obtain its value for a number `(cube 2) => 8` or for a literal symbol `(cube ’a) => (* a a a)`.{{< /sidenote >}}

```scheme
((compose (L-free-particle ’m) (Gamma q)) ’t)
(+ (* 1/2 m (expt ((D x) t) 2))
    (* 1/2 m (expt ((D y) t) 2))
    (* 1/2 m (expt ((D z) t) 2)))
```

The procedure `show-expression` simplifies the expression and uses T$_{E}$X to display the result in traditional infix form. We use this method of display to make the boxed expressions in this book. The procedure `show-expression` also produces the prefix form, but we usually do not show this.{{< sidenote label="endnote_32" >}}For very complicated expressions the prefix notation of Scheme is often better, but simplification is almost always useful. We can separate the functions of simplification and infix display. We will see examples of this later.{{< /sidenote >}}

```scheme
(show-expression
 ((compose (L-free-particle ’m) (Gamma q)) ’t))
```

$$
\frac{1}{2}m\,\,{(Dx\,\,(t))}^{2}+\frac{1}{2}m\,\,{(Dy\,\,(t))}^{2}+\frac{1}{2}m\,\,{(Dz\,\,(t))}^{2}
$$

According to equation ([1.4](/book/sicm/01-lagrangian-mechanics/#disp_1-4)) we can compute the Lagrangian action from time *t*$_{1}$ to time *t*$_{2}$ as:

```scheme
(define (Lagrangian-action L q t1 t2)
  (definite-integral (compose L (Gamma q)) t1 t2))
```

`Lagrangian-action` takes as arguments a procedure `L` that computes the Lagrangian, a procedure `q` that computes a coordinate path, and starting and ending times `t1` and `t2`. The `definite-integral` used here takes as arguments a function and two limits `t1` and `t2`, and computes the definite integral of the function over the interval from `t1` to `t2`.{{< sidenote label="endnote_33" >}}Scmutils includes a variety of numerical integration procedures. The examples in this section were computed by rational-function extrapolation of Euler–MacLaurin formulas with a relative error tolerance of 10$^{-10}$.{{< /sidenote >}} Notice that the definition of `Lagrangian-action` does not depend on any particular set of coordinates or even the dimension of the configuration space. The method of computing the action from the coordinate representation of a Lagrangian and a coordinate path does not depend on the coordinate system.

We can now compute the action for the free particle along a path. For example, consider a particle moving at uniform speed along a straight line *t* ↦ (4*t* + 7, 3*t* + 5, 2*t* + 1).{{< sidenote label="endnote_34" >}}For a real physical situation we would have to specify units for these quantities, but in this illustration we leave them unspecified.{{< /sidenote >}} We represent the path as a procedure

```scheme
(define (test-path t)
  (up (+ (* 4 t) 7)
       (+ (* 3 t) 5)
       (+ (* 2 t) 1)))
```

For a particle of mass 3, we obtain the action between *t* = 0 and *t* = 10 as{{< sidenote label="endnote_35" >}}Here we use numerals with decimal points to specify the parameters. This forces the representations to be floating point, which is efficient for numerical calculation. If symbolic algebra is to be done it is essential that the numbers be exact integers or rational fractions, so that expressions can be reliably reduced to lowest terms. Such numbers are specified without a decimal point.{{< /sidenote >}}

`(Lagrangian-action (L-free-particle 3.0) test-path 0.0 10.0) 435.`

#### Exercise 1.4: Lagrangian actions {#Exe_1-4}

For a free particle an appropriate Lagrangian is{{< sidenote label="endnote_36" >}}The squared magnitude of the velocity is $\vec{v}\cdot \vec{v}$, the vector dot product of the velocity with itself, so we write simply *v*$^{2}$ = *v* · *v*.{{< /sidenote >}}

$$
L(t,x,v)=\frac{1}{2}mv^{2}. \tag{1.8} \label{disp_1.8}
$$

Suppose that *x* is the constant-velocity straight-line path of a free particle, such that *x*$_{a}$ = *x*(*t*$_{a}$) and *x*$_{b}$ = *x*(*t*$_{b}$). Show that the action on the solution path is

$$
\frac{m}{2}\frac{{(x_{b}-x_{a})}^{2}}{t_{b}-t_{a}}. \tag{1.9} \label{disp_1.9}
$$

### Paths of minimum action

We already know that the actual path of a free particle is uniform motion in a straight line. According to Euler and Lagrange, the action is smaller along a straight-line test path than along nearby paths. Let *q* be a straight-line test path with action *S*[*q*](*t*$_{1}$, *t*$_{2}$). Let *q* + *ϵη* be a nearby path, obtained from *q* by adding a path variation *η* scaled by the real parameter *ϵ*.{{< sidenote label="endnote_37" >}}Note that we are doing arithmetic on functions. We extend the arithmetic operations so that the combination of two functions of the same type (same domains and ranges) is the function on the same domain that combines the values of the argument functions in the range. For example, if *f* and *g* are functions of *t*, then *fg* is the function *t* ↦ *f*(*t*)*g*(*t*). A constant multiple of a function is the function whose value is the constant times the value of the function for each argument: *cf* is the function *t* ↦ *cf*(*t*).{{< /sidenote >}} The action on the varied path is *S*[*q* + *ϵη*](*t*$_{1}$, *t*$_{2}$). Euler and Lagrange found that *S*[*q* + *ϵη*](*t*$_{1}$, *t*$_{2}$) > *S*[*q*](*t*$_{1}$, *t*$_{2}$) for any *η* that is zero at the endpoints and for any small nonzero *ϵ*.

Let’s check this numerically by varying the test path, adding some amount of a test function that is zero at the endpoints *t* = *t*$_{1}$ and *t* = *t*$_{2}$. To make a function *η* that is zero at the endpoints, given a sufficiently well-behaved function *ν*, we can use *η*(*t*) = (*t* − *t*$_{1}$)(*t* − *t*$_{2}$)*ν*(*t*). This can be implemented:

```scheme
(define ((make-eta nu t1 t2) t)
  (* (- t t1) (- t t2) (nu t)))
```

We can use this to compute the action for a free particle over a path varied from the given path, as a function of *ϵ*:{{< sidenote label="endnote_38" >}}Note that we are adding procedures. Paralleling our extension of arithmetic operations to functions, arithmetic operations are extended to compatible procedures.{{< /sidenote >}}

```scheme
(define ((varied-free-particle-action mass q nu t1 t2) eps)
  (let ((eta (make-eta nu t1 t2)))
(Lagrangian-action  (L-free-particle mass)
                    (+ q (* eps eta))
                    t1
                    t2)))
```

The action for the varied path, with *ν*(*t*) = (sin *t,* cos *t*, *t*$^{2}$) and *ϵ* = 0.001, is, as expected, larger than for the test path:

```scheme
((varied-free-particle-action  3.0 test-path
                               (up sin cos square)
                               0.0 10.0)
0.001)
436.29121428571153
```

We can numerically compute the value of *ϵ* for which the action is minimized. We search between, say, −2 and 1:{{< sidenote label="endnote_39" >}}The arguments to `minimize` are a procedure implementing the univariate function in question, and the lower and upper bounds of the region to be searched. Scmutils includes a choice of methods for numerical minimization; the one used here is Brent’s algorithm, with an error tolerance of 10$^{-5}$. The value returned by `minimize` is a list of three numbers: the first is the argument at which the minimum occurred, the second is the minimum obtained, and the third is the number of iterations of the minimization algorithm required to obtain the minimum.{{< /sidenote >}}

```scheme
(minimize
(varied-free-particle-action  3.0 test-path
                              (up sin cos square)
                              0.0 10.0)
-2.0 1.0)
(-1.5987211554602254e-14 435.0000000000237 5)
```

We find exactly what is expected—that the best value for *ϵ* is zero,{{< sidenote label="endnote_40" >}}Yes, *`-1.5987211554602254e-14`* is zero for the tolerance required of the minimizer. And *`435.0000000000237`* is arguably the same as *`435`* obtained before.{{< /sidenote >}} and the minimum value of the action is the action along the straight path.

### Finding trajectories that minimize the action

We have used the variational principle to determine if a given trajectory is realizable. We can also use the variational principle to find trajectories. Given a set of trajectories that are specified by a finite number of parameters, we can search the parameter space looking for the trajectory in the set that best approximates the real trajectory by finding one that minimizes the action. By choosing a good set of approximating functions we can get arbitrarily close to the real trajectory.{{< sidenote label="endnote_41" >}}There are lots of good ways to make such a parametric set of approximating trajectories. One could use splines or higher-order interpolating polynomials; one could use Chebyshev polynomials; one could use Fourier components. The choice depends upon the kinds of trajectories one wants to approximate.{{< /sidenote >}}

One way to make a parametric path that has fixed endpoints is to use a polynomial that goes through the endpoints as well as a number of intermediate points. Variation of the positions of the intermediate points varies the path; the parameters of the varied path are the coordinates of the intermediate positions. The procedure `make-path` constructs such a path using a Lagrange interpolation polynomial. The procedure `make-path` is called with five arguments: `(make-path t0 q0 t1 q1 qs)`, where `q0` and `q1` are the endpoints, `t0` and `t1` are the corresponding times, and `qs` is a list of intermediate points.{{< sidenote label="endnote_42" >}}Here is one way to implement `make-path`: `(define (make-path t0 q0 t1 q1 qs) (let ((n (length qs))) (let ((ts (linear-interpolants t0 t1 n))) (Lagrange-interpolation-function (append (list q0) qs (list q1)) (append (list t0) ts (list t1))))))` The procedure `linear-interpolants` produces a list of elements that linearly interpolate the first two arguments. We use this procedure here to specify `ts`, the `n` evenly spaced intermediate times between `t0` and `t1` at which the path will be specified. The parameters being adjusted, `qs`, are the positions at these intermediate times. The procedure `Lagrange-interpolation-function` takes a list of values and a list of times and produces a procedure that computes the Lagrange interpolation polynomial that passes through these points.{{< /sidenote >}}

Having specified a parametric path, we can construct a parametric action that is just the action computed along the parametric path:

```scheme
(define ((parametric-path-action Lagrangian t0 q0 t1 q1) qs)
  (let ((path (make-path t0 q0 t1 q1 qs)))
    (Lagrangian-action Lagrangian path t0 t1)))
```

We can find approximate solution paths by finding parameters that minimize the action. We do this minimization with a canned multidimensional minimization procedure:{{< sidenote label="endnote_43" >}}The minimizer used here is the Nelder–Mead downhill simplex method. As usual with numerical procedures, the interface to the `nelder-mead` procedure is complex, with lots of optional parameters to let the user control errors effectively. For this presentation we have specialized `nelder-mead` by wrapping it in the more palatable `multidimensional-minimize`. Unfortunately, you will have to learn to live with complicated numerical procedures someday.{{< /sidenote >}}

```scheme
(define (find-path Lagrangian t0 q0 t1 q1 n)
  (let ((initial-qs (linear-interpolants q0 q1 n)))
    (let ((minimizing-qs
            (multidimensional-minimize
              (parametric-path-action Lagrangian t0 q0 t1 q1)
              initial-qs)))
        (make-path t0 q0 t1 q1 minimizing-qs))))
```

The procedure `multidimensional-minimize` takes a procedure (in this case the value of the call to `parametric-path-action`) that computes the function to be minimized (in this case the action) and an initial guess for the parameters. Here we choose the initial guess to be equally spaced points on a straight line between the two endpoints, computed with `linear-interpolants`.

To illustrate the use of this strategy, we will find trajectories of the harmonic oscillator, with Lagrangian{{< sidenote label="endnote_44" >}}Don’t worry. We know that you don’t yet know why this is the right Lagrangian. We will get to this in [section 1.6](/book/sicm/01-lagrangian-mechanics/#h1-6a).{{< /sidenote >}}

$$
L(t,q,v)=\frac{1}{2}mv^{2}-\frac{1}{2}kq^{2}, \tag{1.10} \label{disp_1.10}
$$

for mass *m* and spring constant *k*. This Lagrangian is implemented by{{< sidenote label="endnote_45" >}}The square of a structure of components is defined to be the sum of the squares of the individual components.{{< /sidenote >}}

{{< fig src="images/sicm/Art_P19.jpg" label="fig:Fig_1-1" alt="Figure 1.1 The difference between the polynomial approximation with minimum action and the actual trajectory taken by the harmonic oscillator. The abscissa is the time and the ordinate is the error." short="The difference between the polynomial approximation with minimum action and the actual trajecto" >}}The difference between the polynomial approximation with minimum action and the actual trajectory taken by the harmonic oscillator. The abscissa is the time and the ordinate is the error.{{< /fig >}}

```scheme
(define ((L-harmonic m k) local)
  (let ((q (coordinate local))
          (v (velocity local)))
    (- (* 1/2 m (square v)) (* 1/2 k (square q)))))
```

We can find an approximate path taken by the harmonic oscillator for *m* = 1 and *k* = 1 between *q*(0) = 1 and *q*(*π*/2) = 0 as follows:{{< sidenote label="endnote_46" >}}By convention, named constants have names that begin with a colon. The constants named `:pi` and `:-pi` are what we would expect from their names.{{< /sidenote >}}

```scheme
(define q
  (find-path (L-harmonic 1.0 1.0) 0.0 1.0 :pi/2 0.0 3))
```

We know that the trajectories of this harmonic oscillator, for *m* = 1 and *k* = 1, are

$$
q(t)=A\,\,\text{cos}(t+\varphi) \tag{1.11} \label{disp_1.11}
$$

where the amplitude *A* and the phase *φ* are determined by the initial conditions. For the chosen endpoint conditions the solution is *q*(*t*) = cos(*t*). The approximate path should be an approximation to cosine over the range from 0 to *π*/2. [Figure 1.1](#fig-fig_1-1) shows the error in the polynomial approximation produced by this process. The maximum error in the approximation with three intermediate points is less than 1.7 × 10$^{-4}$. We find, as expected, that the error in the approximation decreases as the number of intermediate points is increased. For four intermediate points it is about a factor of 15 better.

#### Exercise 1.5: Solution process {#Exe_1-5}

We can watch the progress of the minimization by modifying the procedure `parametric-path-action` to plot the path each time the action is computed. Try this:

```scheme
(define win2 (frame 0.0 :pi/2 0.0 1.2))
(define ((parametric-path-action Lagrangian t0 q0 t1 q1)
          intermediate-qs)
    (let ((path (make-path t0 q0 t1 q1 intermediate-qs)))
        ;; display path
        (graphics-clear win2)
        (plot-function win2 path t0 t1 (/ (- t1 t0) 100))
        ;; compute action
        (Lagrangian-action Lagrangian path t0 t1)))
(find-path (L-harmonic 1.0 1.0) 0.0 1.0 :pi/2 0.0 2)
```

#### Exercise 1.6: Minimizing action {#Exe_1-6}

Suppose we try to obtain a path by minimizing an action for an impossible problem. For example, suppose we have a free particle and we impose endpoint conditions on the velocities as well as the positions that are inconsistent with the particle being free. Does the formalism protect itself from such an unpleasant attack? You may find it illuminating to program it and see what happens.

## 1.5 The Euler–Lagrange Equations {#h1-6}

The principle of stationary action characterizes the realizable paths of systems in configuration space as those for which the action has a stationary value. In elementary calculus, we learn that the critical points of a function are the points where the derivative vanishes. In an analogous way, the paths along which the action is stationary are solutions of a system of differential equations. This system, called the *Euler–Lagrange equations* or just the *Lagrange equations*, is the link that permits us to use the principle of stationary action to compute the motions of mechanical systems, and to relate the variational and Newtonian formulations of mechanics.

### Lagrange equations

We will find that if *L* is a Lagrangian for a system that depends on time, coordinates, and velocities, and if *q* is a coordinate path for which the action *S*[*q*](*t*$_{1}$, *t*$_{2}$) is stationary (with respect to any variation in the path that keeps the endpoints of the path fixed), then

$$
D(\partial_{2}L\circ \Gamma [q])-\partial_{1}L\circ \Gamma [q]=0. \tag{1.12} \label{disp_1.12}
$$

Here *L* is a real-valued function of a local tuple; ∂$_{1}$*L* and ∂$_{2}$*L* denote the partial derivatives of *L* with respect to its generalized position argument and generalized velocity argument respectively.{{< sidenote label="endnote_47" >}}The derivative or partial derivative of a function that takes structured arguments is a new function that takes the same number and type of arguments. The range of this new function is itself a structure with the same number of components as the argument with respect to which the function is differentiated. See the appendix on notation for more.{{< /sidenote >}} The function ∂$_{2}$*L* maps a local tuple to a structure whose components are the derivatives of *L* with respect to each component of the generalized velocity. The function Γ[*q*] maps time to the local tuple: Γ[*q*](*t*) = (*t*, *q*(*t*), *Dq*(*t*), …). Thus the compositions ∂$_{1}$*L* ∘ Γ[*q*] and ∂$_{2}$*L* ∘ Γ[*q*] are functions of one argument, time. The Lagrange equations assert that the derivative of ∂$_{2}$*L* ∘ Γ[*q*] is equal to ∂$_{1}$*L* ∘ Γ[*q*], at any time. Given a Lagrangian, the Lagrange equations form a system of ordinary differential equations that must be satisfied by realizable paths.

Lagrange’s equations are traditionally written as a separate equation for each component of *q*:

$$
\begin{aligned}
\frac{d}{dt}\frac{\partial L}{\partial \dot{q}^{i}}-\frac{\partial L}{\partial q^{i}}=0 & i=0,\ldots,n-1.
\end{aligned}
$$

In this way of writing Lagrange’s equations the notation does not distinguish between *L*, which is a real-valued function of three variables (*t*, *q*, $\dot{q}$), and *L* ∘ Γ[*q*], which is a real-valued function of one real variable *t*. If we do not realize this notational pun, the equations don’t make sense as written—∂*L*/∂$\dot{q}$ is a function of three variables, so we must regard the arguments *q,* $\dot{q}$ as functions of *t* before taking *d*/*dt* of the expression. Similarly, ∂*L*/∂*q* is a function of three variables, which we must view as a function of *t* before setting it equal to $d/dt(\partial L/\partial \dot{q})$.

A correct use of the traditional notation is more explicit:

$$
\frac{d}{dt}(\frac{\partial L(t,w,\dot{w})}{\partial \dot{w}^{i}}|_{\begin{aligned}
& w=q(t) \\
& \dot{w}=\frac{dq(t)}{dt}
\end{aligned}})-\frac{\partial L(t,w,\dot{w})}{\partial w^{i}}|_{\begin{aligned}
& w=q(t) \\
& \dot{w}=\frac{dq(t)}{dt}
\end{aligned}}=0,
$$

where *i* = 0, …, *n* − 1. In these equations we see that the partial derivatives of the Lagrangian function are taken, then the path and its derivative are substituted for the position and velocity arguments of the Lagrangian, resulting in an expression in terms of the time.

#### 1.5.1 Derivation of the Lagrange Equations {#h3_1-5-1}

We will show that the principle of stationary action implies that realizable paths satisfy the Euler–Lagrange equations.

### A Direct Derivation

Let *q* be a realizable coordinate path from (*t*$_{1}$, *q*(*t*$_{1}$)) to (*t*$_{2}$, *q*(*t*$_{2}$)). Consider nearby paths *q* + *ϵη* where *η*(*t*$_{1}$) = *η*(*t*$_{2}$) = 0. Let

$$
\begin{aligned}
g(\epsilon) & =S[q+\epsilon \eta](t_{1},\,\,t_{2}) \\
 & =\int_{t_{1}}^{t_{2}}L(t,q(t)+\epsilon \eta (t),Dq(t)+\epsilon D\eta (t))dt.
\end{aligned} \tag{1.13} \label{disp_1.13}
$$

Expanding as a power series in *ϵ*

$$
g(\epsilon)=g(0)+\epsilon Dg(0)+\cdots \tag{1.14} \label{disp_1.14}
$$

and using the chain rule we get

$$
\begin{aligned}
Dg(0) & =\int_{t_{1}}^{t_{2}}(\partial_{1}L(t,q(t),Dq(t))\eta (t))\,\,dt \\
 & +\int_{t_{1}}^{t_{2}}(\partial_{2}L(t,q(t),Dq(t))D\eta (t))\,\,dt.
\end{aligned} \tag{1.15} \label{disp_1.15}
$$

Integrating the second term by parts we obtain

$$
\begin{aligned}
Dg(0) & =\int_{t_{1}}^{t_{2}}(\partial_{1}L(t,q(t),Dq(t))\eta (t))\,\,dt \\
 & +\,\partial_{2}L(t,q(t),Dq(t)D\eta (t))\eta (t)|_{t_{1}}^{t_{2}} \\
 & -\int_{t_{1}}^{t_{2}}\frac{d}{dt}(\partial_{2}L(t,q(t),Dq(t)))\eta (t)dt.
\end{aligned} \tag{1.16} \label{disp_1.16}
$$

The increment Δ*S* in the action due to the variation in the path is, to first order in *ϵ*, *ϵDg*(0). Because *η* is zero at the endpoints the integrated term is zero. Collecting together the other two terms, and reverting to functional notation, we find the increment to be

$$
\Delta S=\epsilon \int_{t_{1}}^{t_{2}}\{\partial_{1}L\circ \Gamma [q]\,-\,D(\partial_{2}L\circ \Gamma [q])\}\eta. \tag{1.17} \label{disp_1.17}
$$

If Δ*S* is zero the action is stationary. We retain enough freedom in the choice of the variation that the factor in the integrand multiplying *η* is forced to be zero at each point along the path. We argue by contradiction: Suppose this factor were nonzero at some particular time. Then it would have to be nonzero in at least one of its components. But if we choose our *η* to be a bump that is nonzero only in that component in a neighborhood of that time, and zero everywhere else, then the integral will be nonzero. So we may conclude that the factor in curly brackets is identically zero and thus obtain Lagrange’s equations:{{< sidenote label="endnote_48" >}}To make this argument more precise requires careful analysis.{{< /sidenote >}}

$$
D(\partial_{2}L\circ \Gamma [q])\,-\,\partial_{1}L\circ \Gamma [q]=0. \tag{1.18} \label{disp_1.18}
$$

### The Variation Operator

First we will develop tools for investigating how path-dependent functions vary as the paths are varied. We will then apply these tools to the action, to derive the Lagrange equations.

Suppose that we have a function *f*[*q*] that depends on a path *q*. How does the function vary as the path is varied? Let *q* be a coordinate path and *q* + *ϵη* be a varied path, where the function *η* is a path-like function that can be added to the path *q*, and the factor *ϵ* is a scale factor. We define the *variation δ$_{\eta}$f*[*q*] of the function *f* on the path *q* by{{< sidenote label="endnote_49" >}}The variation operator *δ$_{\eta}$* is like the derivative operator in that it acts on the immediately following function: *δ$_{\eta}$f*[*q*] = (*δ$_{\eta}$f*)[*q*].{{< /sidenote >}}

$$
\delta_{\eta}f[q]=\lim_{\epsilon \to 0}(\frac{f[q+\epsilon \eta]-f[q]}{\epsilon}). \tag{1.19} \label{disp_1.19}
$$

The variation of *f* is a linear approximation to the change in the function *f* for small variations in the path. The variation of *f* depends on *η*.

A simple example is the variation of the identity path function: *I*[*q*] = *q*. Applying the definition, we find

$$
\delta_{\eta}I[q]=\lim_{\epsilon \to 0}(\frac{(q+\epsilon \eta)-q}{\epsilon})=\eta. \tag{1.20} \label{disp_1.20}
$$

It is traditional to write *δ$_{\eta}$I*[*q*] simply as *δq*. Another example is the variation of the path function that returns the derivative of the path. We have{{< sidenote label="endnote_50" >}}We separate out the definition of *g*: We cannot substitute *Dq* for *g*[*q*] in *δ$_{\eta}$g*[*q*] because *δ$_{\eta}$* applies to *g* not *g*[*q*].{{< /sidenote >}}

$$
\delta_{\eta}g[q]=\lim_{\epsilon \to 0}(\frac{D(q+\epsilon \eta)-Dq}{\epsilon})=D\eta \,\,\,\,\text{with}\,\,\,\,g[q]=Dq. \tag{1.21} \label{disp_1.21}
$$

It is traditional to write *δ$_{\eta}$g*[*q*] as *δDq*.

The variation may be represented in terms of a derivative. Let *g*(*ϵ*) = *f*[*q* + *ϵη*]; then

$$
\delta_{\eta}f[q]=\lim_{\epsilon \to 0}(\frac{g(\epsilon)-g(0)}{\epsilon})=Dg(0). \tag{1.22} \label{disp_1.22}
$$

Variations have the following derivative-like properties. For path-dependent functions *f* and *g* and constant *c*:

$$
\delta_{\eta}(f\,g)[q]=\delta_{\eta}f[q]\,\,g[q]+f[q]\,\,\delta_{\eta}g[q] \tag{1.23} \label{disp_1.23}
$$

$$
\delta_{\eta}(f+g)[q]=\delta_{\eta}f[q]\,+\,\,\delta_{\eta}g[q] \tag{1.24} \label{disp_1.24}
$$

$$
\delta_{\eta}(cf)[q]=c\,\,\delta_{\eta}f[q]. \tag{1.25} \label{disp_1.25}
$$

Let *F* be a path-independent function and *g* be a path-dependent function; then

$$
\delta_{\eta}h[q]=(DF\circ g[q])\,\,\delta_{\eta}g[q]\,\,\,\text{with}\,\,\,\,h[q]=F\circ g[q]. \tag{1.26} \label{disp_1.26}
$$

The operators *D* (differentiation) and *δ* (variation) commute in the following sense:

$$
D\begin{aligned}
\delta_{\eta}f[q]=\delta_{\eta}g[q]\,\,\,\text{with}\,\,\,\,g[q]=D(f[q]). & (1.27)
\end{aligned} \label{disp_1.27}
$$

Variations also commute with integration in a similar sense.

If a path-dependent function *f* is stationary for a particular path *q* with respect to small changes in that path, then it must be stationary for a subset of those variations that results from adding small multiples of a particular function *η* to *q*. So the statement *δ$_{\eta}$f*[*q*] = 0 for arbitrary *η* implies the function *f* is stationary for small variations of the path around *q*.

#### **Exercise 1.7: Properties of** *δ* {#Exe_1-7}

Show that *δ* has the properties 1.23–1.27.

#### **Exercise 1.8: Implementation of** *δ* {#Exe_1-8}

**a.** Suppose we have a procedure `f` that implements a path-dependent function: for path `q` and time `t` it has the value `((f q) t)`. The procedure `delta` computes the variation (*δ$_{\eta}$f*)[*q*](*t*) as the value of the expression `((((delta eta) f) q) t)`. Complete the definition of `delta`:

```scheme
(define (((delta eta) f) q)
  …
  )
```

**b.** Use your `delta` procedure to verify the properties of *δ* listed in [exercise 1.7](/book/sicm/01-lagrangian-mechanics/#Exe_1-7) for simple functions such as implemented by the procedure `f`:{{< sidenote label="endnote_51" >}}The type of a literal function is described by a function signature. The default function signature is `(-> Real Real)` indicating a real-valued function of a real argument. In this case `F` is declared as a function that is shaped like a Lagrangian, with an unspecified number of degrees of freedom. For more information about function signatures see the appendix on notation.{{< /sidenote >}}

```scheme
(define (f q)
  (compose
    (literal-function ’F
                  (-> (UP Real (UP* Real) (UP* Real)) Real))
    (Gamma q)))
```

This implements an *n*-degree-of-freedom path-dependent function that depends on the local tuple of the path at each moment. You can define a literal two-dimensional path by

`(define q (literal-function ’q (-> Real (UP Real Real))))`

You should compute both sides of the equalities and subtract the results. The answer should be zero.

### A Derivation with the Variation Operator

The action is the integral of the Lagrangian along a path:

$$
S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}L\circ \Gamma [q]. \tag{1.28} \label{disp_1.28}
$$

For a realizable path *q* the variation of the action with respect to any variation *η* that preserves the endpoints, *η*(*t*$_{1}$) = *η*(*t*$_{2}$) = 0, is zero:

$$
\delta_{\eta}S[q](t_{1},t_{2})=0. \tag{1.29} \label{disp_1.29}
$$

Variation commutes with integration, so the variation of the action is

$$
\delta_{\eta}S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}\delta_{\eta}h[q]\,\,\,\,\text{where}\,\,\,\,h[q]=L\circ \Gamma [q]. \tag{1.30} \label{disp_1.30}
$$

Using the fact that

$$
\delta_{\eta}\Gamma [q](t)=(0,\eta (t),D\eta (t)), \tag{1.31} \label{disp_1.31}
$$

which follows from equations ([1.20](/book/sicm/01-lagrangian-mechanics/#disp_1-20)) and ([1.21](/book/sicm/01-lagrangian-mechanics/#disp_1-21)), and using the chain rule for variations ([1.26](/book/sicm/01-lagrangian-mechanics/#disp_1-26)), we get{{< sidenote label="endnote_52" >}}A function of multiple arguments is considered a function of an up tuple of its arguments. Thus, the derivative of a function of multiple arguments is a down tuple of the partial derivatives of that function with respect to each of the arguments. So in the case of a Lagrangian *L*, $DL(t,q,v)=[\partial_{0}L(t,q,v),\partial_{1}L(t,q,v),\partial_{2}L(t,q,v)].${{< /sidenote >}}

$$
\begin{aligned}
\delta_{\eta}S[q](t_{1},t_{2}) & =\int_{t_{1}}^{t_{2}}(D\,L\circ \Gamma [q])\delta_{\eta}\Gamma [q] \\
 & =\int_{t_{1}}^{t_{2}}((\partial_{1}L\circ \Gamma [q])\eta +(\partial_{2}L\circ \Gamma [q])D\eta).
\end{aligned} \tag{1.32} \label{disp_1.32}
$$

Integrating the last term of equation ([1.32](/book/sicm/01-lagrangian-mechanics/#disp_1-32)) by parts gives

$$
\begin{aligned}
\delta_{\eta}S[q](t_{1},t_{2})= & (\partial_{2}L\circ \Gamma [q])\eta |_{t_{1}}^{t_{2}} \\
 & +\int_{t_{1}}^{t_{2}}\{(\partial_{1}L\circ \Gamma [q])-D(\partial_{2}L\circ \Gamma [q])\}\eta.
\end{aligned} \tag{1.33} \label{disp_1.33}
$$

For our variation *η* we have *η*(*t*$_{1}$) = *η*(*t*$_{2}$) = 0, so the first term vanishes.

Thus the variation of the action is zero if and only if

$$
0=\int_{t_{1}}^{t_{2}}\{(\partial_{1}L\circ \Gamma [q])-D(\partial_{2}L\circ \Gamma [q])\}\,\eta. \tag{1.34} \label{disp_1.34}
$$

The variation of the action is zero because, by assumption, *q* is a realizable path. Thus ([1.34](/book/sicm/01-lagrangian-mechanics/#disp_1-34)) must be true for *any* function *η* that is zero at the endpoints. Since *η* is arbitrary, except for being zero at the endpoints, the bracketed factor of the integrand is zero. So

$$
D(\partial_{2}L\circ \Gamma [q])-(\partial_{1}L\circ \Gamma [q])=0. \tag{1.35} \label{disp_1.35}
$$

This is just what we set out to obtain, the Lagrange equations.

A path satisfying Lagrange’s equations is one for which the action is stationary, and the fact that the action is stationary depends only on the values of *L* at each point of the path (and at each point on nearby paths), not on the coordinate system we use to compute these values. So if the system’s path satisfies Lagrange’s equations in some particular coordinate system, it must satisfy Lagrange’s equations in *any* coordinate system. Thus the equations of variational mechanics are derived the same way in any configuration space and any coordinate system.

### Harmonic oscillator

For an example, consider the harmonic oscillator. A Lagrangian is

$$
L(t,x,v)=\frac{1}{2}mv^{2}-\frac{1}{2}kx^{2}. \tag{1.36} \label{disp_1.36}
$$

Then

$$
\partial_{1}L(t,x,v)=-kx\,\,\,\,\,\,\text{and}\,\,\,\,\partial_{2}L(t,x,v)=mv. \tag{1.37} \label{disp_1.37}
$$

The Lagrangian is applied to a tuple of the time, a coordinate, and a velocity. The symbols *t*, *x*, and *v* are arbitrary; they are used to specify formal parameters of the Lagrangian.

Now suppose we have a configuration path *y*, which gives the coordinate of the oscillator *y*(*t*) for each time *t*. The initial segment of the corresponding local tuple at time *t* is

$$
\Gamma [y](t)=(t,y(t),Dy(t)). \tag{1.38} \label{disp_1.38}
$$

So

$$
(\partial_{1}L\circ \Gamma [y])(t)=-ky(t)\,\,\,\,\,\text{and}\,\,\,\,\,(\partial_{2}L\circ \Gamma [y])(t)=mDy(t), \tag{1.39} \label{disp_1.39}
$$

and

$$
D(\partial_{2}L\circ \Gamma [y])(t)=mD^{2}y(t), \tag{1.40} \label{disp_1.40}
$$

so the Lagrange equation is

$$
mD^{2}y(t)+ky(t)=0, \tag{1.41} \label{disp_1.41}
$$

which is the equation of motion of the harmonic oscillator.

### Orbital motion

As another example, consider the two-dimensional motion of a particle of mass *m* orbiting a fixed center of attraction, with gravitational potential energy −*μ/r*, where *r* is the distance to the center of attraction. This is called the *Kepler problem*.

A Lagrangian for this problem is{{< sidenote label="endnote_53" >}}When we write a definition that names the components of the local tuple, we indicate that these are grouped into time, position, and velocity components by separating the groups with semicolons.{{< /sidenote >}}

$$
L(t;\xi,\eta ;v_{\xi},v_{\eta})=\frac{1}{2}m(v_{\xi}^{2}+v_{\eta}^{2})+\frac{\mu}{\sqrt{\xi^{2}+\eta^{2}}}, \tag{1.42} \label{disp_1.42}
$$

where *ξ* and *η* are formal parameters for rectangular coordinates of the particle, and *v$_{\xi}$* and *v$_{\eta}$* are formal parameters for corresponding rectangular velocity components. Then

$$
\begin{aligned}
\partial_{1}L(t;\xi,\eta ;v_{\xi},v_{\eta}) & =[\partial_{1,0}L(t;\xi,\eta ;v_{\xi},v_{\eta}),\partial_{1,1}L(t;\xi,\eta ;v_{\xi},v_{\eta})] \\
 & =[\frac{-\mu \xi}{{(\xi^{2}+\eta^{2})}^{3/2}},\frac{-\mu \eta}{{(\xi^{2}+\eta^{2})}^{3/2}}].
\end{aligned} \tag{1.43} \label{disp_1.43}
$$

Similarly,

$$
\partial_{2}L(t;\xi,\eta ;v_{\xi},v_{\eta})=[mv_{\xi},mv_{\eta}]. \tag{1.44} \label{disp_1.44}
$$

Now suppose we have a configuration path *q* = (*x*, *y*), so that the coordinate tuple at time *t* is *q*(*t*) = (*x*(*t*), *y*(*t*)). The initial segment of the local tuple at time *t* is

$$
\Gamma [q](t)=(t;x(t),y(t);Dx(t),Dy(t)). \tag{1.45} \label{disp_1.45}
$$

So

$$
\begin{aligned}
(\partial_{1}L\circ \Gamma [q])(t) & =[\frac{-\mu x(t)}{{({(x(t))}^{2}+{(y(t))}^{2})}^{3/2}},\frac{-\mu y(t)}{{({(x(t))}^{2}+{(y(t))}^{2})}^{3/2}}] \\
(\partial_{2}\,L\circ \Gamma [q])(t) & =[mDx(t),mDy(t)]
\end{aligned} \tag{1.46} \label{disp_1.46}
$$

and

$$
D(\partial_{2}\,L\circ \Gamma [q])(t)=[mD^{2}x(t),mD^{2}y(t)]. \tag{1.47} \label{disp_1.47}
$$

The component Lagrange equations at time *t* are

$$
\begin{aligned}
& mD^{2}x(t)+\frac{\mu x(t)}{{({(x(t))}^{2}+{(y(t))}^{2})}^{3/2}}=0 \\
& mD^{2}y(t)+\frac{\mu y(t)}{{({(x(t))}^{2}+{(y(t))}^{2})}^{3/2}}=0.
\end{aligned} \tag{1.48} \label{disp_1.48}
$$

#### Exercise 1.9: Lagrange’s equations {#Exe_1-9}

Derive the Lagrange equations for the following systems, showing all of the intermediate steps as in the harmonic oscillator and orbital motion examples.

**a.** An ideal planar pendulum consists of a bob of mass *m* connected to a pivot by a massless rod of length *l* subject to uniform gravitational acceleration *g*. A Lagrangian is $L(t,\theta,\dot{\theta})=\frac{1}{2}ml^{2}\dot{\theta}^{2}+mgl\,\,\cos \theta$. The formal parameters of *L* are *t*, *θ*, and $\dot{\theta}$; *θ* measures the angle of the pendulum rod to a plumb line and $\dot{\theta}$ is the angular velocity of the rod.{{< sidenote label="endnote_54" >}}The symbol $\dot{\theta}$ is just a mnemonic symbol; the dot over the *θ* does not indicate differentiation. To define *L* we could have just as well have written: $L(a,b,c)=\frac{1}{2}ml^{2}c^{2}+mgl\cos b$. However, we use a dotted symbol to remind us that the argument matching a formal parameter, such as $\dot{\theta}$, is a rate of change of an angle, such as *θ*.{{< /sidenote >}}

**b.** A particle of mass *m* moves in a two-dimensional potential *V* (*x*, *y*) = (*x*$^{2}$ + *y*$^{2}$)/2 + *x*$^{2}$*y* − *y*$^{3}$/3, where *x* and *y* are rectangular coordinates of the particle. A Lagrangian is $L(t;x,y;v_{x},v_{y})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})-V(x,y)$.

**c.** A Lagrangian for a particle of mass *m* constrained to move on a sphere of radius *R* is $L(t;\theta,\varphi ;\alpha,\beta)=\frac{1}{2}mR^{2}(\alpha^{2}+{(\beta \,\sin \theta)}^{2})$. The angle *θ* is the colatitude of the particle and *φ* is the longitude; the rate of change of the colatitude is *α* and the rate of change of the longitude is *β*.

#### Exercise 1.10: Higher-derivative Lagrangians {#Exe_1-10}

Derive Lagrange’s equations for Lagrangians that depend on accelerations. In particular, show that the Lagrange equations for Lagrangians of the form *L*(*t, q,* $\dot{q}$, $\ddot{q}$) with $\ddot{q}$ terms are{{< sidenote label="endnote_55" >}}In traditional notation these equations read $\frac{d^{2}}{dt^{2}}\frac{\partial L}{\partial \ddot{q}}-\frac{d}{dt}\frac{\partial L}{\partial \dot{q}}+\frac{\partial L}{\partial q}=0.${{< /sidenote >}}

$$
D^{2}(\partial_{3}L\circ \Gamma [q])-D(\partial_{2}L\circ \Gamma [q])+\partial_{1}L\circ \Gamma [q])=0. \tag{1.49} \label{disp_1.49}
$$

In general, these equations, first derived by Poisson, will involve the fourth derivative of *q*. Note that the derivation is completely analogous to the derivation of the Lagrange equations without accelerations; it is just longer. What restrictions must we place on the variations so that the critical path satisfies a differential equation?

#### 1.5.2 Computing Lagrange’s Equations {#h3_1-5-2}

The procedure for computing Lagrange’s equations mirrors the functional expression ([1.12](/book/sicm/01-lagrangian-mechanics/#disp_1-12)), where the procedure `Gamma` implements Γ:{{< sidenote label="endnote_56" >}}The `Lagrange-equations` procedure uses the operations `(partial 1)` and `(partial 2)`, which implement the partial derivative operators with respect to the second and third argument positions (those with indices 1 and 2).{{< /sidenote >}}

```scheme
(define ((Lagrange-equations Lagrangian) q)
  (- (D (compose ((partial 2) Lagrangian) (Gamma q)))
       (compose ((partial 1) Lagrangian) (Gamma q))))
```

The argument of `Lagrange-equations` is a procedure that computes a Lagrangian. The `Lagrange-equations` procedure returns a procedure that when applied to a path `q` returns a procedure of one argument (time) that computes the left-hand side of the Lagrange equations ([1.12](/book/sicm/01-lagrangian-mechanics/#disp_1-12)). These residual values are zero if `q` is a path for which the Lagrangian action is stationary.

Observe that the `Lagrange-equations` procedure, like the Lagrange equations themselves, is valid for *any* generalized coordinate system. When we write programs to investigate particular systems, the procedures that implement the Lagrangian function and the path *q* will reflect the actual coordinates chosen to represent the system, but we use the same `Lagrange-equations` procedure in each case. This abstraction reflects the important fact that the method of derivation of Lagrange’s equations from a Lagrangian is always the same; it is independent of the number of degrees of freedom, the topology of the configuration space, and the coordinate system used to describe points in the configuration space.

### The free particle

Consider again the case of a free particle. The Lagrangian is implemented by the procedure `L-free-particle`. Rather than numerically integrating and minimizing the action, as we did in [section 1.4](/book/sicm/01-lagrangian-mechanics/#h1-5), we can check Lagrange’s equations for an arbitrary straight-line path *t* ↦ (*at* + *a*$_{0}$, *bt* + *b*$_{0}$, *ct* + *c*$_{0}$):

```scheme
(define (test-path t)
  (up (+ (* ’a t) ’a0)
       (+ (* ’b t) ’b0)
       (+ (* ’c t) ’c0)))
(((Lagrange-equations (L-free-particle ’m))
  test-path)
  ’t)
(down 0 0 0)
```

That the residuals are zero indicates that the test path satisfies the Lagrange equations.{{< sidenote label="endnote_57" >}}There is a Lagrange equation for every degree of freedom. The residuals of all the equations are zero if the path is realizable. The residuals are arranged in a `down` tuple because they result from derivatives of the Lagrangian with respect to argument slots that take `up` tuples. See the appendix on notation.{{< /sidenote >}}

We can also apply the `Lagrange-equations` procedure to an arbitrary function:{{< sidenote label="endnote_58" >}}Observe that the second derivative is indicated as the square of the derivative operator `(expt D 2)`. Arithmetic operations in Scmutils extend over operators as well as functions.{{< /sidenote >}}

```scheme
(show-expression
  (((Lagrange-equations (L-free-particle ’m))
    (literal-function ’x))
    ’t))
(*(((expt D 2) x) t) m)
```

$$
mD^{2}x(t)
$$

The result is an expression containing the arbitrary time *t* and mass *m*, so it is zero precisely when *D*$^{2}$*x* = 0, which is the expected equation for a free particle.

### The harmonic oscillator

Consider the harmonic oscillator again, with Lagrangian ([1.10](/book/sicm/01-lagrangian-mechanics/#disp_1-10)). We know that the motion of a harmonic oscillator is a sinusoid with a given amplitude, frequency, and phase:

$$
x(t)=a\,\,\cos (\omega t+\varphi). \tag{1.50} \label{disp_1.50}
$$

Suppose we have forgotten how the constants in the solution relate to the mass *m* and spring constant *k* of the oscillator. Let’s plug in the proposed solution and look at the residual:

```scheme
(define (proposed-solution t)
  (* ’A (cos (+ (* ’omega t) ’phi))))
(show-expression
  (((Lagrange-equations (L-harmonic ’m ’k))
    proposed-solution)
    ’t))
```

$$
\cos \,(\omega t+\varphi)\,A\,(k-m\omega^{2})
$$

The residual here shows that for nonzero amplitude, the only solutions allowed are ones where (*k* − *mω*$^{2}$) = 0 or $\omega =\sqrt{k/m}.$

#### Exercise 1.11: Kepler’s third law {#Exe_1-11}

A Lagrangian suitable for studying the relative motion of two particles, of masses *m*$_{1}$ and *m*$_{2}$, with potential energy *V*, is:

```scheme
(define ((L-central-polar m V) local)
  (let ((q (coordinate local))
          (qdot (velocity local)))
      (let ((r (ref q 0))     (phi (ref q 1))
            (rdot (ref qdot 0)) (phidot (ref qdot 1)))
        (- (* 1/2 m
              (+ (square rdot) (square (* r phidot))) )
        (V r)))))
```

The argument `m` is the *reduced mass* of the system

$$
m=\frac{m_{1}m_{2}}{m_{1}+m_{2}}. \tag{1.51} \label{disp_1.51}
$$

For gravity, the potential energy function is

```scheme
(define ((gravitational-energy G m1 m2) r)
  (- (/ (* G m1 m2) r)))
```

where `r` is the distance between the two particles.

Consider the simple situation of the particles in circular orbits around their common center of mass. Construct a circular orbit and plug it into the Lagrange equations. Show that the residual gives Kepler’s law:

$$
n^{2}a^{3}=G(m_{1}+m_{2}) \tag{1.52} \label{disp_1.52}
$$

where *n* is the angular frequency of the orbit and *a* is the distance between the particles.

#### Exercise 1.12: Lagrange’s Equations {#Exe_1-12}

Compute Lagrange’s equations for the Lagrangians in [exercise 1.9](/book/sicm/01-lagrangian-mechanics/#Exe_1-9) using the `Lagrange-equations` procedure. Additionally, use the computer to perform each of the steps in the `Lagrange-equations` procedure and show the intermediate results. Relate these steps to the ones you showed in the hand derivation of [exercise 1.9](/book/sicm/01-lagrangian-mechanics/#Exe_1-9).

#### Exercise 1.13: Higher-derivative Lagrangians {#Exe_1-13}

**a.** Write a procedure to compute the Lagrange equations for Lagrangians that depend upon acceleration, as in [exercise 1.10](/book/sicm/01-lagrangian-mechanics/#Exe_1-10). Note that `Gamma` can take an optional argument giving the length of the initial segment of the local tuple needed. The default length is 3, giving components of the local tuple up to and including the velocities.

**b.** Use your procedure to compute the Lagrange equations for the Lagrangian

$$
L(t,x,v,a)=-\frac{1}{2}mxa-\frac{1}{2}kx^{2}.
$$

Do you recognize the resulting equation of motion?

**c.** For more fun, write the general Lagrange equation procedure that takes a Lagrangian that depends on any number of derivatives, and the number of derivatives, to produce the required equations of motion.

## 1.6 How to Find Lagrangians {#h1-6a}

Lagrange’s equations are a system of second-order differential equations. In order to use them to compute the evolution of a mechanical system, we must find a suitable Lagrangian for the system. There is no general way to construct a Lagrangian for every system, but there is an important class of systems for which we can identify Lagrangians in a straightforward way in terms of kinetic and potential energy. The key idea is to construct a Lagrangian *L* such that Lagrange’s equations are Newton’s equations $\vec{F}=m\vec{a}$.

Suppose our system consists of *N* particles indexed by *α*, with mass *m$_{\alpha}$* and vector position $\vec{x}_{\alpha}(t)$. Suppose further that the forces acting on the particles can be written in terms of a gradient of a potential energy $\mathcal{V}$ that is a function of the positions of the particles and possibly time, but does not depend on the velocities. In other words, the force on particle *α* is $\vec{F}_{\alpha}=-\vec{\nabla}_{\vec{x}_{\alpha}}\,\mathcal{V}$, where $\vec{\nabla}_{\vec{x}_{\alpha}}\,\mathcal{V}$ is the gradient of $\mathcal{V}$ with respect to the position of the particle with index *α*. We can write Newton’s equations as

$$
D(m_{\alpha}\,D\vec{x}_{\alpha})(t)+\vec{\nabla}_{\vec{x}_{\alpha}}\,\mathcal{V}(t,\vec{x}_{0}(t),\ldots,\vec{x}_{N-1}(t))=0. \tag{1.53} \label{disp_1.53}
$$

Vectors can be represented as tuples of components of the vectors on a rectangular basis. So $\vec{x}_{1}(t)$ is represented as the tuple **x**$_{1}$(*t*). Let *V* be the potential energy function expressed in terms of components:

$$
V(t;x_{0}(t),\ldots,x_{N-1}(t))=\mathcal{V}(t,\vec{x}_{0}(t),\ldots,\vec{x}_{N-1}(t)). \tag{1.54} \label{disp_1.54}
$$

Newton’s equations are

$$
D(m_{\alpha}\,Dx_{\alpha})(t)+\partial_{1,\alpha}V(t;x_{0}(t),\ldots,x_{\alpha}(t),\ldots,x_{N-1}(t))=0, \tag{1.55} \label{disp_1.55}
$$

where ∂$_{1,\alpha}$*V* is the partial derivative of *V* with respect to the **x**$_{\alpha}$(*t*) argument slot.

To form the Lagrange equations we collect all the position components of all the particles into one tuple *x*(*t*), so *x*(*t*) = (**x**$_{0}$(*t*), …, **x**$_{N-1}$(*t*)). The Lagrange equations for the coordinate path *x* are

$$
D(\partial_{2}L\circ \Gamma [x])-\partial_{1}L\circ \Gamma [x]=0. \tag{1.56} \label{disp_1.56}
$$

Observe that Newton’s equations ([1.55](/book/sicm/01-lagrangian-mechanics/#disp_1-55)) are just the components of the Lagrange equations ([1.56](/book/sicm/01-lagrangian-mechanics/#disp_1-56)) if we choose *L* to have the properties

$$
\begin{aligned}
(\partial_{2}L\circ \Gamma [x])(t) & =[m_{0}Dx_{0}(t),\ldots,m_{N-1}Dx_{N-1}(t)] \\
(\partial_{1}L\circ \Gamma [x])(t) & =[-\partial_{1,0}V(t,x(t)),\ldots,-\partial_{1,N-1}V(t,x(t))];
\end{aligned} \tag{1.57} \label{disp_1.57}
$$

here *V* (*t*, *x*(*t*)) = *V* (*t*; **x**$_{0}$(*t*), …, **x**$_{N-1}$(*t*)) and ∂$_{1,\alpha}$*V* (*t*, *x*(*t*)) is the tuple of the components of the derivative of *V* with respect to the coordinates of the particle with index *α*, evaluated at time *t* and coordinates *x*(*t*). These conditions are satisfied if for every **x**$_{\alpha}$ and **v**$_{\alpha}$

$$
\begin{aligned}
& \partial_{2}L(t;x_{0},\ldots,x_{N-1};v_{0},\ldots,v_{N-1}) \\
& \,\,\,\,\,\,\,\,\,\,=[m_{0}v_{0},\ldots,m_{N-1}v_{N-1}]
\end{aligned} \tag{1.58} \label{disp_1.58}
$$

and

$$
\begin{aligned}
& \partial_{1}L(t;x_{0},\ldots,x_{N-1};v_{0},\ldots,v_{N-1}) \\
& \,=[-\partial_{1,0}V(t,x),\ldots,-\partial_{1,N-1}V(t,x)],
\end{aligned} \tag{1.59} \label{disp_1.59}
$$

where *x* = (**x**$_{0}$, …, **x**$_{N-1}$). One choice for *L* that has the required properties ([1.58](/book/sicm/01-lagrangian-mechanics/#disp_1-58)–[1.59](/book/sicm/01-lagrangian-mechanics/#disp_1-59)) is

$$
L(t,x,v)=\frac{1}{2}\sum_{\alpha}m_{\alpha}v_{\alpha}^{2}-V(t,x), \tag{1.60} \label{disp_1.60}
$$

where $v_{\alpha}^{2}$ is the sum of the squares of the components of **v**$_{\alpha}$.{{< sidenote label="endnote_59" >}}Remember that *x* and *v* are just formal parameters of the Lagrangian. This *x* is not the path *x* used earlier in the derivation, though it could be the value of that path at a particular time.{{< /sidenote >}}

The first term is the kinetic energy, conventionally denoted *T*. So this choice for the Lagrangian is *L*(*t*, *x*, *v*) = *T* (*t*, *x*, *v*)−*V* (*t*, *x*), the difference of the kinetic and potential energy. We will often extend the arguments of the potential energy function to include the velocities so that we can write *L* = *T* − *V*.{{< sidenote label="endnote_60" >}}We can always give a function extra arguments that are not used so that it can be algebraically combined with other functions of the same shape.{{< /sidenote >}}

### Hamilton’s principle

Given a system of point particles for which we can identify the force as the (negative) derivative of a potential energy *V* that is independent of velocity, we have shown that the system evolves along a path that satisfies Lagrange’s equations with *L* = *T* − *V*. Having identified a Lagrangian for this class of systems, we can restate the principle of stationary action in terms of energies. This statement is known as *Hamilton’s principle*: A point-particle system for which the force is derived from a velocity-independent potential energy evolves along a path *q* for which the action

$$
S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}L\circ \Gamma [q]
$$

is stationary with respect to variations of the path *q* that leave the endpoints fixed, where *L* = *T* − *V* is the difference between kinetic and potential energy.{{< sidenote label="endnote_61" >}}William Rowan Hamilton formulated the fundamental variational principle for time-independent systems in 1834–1835. Jacobi gave this principle the name “Hamilton’s principle.” For systems subject to generic, nonstationary constraints Hamilton’s principle was investigated in 1848 by Ostrogradsky, and in the Russian literature Hamilton’s principle is often called the Hamilton–Ostrogradsky principle. Hamilton (1805–1865) was a brilliant mathematician. His early work on geometric optics (based on Fermat’s principle) was so impressive that he was elected to the post of Professor of Astronomy at Trinity College and Royal Astronomer of Ireland while he was still an undergraduate. He produced two monumental works of mathematics. His discovery of quaternions revitalized abstract algebra and sparked the development of vector techniques in physics. His 1835 memoir “On a General Method in Dynamics” put variational mechanics on a firm footing, finally giving substance to Maupertuis’s vaguely stated Principle of Least Action of 100 years before. Hamilton also wrote poetry and carried on an extensive correspondence with Wordsworth, who advised him to put his energy into writing mathematics rather than poetry. In addition to the formulation of the fundamental variational principle, Hamilton also emphasized the analogy between geometric optics and mechanics, and stressed the importance of the momentum variables (which were earlier introduced by Lagrange and Cauchy), leading to the “canonical” form of mechanics discussed in chapter 3.{{< /sidenote >}}

It might seem that we have reduced Lagrange’s equations to nothing more than $\vec{F}=m\vec{a}$, and indeed, the principle is motivated by comparing the two equations for this special class of systems. However, the Lagrangian formulation of the equations of motion has an important advantage over $\vec{F}=m\vec{a}$. Our derivation used the rectangular components **x**$_{\alpha}$ of the positions of the constituent particles for the generalized coordinates, but if the system’s path satisfies Lagrange’s equations in some particular coordinate system, it must satisfy the equations in *any* coordinate system. Thus we see that *L* = *T* − *V* is suitable as a Lagrangian with *any* set of generalized coordinates. The equations of variational mechanics are derived the same way in any configuration space and any coordinate system. In contrast, the Newtonian formulation is based on elementary geometry: In order for $D^{2}\vec{x}(t)$ to be meaningful as an acceleration, $\vec{x}(t)$ must be a vector in physical space. Lagrange’s equations have no such restriction on the meaning of the coordinate *q*. The generalized coordinates can be any parameters that conveniently describe the configurations of the system.

### Constant acceleration

Consider a particle of mass *m* in a uniform gravitational field with acceleration *g*. The potential energy is *mgh* where *h* is the height of the particle. The kinetic energy is just $\frac{1}{2}mv^{2}$. A Lagrangian for the system is the difference of the kinetic and potential energies. In rectangular coordinates, with *y* measuring the vertical position and *x* measuring the horizontal position, the Lagrangian is $L(t;x,y;v_{x},v_{y})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})-mgy$. We have{{< sidenote label="endnote_62" >}}When applied to a tuple, `square` means the sum of the squares of the components of the tuple.{{< /sidenote >}}

```scheme
(define ((L-uniform-acceleration m g) local)
  (let ((q (coordinate local))
        (v (velocity local)))
    (let ((y (ref q 1)))
      (- (* 1/2 m (square v)) (* m g y)))))
(show-expression
  (((Lagrange-equations
    (L-uniform-acceleration ’m ’g))
    (up (literal-function ’x)
       (literal-function ’y)))
  ’t))
```

$$
\left[ \begin{matrix}
mD^{2}x\,(t) \\
gm+mD^{2}y\,(t)
\end{matrix} \right]
$$

This equation describes unaccelerated motion in the horizontal direction (*mD*$^{2}$*x*(*t*) = 0) and constant acceleration in the vertical direction (*mD*$^{2}$*y*(*t*) = −*gm*).

### Central force field

Consider planar motion of a particle of mass *m* in a central force field, with an arbitrary potential energy *U*(*r*) depending only upon the distance *r* to the center of attraction. We will derive the Lagrange equations for this system in both rectangular coordinates and polar coordinates.

In rectangular coordinates (*x*, *y*), with origin at the center of attraction, the potential energy is $V(t;x,y)=U(\sqrt{x^{2}+y^{2}})$ and the kinetic energy is $T(t;x,y;v_{x},v_{y})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})$. A Lagrangian for the system is *L* = *T* − *V*:

$$
L(t;x,y;v_{x},v_{y})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})-U(\sqrt{x^{2}+y^{2}}). \tag{1.61} \label{disp_1.61}
$$

As a procedure:

```scheme
(define ((L-central-rectangular m U) local)
  (let ((q (coordinate local))
        (v (velocity local)))
      (- (* 1/2 m (square v))
        (U (sqrt (square q))))))
```

The Lagrange equations are

```scheme
(show-expression
  (((Lagrange-equations
    (L-central-rectangular ’m (literal-function ’U)))
    (up (literal-function ’x)
        (literal-function ’y)))
  ’t))
```

$$
\left[ \begin{matrix}
mD^{2}x(t)+\frac{DU(\sqrt{{(y\,\,(t))}^{2}+{(x\,\,(t))}^{2}})\,x(t)}{\sqrt{{(y\,\,(t))}^{2}+{(x\,\,(t))}^{2}}} \\
mD^{2}y(t)+\frac{DU(\sqrt{{(x\,\,(t))}^{2}+{(y\,\,(t))}^{2}})\,y(t)}{\sqrt{{(x\,\,(t))}^{2}+{(y\,\,(t))}^{2}}}
\end{matrix} \right]
$$

We can rewrite these Lagrange equations as:

$$
mD^{2}x(t)=-\frac{x(t)}{r(t)}DU(r(t)) \tag{1.62} \label{disp_1.62}
$$

$$
mD^{2}y(t)=-\frac{y(t)}{r(t)}DU(r(t)), \tag{1.63} \label{disp_1.63}
$$

where $r(t)=\sqrt{{(x(t))}^{2}+{(y(t))}^{2}}$. We can interpret these as follows. The particle is subject to a radially directed force with magnitude −*DU*(*r*). Newton’s equations equate the force with the product of the mass and the acceleration. The two Lagrange equations are just the rectangular components of Newton’s equations.

We can describe the same system in polar coordinates. The relationship between rectangular coordinates (*x*, *y*) and polar coordinates (*r, φ*) is

$$
\begin{aligned}
& x=r\cos \varphi \\
& y=r\sin \varphi.
\end{aligned} \tag{1.64} \label{disp_1.64}
$$

The relationship of the generalized velocities is derived from the coordinate transformation. Consider a configuration path that is represented in both rectangular and polar coordinates. Let $\tilde{x}$ and $\tilde{y}$ be components of the rectangular coordinate path, and let $\tilde{r}$ and $\tilde{\varphi}$ be components of the corresponding polar coordinate path. The rectangular components at time *t* are $(\tilde{x}(t),\tilde{y}(t))$ and the polar coordinates at time *t* are $(\tilde{r}(t),\tilde{\varphi}(t))$. They are related by ([1.64](/book/sicm/01-lagrangian-mechanics/#disp_1-64)):

$$
\begin{aligned}
& \tilde{x}(t)=\tilde{r}(t)\cos \tilde{\varphi}(t) \\
& \tilde{y}(t)=\tilde{r}(t)\sin \tilde{\varphi}(t).
\end{aligned} \tag{1.65} \label{disp_1.65}
$$

The rectangular velocity at time *t* is $(D\tilde{x}(t),\,\,D\tilde{y}(t))$. Differentiating ([1.65](/book/sicm/01-lagrangian-mechanics/#disp_1-65)) gives the relationship among the velocities

$$
\begin{aligned}
D\tilde{x}(t) & =D\tilde{r}(t)\,\cos \,\tilde{\varphi}(t)-\tilde{r}(t)D\tilde{\varphi}(t)\,\sin \,\tilde{\varphi}(t) \\
D\tilde{y}(t) & =D\tilde{r}(t)\,\sin \,\tilde{\varphi}(t)+\tilde{r}(t)D\tilde{\varphi}(t)\,\cos \,\tilde{\varphi}(t).
\end{aligned} \tag{1.66} \label{disp_1.66}
$$

These relations are valid for any configuration path at any moment, so we can abstract them to relations among coordinate representations of an arbitrary velocity. Let *v$_{x}$* and *v$_{y}$* be the rectangular components of the velocity and $\dot{r}$ and $\dot{\varphi}$ be the rate of change of *r* and *φ*. Then

$$
\begin{aligned}
& v_{x}=\dot{r}\cos \varphi -r\dot{\varphi}\sin \varphi \\
& v_{y}=\dot{r}\sin \varphi +r\dot{\varphi}\cos \varphi.
\end{aligned} \tag{1.67} \label{disp_1.67}
$$

The kinetic energy is $\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})$:

$$
T(t;r,\varphi ;\dot{r},\dot{\varphi})=\frac{1}{2}m(\dot{r}^{2}+r^{2}\dot{\varphi}^{2}), \tag{1.68} \label{disp_1.68}
$$

and the Lagrangian is

$$
L(t;r,\varphi ;\dot{r},\dot{\varphi})=\frac{1}{2}m(\dot{r}^{2}+r^{2}\dot{\varphi}^{2})-U(r). \tag{1.69} \label{disp_1.69}
$$

We express this Lagrangian as follows:

```scheme
(define ((L-central-polar m U) local)
  (let ((q (coordinate local))
          (qdot (velocity local)))
      (let ((r (ref q 0)) (phi (ref q 1))
          (rdot (ref qdot 0)) (phidot (ref qdot 1)))
        (- (* 1/2 m
              (+ (square rdot)
                  (square (* r phidot))) )
            (U r)))))
```

Lagrange’s equations are

```scheme
(show-expression
  (((Lagrange-equations
      (L-central-polar ’m (literal-function ’U)))
    (up (literal-function ’r)
        (literal-function ’phi)))
    ’t))
```

$$
\left[ \begin{matrix}
mD^{2}r\,(t)-mr\,(t)\,{(D\varphi \,\,(t))}^{2}+DU\,(r\,(t)) \\
2mDr\,(t)\,r\,(t)\,D\varphi \,(t)+mD^{2}\varphi \,(t)\,{(r\,(t))}^{2}
\end{matrix} \right]
$$

We can interpret the first equation as saying that the product of the mass and the radial acceleration is the sum of the force due to the potential and the centrifugal force. The second equation can be interpreted as saying that the derivative of the angular momentum *mr*$^{2}$*Dφ* is zero, so angular momentum is conserved.

Note that we used the same `Lagrange-equations` procedure for the derivation in both coordinate systems. Coordinate representations of the Lagrangian are different for different coordinate systems, and the Lagrange equations in different coordinate systems look different. Yet the same method is used to derive the Lagrange equations in any coordinate system.

#### Exercise 1.14: Coordinate-independence of Lagrange equations {#Exe_1-14}

Check that the Lagrange equations for central force motion in polar coordinates and in rectangular coordinates are equivalent. Determine the relationship among the second derivatives by substituting paths into the transformation equations and computing derivatives, then substitute these relations into the equations of motion.

#### 1.6.1 Coordinate Transformations {#h3_1-6-1}

The motion of a system is independent of the coordinates we use to describe it. This coordinate-free nature of the motion is apparent in the action principle. The action depends only on the value of the Lagrangian along the path and not on the particular coordinates used in the representation of the Lagrangian. We can use this property to find a Lagrangian in one coordinate system in terms of a Lagrangian in another coordinate system.

Suppose we have a mechanical system whose motion is described by a Lagrangian *L* that depends on time, coordinates, and velocities. And suppose we have a coordinate transformation *F* such that *x* = *F* (*t*, *x*′). The Lagrangian *L* is expressed in terms of the unprimed coordinates. We want to find a Lagrangian *L*′ expressed in the primed coordinates that describes the same system. One way to do this is to require that the value of the Lagrangian along any configuration path be independent of the coordinate system. If *q* is a path in the unprimed coordinates and *q*′ is the corresponding path in primed coordinates, then the Lagrangians must satisfy:

$$
L'\circ \Gamma [q']=L\circ \Gamma [q]. \tag{1.70} \label{disp_1.70}
$$

We have seen that the transformation from rectangular to polar coordinates implies that the generalized velocities transform in a certain way. The velocity transformation can be deduced from the requirement that a path in polar coordinates and a corresponding path in rectangular coordinates are consistent with the coordinate transformation. In general, the requirement that paths in two different coordinate systems be consistent with the coordinate transformation can be used to deduce how all of the components of the local tuple transform. Given a coordinate transformation *F*, let *C* be the corresponding function that maps local tuples in the primed coordinate system to corresponding local tuples in the unprimed coordinate system:

$$
C\circ \Gamma [q']=\Gamma [q]. \tag{1.71} \label{disp_1.71}
$$

We will deduce the general form of *C* below.

Given such a local-tuple transformation *C*, a Lagrangian *L*′ that satisfies equation ([1.70](/book/sicm/01-lagrangian-mechanics/#disp_1-70)) is

$$
L'=L\circ C. \tag{1.72} \label{disp_1.72}
$$

We can see this by substituting for *L*′ in equation ([1.70](/book/sicm/01-lagrangian-mechanics/#disp_1-70)):

$$
L'\circ \Gamma [q']=L\circ C\circ \Gamma [q']=L\circ \Gamma [q]. \tag{1.73} \label{disp_1.73}
$$

To find the local-tuple transformation *C* given a coordinate transformation *F*, we deduce how each component of the local tuple transforms. The coordinate transformation specifies how the coordinate component of the local tuple transforms

$$
x=F(t,x'). \tag{1.74} \label{disp_1.74}
$$

The generalized-velocity component of the local-tuple transformation can be deduced as follows. Let *q* and *q*′ be the same configuration path expressed in the two coordinate systems. Substituting these paths into the coordinate transformation and computing the derivative, we find

$$
Dq(t)=\partial_{0}F(t,q'(t))+\partial_{1}F(t,q'(t))Dq'(t). \tag{1.75} \label{disp_1.75}
$$

Through any point there is always a path of any given velocity, so we may generalize and conclude that along corresponding coordinate paths the generalized velocities satisfy

$$
v=\partial_{0}F(t,x')+\partial_{1}F(t,x')v'. \tag{1.76} \label{disp_1.76}
$$

If needed, rules for higher-derivative components of the local tuple can be determined in a similar fashion. The local-tuple transformation that takes a local tuple in the primed system to a local tuple in the unprimed system is constructed from the component transformations:

$$
\begin{aligned}
(t,x,v,\ldots) & =C(t,x',v',\ldots) \\
 & =(t,F(t,x'),\,\,\partial_{0}F(t,x')+\partial_{1}F(t,x')v',\ldots).
\end{aligned} \tag{1.77} \label{disp_1.77}
$$

So if we take the Lagrangian *L*′ to be

$$
L'=L\circ C, \tag{1.78} \label{disp_1.78}
$$

then the action has a value that is independent of the coordinate system used to compute it. The configuration path of stationary action does not depend on which coordinate system is used to describe the path. The Lagrange equations derived from these Lagrangians will in general look very different from one another, but they must be equivalent.

#### Exercise 1.15: Equivalence {#Exe_1-15}

Show by direct calculation that the Lagrange equations for *L*′ are satisfied if the Lagrange equations for *L* are satisfied.

Given a coordinate transformation *F*, we can use ([1.77](/book/sicm/01-lagrangian-mechanics/#disp_1-77)) to find the function *C* that transforms local tuples. The procedure `F->C` implements this:{{< sidenote label="endnote_63" >}}As described in footnote [26](#endnote_26) above, the procedure `up` constructs a local tuple from an initial segment of time, coordinates, and velocities.{{< /sidenote >}}

```scheme
(define ((F->C F) local)
  (up (time local)
       (F local)
       (+ (((partial 0) F) local)
          (* (((partial 1) F) local)
             (velocity local)))))
```

As an illustration, consider the transformation from polar to rectangular coordinates, *x* = *r* cos *φ* and *y* = *r* sin *φ*, with the following implementation:

```scheme
(define (p->r local)
  (let ((polar-tuple (coordinate local)))
    (let ((r (ref polar-tuple 0))
          (phi (ref polar-tuple 1)))
        (let ((x (* r (cos phi)))
              (y (* r (sin phi))))
          (up x y)))))
```

In terms of the polar coordinates and the rates of change of the polar coordinates, the rates of change of the rectangular components are{{< sidenote label="endnote_64" >}}We hope you appreciate the T$_{E}$X magic here. Symbols with carets, underlines, the names of Greek letters, and those terminating in the characters “dot” are converted by `show-expression` to the corresponding T$_{E}$X expression.{{< /sidenote >}}

```scheme
(show-expression
  (velocity
    ((F->C p->r)
      (up ’t (up ’r ’phi) (up ’rdot ’phidot)))))
```

$$
\left( \begin{matrix}
-\dot{\varphi}r\sin \,(\varphi)+\dot{r}\cos \,(\varphi) \\
\dot{\varphi}r\cos \,(\varphi)+\dot{r}\sin \,(\varphi)
\end{matrix} \right)
$$

We can use `F->C` to find the Lagrangian for central force motion in polar coordinates from the Lagrangian in rectangular components, using equation ([1.72](/book/sicm/01-lagrangian-mechanics/#disp_1-72)):

```scheme
(define (L-central-polar m U)
  (compose (L-central-rectangular m U) (F->C p->r)))
(show-expression
  ((L-central-polar ’m (literal-function ’U))
    (up ’t (up ’r ’phi) (up ’rdot ’phidot))))
```

$$
\frac{1}{2}m\dot{\varphi}^{2}r^{2}+\frac{1}{2}m\dot{r}^{2}-U(r)
$$

The result is the same as Lagrangian ([1.69](/book/sicm/01-lagrangian-mechanics/#disp_1-69)).

#### Exercise 1.16: Central force motion {#Exe_1-16}

Find Lagrangians for central force motion in three dimensions in rectangular coordinates and in spherical coordinates. First, find the Lagrangians analytically, then check the results with the computer by generalizing the programs that we have presented.

### Coriolis and centrifugal forces

The equations of motion of a free particle in a rotating coordinate system have additional terms. Consider a free particle moving in two dimensions. A Lagrangian is:

```scheme
(define ((L-free-rectangular m) local)
  (let ((vx (ref (velocities local) 0))
          (vy (ref (velocities local) 1)))
      (* 1/2 m (+ (square vx) (square vy)))))
```

The rotation will be easy to describe in polar coordinates, so we transform to polar coordinates:

```scheme
(define (L-free-polar m)
  (compose (L-free-rectangular m) (F->C p->r)))
```

Now we can make a simple time-dependent transformation to rotating coordinates, with rate of rotation `Omega`:

```scheme
(define ((F Omega) local)
  (let ((t (time local))
         (r (ref (coordinates local) 0))
         (theta (ref (coordinates local) 1)))
      (up r (+ theta (* Omega t)))))
(define (L-rotating-polar m Omega)
  (compose (L-free-polar m) (F->C (F Omega))))
```

Now let’s transform back to rectangular coordinates:

```scheme
(define (L-rotating-rectangular m Omega)
  (compose (L-rotating-polar m Omega) (F->C r->p)))
```

The new Lagrangian, in the rotating rectangular coordinate system is:

```scheme
((L-rotating-rectangular ’m ’Omega)
  (up ’t (up ’x_r ’y_r) (up ’xdot_r ’ydot_r)))
(+ (* 1/2 (expt Omega 2) m (expt x_r 2))
    (* 1/2 (expt Omega 2) m (expt y_r 2))
    (* -1 Omega m xdot_r y_r)
    (* Omega m ydot_r x_r)
    (* 1/2 m (expt xdot_r 2))
    (* 1/2 m (expt ydot_r 2)))
```

Although the transformation of coordinates is time dependent the resulting Lagrangian is independent of time.

The Lagrange equations for the free particle in the rotating coordinate system have force terms involving the angular velocity Ω:

```scheme
(((Lagrange-equations (L-rotating-rectangular ’m ’Omega))
  (up (literal-function ’x r) (literal-function ’y r)))
 ’t)
(down
 (+ (* -1 (expt Omega 2) m (x_r t))
     (* -2 Omega m ((D y_r) t))
     (* m (((expt D 2) x_r) t)))
 (+ (* -1 (expt Omega 2) m (y_r t))
     (* 2 Omega m ((D x_r) t))
     (* m (((expt D 2) y_r) t))))
```

The terms that are proportional to Ω$^{2}$ are called *centrifugal force* terms, and the ones that are proportional to Ω are called *Coriolis* force terms. Note that the centrifugal force terms are radial, pointing away from the center of rotation. These additional force terms are derived from the corresponding terms in the Lagrangian. The terms in the Lagrangian that are proportional to Ω$^{2}$ can be thought of as the negation of a *centrifugal potential energy*.

Because this is a free particle the velocity in the original unrotated coordinates is constant. In rotating coordinates, the Coriolis terms describe an acceleration that is perpendicular to the velocity, causing the trajectory to curve.

#### 1.6.2 Systems with Rigid Constraints {#h3_1-6-2}

We have found that *L* = *T* − *V* is a suitable Lagrangian for a system of point particles subject to forces derived from a potential. Extended bodies can sometimes be conveniently idealized as a system of point particles connected by rigid constraints. We will find that *L* = *T* − *V*, expressed in irredundant coordinates, is also a suitable Lagrangian for modeling systems of point particles with rigid constraints. We will first illustrate the method and then provide a justification.

### Lagrangians for rigidly constrained systems

The system is presumed to be made of *N* point masses, indexed by *α*, in ordinary three-dimensional space. The first step is to choose a convenient set of irredundant generalized coordinates *q* and redescribe the system in terms of these. In terms of the generalized coordinates the rectangular coordinates of particle *α* are

$$
x_{\alpha}=f_{\alpha}(t,q). \tag{1.79} \label{disp_1.79}
$$

For irredundant coordinates *q* all the coordinate constraints are built into the functions *f$_{\alpha}$*. We deduce the relationship of the generalized velocities *v* to the velocities of the constituent particles **v**$_{\alpha}$ by inserting path functions into equation ([1.79](/book/sicm/01-lagrangian-mechanics/#disp_1-79)), differentiating, and abstracting to arbitrary velocities (see [section 1.6.1](/book/sicm/01-lagrangian-mechanics/#h3_1-6-1)). We find

$$
v_{\alpha}=\partial_{0}f_{\alpha}(t,q)+\partial_{1}f_{\alpha}(t,q)v. \tag{1.80} \label{disp_1.80}
$$

We use equations ([1.79](/book/sicm/01-lagrangian-mechanics/#disp_1-79)) and ([1.80](/book/sicm/01-lagrangian-mechanics/#disp_1-80)) to express the kinetic energy in terms of the generalized coordinates and velocities. Let $\tilde{T}$ be the kinetic energy as a function of the rectangular coordinates and velocities:

$$
\tilde{T}(t;x_{0},\ldots,x_{N-1};v_{0},\ldots,v_{N-1})=\sum_{\alpha}\frac{1}{2}m_{\alpha}v_{\alpha}^{2}, \tag{1.81} \label{disp_1.81}
$$

where $v_{\alpha}^{2}$ is the squared magnitude of **v**$_{\alpha}$. As a function of the generalized coordinate tuple *q* and the generalized velocity tuple *v*, the kinetic energy is

$$
\begin{aligned}
T(t,q,v) & =\tilde{T}(t,f(t,q),\partial_{0}f(t,q)+\partial_{1}f(t,q)v) \\
 & =\sum_{\alpha}\frac{1}{2}m_{\alpha}{(\partial_{0}f_{\alpha}(t,q)+\partial_{1}f_{\alpha}(t,q)v)}^{2}.
\end{aligned} \tag{1.82} \label{disp_1.82}
$$

Similarly, we use equation ([1.79](/book/sicm/01-lagrangian-mechanics/#disp_1-79)) to reexpress the potential energy in terms of the generalized coordinates. Let $\tilde{V}(t,x)$ be the potential energy at time *t* in the configuration specified by the tuple of rectangular coordinates *x*. Expressed in generalized coordinates the potential energy is

$$
V(t,q,v)=\tilde{V}(t,f(t,q)). \tag{1.83} \label{disp_1.83}
$$

We take the Lagrangian to be the difference of the kinetic energy and the potential energy: *L* = *T* − *V*.

### A pendulum driven at the pivot

Consider a pendulum (see [figure 1.2](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-2)) of length *l* and mass *m*, modeled as a point mass, supported by a pivot that is driven in the vertical direction by a given function of time *y$_{s}$*.

The dimension of the configuration space for this system is one; we choose *θ*, shown in [figure 1.2](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-2), as the generalized coordinate.

The position of the bob is given, in rectangular coordinates, by

$$
\begin{array}{lll}
x=l\sin \theta & \text{and} & y=y_{s}(t)-l\cos \theta.
\end{array} \tag{1.84} \label{disp_1.84}
$$

The velocities are

$$
\begin{array}{lll}
v_{x}=l\dot{\theta}\cos \theta & \text{and} & v_{y}=Dy_{s}(t)+l\dot{\theta}\sin \theta,
\end{array} \tag{1.85} \label{disp_1.85}
$$

{{< fig src="images/sicm/Art_P138.jpg" label="fig:Fig_1-2" alt="Figure 1.2 The pendulum is driven by vertical motion of the pivot. The pivot slides on the y -axis. Although the bob is drawn as a blob it is modeled as a point mass. The bob is acted on by the uniform acceleration g of gravity in the negat" short="The pendulum is driven by vertical motion of the pivot" >}}The pendulum is driven by vertical motion of the pivot. The pivot slides on the *y*-axis. Although the bob is drawn as a blob it is modeled as a point mass. The bob is acted on by the uniform acceleration *g* of gravity in the negative *ŷ* direction.{{< /fig >}}

obtained by differentiating along a path and abstracting to velocities at the moment.

The kinetic energy is $\tilde{T}(t;x,y;v_{x},v_{y})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})$. Expressed in generalized coordinates the kinetic energy is

$$
T(t,\theta,\dot{\theta})=\frac{1}{2}m(l^{2}\dot{\theta}^{2}+{(Dy_{s}(t))}^{2}+2lDy_{s}(t)\dot{\theta}\sin \theta). \tag{1.86} \label{disp_1.86}
$$

The potential energy is $\tilde{V}(t;x,y)=mgy$. Expressed in generalized coordinates the potential energy is

$$
V(t,\theta,\dot{\theta})=gm(y_{s}(t)-l\cos \theta). \tag{1.87} \label{disp_1.87}
$$

A Lagrangian is *L* = *T* − *V* :

$$
\begin{aligned}
L(t,\theta,\dot{\theta}) & =\frac{1}{2}m(l^{2}\dot{\theta}^{2}+{(Dy_{s}(t))}^{2}+2l\,Dy_{s}(t)\dot{\theta}\sin \theta) \\
 & \,-gm(y_{s}(t)-l\cos \theta).
\end{aligned} \tag{1.88} \label{disp_1.88}
$$

The Lagrangian is expressed as

```scheme
(define ((T-pend m l g ys) local)
  (let ((t (time local))
          (theta (coordinate local))
          (thetadot (velocity local)))
      (let ((vys (D ys)))
        (* 1/2 m
          (+ (square (* l thetadot))
              (square (vys t))
              (* 2 l (vys t) thetadot (sin theta)))))))
(define ((V-pend m l g ys) local)
  (let ((t (time local))
          (theta (coordinate local)))
      (* m g (- (ys t) (* l (cos theta))))))
(define L-pend (- T-pend V-pend))
```

Lagrange’s equation for this system is

```scheme
(show-expression
  (((Lagrange-equations
        (L-pend ’m ’l ’g (literal-function ’y_s)))
      (literal-function ’theta))
    ’t))
```

$$
D^{2}\theta \,(t)\,l^{2}m+D^{2}y_{s}\,(t)\,\,\sin \,(\theta (t))lm+\sin \,(\theta (t))\,glm
$$

#### Exercise 1.17: Bead on a helical wire {#Exe_1-17}

A bead of mass *m* is constrained to move on a frictionless helical wire. The helix is oriented so that its axis is horizontal. The diameter of the helix is *d* and its pitch (turns per unit length) is *h*. The system is in a uniform gravitational field with vertical acceleration *g*. Formulate a Lagrangian that describes the system and find the Lagrange equations of motion.

#### Exercise 1.18: Bead on a triaxial surface {#Exe_1-18}

A bead of mass *m* moves without friction on a triaxial ellipsoidal surface. In rectangular coordinates the surface satisfies

$$
\frac{x^{2}}{a^{2}}+\frac{y^{2}}{b^{2}}+\frac{z^{2}}{c^{2}}=1 \tag{1.89} \label{disp_1.89}
$$

for some constants *a*, *b*, and *c*. Identify suitable generalized coordinates, formulate a Lagrangian, and find Lagrange’s equations.

{{< fig src="images/sicm/Art_P146.jpg" label="fig:Fig_1-3" alt="Figure 1.3 A two-bar linkage is modeled by three point masses connected by rigid massless struts. This linkage is subject to a uniform vertical gravitational acceleration." short="A two-bar linkage is modeled by three point masses connected by rigid massless struts" >}}A two-bar linkage is modeled by three point masses connected by rigid massless struts. This linkage is subject to a uniform vertical gravitational acceleration.{{< /fig >}}

{{< fig src="images/sicm/Art_P147.jpg" label="fig:Fig_1-4" alt="Figure 1.4 This pendulum is pivoted on a point particle of mass m 1 that is allowed to slide on a horizontal rail. The pendulum bob is a point particle of mass m 2 that is acted on by the vertical force of gravity." short="This pendulum is pivoted on a point particle of mass m 1 that is allowed to slide on a horizont" >}}This pendulum is pivoted on a point particle of mass *m*$_{1}$ that is allowed to slide on a horizontal rail. The pendulum bob is a point particle of mass *m*$_{2}$ that is acted on by the vertical force of gravity.{{< /fig >}}

#### Exercise 1.19: Two-bar linkage {#Exe_1-19}

The two-bar linkage shown in [figure 1.3](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-3) is constrained to move in the plane. It is composed of three small massive bodies interconnected by two massless rigid rods in a uniform gravitational field with vertical acceleration *g*. The rods are pinned to the central body by a hinge that allows the linkage to fold. The system is arranged so that the hinge is completely free: the members can go through all configurations without collision. Formulate a Lagrangian that describes the system and find the Lagrange equations of motion. Use the computer to do this, because the equations are rather big.

#### Exercise 1.20: Sliding pendulum {#Exe_1-20}

Consider a pendulum of length *l* attached to a support that is free to move horizontally, as shown in [figure 1.4](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-4). Let the mass of the support be *m*$_{1}$ and the mass of the pendulum bob be *m*$_{2}$. Formulate a Lagrangian and derive Lagrange’s equations for this system.

### Why it works

In this section we show that *L* = *T* − *V* is in fact a suitable Lagrangian for rigidly constrained systems. We do this by requiring that the Lagrange equations be equivalent to the Newtonian vectorial dynamics with vector constraint forces.{{< sidenote label="endnote_65" >}}We will simply accept the Newtonian procedure for systems with rigid constraints and find Lagrangians that are equivalent. Of course, actual bodies are never truly rigid, so we may wonder what detailed approximations have to be made to treat them as if they were truly rigid. For instance, a more satisfying approach would be to replace the rigid distance constraints by very stiff springs. We could then immediately write the Lagrangian as *L* = *T* − *V*, and we should be able to *derive* the Newtonian procedure for systems with rigid constraints as an approximation. However, this is too complicated to do at this stage, so we accept the Newtonian idealization.{{< /sidenote >}}

We consider a system of particles. The particle with index *α* has mass *m$_{\alpha}$* and position $\vec{x}_{\alpha}(t)$ at time *t*. There may be a very large number of these particles, or just a few. Some of the positions may also be specified functions of time, such as the position of the pivot of a driven pendulum. There are rigid position constraints among some of the particles. We assume that all of these constraints are of the form

$$
(\vec{x}_{\alpha}(t)-\vec{x}_{\beta}(t))\cdot (\vec{x}_{\alpha}(t)-\vec{x}_{\beta}(t))=l_{\alpha \beta}^{2}; \tag{1.90} \label{disp_1.90}
$$

that is, the distance between particles *α* and *β* is *l$_{\alpha \beta}$*.

The Newtonian equation of motion for particle *α* says that the mass times the acceleration of particle *α* is equal to the sum of the potential forces and the constraint forces. The potential forces are derived as the negative gradient of the potential energy, and may depend on the positions of the other particles and the time. The constraint forces $\vec{F}_{\alpha \beta}$ are the vector constraint forces associated with the rigid constraint between particle *α* and particle *β*. So

$$
\begin{aligned}
& D(m_{\alpha}D\vec{x}_{\alpha})(t) \\
& \,=-\vec{\nabla}_{\vec{x}\alpha}\mathcal{V}(t,\vec{x}_{0}(t),\ldots,\vec{x}_{N-1}(t))+\sum_{\{\beta |\beta \leftrightarrow \alpha \}}\vec{F}_{\alpha \beta}(t),
\end{aligned} \tag{1.91} \label{disp_1.91}
$$

where in the summation *β* ranges over only those particle indices for which there are rigid constraints with the particle indexed by *α*; we use the notation *β* ↔ *α* for the relation that there is a rigid constraint between the indicated particles.

The force of constraint is directed along the line between the particles, so we may write

$$
\vec{F}_{\alpha \beta}(t)=F_{\alpha \beta}(t)\frac{\vec{x}_{\beta}(t)-\vec{x}_{\alpha}(t)}{l_{\alpha \beta}} \tag{1.92} \label{disp_1.92}
$$

where *F$_{\alpha \beta}$*(*t*) is the scalar magnitude of the tension in the constraint at time *t*. Note that $\vec{F}_{\alpha \beta}=-\vec{F}_{\beta \alpha}$. In general, the scalar constraint forces change as the system evolves.

Formally, we can reproduce Newton’s equations with the Lagrangian{{< sidenote label="endnote_66" >}}This Lagrangian is purely formal and does not represent a model of the constraint forces. In particular, note that the constraint terms do not add up to a potential energy with a minimum when the constraints are exactly satisfied. Rather, the constraint terms in the Lagrangian are zero when the constraint is satisfied, and can be either positive or negative depending on whether the distance between the particles is larger or smaller than the constraint distance.{{< /sidenote >}}

$$
\begin{aligned}
L(t;x,F;\dot{x},\dot{F})= & \sum_{\alpha}\frac{1}{2}m_{\alpha}\dot{x}_{\alpha}^{2}-V(t,x) \\
 & -\sum_{\{\alpha,\beta |\alpha <\beta,\alpha \leftrightarrow \beta \}}\frac{F_{\alpha \beta}}{2l_{\alpha \beta}}[{(x_{\beta}-x_{\alpha})}^{2}-l_{\alpha \beta}^{2}]
\end{aligned} \tag{1.93} \label{disp_1.93}
$$

where the constraint forces are being treated as additional generalized coordinates. Here *x* is a structure composed of all the rectangular components **x**$_{\alpha}$ of all the $\vec{x}_{\alpha},\dot{x}$ is a structure composed of all the rectangular components $\dot{x}_{\alpha}$ of all the velocity vectors $\vec{v}_{\alpha}$, and *F* is a structure composed of all the *F$_{\alpha \beta}$*. The velocity of *F* does not appear in the Lagrangian, and *F* itself appears only linearly. So the Lagrange equations associated with *F* are

$$
{(x_{\beta}(t)-x_{\alpha}(t))}^{2}-l_{\alpha \beta}^{2}=0 \tag{1.94} \label{disp_1.94}
$$

but this is just a restatement of the constraints. The Lagrange equations for the coordinates of the particles are Newton’s equations ([1.91](/book/sicm/01-lagrangian-mechanics/#disp_1-91))

$$
\begin{aligned}
D(mDx_{\alpha})(t) & =-\partial_{1,\alpha}V(t,x(t)) \\
 & \,\,\,\,\,\,\,\,+\sum_{\{\beta |\alpha \leftrightarrow \beta \}}F_{\alpha \beta}(t)\frac{x_{\beta}(t)-x_{\alpha}(t)}{l_{\alpha \beta}}.
\end{aligned} \tag{1.95} \label{disp_1.95}
$$

Now that we have a suitable Lagrangian, we can use the fact that Lagrangians can be reexpressed in any generalized coordinates to find a simpler Lagrangian. The strategy is to choose a new set of coordinates for which many of the coordinates are constants and the remaining coordinates are irredundant.

Let *q* be a tuple of generalized coordinates that specify the degrees of freedom of the system without redundancy. Let *c* be a tuple of other generalized coordinates that specify the distances between particles for which constraints are specified. The *c* coordinates will have constant values. The combination of *q* and *c* replaces the redundant rectangular coordinates *x*.{{< sidenote label="endnote_67" >}}Typically the number of components of *x* is equal to the sum of the number of components of *q* and *c*; adding a strut removes a degree of freedom and adds a distance constraint. However, there are singular cases in which the addition of single strut can remove more than a single degree of freedom. We do not consider the singular cases here.{{< /sidenote >}} In addition, we still have the *F* coordinates, which are the scalar constraint forces. Our new coordinates are the components of *q*, *c*, and *F*.

There exist functions *f$_{\alpha}$* that give the rectangular coordinates of the constituent particles in terms of *q* and *c*:

$$
x_{\alpha}=f_{\alpha}(t,q,c). \tag{1.96} \label{disp_1.96}
$$

To reexpress the Lagrangian in terms of *q*, *c*, and *F*, we need to find **v**$_{\alpha}$ in terms of the generalized velocities $\dot{q}$ and $\dot{c}$: we do this by differentiating *f$_{\alpha}$* along a path and abstracting to arbitrary velocities (see [section 1.6.1](/book/sicm/01-lagrangian-mechanics/#h3_1-6-1)):

$$
v_{\alpha}=\partial_{0}f_{\alpha}(t,q,c)+\partial_{1}f_{\alpha}(t,q,c)\,\,\dot{q}+\partial_{2}f_{\alpha}(t,q,c)\,\,\dot{c}. \tag{1.97} \label{disp_1.97}
$$

Substituting these into Lagrangian ([1.93](/book/sicm/01-lagrangian-mechanics/#disp_1-93)), and using

$$
c_{\alpha \beta}^{2}={(\mathbf{x}_{\beta}-\mathbf{x}_{\alpha})}^{2}, \tag{1.98} \label{disp_1.98}
$$

we find

$$
\begin{aligned}
& L'(t;q,c,F;\dot{q},\dot{c},\dot{F}) \\
& \,\,\,\,\,\,\,\,\,\,=\sum_{\alpha}\frac{1}{2}m_{\alpha}{(\partial_{0}f_{\alpha}(t,q,c)+\partial_{1}f_{\alpha}(t,q,c)\,\,\dot{q}+\partial_{2}f_{\alpha}(t,q,c)\,\,\dot{c})}^{2} \\
& \,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,\,-V(t,f(t,q,c))-\sum_{\{\alpha,\beta |\alpha <\beta,\alpha \leftrightarrow \beta \}}\frac{F_{\alpha \beta}}{2l_{\alpha \beta}}[c_{\alpha \beta}^{2}-l_{\alpha \beta}^{2}].
\end{aligned} \tag{1.99} \label{disp_1.99}
$$

The Lagrange equations are derived by the usual procedure. Rather than write out all the gory details, let’s think about how it will go.

The Lagrange equations associated with *F* just restate the constraints:

$$
0=c_{\alpha \beta}^{2}(t)-l_{\alpha \beta}^{2} \tag{1.100} \label{disp_1.100}
$$

and consequently we know that along a solution path, *c*(*t*) = *l* and *Dc*(*t*) = *D*$^{2}$*c*(*t*) = 0. We can use this result to simplify the Lagrange equations associated with *q* and *c*.

The Lagrange equations associated with *q* are the same as if they were derived from the Lagrangian{{< sidenote label="endnote_68" >}}Consider a function *g* of, say, three arguments, and let *g*$_{0}$ be a function of two arguments satisfying *g*$_{0}$(*x*, *y*) = *g*(*x*, *y*, 0). Then (∂$_{0}$*g*$_{0}$)(*x*, *y*) = (∂$_{0}$*g*)(*x*, *y*, 0). The substitution of a value in an argument commutes with the taking of the partial derivative with respect to a different argument. In deriving the Lagrange equations for *q* we can set *c* = *l* and $\dot{c}=0$ in the Lagrangian, but we cannot do this in deriving the Lagrange equations associated with *c*, because we have to take derivatives with respect to those arguments.{{< /sidenote >}}

$$
\begin{aligned}
L''(t,q,\dot{q}) & =\sum_{\alpha}\frac{1}{2}m_{\alpha}{(\partial_{0}f_{\alpha}(t,q,l)+\partial_{1}f_{\alpha}(t,q,l)\,\,\dot{q})}^{2} \\
 & \,\,\,-V(t,f(t,q,l)),
\end{aligned} \tag{1.101} \label{disp_1.101}
$$

but this is exactly *T* − *V* where *T* and *V* are computed from the generalized coordinates *q*, with fixed constraints. Notice that the constraint forces do not appear in the Lagrange equations for *q* because in the Lagrange equations they are multiplied by a term that is identically zero on the solution paths. So the Lagrange equations for *T* − *V* with irredundant generalized coordinates *q* and fixed constraints are equivalent to Newton’s equations with vector constraint forces.

The Lagrange equations for *c* can be used to find the constraint forces. The Lagrange equations are a big mess so we will not show them explicitly, but in general they are equations in *D*$^{2}$*c*, *Dc*, and *c* that will depend upon *q*, *Dq*, and *F*. The dependence on *F* is linear, so we can solve for *F* in terms of the solution path *q* and *Dq*, with *c* = *l* and *Dc* = *D*$^{2}$*c* = 0.

If we are not interested in the constraint forces, we can abandon the full Lagrangian ([1.99](/book/sicm/01-lagrangian-mechanics/#disp_1-99)) in favor of Lagrangian ([1.101](/book/sicm/01-lagrangian-mechanics/#disp_1-101)), which is equivalent as far as the evolution of the generalized coordinates *q* is concerned.

{{< fig src="images/sicm/Art_P166.jpg" label="fig:Fig_1-5" alt="Figure 1.5 A rigid rod of length l constrains two massive particles in a plane." short="A rigid rod of length l constrains two massive particles in a plane" >}}A rigid rod of length *l* constrains two massive particles in a plane.{{< /fig >}}

The same derivation goes through even if the lengths *l$_{\alpha \beta}$* specified in the interparticle distance constraints are a function of time. It can also be generalized to allow distance constraints to time-dependent positions, by making some of the positions of particles $\vec{x}_{\beta}$ be specified functions of time.

#### Exercise 1.21: A dumbbell {#Exe_1-21}

In this exercise we will recapitulate the derivation of the Lagrangian for constrained systems for a particular simple system.

Consider two massive particles in the plane constrained by a massless rigid rod to remain a distance *l* apart, as in [figure 1.5](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-5). There are apparently four degrees of freedom for two massive particles in the plane, but the rigid rod reduces this number to three.

We can uniquely specify the configuration with the redundant coordinates of the particles, say *x*$_{0}$(*t*), *y*$_{0}$(*t*) and *x*$_{1}$(*t*), *y*$_{1}$(*t*). The constraint (*x*$_{1}$(*t*) − *x*$_{0}$(*t*))$^{2}$ + (*y*$_{1}$(*t*) − *y*$_{0}$(*t*))$^{2}$ = *l*$^{2}$ eliminates one degree of freedom.

**a.** Write Newton’s equations for the balance of forces for the four rectangular coordinates of the two particles, given that the scalar tension in the rod is *F*.

**b.** Write the formal Lagrangian

$$
L(t;x_{0},y_{0},x_{1},y_{1},F;\dot{x}_{0},\dot{y}_{0},\dot{x}_{1},\dot{y}_{1},\dot{F})
$$

such that Lagrange’s equations will yield the Newton’s equations you derived in part **a**.

**c.** Make a change of coordinates to a coordinate system with center of mass coordinates *x*$_{CM}$, *y*$_{CM}$, angle *θ*, distance between the particles *c*, and tension force *F*. Write the Lagrangian in these coordinates, and write the Lagrange equations.

**d.** You may deduce from one of these equations that *c*(*t*) = *l*. From this fact we get that *Dc* = 0 and *D*$^{2}$*c* = 0. Substitute these into the Lagrange equations you just computed to get the equation of motion for *x*$_{CM}$, *y*$_{CM}$, *θ*.

**e.** Make a Lagrangian (= *T* − *V*) for the system described with the irredundant generalized coordinates *x*$_{CM}$, *y*$_{CM}$, *θ* and compute the Lagrange equations from this Lagrangian. They should be the same equations as you derived for the same coordinates in part **d**.

#### Exercise 1.22: Driven pendulum {#Exe_1-22}

Show that the Lagrangian ([1.93](/book/sicm/01-lagrangian-mechanics/#disp_1-93)) can be used to describe the driven pendulum ([section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2)), where the position of the pivot is a specified function of time: Derive the equations of motion using the Newtonian constraint force prescription, and show that they are the same as the Lagrange equations. Be sure to examine the equations for the constraint forces as well as the position of the pendulum bob.

#### Exercise 1.23: Fill in the details {#Exe_1-23}

Show that the Lagrange equations for Lagrangian ([1.101](/book/sicm/01-lagrangian-mechanics/#disp_1-101)) are the same as the Lagrange equations for Lagrangian ([1.99](/book/sicm/01-lagrangian-mechanics/#disp_1-99)) with the substitution *c*(*t*) = *l*, *Dc*(*t*) = *D*$^{2}$*c*(*t*) = 0.

#### Exercise 1.24: Constraint forces {#Exe_1-24}

Find the tension in an undriven planar pendulum.

#### 1.6.3 Constraints as Coordinate Transformations {#h3_1-6-3}

The derivation of a Lagrangian for a constrained system involves steps that are analogous to those in the derivation of a coordinate transformation.

We can make a Lagrangian for the unconstrained system of particles in rectangular coordinates. In general there will be more coordinates than real degrees of freedom; the constraints will eliminate the redundancy. We then choose a convenient set of irredundant generalized coordinates that incorporate the constraints to describe our system. We express the redundant rectangular coordinates and velocities in terms of the irredundant generalized coordinates and generalized velocities, and we use these transformations to reexpress the Lagrangian in the generalized coordinates.

To carry out a coordinate transformation we specify how the configuration of a system expressed in one set of generalized coordinates can be reexpressed in terms of another set of generalized coordinates. We then determine the transformation of generalized velocities implied by the transformation of generalized coordinates. A Lagrangian that is expressed in terms of one of the sets of generalized coordinates can then be reexpressed in terms of the other set of generalized coordinates.

These are really two applications of the same process, so we can make Lagrangians for constrained systems by composing a Lagrangian for unconstrained particles with a coordinate transformation that incorporates the constraint. Our deduction that *L* = *T* − *V* is a suitable Lagrangian for a constrained systems was in fact based on a coordinate transformation from a set of coordinates subject to constraints to a set of irredundant coordinates plus constraint coordinates that are constant.

Let **x**$_{\alpha}$ be the tuple of rectangular components of the constituent particle with index *α*, and let **v**$_{\alpha}$ be its velocity. The Lagrangian

$$
\begin{aligned}
& L_{f}(t;x_{0},\ldots,x_{N-1};v_{0},\ldots,v_{N-1}) \\
& \,\,\,\,\,\,\,=\sum_{\alpha}\frac{1}{2}m_{\alpha}v_{\alpha}^{2}-V(t;x_{0},\ldots,x_{N-1};v_{0},\ldots,v_{N-1})
\end{aligned} \tag{1.102} \label{disp_1.102}
$$

is the difference of kinetic and potential energies of the constituent particles. This is a suitable Lagrangian for a set of unconstrained free particles with potential energy *V*.

Let *q* be a tuple of irredundant generalized coordinates and *v* be the corresponding generalized velocity tuple. The coordinates *q* are related to **x**$_{\alpha}$, the coordinates of the constituent particles, by **x**$_{\alpha}$ = *f$_{\alpha}$*(*t*, *q*), as before. The constraints among the constituent particles are taken into account in the definition of the *f$_{\alpha}$*. Here we view this as a coordinate transformation. What is unusual about this as a coordinate transformation is that the dimension of *x* is not the same as the dimension of *q*. From this coordinate transformation we can find the local-tuple transformation function (see [section 1.6.1](/book/sicm/01-lagrangian-mechanics/#h3_1-6-1))

$$
(t;x_{0},\ldots,x_{N-1};v_{0},\ldots,v_{N-1})=C(t,q,v). \tag{1.103} \label{disp_1.103}
$$

A Lagrangian for the constrained system can be obtained from the Lagrangian for the unconstrained system by composing it with the local-tuple transformation function from constrained coordinates to unconstrained coordinates:

$$
L=L_{f}\circ C. \tag{1.104} \label{disp_1.104}
$$

The constraints enter only in the transformation.

To illustrate this we will find a Lagrangian for the driven pendulum introduced in [section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2). As we saw on page 40, the *T* − *V* Lagrangian for a free particle of mass *m* in a vertical plane subject to a gravitational potential with acceleration *g* is

$$
L_{f}(t;x,y;v_{x},v_{y})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})-mgy, \tag{1.105} \label{disp_1.105}
$$

where *y* measures the height of the point mass. A program that computes this Lagrangian is

```scheme
(define ((L-uniform-acceleration m g) local)
  (let ((q (coordinate local))
          (v (velocity local)))
      (let ((y (ref q 1)))
        (- (* 1/2 m (square v)) (* m g y)))))
```

The coordinate transformation from generalized coordinate *θ* to rectangular coordinates is *x* = *l* sin *θ*, *y* = *y$_{s}$*(*t*) − *l* cos *θ*, where *l* is the length of the pendulum and *y$_{s}$* gives the height of the support as a function of time. It is interesting that the drive enters only through the specification of the constraints. A program implementing this coordinate transformation is

```scheme
(define ((dp-coordinates l y_s) local)
  (let ((t (time local))
          (theta (coordinate local)))
      (let ((x (* l (sin theta)))
            (y (- (y_s t) (* l (cos theta)))))
        (up x y))))
```

Using `F->C` we can deduce the local-tuple transformation and define the Lagrangian for the driven pendulum by composition:

```scheme
(define (L-pend m l g y_s)
  (compose (L-uniform-acceleration m g)
              (F->C (dp-coordinates l y_s))))
```

The Lagrangian is

```scheme
(show-expression
  ((L-pend ’m ’l ’g (literal-function ’y_s))
    (up ’t ’theta ’thetadot)))
```

$$
glm\,\cos \,(\theta)-gmy_{s}\,(t)+\frac{1}{2}l^{2}m\dot{\theta}^{2}+lm\dot{\theta}Dy_{s}\,(t)\sin (\theta)+\frac{1}{2}m{(Dy_{s}(t))}^{2}
$$

This is the same as the Lagrangian of equation ([1.88](/book/sicm/01-lagrangian-mechanics/#disp_1-88)) on page 51.

We have found a very interesting decomposition of the Lagrangian for constrained systems. One part consists of the difference of the kinetic and potential energy of the constituents. The other part describes the constraints that are specific to the configuration of a particular system.

#### Exercise 1.25: Foucault pendulum Lagrangian {#Exe_1-25}

A Foucault pendulum is a long-period pendulum of length *l* and mass *m* that is suspended at a height *l* above the surface of the Earth (radius *R*) at colatitude *ϕ*. If the pendulum is released, at rest, with nonzero displacement from the local vertical, it will oscillate in an apparent plane. However, the apparent plane of oscillation precesses as the Earth rotates. The Earth rotates with angular speed Ω.

One way to specify the position of the bob is to erect a Foucault pendulum at the North Pole and rotate it to a point on the surface of the Earth at the appropriate colatitude and a fixed longitude. Because the Earth is rotating this is a time-varying transformation. There are two parts of this transformation.

First, we relate the generalized coordinates *θ* and *λ* to the coordinates of the pendulum bob with the pendulum at the North pole. Let *θ* be the angle of the bob relative to the line through the center of the Earth and let *λ* be the precession angle. The rectangular coordinates of the bob for a pendulum at the North Pole are:

*x*$_{0}$ = *l* sin *θ* cos *λ*

*y*$_{0}$ = *l* sin *θ* sin *λ*

*z*$_{0}$ = (*R* + *l*) − *l* cos *θ*.

Next, we rotate the pendulum to its actual location at colatitude *ϕ*. We can choose the longitude to be zero, so the angular position of the support of the bob is rotated by Ω*t*. The transformation of coordinates is:{{< sidenote label="endnote_69" >}}*R$_{z}$*(*α*) yields a function that rotates its argument about the *ẑ* axis by the angle *α*, and *R$_{y}$* is similar.{{< /sidenote >}}

$$
(x,y,z)=R_{z}(\Omega t)R_{y}(\phi)(x_{0},y_{0},z_{0}).
$$

This second transformation can be implemented with the following code:

```scheme
((compose (Rz (* ’Omega ’t)) (Ry ’phi))
  (up ’x_0 ’y_0 ’z_0))
(up
  (+ (* x_0 (cos phi) (cos (* Omega t)))
      (* z_0 (sin phi) (cos (* Omega t)))
      (* -1 y_0 (sin (* Omega t))))
  (+ (* x_0 (cos phi) (sin (* Omega t)))
      (* z_0 (sin phi) (sin (* Omega t)))
      (* y_0 (cos (* Omega t))))
  (+ (* -1 x_0 (sin phi)) (* z_0 (cos phi))))
```

Construct a coordinate transformation `F` from these parts that you can use with `F->C` to compose with the free Lagrangian for a particle in a gravitational potential to make a Lagrangian for the Foucault pendulum. The Newtonian potential energy is −*GMm/r*, where *r* is the distance of the bob from the center of the Earth, and *M* is the mass of the Earth.

#### 1.6.4 The Lagrangian Is Not Unique {#h3_1-6-4}

Lagrangians are not in a one-to-one relationship with physical systems—many Lagrangians can be used to describe the same physical system. In this section we will demonstrate this by showing that the addition to the Lagrangian of a “total time derivative” of a function of the coordinates and time does not change the paths of stationary action or the equations of motion deduced from the action principle.

### Total time derivatives

Let’s first explain what we mean by a “total time derivative.” Let *F* be a function of time and coordinates. The function *F* on the path at time *t* is

$$
(F\circ \Gamma [q])(t)=F(t,q(t)). \tag{1.106} \label{disp_1.106}
$$

So, by the chain rule

$$
D(F\circ \Gamma [q])(t)=\partial_{0}F(t,q(t))+\partial_{1}F(t,q(t))Dq(t). \tag{1.107} \label{disp_1.107}
$$

More formally, the time derivative of *F* along a path *q* is

$$
D(F\circ \Gamma [q])=(DF\circ \Gamma [q])\,D\Gamma [q]. \tag{1.108} \label{disp_1.108}
$$

Because *F* depends only on time and coordinates, we have

$$
DF\circ \Gamma [q]=[\partial_{0}F\circ \Gamma [q],\partial_{1}F\circ \Gamma [q]]. \tag{1.109} \label{disp_1.109}
$$

So we need only the first two components of *D*Γ[*q*],

$$
(D\Gamma [q])(t)=(1,Dq(t),D^{2}q(t),\ldots), \tag{1.110} \label{disp_1.110}
$$

to form the product

$$
\begin{aligned}
D(F\circ \Gamma [q]) & =\partial_{0}F\circ \Gamma [q]+(\partial_{1}F\circ \Gamma [q])Dq \\
 & =(\partial_{0}F+(\partial_{1}F)\dot{Q})\circ \Gamma [q],
\end{aligned} \tag{1.111} \label{disp_1.111}
$$

where $\dot{Q}=I_{2}$ is a selector function:{{< sidenote label="endnote_70" >}}Components of a tuple structure, such as the value of Γ[*q*](*t*), can be selected with selector functions: *I$_{i}$* gets the element with index *i* from the tuple.{{< /sidenote >}} $c=\dot{Q}(a,b,c)$, so $Dq=\dot{Q}\circ \Gamma [q]$.

The function

$$
D_{t}F=\partial_{0}F+(\partial_{1}F)\dot{Q} \tag{1.112} \label{disp_1.112}
$$

is called the *total time derivative* of *F* ; it is a function of three arguments: the time, the generalized coordinates, and the generalized velocities.

In general, the total time derivative of a local-tuple function *F* is that function *D$_{t}$F* that when composed with a local-tuple path is the time derivative of the composition of the function *F* with the same local-tuple path:

$$
D_{t}F\circ \Gamma [q]=D(F\circ \Gamma [q]). \tag{1.113} \label{disp_1.113}
$$

The total time derivative *D$_{t}$F* is explicitly given by

$$
\begin{aligned}
D_{t}F(t,q,v,a,\ldots)= & \partial_{0}F(t,q,v,a,\ldots) \\
 & +\partial_{1}F(t,q,v,a,\ldots)v \\
 & +\partial_{2}F(t,q,v,a,\ldots)a+\cdots,
\end{aligned} \tag{1.114} \label{disp_1.114}
$$

where we take as many terms as needed to exhaust the arguments of *F*.

#### **Exercise 1.26: Properties of** *D$_{t}$* {#Exe_1-26}

The total time derivative *D$_{t}$F* is not the derivative of the function *F*. Nevertheless, the total time derivative shares many properties with the derivative. Demonstrate that *D$_{t}$* has the following properties for local-tuple functions *F* and *G*, number *c*, and a function *H* with domain containing the range of *G*.

**a.** *D$_{t}$*(*F* + *G*) = *D$_{t}$F* + *D$_{t}$G*

**b.** *D$_{t}$*(*cF*) = *cD$_{t}$F*

**c.** *D$_{t}$*(*FG*) = *FD$_{t}$G* + (*D$_{t}$F*)*G*

**d.** *D$_{t}$*(*H* ∘ *G*) = (*DH* ∘ *G*)*D$_{t}$G*

### Adding total time derivatives to Lagrangians

Consider two Lagrangians *L* and *L*′ that differ by the addition of a total time derivative of a function *F* that depends only on the time and the coordinates

$$
L'=L+D_{t}F. \tag{1.115} \label{disp_1.115}
$$

The corresponding action integral is

$$
\begin{aligned}
S'[q](t_{1},t_{2}) & =\int_{t_{1}}^{t_{2}}L'\circ \Gamma [q] \\
 & =\int_{t_{1}}^{t_{2}}(L+D_{t}F)\circ \Gamma [q] \\
 & =\int_{t_{1}}^{t_{2}}L\circ \Gamma [q]+\int_{t_{1}}^{t_{2}}D(F\circ \Gamma [q]) \\
 & =S[q](t_{1},t_{2})+(F\circ \Gamma [q])|_{t_{1}}^{t_{2}}.
\end{aligned} \tag{1.116} \label{disp_1.116}
$$

The variational principle states that the action integral along a realizable trajectory is stationary with respect to variations of the trajectory that leave the configuration at the endpoints fixed. The action integrals *S*[*q*](*t*$_{1}$, *t*$_{2}$) and *S*′[*q*](*t*$_{1}$, *t*$_{2}$) differ by a term

$$
(F\circ \Gamma [q])|_{t_{1}}^{t_{2}}=F(t_{2},q(t_{2}))-F(t_{1},q(t_{1})) \tag{1.117} \label{disp_1.117}
$$

that depends only on the coordinates and time at the endpoints and these are not allowed to vary. Thus, if *S*[*q*](*t*$_{1}$, *t*$_{2}$) is stationary for a path, then *S*′[*q*](*t*$_{1}$, *t*$_{2}$) will also be stationary. So either Lagrangian can be used to distinguish the realizable paths.

The addition of a total time derivative to a Lagrangian does not affect whether the action is stationary for a given path. So if we have two Lagrangians that differ by a total time derivative, the corresponding Lagrange equations are equivalent in that the same paths satisfy each. Moreover, the additional terms introduced into the action by the total time derivative appear only in the endpoint condition and thus do not affect the Lagrange equations derived from the variation of the action, so the Lagrange equations are the same. The Lagrange equations are not changed by the addition of a total time derivative to a Lagrangian.

#### Exercise 1.27: Lagrange equations for total time derivatives {#Exe_1-27}

Let *F* (*t*, *q*) be a function of *t* and *q* only, with total time derivative

$$
D_{t}F=\partial_{0}F+(\partial_{1}F)\dot{Q}. \tag{1.118} \label{disp_1.118}
$$

Show explicitly that the Lagrange equations for *D$_{t}$F* are identically zero, and thus that the addition of *D$_{t}$F* to a Lagrangian does not affect the Lagrange equations.

The driven pendulum provides a nice illustration of adding total time derivatives to Lagrangians. The equation of motion for the driven pendulum (see [section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2)),

$$
ml^{2}D^{2}\theta (t)+ml(g+D^{2}y_{s}(t))\,\sin \theta (t)=0, \tag{1.119} \label{disp_1.119}
$$

has an interesting and suggestive interpretation: it is the same as the equation of motion of an undriven pendulum, except that the acceleration of gravity *g* is augmented by the acceleration of the pivot *D*$^{2}$*y$_{s}$*. This intuitive interpretation was not apparent in the Lagrangian derived as the difference of the kinetic and potential energies in [section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2). However, we can write an alternate Lagrangian with the same equation of motion that is as easy to interpret as the equation of motion:

$$
L'(t,\theta,\dot{\theta})=\frac{1}{2}ml^{2}\dot{\theta}^{2}+ml(g+D^{2}y_{s}(t))\,\cos \theta. \tag{1.120} \label{disp_1.120}
$$

With this Lagrangian it is apparent that the effect of the accelerating pivot is to modify the acceleration of gravity. Note, however, that it is not the difference of the kinetic and potential energies. Let’s compare the two Lagrangians for the driven pendulum. The difference Δ*L* = *L* − *L*′ is

$$
\begin{aligned}
\Delta L(t,\theta,\dot{\theta})= & \frac{1}{2}m{(Dy_{s}(t))}^{2}+mlDy_{s}(t)\dot{\theta}\,\sin \theta \\
 & -gmy_{s}(t)-mlD^{2}y_{s}(t)\,\cos \theta.
\end{aligned} \tag{1.121} \label{disp_1.121}
$$

The two terms in Δ*L* that depend on neither *θ* nor $\dot{\theta}$ do not affect the equations of motion. The remaining two terms are the total time derivative of the function *F* (*t*, *θ*) = −*mlDy$_{s}$*(*t*) cos *θ*, which does not depend on $\dot{\theta}$. The addition of such terms to a Lagrangian does not affect the equations of motion.

### Properties of total time derivatives

If the local-tuple function *G*, with arguments (*t*, *q*, *v*), is the total time derivative of a function *F*, with arguments (*t*, *q*), then *G* must have certain properties.

From equation ([1.112](/book/sicm/01-lagrangian-mechanics/#disp_1-112)), we see that *G* must be linear in the generalized velocities

$$
G(t,q,v)=G_{0}(t,q,v)+G_{1}(t,q,v)\,v \tag{1.122} \label{disp_1.122}
$$

where neither *G*$_{1}$ nor *G*$_{0}$ depends on the generalized velocities: ∂$_{2}$*G*$_{1}$ = ∂$_{2}$*G*$_{0}$ = 0.

If *G* is the total time derivative of *F* then *G*$_{1}$ = ∂$_{1}$*F* and *G*$_{0}$ = ∂$_{0}$*F*, so

$$
\begin{aligned}
& \partial_{0}G_{1}=\partial_{0}\partial_{1}F \\
& \partial_{1}G_{0}=\partial_{1}\partial_{0}F.
\end{aligned} \tag{1.123} \label{disp_1.123}
$$

The partial derivative with respect to the time argument does not have structure, so ∂$_{0}$∂$_{1}$*F* = ∂$_{1}$∂$_{0}$*F*. So if *G* is the total time derivative of *F* then

$$
\partial_{0}G_{1}=\partial_{1}G_{0}. \tag{1.124} \label{disp_1.124}
$$

Furthermore, *G*$_{1}$ = ∂$_{1}$*F*, so

$$
\partial_{1}G_{1}=\partial_{1}\partial_{1}F. \tag{1.125} \label{disp_1.125}
$$

If there is more than one degree of freedom these partials are actually structures of partial derivatives with respect to each coordinate. The partial derivatives with respect to two different coordinates must be the same independent of the order of the differentiation. So ∂$_{1}$*G*$_{1}$ must be symmetric.

Note that we have not shown that these conditions are sufficient for determining that a function is a total time derivative, only that they are necessary.

#### Exercise 1.28: Identifying total time derivatives {#Exe_1-28}

For each of the following functions, either show that it is not a total time derivative or produce a function from which it can be derived.

**a.** *G*(*t*, *x*, *v*$_{x}$) = *mv$_{x}$*

**b.** *G*(*t*, *x*, *v$_{x}$*) = *mv$_{x}$* cos *t*

**c.** *G*(*t*, *x*, *v$_{x}$*) = *v$_{x}$* cos *t* − *x* sin *t*

**d.** *G*(*t*, *x*, *v$_{x}$*) = *v$_{x}$* cos *t* + *x* sin *t*

**e.** *G*(*t*; *x*, *y*; *v$_{x}$*, *v$_{y}$*) = 2(*xv$_{x}$* + *yv$_{y}$*) cos *t* − (*x*$^{2}$ + *y*$^{2}$) sin *t*

**f.** *G*(*t*; *x*, *y*; *v$_{x}$*, *v$_{y}$*) = 2(*xv$_{x}$* + *yv$_{y}$*) cos *t* − (*x*$^{2}$ + *y*$^{2}$) sin *t* + *y*$^{3}$*v$_{x}$* + *xv$_{y}$*

#### Exercise 1.29: Galilean invariance of kinetic energy {#Exe_1-29}

We have taken the kinetic energy of a set of particles indexed by *α* to be $\sum_{\alpha}\frac{1}{2}m_{\alpha}v_{\alpha}^{2}$. This form is Galilean invariant.

**a.** Start with a Lagrangian for free particles, which is only the sum of their kinetic energies:

$$
L(t,x,v)=\sum_{\alpha}\frac{1}{2}m_{\alpha}v_{\alpha}^{2}. \tag{1.126} \label{disp_1.126}
$$

Carry out a coordinate transformation from old to new coordinates that consists of a shift and a uniform translation

$$
x_{\alpha}=x_{\alpha}^{'}+\Delta x+\Delta vt. \tag{1.127} \label{disp_1.127}
$$

Derive the Lagrangian in new coordinates.

**b.** The new Lagrangian can be put in the form $\sum_{\alpha}\frac{1}{2}m_{\alpha}{(v_{\alpha}^{'})}^{2}$ plus some additional terms. Show that the additional terms are a total time derivative.

Thus the kinetic energy can be taken to be $\sum_{\alpha}\frac{1}{2}m_{\alpha}v_{\alpha}^{2}$ in any uniformly moving coordinate system.

## 1.7 Evolution of Dynamical State {#h1-6b}

Lagrange’s equations are ordinary differential equations that the path must satisfy. They can be used to test if a proposed path is a realizable path of the system. However, we can also use them to develop a path, starting with initial conditions.

The *state* of a system is defined to be the information that must be specified for the subsequent evolution to be determined. Remember our juggler: he or she must throw the pin in a certain way for it to execute the desired motion. The juggler has control of the initial position and orientation of the pin, and the initial velocity and spin of the pin. Our experience with juggling and similar systems suggests that the initial configuration and the rate of change of the configuration are sufficient to determine the subsequent motion. Other systems may require higher derivatives of the configuration.

For Lagrangians that are written in terms of a set of generalized coordinates and velocities we have shown that Lagrange’s equations are second-order ordinary differential equations. If the differential equations can be solved for the highest-order derivatives and if the differential equations satisfy the Lipschitz conditions,{{< sidenote label="endnote_71" >}}The Lipschitz condition is that the rate of change of the state is bounded by a constant in an open set around each state. See [[25](/book/sicm/references/#bib_25)] for a good treatment of the Lipschitz condition.{{< /sidenote >}} then there is a unique solution to the initial-value problem: given values of the solution and the lower derivatives of the solution at a particular moment, there is a unique solution function. Given irredundant coordinates the Lagrange equations satisfy these conditions.{{< sidenote label="endnote_72" >}}If the coordinates are redundant we cannot, in general, solve for the highest-order derivative. However, since we can transform to irredundant coordinates, since we can solve the initial-value problem in the irredundant coordinates, and since we can construct the redundant coordinates from the irredundant coordinates, we can in general solve the initial-value problem for redundant coordinates. The only hitch is that we cannot specify arbitrary initial conditions: the initial conditions must be consistent with the constraints.{{< /sidenote >}} Thus a trajectory is determined by the generalized coordinates and the generalized velocities at any time. This is the information required to specify the dynamical state.

A complete local description of a path consists of the path and all of its derivatives at a moment. The complete local description of a path can be reconstructed from an initial segment of the local tuple, given a prescription for computing higher-order derivatives of the path in terms of lower-order derivatives. The state of the system is specified by that initial segment of the local tuple from which the rest of the complete local description can be deduced. The complete local description gives us the path near that moment. Actually, all we need is a rule for computing the next higher derivative; we can get all the rest from this. Assume that the state of a system is given by the tuple (*t*, *q*, *v*). If we are given a prescription for computing the acceleration *a* = *A*(*t*, *q*, *v*), then

$$
D^{2}q=A\circ \Gamma [q], \tag{1.128} \label{disp_1.128}
$$

and we have as a consequence

$$
D^{3}q=D(A\circ \Gamma [q])=D_{t}A\circ \Gamma [q], \tag{1.129} \label{disp_1.129}
$$

and so on. So the higher-derivative components of the local tuple are given by functions $D_{t}A,\,\,\,D_{t}^{2}A,\ldots$. Each of these functions depends on lower-derivative components of the local tuple. All we need to deduce the path from the state is a function that gives the next-higher derivative component of the local description from the state. We use the Lagrange equations to find this function.

First, we expand the Lagrange equations

$$
\partial_{1}L\circ \Gamma [q]=D(\partial_{2}L\circ \Gamma [q])
$$

so that the second derivative appears explicitly:

$$
\begin{aligned}
& \partial_{1}L\circ \Gamma [q] \\
& \,\,\,\,\,\,\,\,\,=\partial_{0}\partial_{2}L\circ \Gamma [q]+(\partial_{1}\partial_{2}L\circ \Gamma [q])\,Dq+(\partial_{2}\partial_{2}L\circ \Gamma [q])\,D^{2}q.
\end{aligned}
$$

Solving this system for *D*$^{2}$*q*, one obtains the generalized acceleration along a solution path *q*:

$$
\begin{aligned}
& D^{2}q= \\
& \,\,\,\,\,\,\,\,\,{[\partial_{2}\partial_{2}L\circ \Gamma [q]]}^{-1}[\partial_{1}L\circ \Gamma [q]-(\partial_{1}\partial_{2}L\circ \Gamma [q])\,Dq-\partial_{0}\partial_{2}L\circ \Gamma [q]]
\end{aligned}
$$

where [∂$_{2}$∂$_{2}$*L* ∘ Γ] is a structure that can be represented by a symmetric square matrix, so we can compute its inverse.{{< sidenote label="endnote_73" >}}We may encounter singularities that make this matrix uninvertable, but in real systems these singularities are isolated and can be avoided by changing coordinates.{{< /sidenote >}} The function that gives the acceleration is

$$
A={(\partial_{2}\partial_{2}L)}^{-1}[\partial_{1}L-\partial_{0}\partial_{2}L-(\partial_{1}\partial_{2}L)\dot{Q}], \tag{1.130} \label{disp_1.130}
$$

where $\dot{Q}=I_{2}$ is the velocity component selector.

That initial segment of the local tuple that specifies the state is called the local state tuple, or, more simply, the state tuple.{{< sidenote label="endnote_74" >}}For Lagrangians that depend on time, coordinates, and velocities the state is specified by time, coordinates, and velocities. However, if a Lagrangian depends on the first four components of the local tuple (time, coordinates, velocities, and accelerations) the state of the system will be specified by the first five components of the local tuple.{{< /sidenote >}}

We can express the function that gives the acceleration as a function of the state tuple as the following procedure. It takes a procedure that computes the Lagrangian, and returns a procedure that takes a state tuple as its argument and returns the acceleration.{{< sidenote label="endnote_75" >}}The procedure `solve-linear-left` multiplies its second argument by the inverse of its first argument on the left. So, if *u* = *Mv* then *v* = *M*$^{-1}$*u*; `(solve-linear-left M u)` produces `v`.{{< /sidenote >}}

```scheme
(define (Lagrangian->acceleration L)
  (let ((P ((partial 2) L)) (F ((partial 1) L)))
    (solve-linear-left
      ((partial 2) P)
      (- F
          (+ ((partial 0) P)
              (* ((partial 1) P) velocity))))))
```

Once we have a way of computing the acceleration from the coordinates and the velocities, we can give a prescription for computing the derivative of the state as a function of the state. For the state (*t*, *q*(*t*), *Dq*(*t*)) at the moment *t* the derivative of the state is (1, *Dq*(*t*), *D*$^{2}$*q*(*t*)) = (1, *Dq*(*t*), *A*(*t*, *q*(*t*), *Dq*(*t*))). The procedure `Lagrangian->state-derivative` takes a Lagrangian and returns a procedure that takes a state and returns the derivative of the state:

```scheme
(define (Lagrangian->state-derivative L)
  (let ((acceleration (Lagrangian->acceleration L)))
    (lambda (state)
      (up 1
          (velocity state)
          (acceleration state)))))
```

We represent a state by an up tuple of the components of that initial segment of the local tuple that determine the state.

For example, the parametric state derivative for a harmonic oscillator is

```scheme
(define (harmonic-state-derivative m k)
  (Lagrangian->state-derivative (L-harmonic m k)))
((harmonic-state-derivative ’m ’k)
  (up ’t (up ’x ’y) (up ’v_x ’v_y)))
(up 1 (up v_x v_y) (up (/ (* -1 k x) m) (/ (* -1 k y) m)))
```

The Lagrange equations are a second-order system of differential equations that constrain realizable paths *q*. We can use the state derivative to express the Lagrange equations as a first-order system of differential equations that constrain realizable coordinate paths *q* and velocity paths *v*:

```scheme
(define ((Lagrange-equations-first-order L) q v)
  (let ((state-path (qv->state-path q v)))
    (- (D state-path)
        (compose (Lagrangian->state-derivative L)
                  state-path))))
(define ((qv->state-path q v) t)
  (up t (q t) (v t)))
```

For example, we can find the first-order form of the equations of motion of a two-dimensional harmonic oscillator:

```scheme
(show-expression
  (((Lagrange-equations-first-order (L-harmonic ’m ’k))
    (up (literal-function ’x)
        (literal-function ’y))
    (up (literal-function ’v_x)
        (literal-function ’v_y)))
  ’t))
```

$$
\left( \begin{matrix}
0 \\
\left( \begin{matrix}
Dx(t)-v_{x}(t) \\
Dy(t)-v_{y}(t)
\end{matrix} \right) \\
\left( \begin{matrix}
\frac{kx(t)}{m}+Dv_{x}(t) \\
\frac{ky(t)}{m}+Dv_{y}(t)
\end{matrix} \right)
\end{matrix} \right)
$$

{{< fig src="images/sicm/Art_P208.jpg" label="fig:Fig_1-6" alt="Figure 1.6 The input to the system derivative is the state. The function A gives the acceleration as a function of the components that determine the state. The output of the system derivative is the derivative of the state. The integrator t" short="The input to the system derivative is the state" >}}The input to the system derivative is the state. The function *A* gives the acceleration as a function of the components that determine the state. The output of the system derivative is the derivative of the state. The integrator takes the derivative of the state as its input and produces the integrated state, starting at the initial conditions. Notice how the second-order system is put into first-order form by the routing of the *Dq*(*t*) components in the system derivative.{{< /fig >}}

The zero in the first element of the structure of the Lagrange equations residuals is just the tautology that time advances uniformly: the time function is just the identity, so its derivative is one and the residual is zero. The equations in the second element constrain the velocity path to be the derivative of the coordinate path. The equations in the third element give the rate of change of the velocity in terms of the applied forces.

### Numerical integration

A set of first-order ordinary differential equations that give the state derivative in terms of the state can be integrated to find the state path that emanates from a given initial state. Numerical integrators find approximate solutions of such differential equations by a process illustrated in [figure 1.6](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-6). The state derivative produced by `Lagrangian->state-derivative` can be used by a package that numerically integrates systems of first-order ordinary differential equations.

The procedure `state-advancer` can be used to find the state of a system at a specified time, given an initial state, which includes the initial time, and a parametric state-derivative procedure.{{< sidenote label="endnote_76" >}}The Scmutils system provides a variety of numerical integration routines that can be accessed through this interface. These include quality-controlled Runge–Kutta and Bulirsch–Stoer. The default integration method is Bulirsch–Stoer.{{< /sidenote >}} For example, to advance the state of a two-dimensional harmonic oscillator we write{{< sidenote label="endnote_77" >}}The procedure `state-advancer` automatically compiles state-derivative procedures the first time they are encountered. The first time a new state derivative is used there is a delay while compilation occurs.{{< /sidenote >}}

```scheme
((state-advancer harmonic-state-derivative 2.0 1.0)
  (up 1.0 (up 1.0 2.0) (up 3.0 4.0))
  10.0
  1.0e-12)
(up 11.0
      (up 3.7127916645844437 5.420620823651583)
      (up 1.6148030925459782 1.8189103724750855))
```

The arguments to `state-advancer` are a parametric state derivative, `harmonic-state-derivative`, and the state-derivative parameters (mass `2` and spring constant `1`). A procedure is returned that takes an initial state, `(up 1 (up 1 2) (up 3 4))`; a time increment, `10`; and a relative error tolerance, `1.0e-12`. The output is an approximation to the state at the specified final time.

Consider the driven pendulum described in [section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2) with a periodic drive. We choose *y$_{s}$*(*t*) = *A* cos *ωt*.

```scheme
(define ((periodic-drive amplitude frequency phase) t)
  (* amplitude (cos (+ (* frequency t) phase))))
(define (L-periodically-driven-pendulum m l g A omega)
  (let ((ys (periodic-drive A omega 0)))
    (L-pend m l g ys)))
```

Lagrange’s equation for this system is

```scheme
(show-expression
  (((Lagrange-equations
      (L-periodically-driven-pendulum ’m ’l ’g ’A ’omega))
    (literal-function ’theta))
  ’t))
```

$$
D^{2}\theta (t)l^{2}m-\cos (\omega t)\,\sin \,(\theta (t))\,Alm\omega^{2}+\sin \,(\theta (t))\,glm
$$

The parametric state derivative for the periodically driven pendulum is

```scheme
(define (pend-state-derivative m l g A omega)
  (Lagrangian->state-derivative
    (L-periodically-driven-pendulum m l g A omega)))
(show-expression
  ((pend-state-derivative ’m ’l ’g ’A ’omega)
    (up ’t ’theta ’thetadot)))
```

$$
\left( \begin{matrix}
1 \\
\dot{\theta} \\
\frac{A\omega^{2}\cos \,(\omega t)\,\sin \,(\theta)}{l}-\frac{g\sin \,(\theta)}{l}
\end{matrix} \right)
$$

To examine the evolution of the driven pendulum we need a mechanism that evolves a system for some interval while monitoring aspects of the system as it evolves. The procedure `evolve` provides this service, using `state-advancer` repeatedly to advance the state to the required moments. The procedure `evolve` takes a parametric state derivative and its parameters and returns a procedure that evolves the system from a specified initial state to a number of other times, monitoring some aspect of the state at those times. To generate a plot of the angle versus time we make a monitor procedure that generates the plot as the evolution proceeds:{{< sidenote label="endnote_78" >}}The results are plotted in a plot window created by the procedure `frame` with arguments `xmin`, `xmax`, `ymin`, and `ymax` that specify the limits of the plotting area. Points are added to the plot with the procedure `plot-point` that takes a plot window and the abscissa and ordinate of the point to be plotted. The procedure `principal-value` is used to reduce an angle to a standard interval. The argument to `principal-value` is the point at which the circle is to be cut. Thus `(principal-value:pi)` is a procedure that reduces an angle *θ* to the interval −*π* ≤ *θ < *π*.*{{< /sidenote >}}

```scheme
(define ((monitor-theta win) state)
  (let ((theta ((principal-value :pi) (coordinate state))))
    (plot-point win (time state) theta)))
(define plot-win (frame 0.0 100.0 :-pi :pi))
((evolve pend-state-derivative
        1.0                   ;m=1kg
        1.0                   ;l=1m
        9.8                   ;g=9.8m/s^2
        0.1                   ;a=1/10 m
        (* 2.0 (sqrt 9.8)) )  ;omega
(up 0.0                       ;t_0=0
     1.0                      ;theta_0=1 radian
     0.0)                     ;thetadot_0=0 radians/s
(monitor-theta plot-win)
0.01                          ;step between plotted points
100.0                         ;final time
1.0e-13)                      ;local error tolerance
```

[Figure 1.7](#fig-fig_1-7) shows the angle *θ* versus time for a couple of orbits for the driven pendulum. The initial conditions for the two runs are the same except that in one the bob is given a tiny velocity equal to 10$^{-10}$m/s, about one atom width per second. The initial segments of the two orbits are indistinguishable. After about 75 seconds the two orbits diverge and become completely different. This extreme sensitivity to tiny changes in initial conditions is characteristic of what is called *chaotic behavior*. Later, we will investigate this example further, using other tools such as Lyapunov exponents, phase space, and Poincaré sections.

{{< fig src="images/sicm/Art_P211.jpg" label="fig:Fig_1-7" alt="Figure 1.7 Orbits of the driven pendulum. The angle θ is plotted against time. Because angles are periodic, this plot may be thought of as being wound around a cylinder. The upper plot shows the results of a simulation with initial conditio" short="Orbits of the driven pendulum" >}}Orbits of the driven pendulum. The angle *θ* is plotted against time. Because angles are periodic, this plot may be thought of as being wound around a cylinder. The upper plot shows the results of a simulation with initial conditions *θ* = 1 and $\dot{\theta}=0$. The orbit oscillates for a while, then circulates, then resumes oscillating. In the lower plot we show the result for a slightly different initial angular velocity, $\dot{\theta}={10}^{-10}$. The initial behavior is indistinguishable from the top figure, but the two trajectories become uncorrelated after the transition between oscillation and circulation. This extreme sensitivity to initial conditions is characteristic of systems with chaotic behavior.{{< /fig >}}

#### Exercise 1.30: Orbits in a central potential {#Exe_1-30}

A Lagrangian for planar motion of a particle of mass *m* in a central field with potential energy *V* (*r*) = −*βr$^{\alpha}$* is

$$
L(t;r,\theta ;\dot{r},\dot{\theta})=\frac{1}{2}m(\dot{r}^{2}+{(r\dot{\theta})}^{2})+V(r).
$$

**a.** Write a program to evolve the motion of a particle subject to this Lagrangian and display the orbit in the plane.

**b.** Evolve this system with *α* = +2 (harmonic oscillator). Observe that it describes an ellipse with its center at the origin, for a wide variety of initial conditions.

**c.** Evolve this system with *α* = −1 (Newtonian gravity). Observe that it describes an ellipse with a focus at the origin, for a wide variety of initial conditions.

**d.** Evolve this system with *α* = +1/4. Observe that it describes a trefoil with its center at the origin.

#### Exercise 1.31: Foucault pendulum evolution {#Exe_1-31}

If a Foucault pendulum is erected at the North Pole, it will precess exactly once in a day. If it is erected at the Equator it will not precess at all. It is widely reported that the precession rate is proportional to the cosine of the colatitude.

**a.** Evolve the Foucault pendulum, using the Lagrangian you constructed in [exercise 1.25](/book/sicm/01-lagrangian-mechanics/#Exe_1-25) on page 62. You should look at the precession angle *λ* as a function of time.

**b.** How does the rate of precession compare to the predicted rate? You should expect to see an error caused by the fact that the local vertical, as defined by a plumb bob, is not directed to the center of the Earth.

**c.** Let Δ*ϕ* be the angle between the local vertical and the direction to the center of the Earth. How does the precession rate compare to the predicted precession rate with the colatitude corrected to *ϕ* − Δ*ϕ*? Is this perfect?

## 1.8 Conserved Quantities {#h1-6c}

A function of the state of the system that is constant along a solution path is called a *conserved quantity* or a *constant of motion*.{{< sidenote label="endnote_79" >}}In older literature conserved quantities are sometimes called *first integrals*.{{< /sidenote >}} If *C* is a conserved quantity, then

$$
D(C\circ \Gamma [q])=D_{t}C\circ \Gamma [q]=0 \tag{1.131} \label{disp_1.131}
$$

for solution paths *q*. In this section, we will investigate systems with symmetry and find that symmetries are associated with conserved quantities. For instance, linear momentum is conserved in a system with translational symmetry, angular momentum is conserved if there is rotational symmetry, energy is conserved if the system does not depend on the origin of time. We first consider systems for which a coordinate system can be chosen that expresses the symmetry naturally, and later discuss systems for which no coordinate system can be chosen that simultaneously expresses all symmetries.

#### 1.8.1 Conserved Momenta {#h3_1-8-1}

If a Lagrangian *L*(*t*, *q*, *v*) does not depend on some particular coordinate *q$^{i}$*, then

$$
{(\partial_{1}L)}_{i}=0, \tag{1.132} \label{disp_1.132}
$$

and the corresponding *i*th component of the Lagrange equations is

$$
{(D(\partial_{2}L\circ \Gamma [q]))}_{i}=0. \tag{1.133} \label{disp_1.133}
$$

The derivative of a component is equal to the component of the derivative, so this is the same as

$$
D({(\partial_{2}L)}_{i}\circ \Gamma [q])=0, \tag{1.134} \label{disp_1.134}
$$

and we can see that

$$
\mathcal{P}_{i}={(\partial_{2}L)}_{i} \tag{1.135} \label{disp_1.135}
$$

is a conserved quantity. The function $\mathcal{P}$ is called the *momentum state function*. The value of the momentum state function is the *generalized momentum*. We refer to the *i*th component of the generalized momentum as the momentum *conjugate* to the *i*th coordinate.{{< sidenote label="endnote_80" >}}Observe that we indicate a component of the generalized momentum with a subscript, and a component of the generalized coordinates with a superscript. These conventions are consistent with those commonly used in tensor algebra, which is sometimes helpful in working out complex problems.{{< /sidenote >}} The momenta depend on the choice of Lagrangian used to describe the system.{{< sidenote label="endnote_81" >}}For example, we may construct equivalent Lagrangians that differ only by a total time derivative. The momentum state functions for these Lagrangians are different.{{< /sidenote >}} A generalized coordinate component that does not appear explicitly in the Lagrangian is called a *cyclic coordinate*. The generalized momentum component conjugate to any cyclic coordinate is a constant of the motion. Its value is constant along realizable paths; it may have different values on different paths. As we will see, momentum is an important quantity even when it is not conserved.

Given the coordinate path *q* and the Lagrangian *L*, the momentum path *p* is

$$
p=\partial_{2}L\circ \Gamma [q]=\mathcal{P}\circ \Gamma [q], \tag{1.136} \label{disp_1.136}
$$

with components

$$
p_{i}=\mathcal{P}_{i}\circ \Gamma [q]. \tag{1.137} \label{disp_1.137}
$$

The momentum path is well defined for any path *q*. If the path is realizable and the Lagrangian does not depend on *q$^{i}$*, then *p$_{i}$* is a constant function

$$
Dp_{i}=0. \tag{1.138} \label{disp_1.138}
$$

The constant value of *p$_{i}$* may be different for different trajectories.

### Examples of conserved momenta

The free-particle Lagrangian $L(t,x,v)=\frac{1}{2}mv^{2}$ is independent of *x*. So the momentum state function, $\mathcal{P}(t,q,v)=mv$, is conserved along realizable paths. The momentum path *p* for the coordinate path *q* is $p(t)=\mathcal{P}\circ \Gamma [q](t)=m\,Dq(t)$. For a realizable path *Dp*(*t*) = 0. For the free particle the usual linear momentum is conserved for realizable paths.

For a particle in a central force field ([section 1.6](/book/sicm/01-lagrangian-mechanics/#h1-6a)), the Lagrangian

$$
L(t;r,\varphi ;\dot{r},\dot{\varphi})=\frac{1}{2}m(\dot{r}^{2}+r^{2}\dot{\varphi}^{2})-V(r)
$$

depends on *r* but is independent of *φ*. The momentum state function is

$$
\mathcal{P}(t;r,\varphi ;\dot{r},\dot{\varphi})=[m\dot{r},mr^{2}\dot{\varphi}].
$$

It has two components. The first component, the “radial momentum,” is not conserved. The second component, the “angular momentum,” is conserved along any solution trajectory.

If the central-potential problem had been expressed in rectangular coordinates, then all of the coordinates would have appeared in the Lagrangian. In that case there would not be any obvious conserved quantities. Nevertheless, the motion of the system does not depend on the choice of coordinates, so the angular momentum is still conserved.

We see that there is great advantage in making a judicious choice for the coordinate system. If we can choose the coordinates so that a symmetry of the system is reflected in the Lagrangian by the absence of some coordinate component, then the existence of a corresponding conserved quantity will be evident.{{< sidenote label="endnote_82" >}}In general, conserved quantities in a physical system are associated with continuous symmetries, whether or not one can find a coordinate system in which the symmetry is apparent. This powerful notion was formalized and a theorem linking conservation laws with symmetries was proved by Noether early in the 20th century. See [section 1.8.5](/book/sicm/01-lagrangian-mechanics/#h3_1-8-5) on Noether’s theorem.{{< /sidenote >}}

#### 1.8.2 Energy Conservation {#h3_1-8-2}

Momenta are conserved by the motion if the Lagrangian does not depend on the corresponding coordinate. There is another constant of the motion, the energy, if the Lagrangian $L(t,q,\dot{q})$ does not depend explicitly on the time: ∂$_{0}$*L* = 0.

Consider the time derivative of the Lagrangian along a solution path *q*:

$$
D(L\circ \Gamma [q])=\partial_{0}L\circ \Gamma [q]+(\partial_{1}L\circ \Gamma [q])Dq+(\partial_{2}L\circ \Gamma [q])D^{2}q. \tag{1.139} \label{disp_1.139}
$$

Using Lagrange’s equations to rewrite the second term yields

$$
D(L\circ \Gamma [q])=(\partial_{0}L)\circ \Gamma [q]+D(\partial_{2}L\circ \Gamma [q])Dq+(\partial_{2}L\circ \Gamma [q])D^{2}q. \tag{1.140} \label{disp_1.140}
$$

Isolating ∂$_{0}$*L* and combining the other terms we get

$$
\begin{aligned}
(\partial_{0}L)\circ \Gamma [q] & =D(L\circ \Gamma [q])-D((\partial_{2}L\circ \Gamma [q])Dq) \\
 & =D(L\circ \Gamma [q])-D((\partial_{2}L\circ \Gamma [q])(\dot{Q}\circ \Gamma [q])) \\
 & =D((L-\mathcal{P}\dot{Q})\circ \Gamma [q]),
\end{aligned} \tag{1.141} \label{disp_1.141}
$$

where, as before, $\dot{Q}$ selects the velocity from the state. So we see that if ∂$_{0}$*L* = 0 then

$$
\mathcal{E}=\mathcal{P}\dot{Q}-L \tag{1.142} \label{disp_1.142}
$$

is conserved along realizable paths. The function *ℰ* is called the *energy state function*.{{< sidenote label="endnote_83" >}}The sign of the energy state function is a matter of convention.{{< /sidenote >}} The energy state function for a system depends on the choice of Lagrangian used to describe the system.{{< sidenote label="endnote_84" >}}We may construct equivalent Lagrangians that differ only by a total time derivative. The energy state functions for these Lagrangians are different.{{< /sidenote >}} Let *E* = *ℰ* ∘ Γ[*q*] denote the energy function on the path *q*. The energy function has a constant value along any realizable trajectory if the Lagrangian has no explicit time dependence; the energy *E* may have a different value for different trajectories. A system that has no explicit time dependence is called *autonomous*.

Given a Lagrangian procedure `L`, we may construct the energy function:

```scheme
(define (Lagrangian->energy L)
  (let ((P ((partial 2) L)))
    (- (* P velocity) L)))
```

### Energy in terms of kinetic and potential energies

In some cases the energy can be written as the sum of kinetic and potential energies. Suppose the system is composed of particles with rectangular coordinates **x**$_{\alpha}$, the movement of which may be subject to constraints, and that these rectangular coordinates are some functions of the generalized coordinates *q* and possibly time *t*: **x**$_{\alpha}$ = *f$_{\alpha}$*(*t*, *q*). We form the Lagrangian as *L* = *T* − *V* and compute the kinetic energy in terms of *q* by writing the rectangular velocities in terms of the generalized velocities:

$$
v_{\alpha}=\partial_{0}f_{\alpha}(t,q)+\partial_{1}f_{\alpha}(t,q)v. \tag{1.143} \label{disp_1.143}
$$

The kinetic energy is

$$
T(t,q,v)=\frac{1}{2}\sum_{\alpha}m_{\alpha}v_{\alpha}^{2}, \tag{1.144} \label{disp_1.144}
$$

where *v$_{\alpha}$* is the magnitude of **v**$_{\alpha}$.

If the *f*$_{\alpha}$ functions do not depend explicitly on time (∂$_{0}$*f$_{\alpha}$* = 0), then the rectangular velocities are homogeneous functions of the generalized velocities of degree 1, and *T* is a homogeneous function of the generalized velocities of degree 2, because it is formed by summing the square of homogeneous functions of degree 1. If *T* is a homogeneous function of degree 2 in the generalized velocities then

$$
\mathcal{P}\dot{Q}=(\partial_{2}T)\dot{Q}=2T, \tag{1.145} \label{disp_1.145}
$$

where the second equality follows from Euler’s theorem on homogeneous functions.{{< sidenote label="endnote_85" >}}A function *f* is homogenous of degree *n* if and only if *f*(*ax*) = *a$^{n}$f*(*x*). Euler’s theorem says that if *f* is a homogeneous function of degree *n*, then *Df*(*x*)*x* = *nf*(*x*). The proof is as follows: Let *g$_{x}$*(*a*) = *f*(*ax*). Then *Dg$_{x}$*(*a*) = *Df*(*ax*)*x*. But *g$_{x}$*(*a*) = *a$^{n}$f*(*x*) by the definition of homogeneity. Therefore *Dg$_{x}$*(*a*) = *na*$^{n-1}$*f*(*x*). Equating these, we find *Df*(*ax*)*x* = *na*$^{n-1}$*f*(*x*). Specializing to *a* = 1 we obtain *Df*(*x*)*x* = *nf*(*x*) as required.{{< /sidenote >}} The energy state function is

$$
\mathcal{E}=\mathcal{P}\dot{Q}-L=2T-T+V. \tag{1.146} \label{disp_1.146}
$$

So if *f$_{\alpha}$* is independent of time, the energy function can be rewritten

$$
\mathcal{E}=2T-T+V=T+V. \tag{1.147} \label{disp_1.147}
$$

Notice that if *V* depends on time the energy is still the sum of the kinetic energy and potential energy, but the energy is not conserved.

The energy state function is always well defined, whether or not it can be written in the form *T* + *V*, and whether or not it is conserved along realizable paths.

#### Exercise 1.32: Time-dependent constraints {#Exe_1-32}

An analogous result holds when the *f$_{\alpha}$* depend explicitly on time.

**a.** Show that in this case the kinetic energy contains terms that are linear in the generalized velocities.

**b.** By adding a total time derivative, show that the Lagrangian can be written in the form *L* = *A* − *B*, where *A* is a homogeneous quadratic form in the generalized velocities and *B* is independent of velocity.

**c.** Show, using Euler’s theorem, that the energy function is *ℰ* = *A*+*B*.

An example in which terms that were linear in the velocity were removed from the Lagrangian by adding a total time derivative has already been given: the driven pendulum.

#### Exercise 1.33: Falling off a log {#Exe_1-33}

A particle of mass *m* slides off a horizontal cylinder of radius *R* in a uniform gravitational field with acceleration *g*. If the particle starts close to the top of the cylinder with zero initial speed, with what angular velocity does it leave the cylinder? Use the method of incorporating constraint forces that we introduced in [section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2), together with conservation of energy.

#### 1.8.3 Central Forces in Three Dimensions {#h3_1-8-3}

One important physical system is the motion of a particle in a central field in three dimensions, with an arbitrary potential energy *V* (*r*) depending only on the radius. We will describe this system in spherical coordinates *r*, *θ*, and *φ*, where *θ* is the colatitude and *φ* is the longitude. The kinetic energy has three terms:

$$
T(t;r,\theta,\varphi ;\dot{r},\dot{\theta},\dot{\varphi})=\frac{1}{2}m(\dot{r}^{2}+r^{2}\dot{\theta}^{2}+r^{2}{(\sin \theta)}^{2}\dot{\varphi}^{2}).
$$

As a procedure:

```scheme
(define ((T3-spherical m) state)
  (let ((q (coordinate state))
          (qdot (velocity state)))
      (let ((r (ref q 0))
            (theta (ref q 1))
            (rdot (ref qdot 0))
            (thetadot (ref qdot 1))
            (phidot (ref qdot 2)))
        (* 1/2 m
          (+ (square rdot)
              (square (* r thetadot))
              (square (* r (sin theta) phidot)))))))
```

A Lagrangian is then formed by subtracting the potential energy:

```scheme
(define (L3-central m Vr)
  (define (Vs state)
      (let ((r (ref (coordinate state) 0)))
        (Vr r)))
  (- (T3-spherical m) Vs))
```

Let’s first look at the generalized forces (the derivatives of the Lagrangian with respect to the generalized coordinates). We compute these with a partial derivative with respect to the coordinate argument of the Lagrangian:

```scheme
(show-expression
  (((partial 1) (L3-central ’m (literal-function ’V)))
    (up ’t
          (up ’r ’theta ’phi)
          (up ’rdot ’thetadot ’phidot))))
```

$$
\left[ \begin{matrix}
m\dot{\varphi}^{2}r\,{(\sin \,(\theta))}^{2}+mr\dot{\theta}^{2}-DV\,(r) \\
m\dot{\varphi}^{2}r^{2}\cos \,(\theta)\,\sin \,(\theta) \\
0
\end{matrix} \right]
$$

The *φ* component of the force is zero because *φ* does not appear in the Lagrangian (it is a cyclic coordinate). The corresponding momentum component is conserved. Compute the momenta:

```scheme
(show-expression
  (((partial 2) (L3-central ’m (literal-function ’V)))
    (up ’t
        (up ’r ’theta ’phi)
        (up ’rdot ’thetadot ’phidot))))
```

$$
\left[ \begin{matrix}
m\dot{r} \\
mr^{2}\dot{\theta} \\
mr^{2}\dot{\varphi}{(\sin \,(\theta))}^{2}
\end{matrix} \right]
$$

The momentum conjugate to *φ* is conserved. This is the *z* component of the angular momentum $\vec{r}\times (m\vec{v})$, for vector position $\vec{r}$ and linear momentum $m\vec{v}$. We can show this by writing the *z* component of the angular momentum in spherical coordinates:

```scheme
(define ((ang-mom-z m) rectangular-state)
  (let ((xyz (coordinate rectangular-state))
         (v (velocity rectangular-state)))
      (ref (cross-product xyz (* m v)) 2)))
(define (s->r spherical-state)
  (let ((q (coordinate spherical-state)))
    (let ((r (ref q 0))
           (theta (ref q 1))
           (phi (ref q 2)))
      (let ((x (* r (sin theta) (cos phi)))
             (y (* r (sin theta) (sin phi)))
             (z (* r (cos theta))))
        (up x y z)))))
```

```scheme
(show-expression
  ((compose (ang-mom-z ’m) (F->C s->r))
    (up ’t
        (up ’r ’theta ’phi)
        (up ’rdot ’thetadot ’phidot))))
```

$$
mr^{2}\dot{\varphi}{(\sin \,(\theta))}^{2}
$$

The choice of the *z*-axis is arbitrary, so the conservation of any component of the angular momentum implies the conservation of all components. Thus the total angular momentum is conserved. We can choose the *z*-axis so all of the angular momentum is in the *z* component. Since $\vec{x}\cdot (\vec{x}\times \vec{v})=\vec{v}\cdot (\vec{x}\times \vec{x})=0$, the motion is confined to the plane perpendicular to the angular momentum: *θ* = *π*/2, and $\dot{\theta}=0$. Planar motion in a central-force field was discussed in [section 1.6](/book/sicm/01-lagrangian-mechanics/#h1-6a).

We can also see that the energy state function computed from the Lagrangian for a central field is in fact *T* + *V* :

```scheme
(show-expression
  ((Lagrangian->energy (L3-central ’m (literal-function ’V)))
    (up ’t
        (up ’r ’theta ’phi)
        (up ’rdot ’thetadot ’phidot))))
```

$$
\frac{1}{2}m\dot{\varphi}^{2}r^{2}{(\sin \,(\theta))}^{2}+\frac{1}{2}mr^{2}\dot{\theta}^{2}+\frac{1}{2}m\dot{r}^{2}+V\,(r)
$$

The energy is conserved because the Lagrangian has no explicit time dependence.

#### Exercise 1.34: Driven spherical pendulum {#Exe_1-34}

A spherical pendulum is a massive bob, subject to uniform gravity, that may swing in three dimensions, but remains at a given distance from the pivot. Formulate a Lagrangian for a spherical pendulum driven by vertical motion of the pivot. What symmetry(ies) can you find? Find coordinates that express the symmetry(ies). What is conserved? Give analytic expression(s) for the conserved quantity(ies).

#### 1.8.4 The Restricted Three-Body Problem {#h3_1-8-4}

Consider the situation of two bodies of masses *M*$_{0}$ and *M*$_{1}$ in circular orbit about their common center of mass. What is the behavior of a third particle, gravitationally attracted to the other two, that must move in the plane of their circular orbit? Assume that the third particle has such small mass that we can neglect its effect on the orbits of the two massive particles.

The third particle, of mass *m*, moves in a field derived from a time-varying gravitational potential energy. We have:

```scheme
(define ((L0 m V) local)
  (let ((t (time local))
         (q (coordinates local))
         (v (velocities local)))
    (- (* 1/2 m (square v)) (V t q))))
```

Let *a* be the constant distance between the two bodies. If we put the center of mass at the origin of the coordinate system then the distances of the two particles from the origin are:

$$
a_{0}=\frac{M_{1}}{M_{0}+M_{1}}a\,\,\text{and}\,\,a_{1}=\frac{M_{0}}{M_{0}+M_{1}}a \tag{1.148} \label{disp_1.148}
$$

Each massive particle revolves in a circle about their common center of mass with angular frequency Ω. The radii of the circles are the distances given above. Kepler’s law gives the angular frequency of the orbit:

$$
\Omega^{2}a^{3}=G(M_{0}+M_{1}) \tag{1.149} \label{disp_1.149}
$$

We choose our axes so that at *t* = 0 the body with mass *M*$_{1}$ is on the positive $\hat{x}$ axis and the body with mass *M*$_{0}$ is on the negative $\hat{x}$ axis. The gravitational potential energy function is:

```scheme
(define ((V a GM0 GM1 m) t xy)
  (let ((Omega (sqrt (/ (+ GM0 GM1) (expt a 3))))
         (a0 (* (/ GM1 (+ GM0 GM1)) a))
         (a1 (* (/ GM0 (+ GM0 GM1)) a)))
      (let ((x (ref xy 0)) (y (ref xy 1))
             (x0 (* -1 a0 (cos (* Omega t))))
             (y0 (* -1 a0 (sin (* Omega t))))
             (x1 (* +1 a1 (cos (* Omega t))))
             (y1 (* +1 a1 (sin (* Omega t)))))
        (let ((r0
                (sqrt (+ (square (- x x0)) (square (- y y0)))))
              (r1
                (sqrt (+ (square (- x x1)) (square (- y y1))))))
          (- (+ (/ (* GM0 m) r0) (/ (* GM1 m) r1)))))))
```

It is convenient to examine the motion of the third particle in a rotating coordinate system where the massive particles are fixed. We can place the rotating axes so that the two massive particles are on the $\hat{x}'$ axis, and we can choose the rotating and nonrotating axes to be coincident at *t* = 0. We can transform to the rotating rectangular coordinates as we did on page 48. The resulting Lagrangian is the Lagrangian for the free particle with the addition of two gravitational potential energy terms:

$$
\begin{aligned}
& L_{r}(t;x_{r},y_{r};\dot{x}_{r},\dot{y}_{r}) \\
& \,\,\,\,\,\,\,\,\,\,=\frac{1}{2}m(\dot{x}_{r}^{2}+\dot{y}_{r}^{2})+\frac{1}{2}m\Omega^{2}(x_{r}^{2}+y_{r}^{2})+m\Omega (x_{r}\dot{y}_{r}-\dot{x}_{r}y_{r}) \\
& \,\,\,\,\,\,\,\,\,\,\,\,\,\,+\frac{GM_{0}m}{r_{0}}+\frac{GM_{1}m}{r_{1}}
\end{aligned} \tag{1.150} \label{disp_1.150}
$$

where now $r_{0}^{2}={(x_{r}+a_{0})}^{2}+y_{r}^{2}\,\,\text{and}\,\,r_{1}^{2}={(x_{r}-a_{1})}^{2}+y_{r}^{2}$. As a program we can write:

```scheme
(define ((LR3B m a GM0 GM1) local)
  (let ((q (coordinates local))
         (qdot (velocities local))
         (Omega (sqrt (/ (+ GM0 GM1) (expt a 3))))
         (a0 (* (/ GM1 (+ GM0 GM1)) a))
         (a1 (* (/ GM0 (+ GM0 GM1)) a)))
    (let ((x (ref q 0))     (y (ref q 1))
           (xdot (ref qdot 0)) (ydot (ref qdot 1)))
      (let ((r0 (sqrt (+ (square (+ x a0)) (square y))))
             (r1 (sqrt (+ (square (- x a1)) (square y)))))
        (+ (* 1/2 m (square qdot))
            (* 1/2 m (square Omega) (square q))
            (* m Omega (- (* x ydot) (* xdot y)))
            (/ (* GM0 m) r0) (/ (* GM1 m) r1))))))
```

Notice that the Lagrangian in rotating coordinates is independent of time. So the energy state function defined by this Lagrangian is a conserved quantity. Let’s compute it. It is clearest if we express the result in terms of Ω, *a*$_{0}$, and *a*$_{1}$, so we make those into explicit parameters of the Lagrangian:

```scheme
(define ((LR3B1 m a0 a1 Omega GM0 GM1) local)
  (let ((q (coordinates local))
         (qdot (velocities local)))
    (let ((x (ref q 0))     (y (ref q 1))
           (xdot (ref qdot 0)) (ydot (ref qdot 1)))
      (let ((r0 (sqrt (+ (square (+ x a0)) (square y))))
             (r1 (sqrt (+ (square (- x a1)) (square y)))))
        (+ (* 1/2 m (square qdot))
            (* 1/2 m (square Omega) (square q))
            (* m Omega (- (* x ydot) (* xdot y)))
            (/ (* GM0 m) r0) (/ (* GM1 m) r1))))))
```

And we compute the energy state function (with a bit of hand simplification):

```scheme
((Lagrangian->energy (LR3B1 ’m ’a_0 ’a_1 ’Omega ’GM_0 ’GM_1))
  (up ’t (up ’x_r ’y_r) (up ’v_r^x ’v_r^y)))
(+ (* 1/2 m (expt v_r^x 2))
    (* 1/2 m (expt v_r^y 2))
    (/ (* -1 GM_0 m)
       (sqrt (+ (expt (+ x_r a_0) 2) (expt y_r 2))))
    (/ (* -1 GM_1 m)
       (sqrt (+ (expt (- x_r a_1) 2) (expt y_r 2))))
    (* -1/2 m (expt Omega 2) (expt x_r 2))
    (* -1/2 m (expt Omega 2) (expt y_r 2)))
```

If we separate this into a velocity-dependent part and a velocity-independent part we get

$$
\mathcal{E}(t;x_{r},y_{r};\dot{x}_{r},\dot{y}_{r})=\frac{1}{2}m(\dot{x}_{r}^{2}+\dot{y}_{r}^{2})+mU_{r}(x_{r},y_{r}) \tag{1.151} \label{disp_1.151}
$$

where

$$
U_{r}(x_{r},y_{r})=-(\frac{GM_{0}}{r_{0}}+\frac{GM_{1}}{r_{1}}+\frac{1}{2}\Omega^{2}(x_{r}^{2}+y_{r}^{2})). \tag{1.152} \label{disp_1.152}
$$

This constant of motion of the restricted three-body problem is called the *Jacobi constant*.{{< sidenote label="endnote_86" >}}Traditionally the Jacobi constant is defined as *C$_{J}$* = −2*ℰ*.{{< /sidenote >}} Notice that the energy function is a positive definite quadratic form in the components of the velocity (in rotating coordinates) plus a function that depends only on the rotating coordinates. Note that the energy state function does not have terms that are linear in the velocities $\dot{x}_{r}$ and $\dot{y}_{r}$, although such terms appear in the Lagrangian ([1.150](/book/sicm/01-lagrangian-mechanics/#disp_1-150)).

#### Exercise 1.35: Restricted equations of motion {#Exe_1-35}

Derive the Lagrange equations for the restricted three-body problem, given the Lagrangian ([1.150](/book/sicm/01-lagrangian-mechanics/#disp_1-150)). Identify the Coriolis and centrifugal force terms in your equations of motion.

#### 1.8.5 Noether’s Theorem {#h3_1-8-5}

We have seen that if a system has a symmetry and a coordinate system can be chosen so that the Lagrangian does not depend on the coordinate associated with that symmetry, then there is a conserved quantity associated with the symmetry. However, there are more general symmetries that no coordinate system can fully express. For example, motion in a central potential is spherically symmetric (the dynamical system is invariant under rotations about any axis), but the expression of the Lagrangian for the system in spherical coordinates exhibits symmetry around only one axis. More generally, a Lagrangian has a symmetry if there is a coordinate transformation that leaves the Lagrangian unchanged. A continuous symmetry is a parametric family of symmetries. Noether proved that for any continuous symmetry there is a conserved quantity.

Consider a parametric coordinate transformation $\tilde{F}$ with parameter *s*:

$$
x=\tilde{F}(s)(t,x'). \tag{1.153} \label{disp_1.153}
$$

To this parametric coordinate transformation there corresponds a parametric state transformation $\tilde{C}$:

$$
(t,x,v)=\tilde{C}(s)(t,x',v'). \tag{1.154} \label{disp_1.154}
$$

We require that the transformation $\tilde{F}(0)$ be the identity coordinate transformation $x'=\tilde{F}(0)(t,x')$, and as a consequence $\tilde{C}(0)$ is the identity state transformation $(t,x',v')=\tilde{C}(0)(t,x',v')$. The Lagrangian *L* has a continuous symmetry corresponding to $\tilde{F}$ if it is invariant under the transformations

$$
\tilde{L}(s)=L\circ \tilde{C}(s)=L \tag{1.155} \label{disp_1.155}
$$

for any *s*. The Lagrangian *L* is the same function as the transformed Lagrangian $\tilde{L}(s)$.

That $\tilde{L}(s)=L$ for any *s* implies $D\tilde{L}(s)=0$. Explicitly, $\tilde{L}(s)$ is

$$
\tilde{L}(s)(t,x',v')=L(t,\tilde{F}(s)(t,x'),D_{t}(\tilde{F}(s))(t,x',v')), \tag{1.156} \label{disp_1.156}
$$

where we have rewritten the velocity component of $\tilde{C}(s)$ in terms of the total time derivative. The derivative of $\tilde{L}$ is zero:

$$
\begin{aligned}
0 & =D\tilde{L}(s)(t,x',v') \\
 & =\partial_{1}L(t,x,v)\,\,(D\tilde{F})(s)(t,x')+\partial_{2}L(t,x,v)\,\,D_{t}(D\tilde{F}(s))(t,x'),
\end{aligned} \tag{1.157} \label{disp_1.157}
$$

where we have used the fact that{{< sidenote label="endnote_87" >}}The total time derivative is like a derivative with respect to a real-number argument in that it does not generate structure, so it can commute with derivatives that generate structure. Be careful, though: it may not commute with some derivatives for other reasons. For example, $D_{t}\partial_{1}(\tilde{F}(s))$ is the same as $\partial_{1}D_{t}(\tilde{F}(s))$, but $D_{t}\partial_{2}(\tilde{F}(s))$ is not the same as $\partial_{2}D_{t}(\tilde{F}(s))$. The reason is that $\tilde{F}(s)$ does not depend on the velocity, but $D_{t}(\tilde{F}(s))$ does.{{< /sidenote >}}

$$
D_{t}(D\tilde{F}(s))=DG(s)\,\,\,\text{with}\,\,\,G(s)=D_{t}(\tilde{F}(s)). \tag{1.158} \label{disp_1.158}
$$

On a realizable path *q* we can use the Lagrange equations to rewrite the first term of equation ([1.157](/book/sicm/01-lagrangian-mechanics/#disp_1-157)):

$$
\begin{aligned}
0= & (D_{t}\partial_{2}L\circ \Gamma [q])\,\,((D\tilde{F})(s)\circ \Gamma [q']) \\
 & \,+(\partial_{2}L\circ \Gamma [q])\,\,(D_{t}(D\tilde{F}(s))\circ \Gamma [q']).
\end{aligned} \tag{1.159} \label{disp_1.159}
$$

For *s* = 0 the paths *q* and *q*′ are the same, because $\tilde{F}(0)$ is the identity, so Γ[*q*] = Γ[*q*′] and this equation becomes

$$
\begin{aligned}
0 & =((D_{t}\partial_{2}L)\,\,((D\tilde{F})(0))+(\partial_{2}L)\,\,(D_{t}(D\tilde{F}(0))))\circ \Gamma [q] \\
 & =D_{t}((\partial_{2}L)\,\,(D\tilde{F}(0)))\circ \Gamma [q].
\end{aligned} \tag{1.160} \label{disp_1.160}
$$

Thus the state function $\mathcal{I}$,

$$
\mathcal{I}=(\partial_{2}L)(D\tilde{F}(0)), \tag{1.161} \label{disp_1.161}
$$

is conserved along solution trajectories. This conserved quantity is called *Noether’s integral*. It is the product of the momentum and a vector associated with the symmetry.

### Illustration: motion in a central potential

For example, consider the central-potential Lagrangian in rectangular coordinates:

$$
\begin{aligned}
& L(t;x,y,z;v_{x}.v_{y},v_{z}) \\
& \,\,\,\,\,\,\,\,\,\,\,=\frac{1}{2}m\,(v_{x}^{2}+v_{y}^{2}+v_{z}^{2})-U(\sqrt{x^{2}+y^{2}+z^{2}}),
\end{aligned} \tag{1.162} \label{disp_1.162}
$$

and a parametric rotation *R$_{z}$*(*s*) about the *z* axis

$$
\left( \begin{matrix}
x \\
y \\
z
\end{matrix} \right)=R_{z}(s)\,\left( \begin{matrix}
x' \\
y' \\
z'
\end{matrix} \right)=\left( \begin{matrix}
x'\cos s-y'\sin s \\
x'\sin s+y'\cos s \\
z'
\end{matrix} \right). \tag{1.163} \label{disp_1.163}
$$

The rotation is an orthogonal transformation so

$$
x^{2}+y^{2}+z^{2}={(x')}^{2}+{(y')}^{2}+{(z')}^{2}. \tag{1.164} \label{disp_1.164}
$$

Differentiating along a path, we get

$$
(v_{x},v_{y},v_{z})=R_{z}(s)(v_{x}^{'},v_{y}^{'},v_{z}^{'}), \tag{1.165} \label{disp_1.165}
$$

so the velocities also transform by an orthogonal transformation, and $v_{x}^{2}+v_{y}^{2}+v_{z}^{2}={(v_{x}^{'})}^{2}+{(v_{y}^{'})}^{2}+{(v_{z}^{'})}^{2}$. Thus

$$
\begin{aligned}
& L'(t;x',y',z';v_{x}^{'},v_{y}^{'},v_{z}^{'}) \\
& \,\,\,\,\,\,\,\,\,\,=\frac{1}{2}m\,({(v_{x}^{'})}^{2}+{(v_{y}^{'})}^{2}+{(v_{z}^{'})}^{2}) \\
& \,\,\,\,\,\,\,\,\,\,\,\,\,\,-U(\sqrt{{(x')}^{2}+{(y')}^{2}+{(z')}^{2}}),
\end{aligned} \tag{1.166} \label{disp_1.166}
$$

and we see that *L*′ is precisely the same function as *L*.

The momenta are

$$
\partial_{2}L(t;x,y,z;v_{x},v_{y},v_{z})=[mv_{x},mv_{y},mv_{z}] \tag{1.167} \label{disp_1.167}
$$

and

$$
D\tilde{F}(0)(t;x,y,z)=D\tilde{R}_{z}(0)(x,y,z)=(y,-x,0). \tag{1.168} \label{disp_1.168}
$$

So the Noether integral is

$$
\begin{aligned}
\mathcal{I}(t;x,y,z;v_{x},v_{y},v_{z}) & =((\partial_{2}L)(D\tilde{F}(0)))(t;x,y,z;v_{x},v_{y},v_{z}) \\
 & =m(yv_{x}-xv_{y}),
\end{aligned} \tag{1.169} \label{disp_1.169}
$$

which we recognize as minus the *z* component of the angular momentum: $\vec{x}\times (m\vec{v})$. Since the Lagrangian is preserved by any continuous rotational symmetry, all components of the vector angular momenta are conserved for the central-potential problem.

The procedure calls `((Rx angle-x) q)`, `((Ry angle-y) q)`, and `((Rz angle-z) q)` rotate the rectangular tuple `q` about the indicated axis by the indicated angle.{{< sidenote label="endnote_88" >}}The definition of the procedure `Rx` is `(define ((Rx angle) q) (let ((ca (cos angle)) (sa (sin angle))) (let ((x (ref q 0)) (y (ref q 1)) (z (ref q 2))) (up x (- (* ca y) (* sa z)) (+ (* sa y) (* ca z))))))` The definitions of `Ry` and `Rz` are similar. See footnote [69](#endnote_69).{{< /sidenote >}} We use these to make a parametric coordinate transformation `F-tilde`:

```scheme
(define (F-tilde angle-x angle-y angle-z)
  (compose (Rx angle-x) (Ry angle-y) (Rz angle-z) coordinate))
```

A Lagrangian for motion in a central potential is

```scheme
(define ((L-central-rectangular m U) state)
  (let ((q (coordinate state))
         (v (velocity state)))
    (- (* 1/2 m (square v))
        (U (sqrt (square q))))))
```

The Noether integral is then

```scheme
(define the-Noether-integral
  (let ((L (L-central-rectangular
              ’m (literal-function ’U))))
    (* ((partial 2) L) ((D F-tilde) 0 0 0))))
(the-Noether-integral
  (up ’t
      (up ’x ’y ’z)
      (up ’vx ’vy ’vz)))
(down (+ (* m vy z) (* -1 m vz y))
       (+ (* m vz x) (* -1 m vx z))
       (+ (* m vx y) (* -1 m vy x)))
```

We get all three components of the angular momentum.

#### Exercise 1.36: Noether integral {#Exe_1-36}

Consider motion on an ellipsoidal surface. The surface is specified by:

$$
x^{2}/a^{2}+y^{2}/b^{2}+z^{2}/c^{2}=1
$$

Formulate a Lagrangian for frictionless motion on this surface. Assume that two of the axes of the ellipsoid are equal: *b* = *c*.

Using angular coordinates (*θ*, *ϕ*), where *θ* is colatitude from the *ẑ*-axis, and *ϕ* is longitude measured from the $\hat{x}$-axis, formulate a Lagrangian that captures the symmetry of this ellipsoid: rotational symmetry around the $\hat{x}$-axis. Formulate a parametric transformation that represents this symmetry and show that the Lagrangian you formulated is invariant under this transformation. Compute the Noether integral associated with this symmetry.

Note that the choice of coordinates does not build in this symmetry.

## 1.9 Abstraction of Path Functions {#h1-6d}

An essential step in the derivation of the local-tuple transformation function *C* from the coordinate transformation *F* was the deduction of the relationship between the velocities in the two coordinate systems. We did this by inserting coordinate paths into the coordinate transformation function *F*, differentiating, and then generalizing the results on the path to arbitrary velocities at a moment. The last step is an example of a more general problem of abstracting a local-tuple function from a path function. Given a function *f* of a local tuple, a corresponding path-dependent function $\bar{f}[q]\,\text{is}\,\bar{f}[q]=f\circ \Gamma [q]$. Given $\bar{f}$, how can we reconstitute *f*? The local-tuple function *f* depends on only a finite number of components of the local tuple, and $\bar{f}$ depends only on the corresponding local components of the path. So $\bar{f}$ has the same value for all paths that have that number of components of the local tuple in common. Given $\bar{f}$ we can reconstitute *f* by taking the argument of *f*, which is a finite initial segment of a local tuple, constructing a path that has this local description, and finding the value of $\bar{f}$ for this path.

Two paths that have the same local description up to the *n*th derivative are said to *osculate with order n contact*. For example, a path and the truncated power series representation of the path up to order *n* have order *n* contact; if fewer than *n* derivatives are needed by a local-tuple function, the path and the truncated power series representation are equivalent. Let *O* be a function that generates an osculating path with the given local-tuple components. So *O*(*t*, *q*, *v*, …)(*t*) = *q*, *D*(*O*(*t*, *q*, *v*, …))(*t*) = *v*, and in general

$$
(t,q,v,\ldots)=\Gamma [O(t,q,v,\ldots)](t). \tag{1.170} \label{disp_1.170}
$$

The number of components of the local tuple that are required is finite, but unspecified. One way of constructing *O* is through the truncated power series

$$
O(t,q,v,a,\ldots)(t')=q+v(t'-t)+\frac{1}{2}a{(t'-t)}^{2}+\cdots, \tag{1.171} \label{disp_1.171}
$$

where the number of terms is the same as the number of components of the local tuple that are specified.

Given the path function $\bar{f}$ we reconstitute the *f* function as follows. We take the argument of *f* and construct an osculating path with this local description. Then the value of *f* is the value of $\bar{f}$ for this osculating path:

$$
\begin{aligned}
f(t,q,v,\ldots) & =(f\circ \Gamma [O(t,q,v,\ldots)])(t) \\
 & =\bar{f}[O(t,q,v,\ldots)](t).
\end{aligned} \tag{1.172} \label{disp_1.172}
$$

Let $\bar{\Gamma}$ be the function that takes a path function and returns the corresponding local-tuple function:{{< sidenote label="endnote_89" >}}The local-tuple function *f* is the same as the local-tuple function $\bar{\Gamma}(\bar{f})$ where $\bar{f}[q]=f\circ \Gamma [q]$. On the other hand, the path function $\bar{f}[q]$ and the path function $\bar{\Gamma}(\bar{f})\circ \Gamma [q]$ are not necessarily the same because $\bar{f}[q]$ may require more components of the local tuple than are provided by default. For example, the Lagrange equations involve accelerations, as well as time, coordinates, and velocities. If Γ[*q*] is extended to the appropriate number of components then the two are equivalent. (See footnote [90](#endnote_90).){{< /sidenote >}}

$$
f=\bar{\Gamma}(\bar{f}). \tag{1.173} \label{disp_1.173}
$$

From equation ([1.172](/book/sicm/01-lagrangian-mechanics/#disp_1-172)) we see that

$$
\bar{\Gamma}(\bar{f})(t,q,v,\ldots)=\bar{f}[O(t,q,v,\ldots)](t). \tag{1.174} \label{disp_1.174}
$$

The procedure `Gamma-bar` implements the function $\bar{\Gamma}$ that reconstitutes a path-dependent function into a local-tuple function:

```scheme
(define ((Gamma-bar f-bar) local)
  ((f-bar (osculating-path local)) (time local)))
```

The procedure `osculating-path` takes a number of local components and returns a path with these components; it is implemented as a power series.

We can use `Gamma-bar` to construct the procedure `F->C` that takes a coordinate transformation `F` and generates the procedure that transforms local tuples. The procedure `F->C` constructs a path-dependent procedure `f-bar` that takes a coordinate path in the primed system and returns the local tuple of the corresponding path in the unprimed coordinate system. It then uses `Gamma-bar` to abstract `f-bar` to arbitrary local tuples in the primed coordinate system.{{< sidenote label="endnote_90" >}}This `F->C` is more general than the code introduced on page 46 in that it allows computation of transformations of higher derivatives of the local tuple, if required. To make this work, `Gamma` is also extended to generate more elements of the local tuple than are needed for Lagrangians that depend on time, coordinates, and velocities. Here `Gamma` is given one more argument than it usually has. This optional argument gives the length of the initial segment of the local tuple needed. The default length is 3, giving components of the local tuple up to and including the velocities.{{< /sidenote >}}

```scheme
(define (F->C F)
  (define (C local)
    (let ((n (vector-length local)))
      (define (f-bar q-prime)
        (define q
          (compose F (Gamma q-prime)))
        (Gamma q n))
      ((Gamma-bar f-bar) local)))
  C)
(show-expression
  ((F->C p->r)
    (up ’t (up ’r ’theta) (up ’rdot ’thetadot))))
```

$$
\left( \begin{matrix}
t \\
\left( \begin{matrix}
r\cos \,(\theta) \\
r\sin \,(\theta)
\end{matrix} \right) \\
\left( \begin{matrix}
-r\dot{\theta}\sin \,(\theta)+\dot{r}\cos \,(\theta) \\
r\dot{\theta}\cos \,(\theta)+\dot{r}\sin \,(\theta)
\end{matrix} \right)
\end{matrix} \right)
$$

Notice that in this definition of `F->C` we do not explicitly calculate any derivatives. The calculation that led up to the state transformation ([1.77](/book/sicm/01-lagrangian-mechanics/#disp_1-77)) is not needed.

We can also use $\bar{\Gamma}$ to make an elegant formula for computing the total time derivative *D$_{t}$F* of the function *F* :

$$
\begin{array}{lll}
D_{t}F=\bar{\Gamma}(\bar{G}), & \text{with} & \bar{G}[q]=D(F\circ \Gamma [q]).
\end{array} \tag{1.175} \label{disp_1.175}
$$

The total time derivative can be expressed as a program:

```scheme
(define (Dt F)
  (define (DtF state)
    (let ((n (vector-length state)))
      (define (DF-on-path q)
        (D (compose F (Gamma q (- n 1)))))
      ((Gamma-bar DF-on-path) state)))
  DtF)
```

Given a procedure `F` implementing a local-tuple function and a path `q`, we construct a new procedure `(compose F (Gamma q))`. The procedure `DF-on-path` implements the derivative of this function of time. We then abstract this off the path with `Gamma-bar` to give the total time derivative.

#### Exercise 1.37: Velocity transformation {#Exe_1-37}

Use the procedure `Gamma-bar` to construct a procedure that transforms velocities given a coordinate transformation. Apply this procedure to the procedure `p->r` to deduce (again) equation ([1.67](/book/sicm/01-lagrangian-mechanics/#disp_1-67)) on page 42.

### Lagrange equations at a moment

Given a Lagrangian, the Lagrange equations test paths to determine whether they are realizable paths of the system. The Lagrange equations relate the path and its derivatives. The fact that the Lagrange equations must be satisfied at each moment suggests that we can abstract the Lagrange equations off the path and write them as relations among the local-tuple components of realizable paths.

Let $\bar{\mathcal{E}}$[*L*] be the path-dependent function that produces the residuals of the Lagrange equations ([1.12](/book/sicm/01-lagrangian-mechanics/#disp_1-12)) for the Lagrangian *L*:

$$
\bar{\mathcal{E}}[L][q]=D(\partial_{2}L\circ \Gamma [q])-\partial_{1}L\circ \Gamma [q]. \tag{1.176} \label{disp_1.176}
$$

Realizable paths *q* satisfy the Lagrange equations

$$
\bar{\mathcal{E}}[L][q]=0. \tag{1.177} \label{disp_1.177}
$$

The path-dependent Lagrange equations can be converted to local Lagrange equations using $\bar{\Gamma}$:

$$
\mathcal{E}[L]=\bar{\Gamma}(\bar{\mathcal{E}}[L]). \tag{1.178} \label{disp_1.178}
$$

The operator $\mathcal{E}$ is called the *Euler–Lagrange operator*. In terms of this operator the Lagrange equations are

$$
\mathcal{E}[L]\circ \Gamma [q]=0. \tag{1.179} \label{disp_1.179}
$$

The Euler–Lagrange operator is explicitly

$$
\mathcal{E}[L]=D_{t}\partial_{2}L-\partial_{1}L. \tag{1.180} \label{disp_1.180}
$$

The procedure `Euler-Lagrange-operator` implements $\mathcal{E}$:

```scheme
(define (Euler-Lagrange-operator L)
  (- (Dt ((partial 2) L)) ((partial 1) L))).
```

For example, applied to the Lagrangian for the harmonic oscillator, we have

```scheme
((Euler-Lagrange-operator
  (L-harmonic ’m ’k))
 (up ’t ’x ’v ’a))
(+ (* a m) (* k x))
```

Notice that the components of the local tuple are individually specified. Using equation ([1.179](/book/sicm/01-lagrangian-mechanics/#disp_1-179)), the Lagrange equations for the harmonic oscillator are

```scheme
((compose
    (Euler-Lagrange-operator (L-harmonic ’m ’k))
    (Gamma (literal-function ’x) 4))
  ’t)
(+ (* k (x t)) (* m (((expt D 2) x) t)))
```

#### **Exercise 1.38: Properties of** E {#Exe_1-38}

Let *F* and *G* be two Lagrangian-like functions of a local tuple, *C* be a local-tuple transformation function, and *c* a constant. Demonstrate the following properties:

**a.** $\mathcal{E}[F+G]=\mathcal{E}[F]+\mathcal{E}[G]$

**b.** $\mathcal{E}[cF]=c\mathcal{E}[F]$

**c.** $\mathcal{E}[FG]=\mathcal{E}[F]G+F\mathcal{E}[G]+(D_{t}F)\partial_{2}G+\partial_{2}F(D_{t}G)$

**d.** $\mathcal{E}[F\circ C]=D_{t}(DF\circ C)\partial_{2}C+DF\circ C\mathcal{E}[C]$

## 1.10 Constrained Motion {#h1-6e}

An advantage of the Lagrangian approach is that coordinates can often be chosen that exactly describe the freedom of the system, automatically incorporating any constraints. We may also use coordinates that have more freedom than the system actually has and consider explicit constraints among the coordinates. For example, the planar pendulum has a one-dimensional configuration space. We have formulated this problem using the angle from the vertical as the configuration coordinate. Alternatively, we may choose to represent the pendulum as a body moving in the plane, constrained to be on the circle of the correct radius around the pivot. We would like to have valid descriptions for both choices and show they are equivalent. In this section we develop tools to handle problems with explicit constraints. The constraints considered here are more general than those used in the demonstration that the Lagrangian for systems with rigid constraints can be written as the difference of kinetic and potential energies (see [section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2)).

Suppose the configuration of a system with *n* degrees of freedom is specified by *n* + 1 coordinates and that configuration paths *q* are constrained to satisfy some relation of the form

$$
\varphi (t,q(t),Dq(t))=0. \tag{1.181} \label{disp_1.181}
$$

How do we formulate the equations of motion? One approach would be to use the constraint equation to eliminate one of the coordinates in favor of the rest; then the evolution of the reduced set of generalized coordinates would be described by the usual Lagrange equations. The equations governing the evolution of coordinates that are not fully independent should be equivalent.

We can address the problem of formulating equations of motion for systems with redundant coordinates by returning to the action principle. Realizable paths are distinguished from other paths by having stationary action. Stationary refers to the fact that the action does not change with certain small variations of the path. What variations should be considered? We have seen that velocity-independent rigid constraints can be used to eliminate redundant coordinates. In the irredundant coordinates we distinguished realizable paths by using variations that by construction satisfy the constraints. Thus in the case where constraints can be used to eliminate redundant coordinates we can restrict the variations in the path to those that are consistent with the constraints.

So how does the restriction of the possible variations affect the argument that led to Lagrange’s equations (refer to [section 1.5](/book/sicm/01-lagrangian-mechanics/#h1-6))? Actually most of the calculation is unaffected. The condition that the action is stationary still reduces to the conditions ([1.17](/book/sicm/01-lagrangian-mechanics/#disp_1-17)) or ([1.34](/book/sicm/01-lagrangian-mechanics/#disp_1-34)):

$$
0=\int_{t_{1}}^{t_{2}}\{(\partial_{1}L\circ \Gamma [q])-D(\partial_{2}L\circ \Gamma [q])\}\eta. \tag{1.182} \label{disp_1.182}
$$

At this point we argued that because the variations *η* are arbitrary (except for conditions at the endpoints), the only way for the integral to be zero is for the integrand to be zero. Furthermore, the freedom in our choice of *η* allowed us to deduce that the factor multiplying *η* in the integrand must be identically zero, thereby deriving Lagrange’s equations.

Now the choice of *η* is not completely free. We can still deduce from the arbitrariness of *η* that the integrand must be zero,{{< sidenote label="endnote_91" >}}Given any acceptable variation, we may make another acceptable variation by multiplying the given one by a bump function that emphasizes any particular time interval.{{< /sidenote >}} but we can no longer deduce that the factor multiplying *η* is zero (only that the projection of this factor onto acceptable variations is zero). So we have

$$
\{(\partial_{1}L\circ \Gamma [q])-D(\partial_{2}L\circ \Gamma [q])\}\eta =0, \tag{1.183} \label{disp_1.183}
$$

with *η* subject to the constraints.

A path *q* satisfies the constraint if $\bar{\varphi}[q]=\varphi \circ \Gamma [q]=0$. The constraint must be satisfied even for the varied path, so we allow only variations *η* for which the variation of the constraint is zero:

$$
\delta_{\eta}(\bar{\varphi})=0. \tag{1.184} \label{disp_1.184}
$$

We can say that the variation must be “tangent” to the constraint surface. Expanding this with the chain rule, a variation *η* is tangent to the constraint surface *φ* if

$$
(\partial_{1}\varphi \circ \Gamma [q])\,\eta +(\partial_{2}\varphi \circ \Gamma [q])\,D\eta =0. \tag{1.185} \label{disp_1.185}
$$

Note that these are functions of time; the variation at a given time is tangent to the constraint at that time.

#### 1.10.1 Coordinate Constraints {#h3_1-10-1}

Consider constraints that do not depend on velocities:

$$
\partial_{2}\varphi =0.
$$

In this case the variation is tangent to the constraint surface if

$$
(\partial_{1}\varphi \circ \Gamma)\,\,\,\eta =0. \tag{1.186} \label{disp_1.186}
$$

Together, equations ([1.183](/book/sicm/01-lagrangian-mechanics/#disp_1-183)) and ([1.186](/book/sicm/01-lagrangian-mechanics/#disp_1-186)) should determine the motion, but how do we eliminate *η*? The residual of the Lagrange equations is orthogonal{{< sidenote label="endnote_92" >}}We take two tuple-valued functions of time to be orthogonal if at each instant the dot product of the tuples is zero. Similarly, tuple-valued functions are considered parallel if at each moment one of the tuples is a scalar multiple of the other. The scalar multiplier is in general a function of time.{{< /sidenote >}} to any *η* that is orthogonal to the normal to the constraint surface. A vector that is orthogonal to all vectors orthogonal to a given vector is parallel to the given vector. Thus, the residual of Lagrange’s equations is parallel to the normal to the constraint surface; the two must be proportional:

$$
D(\partial_{2}L\circ \Gamma [q])-\partial_{1}L\circ \Gamma [q]=\lambda (\partial_{1}\varphi \circ \Gamma [q]). \tag{1.187} \label{disp_1.187}
$$

That the two vectors are parallel everywhere along the path does not guarantee that the proportionality factor is the same at each moment along the path, so the proportionality factor *λ* is some function of time, which may depend on the path under consideration. These equations, with the constraint equation *φ* ∘ Γ[*q*] = 0, are the governing equations. These equations are sufficient to determine the path *q* and to eliminate the unknown function *λ*.

### Now watch this

Suppose we form an augmented Lagrangian by treating *λ* as one of the coordinates:

$$
L'(t;q,\lambda ;\dot{q},\dot{\lambda})=L(t,q,\dot{q})+\lambda \varphi (t,q,\dot{q}). \tag{1.188} \label{disp_1.188}
$$

The Lagrange equations associated with the coordinates *q* are just the modified Lagrange equations ([1.187](/book/sicm/01-lagrangian-mechanics/#disp_1-187)), and the Lagrange equation associated with *λ* is just the constraint equation. (Note that $\dot{\lambda}$ does not appear in the augmented Lagrangian.) So the Lagrange equations for this augmented Lagrangian fully encapsulate the modification to the Lagrange equations that is imposed by the addition of an explicit coordinate constraint, at the expense of introducing extra degrees of freedom. Notice that this Lagrangian is of the same form as the Lagrangian (equation [1.93](/book/sicm/01-lagrangian-mechanics/#disp_1-93)) that we used in the derivation of *L* = *T* − *V* for rigid systems ([section 1.6.2](/book/sicm/01-lagrangian-mechanics/#h3_1-6-2)).

### Alternatively

How do we know that we have enough information to eliminate the unknown function *λ* from equations ([1.187](/book/sicm/01-lagrangian-mechanics/#disp_1-187)), or that the extra degree of freedom introduced in Lagrangian ([1.188](/book/sicm/01-lagrangian-mechanics/#disp_1-188)) is purely formal?

If *λ* can be written as a composition of a state-dependent function with the path: *λ* = Λ ∘ Γ[*q*] then it is redundant as a degree of freedom. Consider the Lagrangian

$$
L''=L+\Lambda \varphi. \tag{1.189} \label{disp_1.189}
$$

This new Lagrangian has no extra degrees of freedom. The Lagrange equations for *L*″ are the Lagrange equations for *L* with additional terms arising from the product Λ*φ*. Applying the Euler–Lagrange operator $\mathcal{E}$ (see [section 1.9](/book/sicm/01-lagrangian-mechanics/#h1-6d)) to this Lagrangian gives{{< sidenote label="endnote_93" >}}Recall that the Euler–Lagrange operator $\mathcal{E}$ has the property $\mathcal{E}\,[FG]=F\,\mathcal{E}[G]+\mathcal{E}[F]G+D_{t}F\,\partial_{2}G+\partial_{2}F\,D_{t}G.${{< /sidenote >}}

$$
\begin{aligned}
\mathcal{E}[L''] & =\mathcal{E}[L]+\mathcal{E}[\Lambda \varphi] \\
 & =\mathcal{E}[L]+\Lambda \mathcal{E}[\varphi]+\mathcal{E}[\Lambda]\varphi +D_{t}\Lambda \partial_{2}\varphi +\partial_{2}\Lambda D_{t}\varphi.
\end{aligned} \tag{1.190} \label{disp_1.190}
$$

Composition of $\mathcal{E}$[*L*″] with Γ[*q*] gives the Lagrange equations for the path *q*. Using the fact that the constraint is satisfied on the path *φ* ∘ Γ[*q*] = 0 and consequently *D$_{t}$φ* ∘ Γ[*q*] = 0, we have

$$
\begin{aligned}
& \mathcal{E}[L'']\circ \Gamma [q] \\
& \,=\mathcal{E}[L]\circ \Gamma [q]+\lambda (\mathcal{E}[\varphi]\circ \Gamma [q])+D\lambda (\partial_{2}\varphi \circ \Gamma [q]),
\end{aligned} \tag{1.191} \label{disp_1.191}
$$

where we have used *λ* = Λ ∘ Γ[*q*]. If we now use the fact that we are dealing only with coordinate constraints, ∂$_{2}$*φ* = 0, then

$$
\mathcal{E}[L'']\circ \Gamma [q]=\mathcal{E}[L]\circ \Gamma [q]+\lambda (\mathcal{E}[\varphi]\circ \Gamma [q]). \tag{1.192} \label{disp_1.192}
$$

The Lagrange equations are the same as those derived from the augmented Lagrangian *L*′. The difference is that now we see that *λ* = Λ ∘ Γ[*q*] is determined by the unaugmented state. This is the same as saying that *λ* can be eliminated.

Considering only the formal validity of the Lagrange equations for the augmented Lagrangian, we could not deduce that *λ* could be written as the composition of a state-dependent function Λ with Γ[*q*]. The explicit Lagrange equations derived from the augmented Lagrangian depend on the accelerations *D*$^{2}$*q* as well as *λ*, so we cannot deduce separately that either is the composition of a state-dependent function and Γ[*q*]. However, now we see that *λ* is such a composition. This allows us to deduce that *D*$^{2}$*q* is also a state-dependent function composed with the path. The evolution of the system is determined from the dynamical state.

### The pendulum using constraints

The pendulum can be formulated as the motion of a massive particle in a vertical plane subject to the constraint that the distance to the pivot is constant (see [figure 1.8](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-8)).

In this formulation, the kinetic and potential energies in the Lagrangian are those of an unconstrained particle in a uniform gravitational acceleration. A Lagrangian for the unconstrained particle is

$$
L(t;x,y;v_{x},v_{y})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})-mgy. \tag{1.193} \label{disp_1.193}
$$

The constraint that the pendulum moves in a circle of radius *l* about the pivot is{{< sidenote label="endnote_94" >}}This constraint has the same form as those used in the demonstration that *L* = *T* − *V* can be used for rigid systems. Here it is a particular example of a more general set of constraints.{{< /sidenote >}}

$$
x^{2}+y^{2}-l^{2}=0. \tag{1.194} \label{disp_1.194}
$$

The augmented Lagrangian is

$$
L'(t;x,y,\lambda ;v_{x},v_{y},\dot{\lambda})=\frac{1}{2}m(v_{x}^{2}+v_{y}^{2})-mgy+\lambda (x^{2}+y^{2}-l^{2}). \tag{1.195} \label{disp_1.195}
$$

The Lagrange equations for the augmented Lagrangian are

$$
mD^{2}x-2\lambda x=0 \tag{1.196} \label{disp_1.196}
$$

$$
mD^{2}y+mg-2\lambda y=0 \tag{1.197} \label{disp_1.197}
$$

$$
x^{2}+y^{2}-l^{2}=0. \tag{1.198} \label{disp_1.198}
$$

These equations are sufficient to solve for the motion of the pendulum.

It should not be surprising that these equations simplify if we switch to “polar” coordinates

$$
x=r\sin \theta \,y=-r\cos \theta. \tag{1.199} \label{disp_1.199}
$$

Substituting this into the constraint equation, we determine that *r* = *l*, a constant. Forming the derivatives and substituting into the other two equations, we find

$$
ml(\cos \theta \,D^{2}\theta -\sin \theta \,{(D\theta)}^{2})-2\lambda \sin \theta =0 \tag{1.200} \label{disp_1.200}
$$

$$
ml(\sin \theta \,D^{2}\theta +\cos \theta \,{(D\theta)}^{2})+mg+2\lambda \cos \theta =0. \tag{1.201} \label{disp_1.201}
$$

Multiplying the first by cos *θ* and the second by sin *θ* and adding, we find

$$
mlD^{2}\theta +mg\sin \theta =0, \tag{1.202} \label{disp_1.202}
$$

which we recognize as the correct equation for the pendulum. This is the same as the Lagrange equation for the pendulum using the unconstrained generalized coordinate *θ*. For completeness, we can find *λ* in terms of the other variables:

$$
\lambda =\frac{mD^{2}x}{2x}=-\frac{1}{2l}(mg\cos \theta +ml{(D\theta)}^{2}). \tag{1.203} \label{disp_1.203}
$$

This confirms that *λ* is really the composition of a function of the state with the state path. Notice that 2*lλ* is a force—it is the sum of the outward component of the gravitational force and the centrifugal force. Using this interpretation in the two coordinate equations of motion, we see that the terms involving *λ* are the forces that must be applied to the unconstrained particle to make it move on the circle required by the constraints. Equivalently, we may think of 2*lλ* as the tension in the pendulum rod that holds the mass.{{< sidenote label="endnote_95" >}}Indeed, if we had scaled the constraint equations as we did in the discussion of Newtonian constraint forces, we could have identified *λ* with the the magnitude of the constraint force *F*. However, though *λ* will in general be related to the constraint forces it will not be one of them. We chose to leave the scaling as it naturally appeared rather than make things turn out artificially pretty.{{< /sidenote >}}

{{< fig src="images/sicm/Art_P316.jpg" label="fig:Fig_1-8" alt="Figure 1.8 We can formulate the behavior of a pendulum as motion in the plane, constrained to a circle about the pivot." short="We can formulate the behavior of a pendulum as motion in the plane, constrained to a circle abo" >}}We can formulate the behavior of a pendulum as motion in the plane, constrained to a circle about the pivot.{{< /fig >}}

### Building systems from parts

The method of using augmented Lagrangians to enforce constraints on dynamical systems provides a way to analyze a compound system by combining the results of the analysis of the parts of the system and the coupling between them.

Consider the compound spring-mass system shown at the top of [figure 1.9](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-9). We could analyze this as a monolithic system with two configuration coordinates *x*$_{1}$ and *x*$_{2}$, representing the extensions of the springs from their equilibrium lengths *X*$_{1}$ and *X*$_{2}$.

An alternative procedure is to break the system into several parts. In our spring-mass system we can choose two parts: one is a spring and mass attached to the wall, and the other is a spring and mass with its attachment point at an additional configuration coordinate *ξ*. We can formulate a Lagrangian for each part separately. We can then choose a Lagrangian for the composite system as the sum of the two component Lagrangians with a constraint *ξ* = *X*$_{1}$ + *x*$_{1}$ to accomplish the coupling.

Let’s see how this works. The Lagrangian for the subsystem attached to the wall is

$$
L_{1}(t,x_{1},\dot{x}_{1})=\frac{1}{2}m_{1}\dot{x}_{1}^{2}-\frac{1}{2}k_{1}x_{1}^{2} \tag{1.204} \label{disp_1.204}
$$

and the Lagrangian for the subsystem that attaches to it is

$$
L_{2}(t;\xi,x_{2};\dot{\xi},\dot{x}_{2})=\frac{1}{2}m_{2}{(\dot{\xi}+\dot{x}_{2})}^{2}-\frac{1}{2}k_{2}x_{2}^{2}. \tag{1.205} \label{disp_1.205}
$$

We construct a Lagrangian for the system composed from these parts as a sum of the Lagrangians for each of the separate parts, with a coupling term to enforce the constraint:

$$
\begin{aligned}
& L(t;x_{1},x_{2},\xi,\lambda ;\dot{x}_{1},\dot{x}_{2},\dot{\xi},\dot{\lambda}) \\
& \,=L_{1}(t,x_{1},\dot{x}_{1})+L_{2}(t;\xi,x_{2};\dot{\xi},\dot{x}_{2}) \\
& \,\,+\lambda (\xi -(X_{1}+x_{1})).
\end{aligned} \tag{1.206} \label{disp_1.206}
$$

Thus we can write Lagrange’s equations for the four configuration coordinates, in order, as follows:

$$
m_{1}D^{2}x_{1}=-k_{1}x_{1}-\lambda \tag{1.207} \label{disp_1.207}
$$

$$
m_{2}(D^{2}\xi +D^{2}x_{2})=-k_{2}x_{2} \tag{1.208} \label{disp_1.208}
$$

$$
m_{2}(D^{2}\xi +D^{2}x_{2})=\lambda \tag{1.209} \label{disp_1.209}
$$

$$
0=\xi -(X_{1}+x_{1}). \tag{1.210} \label{disp_1.210}
$$

Notice that in this system *λ* is the force of constraint holding the system together. We can now eliminate the “glue” coordinates *ξ* and *λ* to obtain the equations of motion in the coordinates *x*$_{1}$ and *x*$_{2}$:

$$
m_{1}D^{2}x_{1}+m_{2}(D^{2}x_{1}+D^{2}x_{2})+k_{1}x_{1}=0 \tag{1.211} \label{disp_1.211}
$$

$$
m_{2}(D^{2}x_{1}+D^{2}x_{2})+k_{2}x_{2}=0. \tag{1.212} \label{disp_1.212}
$$

This strategy can be generalized. We can make a library of primitive components. Each component may be characterized by a Lagrangian with additional degrees of freedom for the *terminals* where that component may be attached to others. We then can construct composite Lagrangians by combining components, using constraints to glue together the terminals.

{{< fig src="images/sicm/Art_P326.jpg" label="fig:Fig_1-9" alt="Figure 1.9 A compound spring-mass system is decomposed into two subsystems. We have two springs coupling two masses that can move horizontally. The equilibrium positions of the springs are X 1 and X 2 . The systems are coupled by the coordi" short="A compound spring-mass system is decomposed into two subsystems" >}}A compound spring-mass system is decomposed into two subsystems. We have two springs coupling two masses that can move horizontally. The equilibrium positions of the springs are *X*$_{1}$ and *X*$_{2}$. The systems are coupled by the coordinate constraint *ξ* = *X*$_{1}$ + *x*$_{1}$.{{< /fig >}}

#### Exercise 1.39: Combining Lagrangians {#Exe_1-39}

**a.** Make another primitive component, compatible with the spring-mass structures described in this section. For example, make a pendulum that can attach to the spring-mass system. Build a combination and derive the equations of motion. Be careful, the algebra is horrible if you choose bad coordinates.

**b.** For a nice little project, construct a family of compatible mechanical parts, characterized by appropriate Lagrangians, that can be combined in a variety of ways to make interesting mechanisms. Remember that in a good language the result of combining pieces should be a piece of the same kind that can be further combined with other pieces.

#### Exercise 1.40: Bead on a triaxial surface {#Exe_1-40}

Consider again the motion of a bead constrained to move on a triaxial surface ([exercise 1.18](/book/sicm/01-lagrangian-mechanics/#Exe_1-18)). Reformulate this using rectangular coordinates as the generalized coordinates with an explicit constraint that the bead must stay on the surface. Find a Lagrangian and show that the Lagrange equations are equivalent to those found in [exercise 1.18](/book/sicm/01-lagrangian-mechanics/#Exe_1-18).

#### Exercise 1.41: Motion of a tiny golf ball {#Exe_1-41}

Consider the motion of a golf ball idealized as a point mass constrained to a frictionless smooth surface of varying height *h*(*x*, *y*) in a uniform gravitational field with acceleration *g*.

**a.** Find an augmented Lagrangian for this system, and derive the equations governing the motion of the point mass in *x* and *y*.

**b.** Under what conditions is this approximated by a potential function *V* (*x*, *y*) = *mgh*(*x*, *y*)?

**c.** Assume that *h*(*x*, *y*) is axisymmetric about *x* = *y* = 0. Can you find such an *h* that yields motions with closed orbits?

#### 1.10.2 Derivative Constraints {#h3_1-10-2}

Here we investigate velocity-dependent constraints that are “total time derivatives” of velocity-independent constraints. The methods presented so far do not apply because the constraint is velocity-dependent.

Consider a velocity-dependent constraint *ψ* = 0. That *ψ* is a total time derivative means that there exists a velocity-independent function *φ* such that

$$
\psi \circ \Gamma [q]=D(\varphi \circ \Gamma [q]). \tag{1.213} \label{disp_1.213}
$$

That *φ* is velocity-independent means ∂$_{2}$*φ* = 0. As state functions the relationship between *ψ* and *φ* is

$$
\psi =D_{t}\varphi =\partial_{0}\varphi +\partial_{1}\varphi \dot{Q}. \tag{1.214} \label{disp_1.214}
$$

Given a *ψ* we can find *φ* by solving this linear partial differential equation. The solution is determined up to a constant, so *ψ* = 0 implies *φ* = *K* for some constant *K*. On the other hand, if we knew *φ* = *K* then *ψ* = 0 follows. Thus the velocity-dependent constraint *ψ* = 0 is equivalent to the velocity-independent constraint *φ* = *K*, and we know how to find Lagrange equations for such systems.

If *L* is a Lagrangian for the unconstrained problem, the Lagrange equations with the constraint *φ* = *K* are

$$
\mathcal{E}[L]\circ \Gamma [q]+\lambda \,(\mathcal{E}[\varphi]\circ \Gamma [q])=0, \tag{1.215} \label{disp_1.215}
$$

where *λ* is a function of time that will be eliminated during the solution process. The constant *K* does not affect the Lagrange equations. The function *φ* is independent of velocity, ∂$_{2}$*φ* = 0, so the Lagrange equations become

$$
\mathcal{E}[L]\circ \Gamma [q]-\lambda (\partial_{1}\varphi \circ \Gamma [q])=0. \tag{1.216} \label{disp_1.216}
$$

From equation ([1.214](/book/sicm/01-lagrangian-mechanics/#disp_1-214)) we see that

$$
\partial_{1}\varphi =\partial_{2}\psi, \tag{1.217} \label{disp_1.217}
$$

so the Lagrange equations with the constraint *ψ* = 0 are

$$
\mathcal{E}[L]\circ \Gamma [q]=\lambda (\partial_{2}\psi \circ \Gamma [q]). \tag{1.218} \label{disp_1.218}
$$

The important feature is that we can write the Lagrange equations directly in terms of *ψ* without having to produce *φ*. But the validity of these Lagrange equations depends on the existence of *φ*.

It turns out that the augmented Lagrangian trick also works here. These Lagrange equations are given if we augment the Lagrangian with the constraint *ψ* multiplied by a function of time *λ*′:

$$
L'=L+\lambda '\psi. \tag{1.219} \label{disp_1.219}
$$

The Lagrange equations for *L*′ turn out to be

$$
\mathcal{E}[L]\circ \Gamma [q]=-D\lambda '(\partial_{2}\psi \circ \Gamma [q]), \tag{1.220} \label{disp_1.220}
$$

which, with the identification *λ* = −*Dλ*′, are the same as Lagrange equations ([1.218](/book/sicm/01-lagrangian-mechanics/#disp_1-218)).

Sometimes a problem can be naturally formulated in terms of velocity-dependent constraints. The formalism we have developed will handle any velocity-dependent constraint that can be written in terms of the derivative of a coordinate constraint. Such a constraint is called an *integrable constraint*. Any system for which the constraints can be put in the form of a coordinate constraint, or are already in that form, is called a *holonomic system*.

{{< fig src="images/sicm/Art_P335.jpg" label="fig:Fig_1-10" alt="Figure 1.10 A massive hoop rolling, without slipping, down an inclined plane." short="A massive hoop rolling, without slipping, down an inclined plane" >}}A massive hoop rolling, without slipping, down an inclined plane.{{< /fig >}}

#### Exercise 1.42: Augmented Lagrangian {#Exe_1-42}

Show that the augmented Lagrangian ([1.219](/book/sicm/01-lagrangian-mechanics/#disp_1-219)) does lead to the Lagrange equations ([1.220](/book/sicm/01-lagrangian-mechanics/#disp_1-220)), taking into account the fact that *ψ* is a total time derivative of *φ*.

### Goldstein’s hoop

Here we consider a problem for which the constraint can be represented as a time derivative of a coordinate constraint: a hoop of mass *M* and radius *R* rolling, without slipping, down a (one-dimensional) inclined plane (see [figure 1.10](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-10)).{{< sidenote label="endnote_96" >}}This example appears in [[20](/book/sicm/references/#bib_20)], pp. 49–51,{{< /sidenote >}}

We will formulate this problem in terms of the two coordinates *θ*, the rotation of an arbitrary point on the hoop from an arbitrary reference direction, and *x*, the linear progress down the inclined plane. The constraint is that the hoop does not slip. Thus a change in *θ* is exactly reflected in a change in *x*; the constraint function is

$$
\psi (t;x,\theta ;\dot{x},\dot{\theta})=R\dot{\theta}-\dot{x}. \tag{1.221} \label{disp_1.221}
$$

This constraint is phrased as a relation among generalized velocities, but it could be integrated to get *x* = *Rθ* + *c*. We may form our augmented Lagrangian with either the integrated constraint or its derivative.

The kinetic energy has two parts, the energy of rotation of the hoop and the energy of the motion of its center of mass.{{< sidenote label="endnote_97" >}}We will see in chapter 2 how to compute the kinetic energy of rotation, but for now the answer is $\frac{1}{2}M\,R^{2}\dot{\theta}^{2}$.{{< /sidenote >}} The potential energy of the hoop decreases as the height decreases. Thus we may write the augmented Lagrangian:

$$
\begin{aligned}
& L(t;x,\theta,\lambda ;\dot{x},\dot{\theta},\lambda) \\
& \,\,\,\,\,\,\,\,=\frac{1}{2}M\,R^{2}\dot{\theta}^{2}+\frac{1}{2}M\,\dot{x}^{2}+M\,gx\sin \varphi +\lambda (R\dot{\theta}-\dot{x}).
\end{aligned} \tag{1.222} \label{disp_1.222}
$$

Lagrange’s equations are

$$
M\,D^{2}x-D\lambda =M\,g\sin \varphi \tag{1.223} \label{disp_1.223}
$$

$$
M\,R^{2}D^{2}\theta +R\,D\lambda =0 \tag{1.224} \label{disp_1.224}
$$

$$
R\,D\theta -Dx=0. \tag{1.225} \label{disp_1.225}
$$

And by differentiation of the third Lagrange equation we obtain

$$
D^{2}x=RD^{2}\theta. \tag{1.226} \label{disp_1.226}
$$

By combining these equations we can solve for the dynamical quantities of interest. For this case of a rolling hoop the linear acceleration

$$
D^{2}x=\frac{1}{2}g\sin \varphi \tag{1.227} \label{disp_1.227}
$$

is just half of what it would have been if the mass had just slid down a frictionless plane without rotating. Note that for this hoop *D*$^{2}$*x* is independent of both *M* and *R*. We see from the Lagrange equations that *Dλ* can be interpreted as the friction force involved in enforcing the constraint. The frictional force of constraint is

$$
D\lambda =\frac{1}{2}M\,g\sin \varphi \tag{1.228} \label{disp_1.228}
$$

and the angular acceleration is

$$
D^{2}\theta =\frac{1}{2}\frac{g}{R}\sin \varphi. \tag{1.229} \label{disp_1.229}
$$

#### 1.10.3 Nonholonomic Systems {#h3_1-10-3}

Systems with constraints that are not integrable are termed *non-holonomic systems*. A constraint is not integrable if it cannot be written in terms of an equivalent coordinate constraint. An example of a nonholonomic system is a ball rolling without slipping in a bowl. As the ball rolls it must turn so that its surface does not move relative to the bowl at the point of contact. This looks as if it might establish a relation between the location of the ball in the bowl and the orientation of the ball, but it doesn’t. The ball may return to the same place in the bowl with different orientations depending on the intervening path it has taken. As a consequence, the constraints cannot be used to eliminate any coordinates.

What are the equations of motion governing nonholonomic systems? For the restricted set of systems with nonholonomic constraints that are linear in the velocities, it is widely reported{{< sidenote label="endnote_98" >}}For some treatments of nonholonomic systems see, for example, Whittaker [[46](/book/sicm/references/#bib_46)], Goldstein [[20](/book/sicm/references/#bib_20)], Gantmakher [[19](/book/sicm/references/#bib_19)], or Arnold et al. [[6](/book/sicm/references/#bib_6)].{{< /sidenote >}} that the equations of motion are as follows. Let *ψ* have the form

$$
\psi (t,q,v)=G_{1}(t,q)v+G_{2}(t,q), \tag{1.230} \label{disp_1.230}
$$

a state function that is linear in the velocities. We assume *ψ* is not a total time derivative. If *L* is a Lagrangian for the unconstrained system, then the equations of motion are asserted to be

$$
\mathcal{E}[L]\circ \Gamma [q]=\lambda (G_{1}\circ \Gamma [q])=\lambda (\partial_{2}\psi \circ \Gamma [q]). \tag{1.231} \label{disp_1.231}
$$

With the constraint *ψ* = 0, the system is completely specified and the evolution of the system is determined. Note that these equations are identical to the Lagrange equations ([1.218](/book/sicm/01-lagrangian-mechanics/#disp_1-218)) for the case that *ψ* is a total time derivative, but here the derivation of those equations is no longer valid.

An essential step in the derivation of the Lagrange equations for coordinate constraints *φ* = 0 with ∂$_{2}$*φ* = 0 was to note that two conditions must be satisfied:

$$
(\begin{aligned}
\mathcal{E}[L]\circ \Gamma [q])\eta =0, & (1.232)
\end{aligned} \label{disp_1.232}
$$

and

$$
(\begin{aligned}
\partial_{1}\varphi \circ \Gamma [q])\eta =0. & (1.233)
\end{aligned} \label{disp_1.233}
$$

Because $\mathcal{E}[L]\circ \Gamma [q]$ is orthogonal to *η* and *η* is constrained to be orthogonal to ∂$_{1}$*φ* ∘ Γ[*q*], the two must be parallel at each moment:

$$
\mathcal{E}[L]\circ \Gamma [q]=\lambda (\partial_{1}\varphi \circ \Gamma [q]). \tag{1.234} \label{disp_1.234}
$$

The Lagrange equations for derivative constraints were derived from this.

This derivation does not go through if the constraint function depends on velocity. In this case, for a variation *η* to be consistent with the velocity-dependent constraint function *ψ* it must satisfy (see equation [1.185](/book/sicm/01-lagrangian-mechanics/#disp_1-185))

$$
(\partial_{1}\psi \circ \Gamma [q])\eta +(\partial_{2}\psi \circ \Gamma [q])D\eta =0. \tag{1.235} \label{disp_1.235}
$$

We may no longer eliminate *η* by the same argument, because *η* is no longer orthogonal to ∂$_{1}$*ψ* ∘ Γ[*q*], and we cannot rewrite the constraint as a coordinate constraint because *ψ* is, by assumption, not integrable.

The following is the derivation of the nonholonomic equations from Arnold et al. [[6](/book/sicm/references/#bib_6)], translated into our notation. Define a “virtual velocity” *ξ* to be any velocity satisfying

$$
(\begin{aligned}
\partial_{2}\psi \circ \Gamma [q])\xi =0. & (1.236)
\end{aligned} \label{disp_1.236}
$$

The “principle of d’Alembert–Lagrange,” according to Arnold, states that

$$
(\mathcal{E}[L]\circ \Gamma [q])\xi =0, \tag{1.237} \label{disp_1.237}
$$

for any virtual velocity *ξ*. Because *ξ* is arbitrary except that it is required to be orthogonal to ∂$_{2}$*ψ* ∘ Γ[*q*] and any such *ξ* is orthogonal to $\mathcal{E}[L]\circ \Gamma [q]$, then ∂$_{2}$*ψ* ∘ Γ[*q*] must be parallel to $\mathcal{E}[L]\circ \Gamma [q]$. So

$$
\mathcal{E}[L]\circ \Gamma [q]=\lambda (\partial_{2}\psi \circ \Gamma [q]), \tag{1.238} \label{disp_1.238}
$$

which are the nonholonomic equations.

To convert the stationary action equations to the equations of Arnold we must do the following. To get from equation ([1.232](/book/sicm/01-lagrangian-mechanics/#disp_1-232)) to equation ([1.237](/book/sicm/01-lagrangian-mechanics/#disp_1-237)), we must replace *η* by *ξ*. However, to get from equation ([1.235](/book/sicm/01-lagrangian-mechanics/#disp_1-235)) to equation ([1.236](/book/sicm/01-lagrangian-mechanics/#disp_1-236)), we must set *η* = 0 and replace *Dη* by *ξ*. All “derivations” of the nonholonomic equations have similar identifications. It comes down to this: the nonholonomic equations do not follow from the action principle. They are something else. Whether they are correct or not depends on whether or not they agree with experiment.

For systems with either coordinate constraints or derivative constraints, we have found that the Lagrange equations can be derived from a Lagrangian that is augmented with the constraint. However, if the constraints are not integrable the Lagrange equations for the augmented Lagrangian are not the same as the non-holonomic system (equations [1.231](/book/sicm/01-lagrangian-mechanics/#disp_1-231)).{{< sidenote label="endnote_99" >}}Arnold et al. [[6](/book/sicm/references/#bib_6)] call the variational mechanics with the constraints added to the Lagrangian *Vakonomic mechanics*.{{< /sidenote >}} Let *L*′ be an augmented Lagrangian with non-integrable constraint *ψ*:

$$
L'(t;q,\lambda ;\dot{q},\dot{\lambda})=L(t,q,\dot{q})+\lambda \psi (t,q,\dot{q}); \tag{1.239} \label{disp_1.239}
$$

then the Lagrange equations associated with the coordinates are

$$
\begin{aligned}
& 0=\mathcal{E}[L]\circ \Gamma [q] \\
& \,\,\,\,\,+D\lambda (\partial_{2}\psi \circ \Gamma [q])+\lambda D(\partial_{2}\psi \circ \Gamma [q])-\lambda (\partial_{1}\psi \circ \Gamma [q]).
\end{aligned} \tag{1.240} \label{disp_1.240}
$$

The Lagrange equation associated with *λ* is just the constraint equation

$$
\psi \circ \Gamma [q]=0. \tag{1.241} \label{disp_1.241}
$$

An interesting feature of these equations is that they involve both *λ* and *Dλ*. Thus the usual state variables *q* and *Dq*, with the constraint, are not sufficient to determine a full set of initial conditions for the derived Lagrange equations; we need to specify an initial value for *λ* as well.

In general, for any particular physical system, equations ([1.231](/book/sicm/01-lagrangian-mechanics/#disp_1-231)) and ([1.240](/book/sicm/01-lagrangian-mechanics/#disp_1-240)) are not the same, and in fact they have different solutions. It is not apparent that either set of equations accurately models the physical system. The first approach to nonholonomic systems is not justified by extension of the arguments for the holo-nomic case and the other is not fully determined. Perhaps this indicates that the models are inadequate, that more details of how the constraints are maintained need to be specified.

## 1.11 Summary {#h1-6f}

To analyze a mechanical system we construct an action function that gives us a way to distinguish realizable motions from other conceivable motions of the system. The action function is constructed so as to be stationary only on paths describing realizable motions, with respect to variations of the path. This is the *principle of stationary action*. The principle of stationary action is a coordinate-independent specification of the realizable paths. For systems with or without constraints we may choose any system of coordinates that uniquely determines the configuration of the system.

An action is an integral of a function, the *Lagrangian*, along the path. For many systems an appropriate Lagrangian is the difference of the kinetic energy and the potential energy of the system. The choice of a Lagrangian for a system is not unique.

For any system for which we have a Lagrangian action we can formulate a system of ordinary differential equations, the Lagrange equations, that is satisfied by any realizable path. The method of deriving the Lagrange equations from the Lagrangian is independent of the coordinate system used to formulate the Lagrangian. One freedom we have in formulation is that the addition of a total time derivative to a Lagrangian for a system yields another Lagrangian that has the same Lagrange equations.

The Lagrange equations are a set of ordinary differential equations: there is a finite state that summarizes the history of the system and is sufficient to determine the future. There is an effective procedure for evolving the motion of the system from a state at an instant. For many systems the state is determined by the coordinates and the rate of change of the coordinates at an instant.

If there are continuous symmetries in a physical system there are conserved quantities associated with them. If the system can be formulated in such a way that the symmetries are manifest in missing coordinates in the Lagrangian, then there are conserved momenta conjugate to those coordinates. If the Lagrangian is independent of time then there is a conserved energy.

## 1.12 Projects {#h1-6g}

#### Exercise 1.43: A numerical investigation {#Exe_1-43}

Consider a pendulum: a mass *m* supported on a massless rod of length *l* in a uniform gravitational field. A Lagrangian for the pendulum is

$$
L(t,\theta,\dot{\theta})=\frac{m}{2}{(l\dot{\theta})}^{2}+mgl\cos \theta.
$$

For the pendulum, the period of the motion depends on the amplitude. We wish to find trajectories of the pendulum with a given frequency. Three methods of doing this present themselves: (1) solution by the principle of least action, (2) numerical integration of Lagrange’s equation, and (3) analytic solution (which requires some exposure to elliptic functions). We will carry out all three and compare the solution trajectories.

Consider the parameters *m* = 1 kg, *l* = 1 m, *g* = 9.8 m s$^{-2}$. The frequency of small-amplitude oscillations is $\omega_{0}=\sqrt{g/l}$. Let’s find the nontrivial solution that has the frequency $\omega_{1}=\frac{4}{5}\omega_{0}$.

**a.** The angle is periodic in time, so a Fourier series representation is appropriate. We can choose the origin of time so that a zero crossing of the angle is at time zero. Since the potential is even in the angle, the angle is an odd function of time. Thus we need only a sine series. Since the angle returns to zero after one-half period, the angle is an odd function of time about the midpoint. Thus only odd terms of the series are present:

$$
\theta (t)=\sum_{n=1}^{m}A_{n}\sin ((2n-1)\omega_{1}t).
$$

The amplitude of the trajectory is $A=\theta_{\max}=\sum_{n=1}^{\infty}{(-1)}^{n+1}A_{n}$.

Find approximations to the first few coefficients *A*$_{n}$ by minimizing the action. You will have to write a program similar to the `find-path` procedure in [section 1.4](/book/sicm/01-lagrangian-mechanics/#h1-5). Watch out: there is more than one trajectory that minimizes the action.

**b.** Write a program to numerically integrate Lagrange’s equations for the trajectories of the pendulum. The trouble with using numerical integration to solve this problem is that we do not know how the frequency of the motion depends on the initial conditions. So we have to guess, and then gradually improve our guess. Define a function $\Omega (\dot{\theta})$ that numerically computes the frequency of the motion as a function of the initial angular velocity (with *θ* = 0). Find the trajectory by solving $\Omega (\dot{\theta})=\omega$ for the initial angular velocity of the desired trajectory. Methods of solving this equation include successive bisection, minimizing the squared residual, etc.—choose one.

**c.** Now let’s formulate the analytic solution for the frequency as a function of amplitude. The period of the motion is simply

$$
T=4\int_{0}^{T/4}dt=4\int_{0}^{A}\frac{1}{\dot{\theta}}d\theta.
$$

Using the energy, solve for $\dot{\theta}$ in terms of the amplitude *A* and *θ* to write the required integral explicitly. This integral can be written in terms of elliptic functions, but in a sense this does not solve the problem—we still have to compute the elliptic functions. Let’s avoid this excursion into elliptic functions and just do the integral numerically using the procedure `definite-integral`. We still have the problem that we can specify the amplitude *A* and get the frequency; to solve our problem we need to solve the inverse problem, but that can be done as in part **b**.

#### Exercise 1.44: Double pendulum behavior {#Exe_1-44}

Consider the ideal double pendulum shown in [figure 1.11](/book/sicm/01-lagrangian-mechanics/#fig-fig_1-11).

**a.** Formulate a Lagrangian to describe the dynamics. Derive the equations of motion in terms of the given angles *θ*$_{1}$ and *θ*$_{2}$. Put the equations into a form appropriate for numerical integration. Assume the following system parameters:

**b.** Prepare graphs showing the behavior of each angle as a function of time when the system is started with the following initial conditions:

Make the graphs extend to 50 seconds.

**c.** Make a graph of the behavior of the energy of your system as a function of time. The energy should be conserved. How good is the conservation you obtained?

**d.** Make a new Lagrangian, for two identical uncoupled double pendulums. (Both pendulums should have the same masses and lengths.) Your new Lagrangian should have four degrees of freedom. Give initial conditions for one pendulum to be the same as in the experiment of part **b** and give initial conditions for the other pendulum with the *m*$_{2}$ bob 10$^{-10}$ m higher than before. The motions of the two pendulums will diverge as time progresses. Plot the logarithm of the absolute value of the difference of the positions of the *m*$_{2}$ bobs in your two pendulums against the time. What do you see?

{{< fig src="images/sicm/Art_P363.jpg" label="fig:Fig_1-11" alt="Figure 1.11 The double pendulum is pinned in two joints so that its members are free to move in a plane." short="The double pendulum is pinned in two joints so that its members are free to move in a plane" >}}The double pendulum is pinned in two joints so that its members are free to move in a plane.{{< /fig >}}

**e.** Repeat the previous comparison, but this time use the base initial conditions:

What do you see here?
