---
title: "Canonical Evolution"
linkTitle: "Canonical Evolution"
weight: 600
label: "ch:sicm-6"
---

{{< epigraph footer="Augustine of Hippo, from *Confessions*, Book XI, Section 14. Translation by R.S. Pine-Coffin, 1961." >}}
What, then, is time? I know well enough what it is, provided that nobody asks me; but if I am asked what it is and try to explain, I am baffled. All the same I can confidently say that I know that if nothing passed, there would be no past time; if nothing were going to happen, there would be no future time; and if nothing *were* there would be no present time.
{{< /epigraph >}}

{{< newthought "Time evolution generates a" />}} canonical transformation: if we consider all possible initial states of a Hamiltonian system and follow all the trajectories for the same time interval, then the map from the initial state to the final state of each trajectory is a canonical transformation. Hamilton–Jacobi theory gives a mixed-variable generating function that generates this time-evolution transformation. For the few integrable systems for which we can solve the Hamilton–Jacobi equation this transformation gets us action-angle coordinates, which form a starting point to study perturbations.

## 6.1 Hamilton–Jacobi Equation {#h1-36}

If we could find a canonical transformation so that the transformed Hamiltonian was identically zero, then by Hamilton’s equations the new coordinates and momenta would be constants. All of the time variation of the solution would be captured in the canonical transformation, and there would be nothing more to the solution. A mixed-variable generating function that does this job satisfies a partial differential equation called the Hamilton–Jacobi equation. In most cases, a Hamilton–Jacobi equation cannot be solved explicitly. When it can be solved, however, a Hamilton–Jacobi equation provides a means of reducing a problem to a useful simple form.

Recall the relations satisfied by an *F*$_{2}$-type generating function:

$$
q'=\partial_{2}F_{2}(t,q,p') \tag{6.1} \label{disp_6.1}
$$

$$
p=\partial_{1}F_{2}(t,q,p') \tag{6.2} \label{disp_6.2}
$$

$$
H'(t,q',p')=H(t,q,p)+\partial_{0}F_{2}(t,q,p'). \tag{6.3} \label{disp_6.3}
$$

If we require the new Hamiltonian to be zero, then *F*$_{2}$ must satisfy the equation

$$
0=H(t,q,\,\partial_{1}F_{2}(t,q,p'))+\partial_{0}F_{2}(t,q,p'). \tag{6.4} \label{disp_6.4}
$$

So the solution of the problem is “reduced” to the problem of solving an *n*-dimensional partial differential equation for *F*$_{2}$ with unspecified new (constant) momenta *p*′. This is a Hamilton–Jacobi equation, and in some cases we can solve it.

We can also attempt a somewhat less drastic method of solution. Rather than try to find an *F*$_{2}$ that makes the new Hamiltonian identically zero, we can seek an *F*$_{2}$-shaped function *W* that gives a new Hamiltonian that is solely a function of the new momenta. A system described by this form of Hamiltonian is also easy to solve. So if we set

$$
\begin{aligned}
H''(t,q'',p'') & =H(t,q,\partial_{1}W(t,q,p''))+\partial_{0}W(t,q,p'') \\
 & =E(p'')
\end{aligned} \tag{6.5} \label{disp_6.5}
$$

and are able to solve for *W*, then the problem is essentially solved. In this case, the primed momenta are all constant and the primed positions are linear in time. This is an alternate form of the Hamilton–Jacobi equation.

These forms are related. Suppose that we have a *W* that satisfies the second form of the Hamilton–Jacobi equation ([6.5](/book/sicm/06-canonical-evolution/#disp_6-5)). Then the *F*$_{2}$ constructed from *W*

$$
F_{2}(t,q,p')=W(t,q,p')-E(p')t \tag{6.6} \label{disp_6.6}
$$

satisfies the first form of the Hamilton–Jacobi equation ([6.4](/book/sicm/06-canonical-evolution/#disp_6-4)). Furthermore,

$$
p=\partial_{1}F_{2}(t,q,p')=\partial_{1}W(t,q,p'), \tag{6.7} \label{disp_6.7}
$$

so the primed momenta are the same in the two formulations. But

$$
\begin{aligned}
q' & =\partial_{2}F_{2}(t,q,p') \\
 & =\partial_{2}W(t,q,p')-DE(p')t \\
 & =q''-DE(p')t,
\end{aligned} \tag{6.8} \label{disp_6.8}
$$

so we see that the primed coordinates differ by a term that is linear in time—both $p'(t)=p_{0}^{'}$ and $q'(t)=q_{0}^{'}$ are constant. Thus we can use either *W* or *F*$_{2}$ as the generating function, depending on the form of the new Hamiltonian we want.

Note that if *H* is time independent then we can often find a time-independent *W* that does the job. For time-independent *W* the Hamilton–Jacobi equation simplifies to

$$
E(p')=H(t,q,\partial_{1}W(t,q,p')). \tag{6.9} \label{disp_6.9}
$$

The corresponding *F*$_{2}$ is then linear in time. Notice that an implicit requirement is that the energy can be written as a function of the new momenta alone. This excludes the possibility that the transformed phase-space coordinates *q*′ and *p*′ are simply initial conditions for *q* and *p*.

It turns out that there is flexibility in the choice of the function *E*. With an appropriate choice the phase-space coordinates obtained through the transformation generated by *W* are action-angle coordinates.

#### **Exercise 6.1: Hamilton–Jacobi with** *F*$_{1}$ {#Exe_6-1}

We have used an *F*$_{2}$-type generating function to carry out the Hamilton–Jacobi transformations. Carry out the equivalent transformations with an *F*$_{1}$-type generating function. Find the equations corresponding to equations ([6.4](/book/sicm/06-canonical-evolution/#disp_6-4)), ([6.5](/book/sicm/06-canonical-evolution/#disp_6-5)), and ([6.9](/book/sicm/06-canonical-evolution/#disp_6-9)).

#### 6.1.1 Harmonic Oscillator {#h3_6-1-1}

Consider the familiar time-independent Hamiltonian

$$
H(t,x,p)=\frac{p^{2}}{2m}+\frac{kx^{2}}{2}. \tag{6.10} \label{disp_6.10}
$$

We form the Hamilton–Jacobi equation for this problem:

$$
0=H(t,x,\partial_{1}F_{2}(t,x,p'))+\partial_{0}F_{2}(t,x,p'). \tag{6.11} \label{disp_6.11}
$$

Using *F*$_{2}$(*t*, *x*, *p*′) = *W* (*t*, *x*, *p*′) − *E*(*p*′)*t*, we find

$$
E(p')=H(t,x,\partial_{1}W(t,x,p')). \tag{6.12} \label{disp_6.12}
$$

Writing this out explicitly yields

$$
E(p')=\frac{{(\partial_{1}W(t,x,p'))}^{2}}{2m}+\frac{kx^{2}}{2}, \tag{6.13} \label{disp_6.13}
$$

and solving for ∂$_{1}$*W* gives

$$
\partial_{1}W(t,x,p')=\sqrt{2m\,(E(p')-\frac{kx^{2}}{2})}. \tag{6.14} \label{disp_6.14}
$$

Integrating gives the desired *W*:

$$
W(t,x,p')=\int^{x}\sqrt{2m\,(E(p')-\frac{kz^{2}}{2})}dz. \tag{6.15} \label{disp_6.15}
$$

We can use either *W* or the corresponding *F*$_{2}$ as the generating function. First, take *W* to be the generating function. We obtain the coordinate transformation by differentiating:

$$
\begin{aligned}
x' & =\partial_{2}W(t,x,p') \\
 & =\int^{x}\frac{mDE(p')}{\sqrt{2m\,(E(p')-\frac{kz^{2}}{2})}}dz
\end{aligned} \tag{6.16} \label{disp_6.16}
$$

and then integrating to get

