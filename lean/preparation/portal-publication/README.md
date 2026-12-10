# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bolsinov–Konyaev–Matveev Problem 16 on local reflection at the lower zero eigenvalue

## Original statement

    Does every such trajectory reflect locally when the lower eigenvalue reaches zero? In the following local formulation, is there a finite $T=\sup I$ and $a>0$, $p\in\mathbb R$ such that as $t\uparrow T$, $\lambda_1\to a$, $\lambda_2\to0$, and $p_1=-\pi_w+\lambda_2\pi_z\to p$, with $p^2/2+c(a)/a=aE-J$?
    
    For $q>0$ sufficiently small, call a phase germ $\zeta(q)$ an original side of sign $\epsilon\in\{1,-1\}$ at $(a,p)$ with levels $(E,J)$ if $z\ne0$, $\zeta'=\epsilon X_H(\zeta)$, $H(\zeta)=E$, $F(\zeta)=J$, and $((w,z),\pi_w)\to((-a,0),-p)$ as $q\downarrow0$. The incoming germ $\eta(T-q)$ should be an original side of sign $-\sigma$. Does there exist an outgoing original side of sign $\sigma$ at the same wall data, unique up to equality for all sufficiently small $q>0$ among all original sides with those parameters?
    
    Both sides should obey $|\pi_z|\to\infty$ and $(-\lambda_2)^3/q^2\to9c(0)/(2a^2)$. For each side of sign $\epsilon$, write $v$ for the configuration projection of $X_H$, and let $N(x,v)$ be any real speed function satisfying $N(x,rv)=|r|N(x,v)$, $N((-a,0),(1,-a))>0$, and continuity at $((-a,0),\epsilon(1,-a))$. Is the limit of $v/N((w,z),v)$ equal to $\epsilon(1,-a)/N((-a,0),(1,-a))$? In particular the limiting tangential wall covector is $-p\,dw$.
    
    Specify the matching by the signed canonical lift $x=\lambda_1$, $\lambda_2=-u^2$, $P=-2u(-\pi_w+\lambda_1\pi_z)$. Away from $u=0$, let $\Phi$ map the lifted variables back to the original phase space, with $y=-u^2$, $r=-P/(2u)$ and
    $$
    \Phi((x,u),(p_1,P))=((-x-y,xy),((yr-xp_1)/(x-y),(r-p_1)/(x-y))).
    $$
    Use the smooth extension near $x=a,u=0$ of the rescaled Hamiltonian
    $$
    K=\frac{u^2(p_1^2/2+c(x)/x-E(x+u^2))+c(-u^2)-P^2/8}{x+u^2}.
    $$
    For each $P_0$ satisfying $P_0^2=8c(0)$, does there exist a lifted solution $\gamma(\tau)$ on $(-b,b)$ of $\gamma'=X_K(\gamma)$, $b>0$, with $\gamma(0)=((a,0),(p,P_0))$, $x>0$, $K=0$, $xE-p_1^2/2-c(x)/x=J$, and $u'(0)=-P_0/(4a)\ne0$? Its clock $C(\tau)=\int_0^\tau u(v)^2\,dv$ should have derivative $u(\tau)^2$, be strictly increasing on $[-b,b]$, satisfy $C(-b)<0<C(b)$, and admit a continuous inverse $S:(C(-b),C(b))\to(-b,b)$ with $S(0)=0$. At nonzero physical time $t$ in this interval, $\Phi(\gamma(S(t)))$ should solve the original Hamiltonian equations with levels $E,J$, approach the same limiting configuration and tangential momentum, and satisfy $u(S(t))\pi_z(t)\to-P_0/(2a)$ as $t\to0$ through nonzero times.
    
    For sufficiently small $q>0$, require $t=-\sigma q$ to lie in the clock domain, $S(t)\in(-b,b)$, $-\sigma S(t)>0$, $u(S(t))\ne0$, and $S'(t)=1/u(S(t))^2$. The incoming and outgoing germs must equal $\Phi(\gamma(S(-\sigma q)))$ and $\Phi(\gamma(S(\sigma q)))$ respectively for all sufficiently small $q>0$, for each choice of $P_0$. The clock should satisfy $C(\tau)/\tau^3\to c(0)/(6a^2)$ as nonzero $\tau\to0$.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, and Vladimir S. Matveev, Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry, arXiv:2611.39065v1 (28 November 2026). §4.3, real case, Problem 16, p. 32, “What happens when the solution hits the border λ₂ = 0? The conjecture is that it reflects, like in billiards.” §4.1, pp. 27–28, equation (28) and the definitions of h₀, f₀, h, f. §4.3, p. 31, choice m(λ)=λ, the real quintic assumptions, and the separation equations.

## Definitions and assumptions

    Let $c(s)$ be a real monic quintic with five distinct real roots and $c(0)>0$. Use $m(s)=s$. In the companion coordinates $(w,z,\pi_w,\pi_z)$ set
    $$
    M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad
    c(M)M^{-1}=g_1M+g_2\mathrm{Id}.
    $$
    Write $H=h_0+g_1$ and $F=f_0-g_2$, where
    $$
    h_0=\pi_w\pi_z+\tfrac12w\pi_z^2,\qquad
    f_0=\tfrac12\bigl(-\pi_w^2-2w\pi_w\pi_z+(z-w^2)\pi_z^2\bigr).
    $$
    On $z\ne0$, $w^2-4z\ge0$, put $\lambda_{1,2}=(-w\pm\sqrt{w^2-4z})/2$ in decreasing order. Let $\eta$ solve $\eta'=\sigma X_H(\eta)$ for a fixed $\sigma\in\{1,-1\}$ on a nonempty open interval $I$ in this real domain. Assume that for every $\varepsilon>0$ and $v\in I$ there is $t\in I$ with $t\ge v$ and $|\lambda_2(\eta(t))|<\varepsilon$. Choose any $s\in I$ and set $E=H(\eta(s))$, $J=F(\eta(s))$.