$$
x'=\sqrt{\frac{m}{k}}DE(p')\arcsin (\sqrt{\frac{k}{2E(p')}x})+C(p'), \tag{6.17} \label{disp_6.17}
$$

with some integration constant *C*(*p*′). Inverting this, we get the unprimed coordinate in terms of the primed coordinate and momentum:

$$
x=\sqrt{\frac{2E(p')}{k}}\sin [\frac{1}{DE(p')}\sqrt{\frac{k}{m}}(x'-C(p'))]. \tag{6.18} \label{disp_6.18}
$$

The new Hamiltonian *H*′ depends only on the momentum:

$$
H'(t,x',p')=E(p'). \tag{6.19} \label{disp_6.19}
$$

The equations of motion are just

$$
\begin{aligned}
& Dx'(t)=\partial_{2}H'(t,x'(t),p'(t))=DE(p') \\
& Dp'(t)=-\partial_{1}H'(t,x'(t),p'(t))=0,
\end{aligned} \tag{6.20} \label{disp_6.20}
$$

with solution

$$
\begin{aligned}
& x'(t)=DE(p')t+x_{0}^{'} \\
& p'(t)=p_{0}^{'}
\end{aligned} \tag{6.21} \label{disp_6.21}
$$

for initial conditions $x_{0}^{'}$ and $p_{0}^{'}$. If we plug these expressions for *x*′(*t*) and *p*′(*t*) into equation ([6.18](/book/sicm/06-canonical-evolution/#disp_6-18)) we find

$$
\begin{aligned}
x(t) & =\sqrt{\frac{2E(p')}{k}}\sin [\frac{1}{DE(p')}\sqrt{\frac{k}{m}}(DE(p')t+x_{0}^{'}-C(p'))] \\
 & =\sqrt{\frac{2E(p')}{k}}\sin [\sqrt{\frac{k}{m}}(t-t_{0})] \\
 & =A\,\sin \,(\omega t+\varphi),
\end{aligned} \tag{6.22} \label{disp_6.22}
$$

where the angular frequency is $\omega =\sqrt{k/m}$, the amplitude is $A=\sqrt{2E(p')/k}$, and the phase is $\varphi =-\omega t_{0}=\omega (x_{0}^{'}-C(p'))/DE(p')$.

We can also use *F*$_{2}$ = *W* − *Et* as the generating function. The new Hamiltonian is zero, so both *x*′ and *p*′ are constant, but the relationship between the old and new variables is

$$
\begin{aligned}
x' & =\partial_{2}F_{2}(t,x,p') \\
 & =\partial_{2}W(t,x,p')-DE(p')t \\
 & =\int^{x}\frac{mDE(p')}{\sqrt{2m(E(p')-\frac{kz^{2}}{2})}}-DE(p')t \\
 & =\sqrt{\frac{m}{k}}DE(p')\,\arcsin \,(\sqrt{\frac{k}{2E(p')}}x)+C(p')-DE(p')t.
\end{aligned} \tag{6.23} \label{disp_6.23}
$$

Plugging in the solution $x'=x_{0}^{'}$ and $p'=p_{0}^{'}$ and solving for *x*, we find equation ([6.22](/book/sicm/06-canonical-evolution/#disp_6-22)). So once again we see that the two approaches are equivalent.

It is interesting to note that the solution depends upon the constants *E*(*p*′) and *DE*(*p*′), but otherwise the motion is not dependent in any essential way on what the function *E* actually is. The momentum *p* is constant and the values of the constants are set by the initial conditions. Given a particular function *E*, the initial conditions determine *p*′, but the solution can be obtained without further specifying the *E* function.

If we choose particular functions *E* we can get particular canonical transformations. For example, a convenient choice is simply

$$
E(p')=\alpha p', \tag{6.24} \label{disp_6.24}
$$

for some constant *α* that will be chosen later. We find

$$
x=\sqrt{\frac{2\alpha p'}{k}}\,\sin \frac{\omega}{\alpha}x'. \tag{6.25} \label{disp_6.25}
$$

So we see that a convenient choice is $\alpha =\omega =\sqrt{k/m}$, so

$$
x=\sqrt{\frac{2p'}{\beta}}\,\sin \,x', \tag{6.26} \label{disp_6.26}
$$

with $\beta =\sqrt{km}$. The new Hamiltonian is

$$
H'(t,x',p')=E(p')=\omega p'. \tag{6.27} \label{disp_6.27}
$$

The solution is just $x'=\omega t+x_{0}^{'}$ and $p'=p_{0}^{'}$. Substituting the expression for *x* in terms of *x*′ and *p*′ into *H*(*t*, *x*, *p*) = *H*′(*t*, *x*′, *p*′), we derive

$$
\begin{aligned}
& \begin{array}{lll}
p & ={[2m(p'\alpha -\frac{k}{2}x^{2})]}^{1/2} & \\
 & =\sqrt{2p'\beta}\,\cos x'. & (6.28)
\end{array} \\
& 
\end{aligned} \label{disp_6.28}
$$

The two transformation equations ([6.26](/book/sicm/06-canonical-evolution/#disp_6-26)) and ([6.28](/book/sicm/06-canonical-evolution/#disp_6-28)) are what we have called the polar-canonical transformation (equation [5.29](/book/sicm/05-canonical-transformations/#disp_5-29)). We have already shown that this transformation is canonical and that it solves the harmonic oscillator, but it was not derived. Here we have derived this transformation as a particular case of the solution of the Hamilton–Jacobi equation.

We can also explore other choices for the *E* function. For example, we could choose

$$
E(p')=\frac{1}{2}\alpha p{'}^{2}. \tag{6.29} \label{disp_6.29}
$$

Following the same steps as before, we find

$$
x=\sqrt{\frac{\alpha p{'}^{2}}{k}}\,\sin \frac{\omega}{\alpha}\frac{x'}{p'}. \tag{6.30} \label{disp_6.30}
$$

So a convenient choice is again *α* = *ω*, leaving

$$
\begin{aligned}
& x=\frac{p'}{\beta}\sin \frac{x'}{p'} \\
& p=\beta p'\cos \frac{x'}{p'},
\end{aligned} \tag{6.31} \label{disp_6.31}
$$

with *β* = (*km*)$^{1/4}$. By construction, this transformation is also canonical and also brings the harmonic oscillator problem into an easily solvable form:

$$
H'(t,x',p')=\frac{1}{2}\omega p{'}^{2}. \tag{6.32} \label{disp_6.32}
$$

The harmonic oscillator Hamiltonian has been transformed to what looks a lot like the Hamiltonian for a free particle. This is very interesting. Notice that whereas Hamiltonian ([6.27](/book/sicm/06-canonical-evolution/#disp_6-27)) does not have a well defined Legendre transform to an equivalent Lagrangian, the “free particle” harmonic oscillator has a well defined Legendre transform:

$$
L'(t,x',\dot{x}')=\frac{\dot{x}{'}^{2}}{2\omega}. \tag{6.33} \label{disp_6.33}
$$

Of course, there may be additional properties that make one choice more useful than others for particular applications.

#### Exercise 6.2: Pendulum {#Exe_6-2}

Formulate and solve a Hamilton–Jacobi equation for the pendulum; investigate both the circulating and oscillating regions of phase space. (Note: This is a long story and requires some knowledge of elliptic functions.)

#### 6.1.2 Hamilton–Jacobi Solution of the Kepler Problem {#h3_6-1-2}

We can use the Hamilton–Jacobi equation to find canonical coordinates that solve the Kepler problem. This is an essential first step in doing perturbation theory for orbital problems.

In rectangular coordinates (*x*, *y*, *z*), the Kepler Hamiltonian is

$$
H_{r}(t;x,y,z;p_{x},p_{y},p_{z})=\frac{p^{2}}{2m}-\frac{\mu}{r}, \tag{6.34} \label{disp_6.34}
$$

where *r*$^{2}$ = *x*$^{2}$ + *y*$^{2}$ + *z*$^{2}$ and $p^{2}=p_{x}^{2}+p_{y}^{2}+p_{z}^{2}$.

We try a generating function of the form $W(t;x,y,z;p_{x}^{'},p_{y}^{'},p_{z}^{'})$. The Hamilton–Jacobi equation is then{{< sidenote label="endnote_1" >}}Remember that ∂$_{1,0}$ means the derivative with respect to the first coordinate position.{{< /sidenote >}}

$$
\begin{aligned}
& \\
& \begin{array}{lll}
E(p') & =\frac{1}{2m}[{(\partial_{1,0}W(t;x,y,z;p_{x}^{'},p_{y}^{'},p_{z}^{'}))}^{2} & \\
 & \,\,\,\,\,\,\,\,\,\,\,+{(\partial_{1,1}W(t;x,y,z;p_{x}^{'},p_{y}^{'},p_{z}^{'}))}^{2} & \\
 & \,\,\,\,\,\,\,\,\,\,\,+{(\partial_{1,2}W(t;x,y,z;p_{x}^{'},p_{y}^{'},p_{z}^{'}))}^{2}]-\frac{\mu}{r}. & (6.35)
\end{array}
\end{aligned} \label{disp_6.35}
$$

This is a partial differential equation in the three partial derivatives of *W*. We stare at it a while and give up.

Next we try converting to spherical coordinates. This is motivated by the fact that the potential energy depends only on *r*. The Hamiltonian in spherical coordinates (*r*, *θ*, *φ*), where *θ* is the colatitude and *φ* is the longitude, is

$$
H_{s}(t;r,\theta,\varphi ;p_{r},p_{\theta},p_{\varphi})=\frac{1}{2m}[p_{r}^{2}+\frac{p_{\theta}^{2}}{r^{2}}+\frac{p_{\varphi}^{2}}{r^{2}{(\sin \,\theta)}^{2}}]-\frac{\mu}{r}. \tag{6.36} \label{disp_6.36}
$$

The Hamilton–Jacobi equation is

$$
\begin{aligned}
& E(p_{0}^{'},p_{1}^{'},p_{2}^{'}) \\
& \begin{array}{lll}
 & =\frac{1}{2m}\,[{(\partial_{1,0}W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'}))}^{2} & \\
 & \,\,\,\,\,+\frac{1}{r^{2}}{(\partial_{1,1}W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'}))}^{2} & \\
 & \,\,\,\,\,+\frac{1}{r^{2}{(\sin \theta)}^{2}}{(\partial_{1,2}W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'}))}^{2}]-\frac{\mu}{r}. & (6.37)
\end{array}
\end{aligned} \label{disp_6.37}
$$

We can solve this Hamilton–Jacobi equation by successively isolating the dependence on the various variables. Looking first at the *φ* dependence, we see that, outside of *W*, *φ* appears only in one partial derivative. If we write

$$
W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'})=f(r,\theta,p_{0}^{'},p_{1}^{'},p_{2}^{'})+p_{2}^{'}\varphi, \tag{6.38} \label{disp_6.38}
$$

then $\partial_{1,2}W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'})=p_{2}^{'}$, and then *φ* does not appear in the remaining equation for *f*:

$$
\begin{aligned}
& E(p_{0}^{'},p_{1}^{'},p_{2}^{'}) \\
& \begin{array}{lll}
 & =\frac{1}{2m}\{{(\partial_{0}f(r,\theta,p_{0}^{'},p_{1}^{'},p_{2}^{'}))}^{2} & \\
 & \,\,\,+\frac{1}{r^{2}}\,[{(\partial_{1}f\,\,(r,\theta,p_{0}^{'},p_{1}^{'},p_{2}^{'}))}^{2}+\frac{{(p_{2}^{'})}^{2}}{{(\sin \theta)}^{2}}]\,\}-\frac{\mu}{r}. & (6.39)
\end{array}
\end{aligned} \label{disp_6.39}
$$

Any function of the $p_{i}^{'}$ could have been used as the coefficient of *φ* in the generating function. This particular choice has the nice feature that $p_{2}^{'}$ is the *z* component of the angular momentum.

We can eliminate the *θ* dependence if we choose

$$
f(r,\theta,p_{0}^{'},p_{1}^{'},p_{2}^{'})=R(r,p_{0}^{'},p_{1}^{'},p_{2}^{'})+\Theta (\theta,p_{0}^{'},p_{1}^{'},p_{2}^{'}) \tag{6.40} \label{disp_6.40}
$$

and require that Θ be a solution to

$$
{(\partial_{0}\Theta (\theta,p_{0}^{'},p_{1}^{'},p_{2}^{'}))}^{2}+\frac{{(p_{2}^{'})}^{2}}{{(\sin \theta)}^{2}}={(p_{1}^{'})}^{2}. \tag{6.41} \label{disp_6.41}
$$

We are free to choose the right-hand side to be any function of the new momenta. This choice reflects the fact that the left-hand side is non-negative. It turns out that $p_{1}^{'}$ is the total angular momentum. This equation for Θ can be solved by quadrature.

The remaining equation that determines *R* is

$$
E(p_{0}^{'},p_{1}^{'},p_{2}^{'})=\frac{1}{2m}[{(\partial_{0}R(r,p_{0}^{'},p_{1}^{'},p_{2}^{'}))}^{2}+\frac{1}{r^{2}}{(p_{1}^{'})}^{2}]-\frac{\mu}{r}, \tag{6.42} \label{disp_6.42}
$$

which also can be solved by quadrature.

Altogether the solution of the Hamilton–Jacobi equation reads

$$
\begin{aligned}
W(r,\theta,\varphi,p_{0}^{'},p_{1}^{'},p_{2}^{'}) & =\int^{r}{(2mE(p_{0}^{'},p_{1}^{'},p_{2}^{'})+\frac{2m\mu}{r}-\frac{{(p_{1}^{'})}^{2}}{r^{2}})}^{1/2}dr \\
 & \,\,\,\,+\int^{\theta}{({(p_{1}^{'})}^{2}-\frac{{(p_{2}^{'})}^{2}}{{(\sin \theta)}^{2}})}^{1/2}d\theta \\
 & \,\,\,\,+p_{2}^{'}\varphi.
\end{aligned} \tag{6.43} \label{disp_6.43}
$$

It is interesting that our solution to the Hamilton–Jacobi partial differential equation is of the form

$$
\begin{aligned}
& W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'}) \\
& \begin{aligned}
\,\,\,\,\,\,\,\,\,\,\,=R(r,p_{0}^{'},p_{1}^{'},p_{2}^{'})+\Theta (\theta,p_{0}^{'},p_{1}^{'},p_{2}^{'})+\Phi (\varphi,p_{0}^{'},p_{1}^{'},p_{2}^{'}). & (6.44)
\end{aligned} \\
& \,\,\,\,\,\,\,\,\,\,\,
\end{aligned} \label{disp_6.44}
$$

Thus we have a separation-of-variables technique that involves writing the solution as a sum of functions of the individual variables. This might be contrasted with the separation-of-variables technique encountered in elementary quantum mechanics and classical electrodynamics, which uses products of functions of individual variables.

The coordinates *q*′ = (*q*′$^{0}$, *q*′$^{1}$, *q*′$^{2}$) conjugate to the momenta $p'=[p_{0}^{'},p_{1}^{'},p_{2}^{'}]$ are

$$
\begin{aligned}
q{'}^{0} & =\partial_{2,0}W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'}) \\
 & =m\partial_{0}E(p')\int^{r}{(2mE(p')+\frac{2m\mu}{r}-\frac{{(p_{1}^{'})}^{2}}{r^{2}})}^{-1/2}dr \\
q{'}^{1} & =\partial_{2,1}W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'}) \\
 & =p_{1}^{'}\,\int^{\theta}{({(p_{1}^{'})}^{2}-\frac{{(p_{2}^{'})}^{2}}{{(\sin \theta)}^{2}})}^{-1/2}d\theta \\
 & +\,\int^{r}(m\partial_{1}E(p')-\frac{p_{1}^{'}}{r^{2}})\,{(2mE(p')+\frac{2m\mu}{r}-\frac{{(p_{1}^{'})}^{2}}{r^{2}})}^{-1/2}dr \\
q{'}^{2} & =\partial_{2,2}W(t;r,\theta,\varphi ;p_{0}^{'},p_{1}^{'},p_{2}^{'}) \\
 & =\varphi -\frac{p_{2}^{'}}{{(\sin \theta)}^{2}}\int^{\theta}{({(p_{1}^{'})}^{2}-\frac{{(p_{2}^{'})}^{2}}{{(\sin \theta)}^{2}})}^{-1/2}d\theta \\
 & \,\,\,\,+m\partial_{2}E(p')\,\int^{r}{(2mE(p')+\frac{2m\mu}{r}-\frac{{(p_{1}^{'})}^{2}}{r^{2}})}^{-1/2}dr. \\
 & 
\end{aligned}
$$

We are still free to choose the functional form of *E*. A convenient (and conventional) choice is

$$
E(p_{0}^{'},p_{1}^{'},p_{2}^{'})=-\frac{m\mu^{2}}{2{(p_{0}^{'})}^{2}}. \tag{6.45} \label{disp_6.45}
$$

With this choice the momentum $p_{0}^{'}$ has dimensions of angular momentum, and the conjugate coordinate is an angle.

The Hamiltonian for the Kepler problem is reduced to

$$
H'(t,q',p')=E(p')=-\frac{m\mu^{2}}{2(p_{0}^{'})2}. \tag{6.46} \label{disp_6.46}
$$

Thus

$$
q{'}^{0}=nt+\beta^{0} \tag{6.47} \label{disp_6.47}
$$

$$
q{'}^{1}=\beta^{1} \tag{6.48} \label{disp_6.48}
$$

$$
q{'}^{2}=\beta^{2}, \tag{6.49} \label{disp_6.49}
$$

where $n=m\mu^{2}/{(p_{0}^{'})}^{3}$ and where *β*$^{0}$, *β*$^{1}$, and *β*$^{2}$ are the initial values of the components of *q*′. Only one of the new variables changes with time.

The canonical phase-space coordinates can be written in terms of the parameters that specify an orbit. We merely summarize the results; for further explanation see [[36](/book/sicm/references/#bib_36)] or [[38](/book/sicm/references/#bib_38)].

Assume we have a bound orbit with semimajor axis *a*, eccentricity *e*, inclination *i*, longitude of ascending node Ω, argument of pericenter *ω*, and mean anomaly *M*. The three canonical momenta are $p_{0}^{'}=\sqrt{m\mu a},p_{1}^{'}=\sqrt{m\mu a(1-e^{2})}$, and $p_{2}^{'}=\sqrt{m\mu a(1-e^{2})}\,\cos \,i$. The first momentum is related to the energy, the second momentum is the total angular momentum, and the third momentum is the component of the angular momentum in the *ẑ* direction. The conjugate canonical coordinates are (*q*′)$^{0}$ = *M*, (*q*′)$^{1}$ = *ω*, and (*q*′)$^{2}$ = Ω.

#### **6.1.3** *F*$_{2}$ **and the Lagrangian** {#h3_6-1-3}

The solution to the Hamilton–Jacobi equation, the mixed-variable generating function that generates time evolution, is related to the action used in the variational principle. In particular, the time derivative of the generating function along realizable paths has the same value as the Lagrangian.

Let $\tilde{F}_{2}(t)=F_{2}(t,q(t),p'(t))$ be the value of *F*$_{2}$ along the paths *q* and *p*′ at time *t*. The derivative of $\tilde{F}_{2}$ is

$$
\begin{aligned}
D\tilde{F}_{2}(t) & =\partial_{0}F_{2}(t,q(t),p'(t)) \\
 & \,\,\,\,\,\,\,+\partial_{1}F_{2}(t,q(t),p'(t))Dq(t) \\
 & \,\,\,\,\,\,\,+\partial_{2}F_{2}(t,q(t),p'(t))Dq'(t).
\end{aligned} \tag{6.50} \label{disp_6.50}
$$

Using the Hamilton–Jacobi equation ([6.4](/book/sicm/06-canonical-evolution/#disp_6-4)), this becomes

$$
\begin{aligned}
D\tilde{F}_{2}(t) & =-H(t,q(t),\partial_{1}F_{2}(t,q(t),p'(t))) \\
 & \,\,\,\,\,\,\,+\partial_{1}F_{2}(t,q(t),p'(t))Dq(t) \\
 & \,\,\,\,\,\,\,+\partial_{2}F_{2}(t,q(t),p'(t))Dq'(t).
\end{aligned} \tag{6.51} \label{disp_6.51}
$$

Now, using equation ([6.2](/book/sicm/06-canonical-evolution/#disp_6-2)), we get

$$
\begin{aligned}
& \begin{array}{lll}
D\tilde{F}_{2}(t) & =-H(t,q(t),p(t)) & \\
 & \,\,\,\,\,+p(t)Dq(t) & \\
 & \,\,\,\,\,+\partial_{2}F_{2}(t,q(t),p'(t))Dp'(t). & (6.52)
\end{array} \\
& 
\end{aligned} \label{disp_6.52}
$$

But $p(t)Dq(t)-H(t,q(t),p(t))=L(t,q(t),Dq(t))$, so

$$
D\tilde{F}_{2}(t)=L(t,q(t),Dq(t))+\partial_{2}F_{2}(t,q(t),p'(t))Dp'(t). \tag{6.53} \label{disp_6.53}
$$

On realizable paths we have *Dp*′(*t*) = 0, so along realizable paths the time derivative of *F*$_{2}$ is the same as the Lagrangian along the path. The time integral of the Lagrangian along any path is the action along that path. This means that, up to an additive term that is constant on realizable paths but may be a function of the transformed phase-space coordinates *q*′ and *p*′, the *F*$_{2}$ that solves the Hamilton–Jacobi equation has the same value as the Lagrangian action for realizable paths.

The same conclusion follows for the Hamilton–Jacobi equation formulated in terms of *F*$_{1}$. Up to an additive term that is constant on realizable paths but may be a function of the transformed phase-space coordinates *q*′ and *p*′, the *F*$_{1}$ that solves the corresponding Hamilton–Jacobi equation has the same value as the Lagrangian action for realizable paths.

Recall that a transformation given by an *F*$_{2}$-type generating function is also given by an *F*$_{1}$-type generating function related to it by a Legendre transform (see equation [5.142](/book/sicm/05-canonical-transformations/#disp_5-142)):

$$
F_{1}(t,q,q')=F_{2}(t,q,p')-q'p', \tag{6.54} \label{disp_6.54}
$$

provided the transformations are nonsingular. In this case, both *q*′ and *p*′ are constant on realizable paths, so the additive constants that make *F*$_{1}$ and *F*$_{2}$ equal to the Lagrangian action differ by *q*′*p*′.

#### Exercise 6.3: Harmonic oscillator {#Exe_6-3}

Let’s check this for the harmonic oscillator (of course).

**a.** Finish the integral ([6.15](/book/sicm/06-canonical-evolution/#disp_6-15)):

$$
W(t,x,p')=\int^{x}\sqrt{2m(E(p')-\frac{kz^{2}}{2})}dz.
$$

Write the result in terms of the amplitude $A=\sqrt{2E(p')/k}$.

**b.** Check that this generating function gives the transformation

$$
x'=\partial_{2}W(t,x,p')=\sqrt{\frac{m}{k}}DE(p')\,\arcsin (\frac{x}{\sqrt{2E(p')/k}}),
$$

which is the same as equation ([6.17](/book/sicm/06-canonical-evolution/#disp_6-17)) for a particular choice of the integration constant. The other part of the transformation is

$$
p=\partial_{1}W(t,x,p')=\sqrt{mk}\sqrt{A^{2}-x^{2}},
$$

with the same definition of *A* as before.

**c.** Compute the time derivative of the associated *F*$_{2}$ along realizable paths (*Dp*′(*t*) = 0), and compare it to the Lagrangian along realizable paths.

#### 6.1.4 The Action Generates Time Evolution {#h3_6-1-4}

We define the function $\bar{F}(t_{1},q_{1},t_{2},q_{2})$ to be the value of the action for a realizable path *q* such that *q*(*t*$_{1}$) = *q*$_{1}$ and *q*(*t*$_{2}$) = *q*$_{2}$. So $\bar{F}$ satisfies

$$
\bar{F}(t_{1},q(t_{1}),t_{2,}q(t_{2}))=S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}L\circ \Gamma [q]. \tag{6.55} \label{disp_6.55}
$$

For variations *η* that are not necessarily zero at the end times and for realizable paths *q*, the variation of the action is

$$
\begin{aligned}
\delta_{\eta}S[q](t_{1},t_{2}) & =(\partial_{2}L\circ \Gamma [q])\eta |_{t_{1}}^{t_{2}} \\
 & =p(t_{2})\eta (t_{2})-p(t_{1})\eta (t_{1}).
\end{aligned} \tag{6.56} \label{disp_6.56}
$$

Alternatively, the variation of *S*[*q*] in equation ([6.55](/book/sicm/06-canonical-evolution/#disp_6-55)) gives

$$
\begin{aligned}
\delta_{\eta}S[q](t_{1},t_{2}) & =\partial_{1}\bar{F}(t_{1},q(t_{1}),t_{2},q(t_{2}))\eta (t_{1}) \\
 & \,\,\,\,\,\,+\partial_{3}\bar{F}(t_{1},q(t_{1}),t_{2},q(t_{2}))\eta (t_{2}).
\end{aligned} \tag{6.57} \label{disp_6.57}
$$

Comparing equations ([6.56](/book/sicm/06-canonical-evolution/#disp_6-56)) and ([6.57](/book/sicm/06-canonical-evolution/#disp_6-57)) and using the fact that the variation *η* is arbitrary, we find

$$
\begin{aligned}
& \partial_{1}\bar{F}(t_{1},q(t_{1}),t_{2},q(t_{2}))=-p(t_{1}) \\
& \partial_{3}\bar{F}(t_{1},q(t_{1}),t_{2},q(t_{2}))=p(t_{2}).
\end{aligned} \tag{6.58} \label{disp_6.58}
$$

The partial derivatives of $\bar{F}$ with respect to the coordinate arguments give the momenta. Abstracting off paths, we have

$$
\begin{aligned}
& \partial_{1}\bar{F}(t_{1},q_{1},t_{2},q_{2})=-p_{1} \\
& \partial_{3}\bar{F}(t_{1},q_{1},t_{2},q_{2})=p_{2.}
\end{aligned} \tag{6.59} \label{disp_6.59}
$$

This looks a bit like the *F*$_{1}$-type generating function relations, but here there are two times. Solving equations ([6.59](/book/sicm/06-canonical-evolution/#disp_6-59)) for *q*$_{2}$ and *p*$_{2}$ as functions of *t*$_{2}$ and the initial state *t*$_{1}$, *q*$_{1}$, *p*$_{1}$, we get the time evolution of the system in terms of $\bar{F}$. The function $\bar{F}$ generates time evolution.

If we vary the lower limit of the action integral we get

$$
\partial_{0}(S[q])(t_{1},t_{2})=-L(t_{1},q(t_{1}),D_{q}(t_{1})). \tag{6.60} \label{disp_6.60}
$$

Using equation ([6.55](/book/sicm/06-canonical-evolution/#disp_6-55)), and given a realizable path *q* such that *q*(*t*$_{1}$) = *q*$_{1}$ and *q*(*t*$_{2}$) = *q*$_{2}$, we get the partial derivatives with respect to the time slots:

$$
\begin{aligned}
\partial_{0}(S[q])(t_{1},t_{2}) & =\partial_{0}\bar{F}(t_{1},q_{1},t_{2},q_{2})+\partial_{1}\bar{F}(t_{1},q_{1},t_{2},q_{2})Dq(t_{1}) \\
 & =\partial_{0}\bar{F}(t_{1},q_{1},t_{2},q_{2})-p(t_{1})D_{q}(t_{1}).
\end{aligned} \tag{6.61} \label{disp_6.61}
$$

Rearranging the terms of equation ([6.61](/book/sicm/06-canonical-evolution/#disp_6-61)) and using equation ([6.60](/book/sicm/06-canonical-evolution/#disp_6-60)) we get

$$
\begin{aligned}
\partial_{0}\bar{F}(t_{1},q_{1},t_{2},q_{2}) & =H(t_{1},q_{1},p_{1}) \\
 & =H(t_{1},q_{1},-\partial_{1}\bar{F}(t_{1},q_{1},t_{2},q_{2})),
\end{aligned} \tag{6.62} \label{disp_6.62}
$$

and similarly

$$
\begin{aligned}
\partial_{2}\bar{F}(t_{1},q_{1},t_{2},q_{2}) & =-H(t_{2},q_{2},p_{2}) \\
 & =-H(t_{2},q_{2},\partial_{3}\bar{F}(t_{1},q_{1},t_{2},q_{2})).
\end{aligned} \tag{6.63} \label{disp_6.63}
$$

These are a pair of Hamilton–Jacobi equations, computed at the endpoints of the path.

The function $\bar{F}$ can be written in terms of an *F*$_{1}$ that satisfies a Hamilton–Jacobi equation for *H*. We can compute time evolution by using the *F*$_{1}$ solution of the Hamilton–Jacobi equation to express the state (*t*$_{1}$, *q*$_{1}$, *p*$_{1}$) in terms of the constants *q*′ and *p*′. Using the same solution we can then perform a subsequent transformation back from *q*′ *p*′ to the original state variables at a different time *t*$_{2}$, giving the state (*t*$_{2}$, *q*$_{2}$, *p*$_{2}$). The composition of these two canonical transformations is canonical (see [exercise 5.12](/book/sicm/05-canonical-transformations/#Exe_5-12)).

The generating function for the composition is the difference of the generating functions for each step:

$$
\bar{F}_{x}(t_{1},q_{1},q',t_{2},q_{2})=F_{1}(t_{2},q_{2},q')-F_{1}(t_{1},q_{1},q'), \tag{6.64} \label{disp_6.64}
$$

with the condition

$$
\partial_{2}F_{1}(t_{2},q_{2},q')-\partial_{2}F_{1}(t_{1},q_{1},q')=0, \tag{6.65} \label{disp_6.65}
$$

which allows us to eliminate *q*′ in terms of *t*$_{1}$, *q*$_{1}$, *t*$_{2}$, and *q*$_{2}$. So we can write

$$
\bar{F}(t_{1},q_{1},t_{2},q_{2})=F_{1}(t_{2},q_{2},q')-F_{1}(t_{1},q_{1},q'). \tag{6.66} \label{disp_6.66}
$$

#### Exercise 6.4: Uniform acceleration {#Exe_6-4}

**a.** Compute the Lagrangian action, as a function of the endpoints and times, for a uniformly accelerated particle. Use this to construct the canonical transformation for time evolution from a given initial state.

**b.** Solve the Hamilton–Jacobi equation for the uniformly accelerated particle, obtaining the *F*$_{1}$ that makes the transformed Hamiltonian zero. Show that the Lagrangian action can be expressed as a difference of two applications of this *F*$_{1}$.

## 6.2 Time Evolution is Canonical {#h1-37}

We use time evolution to generate a transformation

$$
(t,q,p)=\mathcal{C}_{\Delta}(t',q',p') \tag{6.67} \label{disp_6.67}
$$

that is obtained in the following way. Let $\sigma (t)=(t,\bar{q}(t),\bar{p}(t))$ be a solution of Hamilton’s equations. The transformation $\mathcal{C}_{\Delta}$ satisfies

$$
\mathcal{C}_{\Delta}(\sigma (t))=\sigma (t+\Delta), \tag{6.68} \label{disp_6.68}
$$

or, equivalently,

$$
\mathcal{C}_{\Delta}(t,\bar{q}(t),\bar{p}(t))=(t+\Delta,\bar{q}(t+\Delta),\bar{p}(t+\Delta)). \tag{6.69} \label{disp_6.69}
$$

Notice that $\mathcal{C}_{\Delta}$ changes the time component. This is the first transformation of this kind that we have considered.{{< sidenote label="endnote_2" >}}Our theorems about which transformations are canonical are still valid, because a shift of time does not affect the symplectic condition. See footnote [14](/book/sicm/05-canonical-transformations/#endnote_14) in [Chapter 5](/book/sicm/05-canonical-transformations/).{{< /sidenote >}}

Given a state (*t*′, *q*′, *p*′), we find the phase-space path *σ* emanating from this state as an initial condition, satisfying

$$
\begin{aligned}
& q'=\bar{q}(t') \\
& p'=\bar{p}(t').
\end{aligned} \tag{6.70} \label{disp_6.70}
$$

The value (*t*, *q*, *p*) of $\mathcal{C}_{\Delta}(t',q',p')$ is then $(t'+\Delta,\bar{q}(t'+\Delta),\bar{p}(t'+\Delta))$.

Time evolution is canonical if the transformation $\mathcal{C}_{\Delta}$ is symplectic and if the Hamiltonian transforms in an appropriate manner. The transformation $\mathcal{C}_{\Delta}$ is symplectic if the bilinear antisymmetric form *ω* is invariant (see equation [5.73](/book/sicm/05-canonical-transformations/#disp_5-73)) for a general pair of linearized state variations with zero time component.

Let *ζ*′ be an increment with zero time component of the state (*t*′, *q*′, *p*′). The linearized increment in the value of $\mathcal{C}_{\Delta}(t',q',p')$ is $\zeta =D\mathcal{C}_{\Delta}(t',q',p')\zeta '$: The image of the increment is obtained by multiplying the increment by the derivative of the transformation. On the other hand, the transformation is obtained by time evolution, so the image of the increment can also be found by the time evolution of the linearized variational system. Let

$$
\begin{aligned}
& \bar{\zeta}(t)=(0,\bar{\zeta}_{q}(t),\bar{\zeta}_{p}(t)) \\
& \bar{\zeta}'(t)=(0,\bar{\zeta}_{p}^{'}(t),\bar{\zeta}_{p}^{'}(t))
\end{aligned} \tag{6.71} \label{disp_6.71}
$$

be variations of the state path $\sigma (t)=(t,\bar{q}(t),\bar{p}(t))$; then

$$
\begin{aligned}
& \bar{\zeta}(t+\Delta)=D\mathcal{C}_{\Delta}(t,q(t),p(t))\bar{\zeta}(t) \\
& \bar{\zeta}'(t+\Delta)=D\mathcal{C}_{\Delta}(t,q(t),p(t))\bar{\zeta}'(t).
\end{aligned} \tag{6.72} \label{disp_6.72}
$$

The symplectic requirement is

$$
\omega (\bar{\zeta}(t),\bar{\zeta}'(t))\,=\omega (\bar{\zeta}(t+\Delta),\,\bar{\zeta}'(t+\Delta)). \tag{6.73} \label{disp_6.73}
$$

This must be true for arbitrary Δ, so it is satisfied if the following quantity is constant:

$$
\begin{aligned}
A(t) & =\omega (\bar{\zeta}(t),\,\bar{\zeta}'(t)) \\
 & =P(\bar{\zeta}'(t))Q(\bar{\zeta}(t))-P(\bar{\zeta}(t))Q(\bar{\zeta}'(t)) \\
 & =\bar{\zeta}_{p}^{'}(t)\bar{\zeta}_{q}(t)-\bar{\zeta}_{p}(t)\bar{\zeta}_{q}^{'}(t).
\end{aligned} \tag{6.74} \label{disp_6.74}
$$

We compute the derivative:

$$
\begin{array}{lll}
DA(t) & =D\bar{\zeta}_{p}^{'}(t)\bar{\zeta}_{q}(t)+\bar{\zeta}_{p}^{'}(t)D\bar{\zeta}_{q}(t) & \\
 & \,\,\,\,\,-D\bar{\zeta}_{p}(t)\bar{\zeta}_{q}^{'}(t)-\bar{\zeta}_{p}(t)D\bar{\zeta}_{q}^{'}(t). & 6.75
\end{array} \label{disp_6.75}
$$

With Hamilton’s equations, the variations satisfy

$$
\begin{aligned}
D\bar{\zeta}_{q}(t) & =\partial_{1}\partial_{2}H(t,\bar{q}(t),\bar{p}(t))\bar{\zeta}_{q}(t) \\
 & \,\,\,\,\,+\partial_{2}\partial_{2}H(t,\bar{q}(t),\bar{p}(t))\bar{\zeta}_{p}(t), \\
D\bar{\zeta}_{p}(t) & =-\partial_{1}\partial_{1}H(t,\bar{q}(t),\bar{p}(t))\bar{\zeta}_{q}(t) \\
 & \,\,\,\,\,-\partial_{2}\partial_{1}H(t,\bar{q}(t),\bar{p}(t))\bar{\zeta}_{p}(t).
\end{aligned} \tag{6.76} \label{disp_6.76}
$$

Substituting these into *DA* and collecting terms, we find{{< sidenote label="endnote_3" >}}Partial derivatives of structured arguments do not generally commute, so this deduction is not as simple as it may appear.{{< /sidenote >}}

$$
DA(t)=0. \tag{6.77} \label{disp_6.77}
$$

We conclude that time evolution generates a phase-space transformation with symplectic derivative.

To make a canonical transformation we must specify how the Hamiltonian transforms. The same Hamiltonian describes the evolution of a state and a time-advanced state because the latter is just another state. Thus the transformed Hamiltonian is the same as the original Hamiltonian.

### Liouville’s theorem, again

We deduced that volumes in phase space are preserved by time evolution by showing that the divergence of the phase flow is zero, using the equations of motion (see [section 3.8](/book/sicm/03-hamiltonian-mechanics/#h1-21a)). We can also show that volumes in phase space are preserved by the evolution using the fact that time evolution is a canonical transformation.

We have shown that phase-space volume is preserved for sym-plectic transformations. Now we have shown that the transformation generated by time evolution is a symplectic transformation. Therefore, the transformation generated by time evolution preserves phase-space volume. This is an alternate proof of Liouville’s theorem.

### Another time-evolution transformation

There is another canonical transformation that can be constructed from time evolution. We define the transformation $\mathcal{C}_{\Delta}^{'}$ such that

$$
\mathcal{C}_{\Delta}^{'}=C_{\Delta}\circ S_{-\Delta}, \tag{6.78} \label{disp_6.78}
$$

where *S*$_{\Delta}$(*a*, *b*, *c*) = (*a* + Δ, *b*, *c*) shifts the time of a phase-space state.{{< sidenote label="endnote_4" >}}The transformation *S*$_{\Delta}$ is an identity on the *qp* components, so it is symplectic. Although it adjusts the time, it is not a time-dependent transformation in that the *qp* components do not depend upon the time. Thus, if we adjust the Hamiltonian by composition with *S*$_{\Delta}$ we have a canonical transformation.{{< /sidenote >}} More explicitly, given a state (*t*, *q*′, *p*′), we evolve the state that is obtained by subtracting Δ from *t*; that is, we take the state (*t* − Δ, *q*′, *p*′) as an initial state for evolution by Hamilton’s equations. The state path *σ* satisfies

$$
\begin{aligned}
\sigma (t-\Delta) & =(t-\Delta,\bar{q}(t-\Delta),\bar{p}(t-\Delta)) \\
 & =(t-\Delta,q',p').
\end{aligned} \tag{6.79} \label{disp_6.79}
$$

The output of the transformation is the state

$$
(t,q,p)=\sigma (t)=(t,\bar{q}(t),\bar{p}(t)). \tag{6.80} \label{disp_6.80}
$$

The transformation satisfies

$$
(t,\bar{q}(t),\bar{p}(t))=\mathcal{C}_{\Delta}^{'}(t,\bar{q}(t-\Delta),\bar{p}(t-\Delta)). \tag{6.81} \label{disp_6.81}
$$

The arguments of $\mathcal{C}_{\Delta}^{'}$ are not a consistent phase-space state; the time argument must be decremented by Δ to obtain a consistent state. The transformation is completed by evolution of this consistent state.

Why is this a good idea? Our usual canonical transformations do not change the time component. The $\mathcal{C}_{\Delta}$ transformation changes the time component, but $\mathcal{C}_{\Delta}^{'}$ does not. It is canonical and in the usual form:

$$
(t,q,p)=\mathcal{C}_{\Delta}^{'}(t,q',p'). \tag{6.82} \label{disp_6.82}
$$

The $\mathcal{C}_{\Delta}^{'}$ transformation requires an adjustment of the Hamiltonian. The Hamiltonian $H_{\Delta}^{'}$ that gives the correct Hamilton’s equations at the transformed phase-space point is the original Hamiltonian composed with a function that decrements the independent variable by Δ:

$$
H_{\Delta}^{'}(t,q,p)=H(t-\Delta,q,p) \tag{6.83} \label{disp_6.83}
$$

or

$$
H_{\Delta}^{'}=H\circ S_{-\Delta}. \tag{6.84} \label{disp_6.84}
$$

Notice that if *H* is time independent then $H_{\Delta}^{'}=H$.

Assume we have a procedure `C` such that `((C delta-t) state)` implements a time-evolution transformation $\mathcal{C}_{\Delta}$ of the state `state` with time interval `delta-t`; then the procedure `Cp` such that `((Cp delta-t) state)` implements $\mathcal{C}_{\Delta}^{'}$ of the same state and time interval can be derived from the procedure `C` by using the procedure

```scheme
(define ((C->Cp C) delta-t)
  (compose (C delta-t) (shift-t (- delta-t))))
```

where `shift-t` implements *S*$_{\Delta}$:

```scheme
(define ((shift-t delta-t) state)
  (up
    (+ (time state) delta-t)
    (coordinate state)
    (momentum state)))
```

To complete the canonical transformation we have a procedure that transforms the Hamiltonian:

```scheme
(define ((H->Hp delta-t) H)
  (compose H (shift-t (- delta-t))))
```

So both $\mathcal{C}$ and $\mathcal{C}'$ can be used to make canonical transformations by specifying how the old and new Hamiltonians are related. For $\mathcal{C}_{\Delta}$ the Hamiltonian is unchanged. For $\mathcal{C}_{\Delta}^{'}$ the Hamiltonian is time shifted.

#### Exercise 6.5: Verification {#Exe_6-5}

The condition ([5.20](/book/sicm/05-canonical-transformations/#disp_5-20)) that Hamilton’s equations are preserved for $\mathcal{C}_{\Delta}$ is

$$
D_{s}H\circ \mathcal{C}_{\Delta}=D\mathcal{C}_{\Delta}\,D_{s}H_{\Delta}^{'},
$$

and the condition that Hamilton’s equations are preserved for $\mathcal{C}_{\Delta}^{'}$ is

$$
D_{s}H\circ \mathcal{C}_{\Delta}^{'}=D\mathcal{C}_{\Delta}^{'}\,D_{s}H_{\Delta}^{'}.
$$

Verify that these conditions are satisfied.

#### Exercise 6.6: Driven harmonic oscillator {#Exe_6-6}

We can use the simple driven harmonic oscillator to illustrate that time evolution yields a symplectic transformation that can be extended to be canonical in two ways. We use the driven harmonic oscillator because its solution can be compactly expressed in explicit form.

Suppose that we have a harmonic oscillator with natural frequency *ω*$_{0}$ driven by a periodic sinusoidal drive of frequency *ω* and amplitude *α*. The Hamiltonian we will consider is

$$
H(t,q,p)=\frac{1}{2}p^{2}+\frac{1}{2}\omega_{0}^{2}q^{2}-\alpha q\,\cos \,\omega t.
$$

The general solution for a given initial state (*t*$_{0}$, *q*$_{0}$, *p*$_{0}$) evolved for a time Δ is

$$
\begin{aligned}
& \begin{aligned}
& \left( \begin{matrix}
q(t_{0}+\Delta) \\
p(t_{0}+\Delta)/\omega_{0}
\end{matrix} \right) \\
& \,\,\,\,\,\,\,\,\,=\left( \begin{matrix}
\cos \omega_{0}\Delta & \sin \omega_{0}\Delta \\
-\sin \omega_{0}\Delta & \cos \omega_{0}\Delta
\end{matrix} \right)\left( \begin{matrix}
q_{0}-\alpha '\,\cos \omega t_{0} \\
(1/\omega_{0})(p_{0}+\alpha '\omega \sin \omega t_{0})
\end{matrix} \right) \\
& \,\,\,\,\,\,\,\,\,\,\,\,\,\,+\left( \begin{matrix}
\alpha '\,\cos \omega (t_{0}+\Delta) \\
-\alpha '(\omega /\omega_{0})\,\sin \omega (t_{0}+\Delta)
\end{matrix} \right)
\end{aligned} \\
& \begin{aligned}
& \\
& \,\,\,\,\,\,\, \\
& 
\end{aligned}
\end{aligned}
$$

where $\alpha '=\alpha /(\omega_{0}^{2}-\omega^{2}).$

**a.** Fill in the details of the procedure

```scheme
(define (((C* alpha omega omega0) delta-t) state)
  … )
```

that implements the time-evolution transformation of the driven harmonic oscillator. Let `C` be `(C* alpha omega omega0)`.

**b.** In terms of `C*`, the general solution emanating from a given state is

```scheme
(define (((solution alpha omega omega0) state0) t)
  (((C* alpha omega omega0) (- t (time state0))) state0))
```

Check that the implementation of `C*` is correct by using it to construct the solution and verifying that the solution satisfies Hamilton’s equations. Further check the solution by comparing to numerical integration.

**c.** We know that for any phase-space state function *F* the rate of change of that function along a solution path *σ* is

$$
D(F\circ \sigma)=\partial_{0}F\circ \sigma +\{F,H\}\circ \sigma.
$$

Show, by writing a short program to test it, that this is true of the function implemented by `(C delta)` for the driven oscillator. Why is this interesting?

**d.** Use the procedure `symplectic-transform?` to show that both `C` and `Cp` are symplectic.

**e.** Use the procedure `canonical?` to verify that both `C` and `Cp` are canonical with the appropriate transformed Hamiltonian.

#### 6.2.1 Another View of Time Evolution {#h3_6-2-1}

We can also show that time evolution generates canonical transformations using the Poincaré–Cartan integral invariant.

Consider a two-dimensional region of phase-space coordinates, *R*′, at some particular time *t*′ (see [figure 6.1](/book/sicm/06-canonical-evolution/#fig-fig_6-1)). Let *R* be the image of this region at time *t* under time evolution for a time interval of Δ. The time evolution is governed by a Hamiltonian *H*. Let $\sum_{i}\,A_{i}$ be the sum of the oriented areas of the projections of *R* onto the fundamental canonical planes.{{< sidenote label="endnote_5" >}}By Stokes’s theorem we may compute the area of a region by a line integral around the boundary of the region. We define the positive sense of the area to be the area enclosed by a curve that is traversed in a counterclockwise direction, when drawn on a plane with the coordinate on the abscissa and the momentum on the ordinate.{{< /sidenote >}} Similarly, let $\sum_{i}\,A_{i}^{'}$ be the sum of oriented projected areas for *R*′. We will show that $\sum_{i}\,A_{i}=\sum_{i}\,A_{i}^{'}$, and thus the Poincaré integral invariant is preserved by time evolution. By showing that the Poincaré integral invariant is preserved, we will have shown that the *qp* part of the transformation generated by time evolution is symplectic. From this we can construct canonical transformations from time evolution as before.

In the extended phase space we see that the evolution sweeps out a cylindrical volume with endcaps *R*′ and *R*, each at a fixed time. Let *R*″ be the two-dimensional region swept out by the trajectories that map the boundary of region *R*′ to the boundary of region *R*. The regions *R*, *R*′, and *R*″ together form the boundary of a volume of phase-state space.

The Poincaré–Cartan integral invariant on the whole boundary is zero.{{< sidenote label="endnote_6" >}}We can see this as follows. Let *γ* be any closed curve in the boundary. This curve divides the boundary into two regions. By Stokes’s theorem the integral invariant over both of these pieces can be written as a line integral along this boundary, but they have opposite signs, because *γ* is traversed in opposite directions to keep the surface on the left. So we conclude that the integral invariant over the entire surface is zero.{{< /sidenote >}} Thus

$$
\sum_{i=0}^{n}A_{i}-\sum_{i=0}^{n}A_{i}^{'}+\sum_{i=0}^{n}A_{i}^{''}=0, \tag{6.85} \label{disp_6.85}
$$

where the *n* index indicates the *t*, *p$_{t}$* canonical plane. The second term is negative, because in the extended phase space we take the area to be positive if the normal to the surface is outward pointing.

We will show that the Poincaré–Cartan integral invariant for a region of phase space that is generated by time evolution is zero:

$$
\sum_{i=0}^{n}A_{i}^{''}=0. \tag{6.86} \label{disp_6.86}
$$

This will allow us to conclude

$$
\sum_{i=0}^{n}A_{i}-\sum_{i=0}^{n}A_{i}^{'}=0. \tag{6.87} \label{disp_6.87}
$$

The areas of the projection of *R* and *R*′ on the *t*, *p$_{t}$* plane are zero because *R* and *R*′ are at constant times, so for these regions the Poincaré–Cartan integral invariant is the same as the Poincaré integral invariant. Thus

$$
\sum_{i=0}^{n-1}A_{i}=\sum_{i=0}^{n-1}A_{i}^{'}. \tag{6.88} \label{disp_6.88}
$$

We are left with showing that the Poincaré–Cartan integral invariant for the region *R*″ is zero. This will be zero if the contribution from any small piece of *R*″ is zero. We will show this by showing that the *ω* form (see equation [5.70](/book/sicm/05-canonical-transformations/#disp_5-70)) on a small parallelogram in this region is zero. Let (0; *q*, *t*; *p*, *p$_{t}$*) be a vertex of this parallelogram. The parallelogram is specified by two edges *ζ*$_{1}$ and *ζ*$_{2}$ emanating from this vertex. For edge *ζ*$_{1}$ of the parallelogram, we take a constant-time phase-space increment with length Δ*q* and Δ*p* in the *q* and *p* directions. The first-order change in the Hamiltonian that corresponds to these changes is

{{< fig src="images/sicm/Art_P1185.jpg" label="fig:Fig_6-1" alt="Figure 6.1 All points in some two-dimensional region R ′ in phase space at time t ′ are evolved for some time interval Δ. At the time t the set of points define the two-dimensional region R . For example, the state labeled by the phase-spac" short="All points in some two-dimensional region R ′ in phase space at time t ′ are evolved for some t" >}}All points in some two-dimensional region *R*′ in phase space at time *t*′ are evolved for some time interval Δ. At the time *t* the set of points define the two-dimensional region *R*. For example, the state labeled by the phase-space coordinates (*t*′, *q*′, *p*′) evolves to the state labeled by the coordinates (*t*, *q*, *p*).{{< /fig >}}

$$
\Delta H=\partial_{1}H(t,q,p)\Delta q+\partial_{2}H(t,q,p)\Delta p \tag{6.89} \label{disp_6.89}
$$

for constant time Δ*t* = 0. The increment Δ*p$_{t}$* is the negative of Δ*H*. So the extended phase-space increment is

$$
\zeta_{1}=(0;\Delta q,\,0;\,\Delta p,-\partial_{1}H(t,q,p)\Delta q-\partial_{2}H(t,q,p)\Delta p). \tag{6.90} \label{disp_6.90}
$$

The edge *ζ*$_{2}$ is obtained by time evolution of the vertex for a time interval Δ*t*. Using Hamilton’s equations, we obtain

$$
\begin{aligned}
\zeta_{2} & =(0;Dq(t)\Delta t,\Delta t;Dp(t)\Delta t,Dp_{t}(t)\Delta t) \\
 & =(0;\partial_{2}H(t,q,p)\Delta t,\Delta t;-\partial_{1}H(t,q,p)\Delta t,-\partial_{0}H(t,q,p)\Delta t).
\end{aligned} \tag{6.91} \label{disp_6.91}
$$

The *ω* form applied to these incremental states that form the edges of this parallelogram gives the area of the parallelogram:

$$
\begin{aligned}
& \omega (\zeta_{1},\zeta_{2}) \\
& \begin{array}{lll}
\,\,=Q(\zeta_{1})P(\zeta_{2})-P(\zeta_{1})Q(\zeta_{2}) & & \\
\,\,=(\Delta q,0) & & \\
\,\,\,\,\,\,\,\,\,\,\,\,\,\,.(-\partial_{1}H(t,q,p)\Delta t,-\partial_{0}H(t,q,p)\Delta t) & & \\
\,\,-(\Delta p,-\partial_{1}H(t,q,p)\Delta q-\partial_{2}H(t,q,p)\Delta p) & & \\
\,\,\,\,\,\,\,\,\,\,\,\,\,.(\partial_{2}H(t,q,p)\Delta t,\Delta t) & & \\
\,\,=0. & (6.92) & 
\end{array}
\end{aligned} \label{disp_6.92}
$$

So we may conclude that the integral of this expression over the entire surface of the tube of trajectories is also zero. Thus the Poincaré–Cartan integral invariant is zero for any region that is generated by time evolution.

Having proven that the trajectory tube provides no contribution, we have shown that the Poincaré integral invariant of the two endcaps is the same. This proves that time evolution generates a symplectic *qp* transformation.

### Area preservation of surfaces of section

We can use the Poincaré–Cartan invariant to prove that for autonomous two-degree-of-freedom systems, surfaces of section (constructed appropriately) preserve area.

To show this we consider a surface of section for one coordinate (say *q*$_{2}$) equal to zero. We construct the section by accumulating the (*q*$_{1}$, *p*$_{1}$) pairs. We assume that all initial conditions have the same energy. We compute the sum of the areas of canonical projections in the extended phase space again. Because all initial conditions have the same *q*$_{2}$ = 0 there is no area on the *q*$_{2}$, *p*$_{2}$ plane, and because all the trajectories have the same value of the Hamiltonian the area of the projection on the *t, p$_{t}$* plane is also zero. So the sum of areas of the projections is just the area of the region on the surface of section. Now let each point on the surface of section evolve to the next section crossing. For each point on the section this may take a different amount of time. Compute the sum of the areas again for the mapped region. Again, all points of the mapped region have the same *q*$_{2}$, so the area on the *q*$_{2}$, *p*$_{2}$ plane is zero, and they continue to have the same energy, so the area on the *t, p$_{t}$* plane is zero. So the area of the mapped region is again just the area on the surface of section, the *q*$_{1}$, *p*$_{1}$ plane. Time evolution preserves the sum of areas, so the area on the surface of section is the same as the mapped area.

Thus surfaces of section preserve area provided that the section points are entirely on a canonical plane. For example, to make the Hénon–Heiles surfaces of section (see [section 3.6.3](/book/sicm/03-hamiltonian-mechanics/#h3_3-6-3)) we plotted *p$_{y}$* versus *y* when *x* = 0 with *p$_{x}$* ≥ 0. So for all section points the *x* coordinate has the fixed value 0, the trajectories all have the same energy, and the points accumulated are entirely in the *y*, *p$_{y}$* canonical plane. So the Hénon–Heiles surfaces of section preserve area.

#### 6.2.2 Yet Another View of Time Evolution {#h3_6-2-2}

We can show directly from the action principle that time evolution generates a symplectic transformation.

Recall that the Lagrangian action *S* is

$$
S[q](t_{1},t_{2})=\int_{t_{1}}^{t_{2}}L\circ \Gamma [q]. \tag{6.93} \label{disp_6.93}
$$

We computed the variation of the action in deriving the Lagrange equations. The variation is (see equation [1.33](/book/sicm/01-lagrangian-mechanics/#disp_1-33))

$$
\delta_{\eta}S[q](t_{1},t_{2})=(\partial_{2}L\circ \Gamma [q])\eta |_{t_{1}}^{t_{2}}-\int_{t_{1}}^{t_{2}}(\mathcal{E}[L]\circ \Gamma [q])\eta, \tag{6.94} \label{disp_6.94}
$$

rewritten in terms of the Euler–Lagrange operator $\mathcal{E}$. In the derivation of the Lagrange equations we considered only variations that preserved the endpoints of the path being tested. However, equation ([6.94](/book/sicm/06-canonical-evolution/#disp_6-94)) is true of arbitrary variations. Here we consider variations that are not zero at the endpoints around a realizable path *q* (one for which $\mathcal{E}$ [*L*] ∘ Γ[*q*] = 0). For these variations the variation of the action is just the integrated term:

$$
\delta_{\eta}S[q](t_{1},t_{2})=(\partial_{2}L\circ \Gamma [q])\eta |_{t_{1}}^{t_{2}}=p(t_{2})\eta (t_{2})-p(t_{1})\eta (t_{1}). \tag{6.95} \label{disp_6.95}
$$

Recall that *p* and *η* are structures, and the product implies a sum of products of components.

Consider a continuous family of realizable paths; the path for parameter *s* is $\tilde{q}(s)$ and the coordinates of this path at time *t* are $\tilde{q}(s)(t)$. We define $\tilde{\eta}(s)=D\tilde{q}(s)$; the variation of the path along the family is the derivative of the parametric path with respect to the parameter. Let

$$
\tilde{S}(s)=S[\tilde{q}(s)](t_{1},t_{2}) \tag{6.96} \label{disp_6.96}
$$

be the value of the action from *t*$_{1}$ to *t*$_{2}$ for path $\tilde{q}(s)$. The derivative of the action along this parametric family of paths is{{< sidenote label="endnote_7" >}}Let *f* be a path-dependent function, $\tilde{\eta}(s)=D\tilde{q}(s)$, and $g(s)=f[\tilde{q}(s)]$. The variation of *f* at $\tilde{q}(s)$ in the direction $\tilde{\eta}(s)$ is $\delta_{\tilde{\eta}(s)}f[\tilde{q}(s)]=Dg(s)$.{{< /sidenote >}}

$$
\begin{aligned}
D\tilde{S}(s) & =\delta_{\tilde{\eta}(s)}S[\tilde{q}(s)] \\
 & =(\partial_{2}L\circ \Gamma [\tilde{q}(s)])\tilde{\eta}(s)|_{t_{1}}^{t_{2}}-\int_{t_{1}}^{t_{2}}(\mathcal{E}[L]\circ \Gamma [\tilde{q}(s)])\tilde{\eta}(s).
\end{aligned} \tag{6.97} \label{disp_6.97}
$$

Because $\tilde{q}(s)$ is a realizable path, $\mathcal{E}[L]\circ \Gamma [\tilde{q}(s)]=0$. So

$$
\begin{aligned}
D\tilde{S}(s) & =(\partial_{2}L\circ \Gamma [\tilde{q}(s)])\tilde{\eta}(s)|_{t_{1}}^{t_{2}} \\
 & =\tilde{p}(s)(t_{2})\tilde{\eta}(s)(t_{2})-\tilde{p}(s)(t_{1})\tilde{\eta}(s)(t_{1}),
\end{aligned} \tag{6.98} \label{disp_6.98}
$$

where $\tilde{p}(s)$ is the momentum conjugate to $\tilde{q}(s)$. The integral of $D\tilde{S}$ is

$$
\begin{aligned}
S[\tilde{q}(s_{2})](t_{1},t_{2})-S[\tilde{q}(s_{1})](t_{1},t_{2}) & =\int_{s_{1}}^{s_{2}}(D\tilde{S}) \\
 & =\int_{s_{1}}^{s_{2}}(h(t_{2})-h(t_{1})),
\end{aligned} \tag{6.99} \label{disp_6.99}
$$

where

$$
h(t)(s)=\tilde{p}(s)(t)\tilde{\eta}(s)(t)=\tilde{p}(s)(t)D\tilde{q}(s)(t). \tag{6.100} \label{disp_6.100}
$$

In conventional notation the latter line integral is written

$$
\int_{\gamma_{2}}\sum_{i}p_{i}dq^{i}-\int_{\gamma_{1}}\sum_{i}p_{i}dq^{i}, \tag{6.101} \label{disp_6.101}
$$

where $\gamma_{1}(s)=\tilde{q}(s)(t_{1})\,$ and $\gamma_{2}(s)=\tilde{q}(s)(t_{2})$.

For a loop family of paths (such that $\tilde{q}(s_{2})=\tilde{q}(s_{1})$), the difference of actions at the endpoints vanishes, so we deduce

$$
\oint_{\gamma_{2}}\sum_{i}p_{i}dq^{i}=\oint_{\gamma_{1}}\sum_{i}p_{i}dq^{i}, \tag{6.102} \label{disp_6.102}
$$

which is the line-integral version of the integral invariants.

In terms of area integrals, using Stokes’s theorem, this is

$$
\begin{aligned}
\sum_{i}\int_{R_{2}^{i}}dp_{i}dq^{i}= & \sum_{i}\int_{R_{1}^{i}}dp_{i}dq^{i},
\end{aligned} \tag{6.103} \label{disp_6.103}
$$

where $R_{j}^{i}$ are the regions in the *i*th canonical plane. We have found that the time evolution preserves the integral invariants, and thus time evolution generates a symplectic transformation.

## 6.3 Lie Transforms {#h1-38}

The evolution of a system under any Hamiltonian generates a continuous family of canonical transformations. To study the behavior of some system governed by a Hamiltonian *H*, it is sometimes appropriate to use a canonical transformation generated by evolution governed by another Hamiltonian-like function *W* on the same phase space. Such a canonical transformation is called a *Lie transform*.

The functions *H* and *W* are both Hamiltonian-shaped functions defined on the same phase space. Time evolution for an interval Δ governed by *H* is a canonical transformation $\mathcal{C}_{\Delta,H}$. Evolution by *W* for an interval *ϵ* is a canonical transformation $\mathcal{C}_{\epsilon,W}^{'}$:

$$
(t,q,p)=\mathcal{C}_{\epsilon,W}^{'}(t,q',p'). \tag{6.104} \label{disp_6.104}
$$

The independent variable in the *H* evolution is time, and the independent variable in the *W* evolution is an arbitrary parameter of the canonical transformation. We chose $\mathcal{C}'$ for the *W* evolution so that the canonical transformation induced by *W* does not change the time in the system governed by *H*.

{{< fig src="images/sicm/Art_P1186.jpg" label="fig:Fig_6-2" alt="Figure 6.2 Time evolution of a trajectory started at the point ( t 0 , q 0 , p 0 ), governed by the Hamiltonian H , is transformed by the Lie transform governed by the generator W . The time evolution of the transformed trajectory is govern" short="Time evolution of a trajectory started at the point ( t 0 , q 0 , p 0 ), governed by the Hamilt" >}}Time evolution of a trajectory started at the point (*t*$_{0}$, *q*$_{0}$, *p*$_{0}$), governed by the Hamiltonian *H*, is transformed by the Lie transform governed by the generator *W*. The time evolution of the transformed trajectory is governed by the Hamiltonian *H*′.{{< /fig >}}

[Figure 6.2](#fig-fig_6-2) shows how a Lie transform is used to transform a trajectory. We can see from the diagram that the canonical transformations obey the relation

$$
\mathcal{C}_{\epsilon,W}^{'}\circ \mathcal{C}_{\Delta,H'}=\mathcal{C}_{\Delta,H}\circ \mathcal{C}_{\epsilon,W}^{'}. \tag{6.105} \label{disp_6.105}
$$

For generators *W* that do not depend on the independent variable, the resulting canonical transformation $\mathcal{C}_{\epsilon,W}^{'}$ is time independent and symplectic. A time-independent symplectic transformation is canonical if the Hamiltonian transforms by composition:{{< sidenote label="endnote_8" >}}In general, the generator *W* could depend on its independent variable. If so, it would be necessary to specify a rule that gives the initial value of the independent variable for the *W* evolution. This rule may or may not depend upon the time. If the specification of the independent variable for the *W* evolution does not depend on time, then the resulting canonical transformation $\mathcal{C}_{\epsilon,W}^{'}$ is time independent and the Hamiltonians transform by composition. If the generator *W* depends on its independent variable and the rule for specifying its initial value depends on time, then the transformation $\mathcal{C}_{\epsilon,W}^{'}$ is time dependent. In this case there may need to be an adjustment to the relation between the Hamiltonians *H* and *H*′. In the extended phase space all these complications disappear: There is only one case. We can assume all generators *W* are independent of the independent variable.{{< /sidenote >}}

$$
H'=H\circ \mathcal{C}_{\epsilon,W}^{'}. \tag{6.106} \label{disp_6.106}
$$

We will use only Lie transforms that have generators that do not depend on the independent variable.

### Lie transforms of functions

The value of a phase-space function *F* changes if its arguments change. We define the function $E_{\epsilon,W}^{'}$ of a function *F* of phase-space coordinates (*t*, *q*, *p*) by

$$
E_{\epsilon,W}^{'}F=F\circ \mathcal{C}_{\epsilon,W}^{'}. \tag{6.107} \label{disp_6.107}
$$

We say that $E_{\epsilon,W}^{'}F$ is the Lie transform of the function *F*.

In particular, the Lie transform advances the coordinate and momentum selector functions *Q* = *I*$_{1}$ and *P* = *I*$_{2}$:

$$
\begin{aligned}
& (E_{\epsilon,W}^{'}Q)(t,q',p')=(Q\circ \mathcal{C}_{\epsilon,W}^{'})(t,q',p')=Q(t,q,p)=q \\
& (E_{\epsilon,W}^{'}P)(t,q',p')=(P\circ \mathcal{C}_{\epsilon,W}^{'})(t,q',p')=P(t,q,p)=p.
\end{aligned} \tag{6.108} \label{disp_6.108}
$$

So we may restate equation ([6.107](/book/sicm/06-canonical-evolution/#disp_6-107)) as

$$
\begin{aligned}
& (E_{\epsilon,W}^{'}F)(t,q',p') \\
& \,\,\,\,\,\,\,\,\,\,\,=F(t,(E_{\epsilon,W}^{'}Q)(t,q',p'),(E_{\epsilon,W}^{'}P)(t,q',p')).
\end{aligned} \tag{6.109} \label{disp_6.109}
$$

More generally, Lie transforms descend into compositions:

$$
(E_{\epsilon,W}^{'}(F\circ G))=F\circ (E_{\epsilon,W}^{'}G) \tag{6.110} \label{disp_6.110}
$$

A corollary of the fact that Lie transforms descend into compositions is:

$$
\begin{aligned}
E_{\epsilon_{1},W_{1}}^{'}E_{\epsilon_{2},W_{2}}^{'}I & =(E_{\epsilon_{1},W_{1}}^{'}(E_{\epsilon_{2},W_{2}}^{'}I))\circ I \\
 & =(E_{\epsilon_{2},W_{2}}^{'}I)\circ (E_{\epsilon_{1},W_{1}}^{'}I),
\end{aligned} \tag{6.111} \label{disp_6.111}
$$

where *I* is the phase-space identity function: *I*(*t*, *q*, *p*) = (*t*, *q*, *p*). So the order of application of the operators is reversed from the order of composition of the functions that result from applying the operators.

In terms of $E_{\epsilon,W}^{'}$ we have the canonical transformation

$$
\begin{aligned}
\,\,\,q & =(E_{\epsilon,W}^{'}Q)(t,q',p') \\
\,\,\,p & =(E_{\epsilon,W}^{'}P)(t,q',p') \\
H' & =E_{\epsilon,W}^{'}H.
\end{aligned} \tag{6.112} \label{disp_6.112}
$$

We can also say

$$
(t,q,p)=(E_{\epsilon,W}^{'}I)(t,q',p'). \tag{6.113} \label{disp_6.113}
$$

Note that $E_{\epsilon,W}^{'}$ has the property:{{< sidenote label="endnote_9" >}}The set of transformations $E_{\epsilon,W}^{'}$ with the operation composition and with parameter *ϵ* is a one-parameter Lie group.{{< /sidenote >}}

$$
E_{\epsilon_{1}+\epsilon_{2},W}^{'}=E_{\epsilon_{1},W}^{'}\circ E_{\epsilon_{2},W}^{'}=E_{\epsilon_{2},W}^{'}\circ E_{\epsilon_{1},W}^{'}. \tag{6.114} \label{disp_6.114}
$$

The identity *I* is

$$
I=E_{0,W}^{'}. \tag{6.115} \label{disp_6.115}
$$

We can define the inverse function

$$
{(E_{\epsilon,W}^{'})}^{-1}=E_{-\epsilon,W}^{'} \tag{6.116} \label{disp_6.116}
$$

with the property

$$
I=E_{\epsilon,W}^{'}\circ {(E_{\epsilon,W}^{'})}^{-1}={(E_{\epsilon,W}^{'})}^{-1}\circ E_{\epsilon,W}^{'}. \tag{6.117} \label{disp_6.117}
$$

### Simple Lie transforms

For example, suppose we are studying a system for which a rotation would be a helpful transformation. To concoct such a transformation we note that we intend a configuration coordinate to increase uniformly with a given rate. In this case we want an angle to be incremented. The Hamiltonian that consists solely of the momentum conjugate to that configuration coordinate always does the job. So the angular momentum is an appropriate generator for rotations.

The analysis is simple if we use polar coordinates *r*, *θ* with conjugate momenta *p$_{r}$*, *p$_{\theta}$*. The generator *W* is just:

$$
W(\tau ;r,\theta ;p_{r},p_{\theta})=p_{\theta} \tag{6.118} \label{disp_6.118}
$$

The family of transformations satisfies Hamilton’s equations:

$$
\begin{aligned}
& \,\,\,Dr=0 \\
& \,\,\,D\theta =1 \\
& Dp_{r}=0 \\
& Dp_{\theta}=0.
\end{aligned} \tag{6.119} \label{disp_6.119}
$$

The only variable that appears in *W* is *p$_{\theta}$*, so *θ* is the only variable that varies as *ϵ* is varied. In fact, the family of canonical transformations is

$$
\begin{aligned}
& \,\,\,\,r=r' \\
& \,\,\,\theta =\theta '+\epsilon \\
& p_{r}=p_{r}^{'} \\
& p_{\theta}=p_{\theta}^{'}.
\end{aligned} \tag{6.120} \label{disp_6.120}
$$

So angular momentum is the generator of a canonical rotation.

The example is simple, but it illustrates one important feature of Lie transformations—they give one set of variables entirely in terms of the other set of variables. This should be contrasted with the mixed-variable generating function transformations, which always give a mixture of old and new variables in terms of a mixture of new and old variables, and thus require an inversion to get one set of variables in terms of the other set of variables. This inverse can be written in closed form only for special cases. In general, there is considerable advantage in using a transformation rule that generates explicit transformations from the start. The Lie transformations are always explicit in the sense that they give one set of variables in terms of the other, but for there to be explicit expressions the evolution governed by the generator must be solvable.

Let’s consider another example. This time consider a three-degree-of-freedom problem in rectangular coordinates, and take the generator of the transformation to be the *z* component of the angular momentum:

$$
W(\tau ;x,y,z;p_{x},p_{y},p_{z})=xp_{y}-yp_{x}. \tag{6.121} \label{disp_6.121}
$$

The evolution equations are

$$
\begin{aligned}
& \,\,\,D_{x}=-y \\
& \,\,\,D_{y}=x \\
& \,\,\,D_{z}=0 \\
& Dp_{x}=-p_{y} \\
& Dp_{y}=p_{x} \\
& Dp_{z}=0.
\end{aligned} \tag{6.122} \label{disp_6.122}
$$

We notice that *z* and *p$_{z}$* are unchanged, and that the equations governing the evolution of *x* and *y* decouple from those of *p$_{x}$* and *p$_{y}$*. Each of these pairs of equations represents simple harmonic motion, as can be seen by writing them as second-order systems. The solutions are

$$
\begin{aligned}
& x=x'\,\cos \,\epsilon -y'\,\sin \,\epsilon \\
& y=x'\,\sin \,\epsilon +y'\,\cos \,\epsilon \\
& z=z',
\end{aligned} \tag{6.123} \label{disp_6.123}
$$

$$
\begin{aligned}
& p_{x}=p_{x}^{'}\cos \,\epsilon -p_{y}^{'}\sin \,\epsilon \\
& p_{y}=p_{x}^{'}\,\sin \,\epsilon +p_{y}^{'}\cos \,\epsilon \\
& p_{z}=p_{z}^{'}.
\end{aligned} \tag{6.124} \label{disp_6.124}
$$

So we see that again a component of the angular momentum generates a canonical rotation. There was nothing special about our choice of axes, so we can deduce that the component of angular momentum about any axis generates rotations about that axis.

### Example

Suppose we have a system governed by the Hamiltonian

$$
H(t;x,y;p_{x},p_{y})=\frac{1}{2}(p_{x}^{2}+p_{y}^{2})+\frac{1}{2}a{(x-y)}^{2}+\frac{1}{2}b{(x+y)}^{2}. \tag{6.125} \label{disp_6.125}
$$

Hamilton’s equations couple the motion of *x* and *y*:

$$
\begin{aligned}
& \,\,\,Dx=p_{x} \\
& \,\,\,Dy=p_{y} \\
& Dp_{x}=-a(x-y)-b(x+y) \\
& Dp_{y}=a(x-y)-b(x+y).
\end{aligned} \tag{6.126} \label{disp_6.126}
$$

We can decouple the system by performing a coordinate rotation by *π*/4. This is generated by

$$
W(\tau ;x,y;p_{x},p_{y})=xp_{y}-yp_{x}, \tag{6.127} \label{disp_6.127}
$$

which is similar to the generator for the coordinate rotation above but without the *z* degree of freedom. Evolving (*τ*; *x*, *y*; *p$_{x}$, p$_{y}$*) by *W* for an interval of *π*/4 gives a canonical rotation:

$$
\begin{aligned}
& \,\,x=x'\cos \pi /4-y'\sin \pi /4 \\
& \,\,y=x'\sin \pi /4+y'\cos \pi /4 \\
& p_{x}=p_{x}^{'}\cos \pi /4-p_{y}^{'}\sin \pi /4 \\
& p_{y}=p_{x}^{'}\sin \pi /4+p_{y}^{'}\cos \pi /4.
\end{aligned} \tag{6.128} \label{disp_6.128}
$$

Composing the Hamiltonian *H* with this time-independent transformation gives the new Hamiltonian

$$
H'(t;x',y';p_{x}^{'},p_{y}^{'})=(\frac{1}{2}{(p_{x}^{'})}^{2}+b{(x')}^{2})+(\frac{1}{2}{(p_{y}^{'})}^{2}+a{(y')}^{2}), \tag{6.129} \label{disp_6.129}
$$

which is a Hamiltonian for two uncoupled harmonic oscillators. So the original coupled problem has been transformed by a Lie transform to a new form for which the solution is easy.

## 6.4 Lie Series {#h1-39}

A convenient way to compute a Lie transform is to approximate it with a series. We develop this technique by extending the idea of a Taylor series.

Taylor’s theorem gives us a way of approximating the value of a nice enough function at a point near to a point where the value is known. If we know *f* and all of its derivatives at *t* then we can get the value of *f*(*t* + *ϵ*), for small enough *ϵ*, as follows:

$$
f(t+\epsilon)=f(t)+\epsilon Df(t)+\frac{1}{2}\epsilon^{2}D^{2}f(t)+\cdots +\frac{1}{n!}\epsilon^{n}D^{n}f(t)+\cdots. \tag{6.130} \label{disp_6.130}
$$

We recall that the power series for the exponential function is

$$
e^{x}=1+x+\frac{1}{2}x^{2}+\cdots +\frac{1}{n!}x^{n}+\cdots. \tag{6.131} \label{disp_6.131}
$$

This suggests that we can formally construct a Taylor-series operator as the exponential of a differential operator{{< sidenote label="endnote_10" >}}We are playing fast and loose with differential operators here. In a formal treatment it is essential to prove that these games are mathematically well defined and have appropriate convergence properties.{{< /sidenote >}}

$$
e^{\epsilon D}=I+\epsilon D+\frac{1}{2}{(\epsilon D)}^{2}+\cdots +\frac{1}{n!}{(\epsilon D)}^{n}+\cdots \tag{6.132} \label{disp_6.132}
$$

and write

$$
f(t+\epsilon)=(e^{\epsilon D}f)(t). \tag{6.133} \label{disp_6.133}
$$

We have to be a bit careful here: (*ϵD*)$^{2}$ = *ϵDϵD*. We can turn it into *ϵ*$^{2}$*D*$^{2}$ only because *ϵ* is a scalar constant, which commutes with every differential operator. But with this caveat in mind we can define the differential operator

$$
(e^{\epsilon D}f)(t)=f(t)+\epsilon Df(t)+\frac{1}{2}\epsilon^{2}D^{2}f(t)+\cdots +\frac{1}{n!}\epsilon^{n}D^{n}f(t)+\cdots \tag{6.134} \label{disp_6.134}
$$

Before going on, it is interesting to compute with these a bit. In the code transcripts that follow we develop the series by exponentiation. We can examine the series incrementally by looking at successive elements of the (infinite) sequence of terms of the series. The procedure `series:for-each` is an incremental traverser that applies its first argument to successive elements of the series given as its second argument. The third argument (when given) specifies the number of terms to be traversed. In each of the following transcripts we print simplified expressions for the successive terms.

The first thing to look at is the general Taylor expansion for an unknown literal function, expanded around *t*, with increment *ϵ*. Understanding what we see in this simple problem will help us understand more complex problems later.

```scheme
(series:for-each print-expression
  (((exp (* ’epsilon D))
    (literal-function ’f))
  ’t)
  6)
(f t)
(* ((D f) t) epsilon)
(* 1/2 (((expt D 2) f) t) (expt epsilon 2))
(* 1/6 (((expt D 3) f) t) (expt epsilon 3))
(* 1/24 (((expt D 4) f) t) (expt epsilon 4))
(* 1/120 (((expt D 5) f) t) (expt epsilon 5))
…
```

We can also look at the expansions of particular functions that we recognize, such as the expansion of sin around 0.

```scheme
(series:for-each print-expression
    (((exp (* ’epsilon D)) sin) 0)
    6)
0
epsilon
0
(* -1/6 (expt epsilon 3))
0
(* 1/120 (expt epsilon 5))
…
```

It is often instructive to expand functions we usually don’t remember, such as $f(x)=\sqrt{1+x}$.

```scheme
(series:for-each print-expression
  (((exp (* ’epsilon D))
    (lambda (x) (sqrt (+ x 1))))
  0)
  6)
1
(* 1/2 epsilon)
(* -1/8 (expt epsilon 2))
(* 1/16 (expt epsilon 3))
(* -5/128 (expt epsilon 4))
(* 7/256 (expt epsilon 5))
…
```

#### Exercise 6.7: Binomial series {#Exe_6-7}

Develop the binomial expansion of (1 + *x*)$^{n}$ as a Taylor expansion. Of course, it must be the case that for *n* a positive integer all of the coefficients except for the first *n* + 1 are zero. However, in the general case, for symbolic *n*, the coefficients are rather complicated polynomials in *n*. For example, you will find that the eighth term is

```scheme
(+ (* 1/5040 (expt n 7))
    (* -1/240 (expt n 6))
    (* 5/144 (expt n 5))
    (* -7/48 (expt n 4))
    (* 29/90 (expt n 3))
    (* -7/20 (expt n 2))
    (* 1/7 n))
```

These terms must evaluate to the entries in Pascal’s triangle. In particular, this polynomial must be zero for *n* < 7. How is this arranged?

### Dynamics

Now, to play this game with dynamical functions we want to provide a derivative-like operator that we can exponentiate, which will give us the time-advance operator. The key idea is to write the derivative of the function in terms of the Poisson bracket. Equation ([3.80](/book/sicm/03-hamiltonian-mechanics/#disp_3-80)) shows how to do this in general:

$$
D(F\circ \sigma)=(\{F,H\}+\partial_{0}F)\circ \sigma. \tag{6.135} \label{disp_6.135}
$$

We define the operator *D$_{H}$* by

$$
D_{H}F=\partial_{0}F+\{F,H\}, \tag{6.136} \label{disp_6.136}
$$

so

$$
D_{H}F\circ \sigma =D(F\circ \sigma), \tag{6.137} \label{disp_6.137}
$$

and iterates of this operator can be used to compute higher-order derivatives:

$$
D^{n}(F\circ \sigma)=D_{H}^{n}F\circ \sigma. \tag{6.138} \label{disp_6.138}
$$

We can express the advance of the path function *f* = *F* ∘ *σ* for an interval *ϵ* with respect to *H* as a power series in the derivative operator *D$_{H}$* applied to the phase-space function *F* and then composed with the path:

$$
f(t+\epsilon)=(e^{\epsilon D}f)(t)=(e^{\epsilon D_{H}}F)\circ \sigma (t). \tag{6.139} \label{disp_6.139}
$$

Indeed, we can implement the time-advance operator *E*$_{\epsilon,H}$ with this series, when it converges.

#### Exercise 6.8: Iterated derivatives {#Exe_6-8}

Show that equation ([6.138](/book/sicm/06-canonical-evolution/#disp_6-138)) is correct.

#### Exercise 6.9: Lagrangian analog {#Exe_6-9}

Compare *D*$_{H}$ with the total time derivative operator. Recall that

$$
D_{t}F\circ \Gamma [q]=D(F\circ \Gamma [q])
$$

abstracts the derivative of a function of a path through state space to a function of the derivatives of the path. Define another derivative operator *D$_{L}$*, analogous to *D$_{H}$*, that would give the time derivative of functions along Lagrangian state paths that are solutions of Lagrange’s equations for a given Lagrangian. How might this be useful?

For time-independent Hamiltonian *H* and time-independent state function *F*, we can simplify the computation of the advance of *F*. In this case we define the *Lie derivative operator L$_{H}$* such that

$$
L_{H}F=\{F,H\}, \tag{6.140} \label{disp_6.140}
$$

which reads “the Lie derivative of *F* with respect to *H*.”{{< sidenote label="endnote_11" >}}Our *L$_{H}$* is a special case of what is referred to as a Lie derivative in differential geometry. The more general idea is that a vector field defines a flow. The Lie derivative of an object with respect to a vector field gives the rate of change of the object as it is dragged along with the flow. In our case the flow is the evolution generated by Hamilton’s equations, with Hamiltonian *H*.{{< /sidenote >}} So

$$
D_{H}=\partial_{0}+L_{H} \tag{6.141} \label{disp_6.141}
$$

and for time-independent *F*

$$
D(F\circ \sigma)=L_{H}F\circ \sigma. \tag{6.142} \label{disp_6.142}
$$

We can iterate this process to compute higher derivatives. So

$$
L_{H}^{2}F=\{\{F,H\},H\}, \tag{6.143} \label{disp_6.143}
$$

and successively higher-order Poisson brackets of *F* with *H* give successively higher-order derivatives when evaluated on the trajectory.

Let *f* = *F* ∘ *σ*. We have

$$
Df=(L_{H}F)\circ \sigma \tag{6.144} \label{disp_6.144}
$$

$$
\begin{aligned}
& D^{2}f=(L_{H}^{2}F)\circ \sigma \\
& \cdots.
\end{aligned} \tag{6.145} \label{disp_6.145}
$$

Thus we can rewrite the advance of the path function *f* for an interval *ϵ* with respect to *H* as a power series in the Lie derivative operator applied to the phase-space function *F* and then composed with the path:

$$
f(t+\epsilon)=(e^{\epsilon D}f)(t)=(e^{\epsilon L_{H}}F)\circ \sigma (t). \tag{6.146} \label{disp_6.146}
$$

We can implement the time-advance operator $E_{\epsilon,H}^{'}$ with the *Lie series* $e^{\epsilon L_{H}}F$ when this series converges:

$$
E_{\epsilon,H}^{'}F=e^{\epsilon L_{H}}F. \tag{6.147} \label{disp_6.147}
$$

We have shown that time evolution is canonical, so the series above are formal representations of canonical transformations as power series in the time. These series may not converge, even if the evolution governed by the Hamiltonian *H* is well defined.

### Computing Lie series

We can use the Lie transform as a computational tool to examine the local evolution of dynamical systems. We define the Lie derivative of *F* as a derivative-like operator relative to the given Hamiltonian function, *H*:{{< sidenote label="endnote_12" >}}Actually, we define the Lie derivative slightly differently, as follows: `(define ((Lie-derivative-procedure H) F) (Poisson-bracket F H)) (define Lie-derivative (make-operator Lie-derivative-procedure ’Lie-derivative))` The reason is that we want `Lie-derivative` to be an *operator*, which is just like a function except that the product of operators is interpreted as composition, whereas the product of functions is the function computing the product of their values.{{< /sidenote >}}

```scheme
(define ((Lie-derivative H) F)
  (Poisson-bracket F H))
```

We also define a procedure to implement the Lie transform:{{< sidenote label="endnote_13" >}}The `Lie-transform` procedure here is also defined to be an operator, just like `Lie-derivative`.{{< /sidenote >}}

```scheme
(define (Lie-transform H t)
  (exp (* t (Lie-derivative H))))
```

Let’s start by examining the beginning of the Lie series for the position of a simple harmonic oscillator of mass *m* and spring constant *k*. We can implement the Hamiltonian as

```scheme
(define ((H-harmonic m k) state)
  (+ (/ (square (momentum state)) (* 2 m))
    (* 1/2 k (square (coordinate state)))))
```

We make the Lie transform (series) by passing the `Lie-transform` operator an appropriate Hamiltonian function and an interval to evolve for. The resulting operator is then given the `coordinate` procedure, which selects the position coordinates from the phase-space state. The Lie transform operator returns a procedure that, when given a phase-space state composed of a dummy time, a position `x0`, and a momentum `p0`, returns the position resulting from advancing that state by the interval `dt`.

```scheme
(series:for-each print-expression
  (((Lie-transform (H-harmonic ’m ’k) ’dt)
    coordinate)
   (up 0 ’x0 ’p0))
  6)
x0
(/ (* dt p0) m)
(/ (* -1/2 (expt dt 2) k x0) m)
(/ (* -1/6 (expt dt 3) k p0) (expt m 2))
(/ (* 1/24 (expt dt 4) (expt k 2) x0) (expt m 2))
(/ (* 1/120 (expt dt 5) (expt k 2) p0) (expt m 3))
…
```

We should recognize the terms of this series. We start with the initial position *x*$_{0}$. The first-order correction (*p*$_{0}$/*m*)*dt* is due to the initial velocity. Next we find an acceleration term (−*kx*$_{0}$/2*m*)*dt*$^{2}$ due to the restoring force of the spring at the initial position.

The Lie transform is just as appropriate for showing us how the momentum evolves over the interval:

```scheme
(series:for-each print-expression
  (((Lie-transform (H-harmonic ’m ’k) ’dt)
    momentum)
   (up 0 ’x0 ’p0))
  6)
p0
(* -1 dt k x0)
(/ (* -1/2 (expt dt 2) k p0) m)
(/ (* 1/6 (expt dt 3) (expt k 2) x0) m)
(/ (* 1/24 (expt dt 4) (expt k 2) p0) (expt m 2))
(/ (* -1/120 (expt dt 5) (expt k 3) x0) (expt m 2))
…
```

In this series we see how the initial momentum *p*$_{0}$ is corrected by the effect of the restoring force −*kx*$_{0}$*dt*, etc.

What is a bit more fun is to see how a more complex phase-space function is treated by the Lie series expansion. In the experiment below we examine the Lie series developed by advancing the harmonic-oscillator Hamiltonian, by means of the transform generated by the same harmonic-oscillator Hamiltonian:

```scheme
(series:for-each print-expression
  (((Lie-transform (H-harmonic ’m ’k) ’dt)
    (H-harmonic ’m ’k))
  (up 0 ’x0 ’p0))
6)
(/ (+ (* 1/2 k m (expt x0 2)) (* 1/2 (expt p0 2))) m)
0
0
0
0
0
…
```

As we would hope, the series shows us the original energy expression $(k/2)x_{0}^{2}+(1/2m)p_{0}^{2}$ as the first term. Each subsequent correction term turns out to be zero—because the energy is conserved.

Of course, the Lie series can be used in situations where we want to see the expansion of the motion of a system characterized by a more complex Hamiltonian. The planar motion of a particle in a general central field (see equation [3.100](/book/sicm/03-hamiltonian-mechanics/#disp_3-100)) is a simple problem for which the Lie series is instructive. In the following transcript we can see how rapidly the series becomes complicated. It is worth one’s while to try to interpret the additive parts of the third (acceleration) term shown below:

```scheme
(series:for-each print-expression
  (((Lie-transform
      (H-central-polar ’m (literal-function ’U))
      ’dt)
    coordinate)
   (up 0
        (up ’r_0 ’phi_0)
        (down ’p_r_0 ’p_phi_0)))
  4)
  (up r_0 phi_0)
  (up (/ (* dt p_r_0) m)
       (/ (* dt p_phi_0) (* m (expt r_0 2))))
  (up
  (+ (/ (* -1/2 ((D U) r_0) (expt dt 2)) m)
      (/ (* 1/2 (expt dt 2) (expt p_phi_0 2))
         (* (expt m 2) (expt r_0 3))))
  (/ (* -1 (expt dt 2) p_phi_0 p_r_0)
      (* (expt m 2) (expt r_0 3))))
  (up
  (+ (/ (* -1/6 (((expt D 2) U) r_0) (expt dt 3) p_r_0)
         (expt m 2))
      (/ (* -1/2 (expt dt 3) (expt p_phi_0 2) p_r_0)
         (* (expt m 3) (expt r_0 4)))))
  (+ (/ (* 1/3 ((D U) r_0) (expt dt 3) p_phi_0)
         (* (expt m 2) (expt r_0 3))))
      (/ (* -1/3 (expt dt 3) (expt p_phi_0 3))
         (* (expt m 3) (expt r_0 6)))
      (/ (* (expt dt 3) p_phi_0 (expt p_r_0 2))
         (* (expt m 3) (expt_r_0 4)))
…
```

Of course, if we know the closed-form Lie transform it is probably a good idea to take advantage of it, but when we do not know the closed form the Lie series representation of it can come in handy.

## 6.5 Exponential Identities {#h1-39a}

The composition of Lie transforms can be written as products of exponentials of Lie derivative operators. In general, Lie derivative operators do not commute. If *A* and *B* are non-commuting operators, then the exponents do not combine in the usual way:

$$
e^{A}e^{B}\neq e^{A+B}. \tag{6.148} \label{disp_6.148}
$$

So it will be helpful to recall some results about exponentials of non-commuting operators.

We introduce the commutator

$$
[A,B]=AB-BA. \tag{6.149} \label{disp_6.149}
$$

The commutator is bilinear and satisfies the Jacobi identity

$$
[A,[B,C]]+[B,[C,A]]+[C,[A,B]]=0, \tag{6.150} \label{disp_6.150}
$$

which is true for all *A*, *B*, and *C*.

We introduce a notation Δ$_{A}$ for the commutator with respect to the operator *A*:

$$
\Delta_{A}B=[A,B]. \tag{6.151} \label{disp_6.151}
$$

In terms of Δ the Jacobi identity is

$$
[\Delta_{A},\Delta_{B}]=\Delta_{[A,B]}. \tag{6.152} \label{disp_6.152}
$$

An important identity is

$$
\begin{aligned}
e^{C}Ae^{-C} & =e^{\Delta C}A \\
 & =A+[C,A]+\frac{1}{2}[C,[C,A]]+\cdots.
\end{aligned} \tag{6.153} \label{disp_6.153}
$$

We can check this term by term.

We see that

$$
e^{C}A^{2}e^{-C}=e^{C}Ae^{-C}e^{C}Ae^{-C}={(e^{C}Ae^{-C})}^{2}, \tag{6.154} \label{disp_6.154}
$$

using *e*$^{-C}$*e$^{C}$* = *I*, the identity operator. Using the same trick, we find

$$
e^{C}A^{n}e^{-C}={(e^{C}Ae^{-C})}^{n}. \tag{6.155} \label{disp_6.155}
$$

More generally, if *f* can be represented as a power series then

$$
e^{C}f(A,B,\cdots)e^{-C}=f(e^{C}Ae^{-C},e^{C}Be^{-C},\cdots). \tag{6.156} \label{disp_6.156}
$$

For instance, applying this to the exponential function yields

$$
e^{C}e^{A}e^{-C}=e^{e^{C}Ae^{-C}}. \tag{6.157} \label{disp_6.157}
$$

Using equation ([6.153](/book/sicm/06-canonical-evolution/#disp_6-153)), we can rewrite this as

$$
e^{\Delta C}e^{A}=e^{e^{\Delta C}A}. \tag{6.158} \label{disp_6.158}
$$

#### Exercise 6.10: Commutators of Lie derivatives {#Exe_6-10}

**a.** Let *W* and *W*′ be two phase-space state functions. Use the Poisson-bracket Jacobi identity ([3.93](/book/sicm/03-hamiltonian-mechanics/#disp_3-93)) to show

$$
[L_{W,}L_{W'}]=-L_{\{W,W'\}}. \tag{6.159} \label{disp_6.159}
$$

**b.** Consider the phase-space state functions that give the components of the angular momentum in terms of rectangular canonical coordinates

$$
\begin{aligned}
& J_{x}(t;x,y,z;p_{x},p_{y},p_{z})=yp_{z}-zp_{y} \\
& J_{y}(t;x,y,z;p_{x},p_{y},p_{z})=zp_{x}-xp_{z} \\
& J_{z}(t;x,y,z;p_{x},p_{y},p_{z})=xp_{y}-yp_{x.}
\end{aligned}
$$

Show

$$
[L_{J_{x}},L_{J_{y}}]+L_{J_{z}}=0. \tag{6.160} \label{disp_6.160}
$$

**c.** Relate the Jacobi identity for operators to the Poisson-bracket Jacobi identity.

#### Exercise 6.11: Baker–Campbell–Hausdorff {#Exe_6-11}

Derive the rule for combining exponentials of non-commuting operators:

$$
e^{A}e^{B}=e^{A+B+\frac{1}{2}[A,B]+\cdots}. \tag{6.161} \label{disp_6.161}
$$

## 6.6 Summary {#h1-40}

The time evolution of any Hamiltonian system induces a canonical transformation: if we consider all possible initial states of a Hamiltonian system and follow all of the trajectories for the same time interval, then the map from the initial state to the final state of each trajectory is a canonical transformation. This is true for any interval we choose, so time evolution generates a continuous family of canonical transformations.

We generalized this idea to generate continuous canonical transformations other than those generated by time evolution. Such transformations will be especially useful in support of perturbation theory.

In rare cases a canonical transformation can be made to a representation in which the problem is easily solvable: when all coordinates are cyclic and all the momenta are conserved. Here we investigated the Hamilton–Jacobi method for finding such canonical transformations. For problems for which the Hamilton–Jacobi method works, we find that the time evolution of the system is given as a canonical transformation.

## 6.7 Projects {#h1-41}

#### Exercise 6.12: Symplectic integration {#Exe_6-12}

Consider a system for which the Hamiltonian *H* can be split into two parts, *H*$_{0}$ and *H*$_{1}$, each of which describes a system that can be efficiently evolved:

$$
H=H_{0}+H_{1}. \tag{6.162} \label{disp_6.162}
$$

Symplectic integrators construct approximate solutions for the Hamiltonian *H* from those of *H*$_{0}$ and *H*$_{1}$.

We construct a map of the phase space onto itself in the following way (see [[47](/book/sicm/references/#bib_47), [48](/book/sicm/references/#bib_48), [49](/book/sicm/references/#bib_49)]). Define *δ*$_{2\pi}$(*t*) to be an infinite sum of Dirac delta functions, with interval 2*π*,

$$
\delta_{2\pi}(t)=\sum_{n=-\infty}^{\infty}\delta (t-2\pi n), \tag{6.163} \label{disp_6.163}
$$

with representation as a Fourier series

$$
2\pi \delta_{2\pi}(t)=\sum_{n=-\infty}^{\infty}\cos (nt). \tag{6.164} \label{disp_6.164}
$$

Recall that a *δ* function has the property that $\int_{-a}^{a}f\delta =f(0)$ for any positive *a* and continuous real-valued function *f*. It is fruitful to think of the delta function as a limit of a function Δ$_{>h}$ that has the value Δ$_{h}$(*t*) = 1/*h* in the interval −*h*/2 < *t* < *h*/2 and zero otherwise. Now consider the mapping Hamiltonian

$$
H_{m}(t,q,p)=H_{0}(t,q,p)+2\pi \delta_{2\pi}(\Omega t)H_{1}(t,q,p). \tag{6.165} \label{disp_6.165}
$$

The evolution of the system between the delta functions is governed solely by *H*$_{0}$. To understand how the system evolves across the delta functions think of the delta functions in terms of Δ$_{h}$ as *h* goes to zero. Hamilton’s equations contain terms from *H*$_{1}$ with the factor 1/*h*, which is large, and terms from *H*$_{0}$ that are independent of *h*. So as *h* goes to zero, *H*$_{0}$ makes a negligible contribution to the evolution. The evolution across the delta functions is governed solely by *H*$_{1}$. The evolution of *H$_{m}$* is obtained by alternately evolving the system according to the Hamiltonian *H*$_{0}$ for an interval Δ*t* = 2*π*/Ω and then evolving the system according to the Hamiltonian *H*$_{1}$ for the same time interval. The longer-term evolution of *H$_{m}$* is obtained by iterating this map of the phase space onto itself. Fill in the details to show this.

**a.** In terms of Lie series, the evolution of *H$_{m}$* for one delta function cycle Δ*t* is generated by

$$
e^{\Delta t\,L_{H_{m}}}I=(e^{\Delta t\,L_{H_{1}}}I)\circ (e^{\Delta t\,L_{H_{0}}}I). \tag{6.166} \label{disp_6.166}
$$

The evolution of *H$_{m}$* approximates the evolution of *H*. Identify the noncommuting operator *A* with $L_{H_{0}}$ and *B* with $L_{H_{1}}$.

Use the Baker–Campbell–Hausdorff identity (equation [6.161](/book/sicm/06-canonical-evolution/#disp_6-161)) to deduce that the local truncation error (the error in the state after one step Δ*t*) is proportional to (Δ*t*)$^{2}$. This mapping is a first-order integrator.

**b.** By merely changing the phase of the delta functions, we can reduce the truncation error of the map, and the map becomes a second-order integrator. Instead of making a map by alternating a full step Δ*t* governed by *H*$_{0}$ with a full step Δ*t* governed by *H*$_{1}$, we can make a map by evolving the system for a half step Δ*t*/2 governed by *H*$_{0}$, then for a full step Δ*t* governed by *H*$_{1}$, and then for another half step Δ*t*/2 governed by *H*$_{0}$. In terms of Lie series the second-order map is generated by

$$
e^{\Delta tL_{H_{m}}}I=(e^{(\Delta t/2)L_{H_{0}}}I)\circ (e^{\Delta tL_{H_{1}}}I)\circ (e^{(\Delta t/2)L_{H_{0}}}I). \tag{6.167} \label{disp_6.167}
$$

Confirm that the Hamiltonian governing the evolution of this map is the same as the one above but with the phase of the delta functions shifted. Show that the truncation error of one step of this second-order map is indeed proportional to (Δ*t*)$^{3}$.

**c.** Consider the Hénon–Heiles system. We can split the Hamiltonian (equation [3.135](/book/sicm/03-hamiltonian-mechanics/#disp_3-135) on page 252) into two solvable Hamiltonians in the following way:

$$
\begin{aligned}
& H_{0}(t;x,y;p_{x},p_{y})=(p_{x}^{2}+p_{y}^{2})/2+(x^{2}+y^{2})/2 \\
& H_{1}(t;x,y;p_{x},p_{y})=x^{2}y-y^{3}/3.
\end{aligned} \tag{6.168} \label{disp_6.168}
$$

Hamiltonian *H*$_{0}$ is the Hamiltonian of two uncoupled linear oscillators; Hamiltonian *H*$_{1}$ is a nonlinear coupling. The trajectories of the systems described by each of these Hamiltonians can be expressed in closed form, so we do not need the Lie series for actually integrating each part. The Lie series expansions are used only to determine the order of the integrator.

Write programs that implement first-order and second-order maps for the Hénon–Heiles problem. Note that these maps cannot be of the same form as the Poincaré maps that we used to make surfaces of section, because these maps must take and return the entire state. (Why?) An appropriate template for such a map is `(1st-order-map state dt)`. This procedure must return a state.

**d.** Examine the evolution of the energy for both chaotic and quasiperiodic initial conditions. How does the magnitude of the energy error scale with the step size? Is this consistent with the order of the integrator deduced above? How does the energy error grow with time?

**e.** The generation of surfaces of section from these maps is complicated by the fact that these maps have to maintain their state even though a plotting point might be required between two samples. The maps you made in part **c** regularly sample the state with the integrator timestep. If we must plot a point between two steps we cannot restart the integrator at the state of the plotted point, because that would lose the phase of the integrator step. To make this work the map must plot points but keep its rhythm, so we have to work around the fact that `explore-map` restarts at each plotted point. Here is some code that can be used to construct a Poincaré-type map that can be used with the explorer:

```scheme
(define ((HH-collector win advance E dt sec-eps n) x y done fail)
  (define (monitor last-crossing-state state)
    (plot-point win
                (ref (coordinate last-crossing-state) 1)
                (ref (momentum last-crossing-state) 1)))
  (define (pmap x y cont fail)
    (find-next-crossing y advance dt sec-eps cont))
  (define collector (default-collector monitor pmap n))
  (cond ((and (up? x) (up? y))      ;passed states
          (collector x y done fail))
        ((and (number? x) (number? y))   ;initialization
          (let ((initial-state (section->state E x y)))
            (if (not initial-state)
                (fail)
                (collector initial-state initial-state done fail))))
            (else (error “bad input to HH-collector” x y))))
```

You will notice that the iteration of the map and the plotting of the points is included in this collector, so the map that this produces must replace these parts of the explorer. The `#f` argument to `explore-map` allows us to replace the appropriate parts of the explorer with our combination map iterator and plotter `HH-collector`.

```scheme
(explore-map win
  (HH-collector win 1st-order-map 0.125 0.1 1.e-10 1000)
  #f)
```

Generate surfaces of section using the second-order map. Does the map preserve the chaotic or quasiperiodic character of trajectories?
