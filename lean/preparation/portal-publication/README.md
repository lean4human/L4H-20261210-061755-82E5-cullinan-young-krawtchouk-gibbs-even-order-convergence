# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Boundedness and convergence of the Krawtchouk Gibbs overshoot at even sizes

## Original statement

    For each even integer $N\ge4$, define $F_N\in\mathbb{R}[x]$ by
    
    $$
    F_N(x)=
    \sum_{i=0}^{N} \operatorname{sgn}(i-N/2)
    \prod_{\substack{0\le j\le N\\j\ne i}}
    \frac{x-(j-N/2)}{i-j}.
    $$
    
    Let $\theta_N$ be the smallest strictly positive real zero of $F_N'$. Is the sequence of overshoot heights $F_N(\theta_N)$ uniformly bounded above, and does it converge to a finite real limit as $N$ tends to infinity through even integers? Equivalently, the target is the existence of $B,L\in\mathbb{R}$ such that
    
    $$
    F_N(\theta_N)\le B \quad (N\ge4,\ 2\mid N),
    \qquad
    \lim_{k\to\infty} F_{2(k+2)}(\theta_{2(k+2)})=L.
    $$

## Source or original work

    John Cullinan and Elisabeth Young. The Gibbs Phenomenon for the Krawtchouk Polynomials. arXiv:2603.05408v1 (5 March 2026). §1.3, printed p. 4, paragraph after Figure 1 beginning “Computer calculations suggest that the overshoot remains bounded as well”, and §1.4, first paragraph, on the limit of $F_N(\theta_N)$.

## Definitions and assumptions

    Let $N\ge4$ be an even integer. Use the centered Krawtchouk Fourier approximation to the sign function with $p=1/2$. By Proposition 6, it equals the Lagrange interpolant through the nodes $i-N/2$ for integers $0\le i\le N$. Use $\operatorname{sgn}(t)=-1,0,1$ for $t<0$, $t=0$, and $t>0$, respectively.
    
    The interpolation conditions give $F_N(0)=0$ and $F_N(1)=F_N(2)=1$. By Rolle's theorem, $F_N'$ has a root in $(1,2)$. The derivative is a nonzero polynomial, so it has a least positive root. This root lies in the source interval $[-N/2,N/2]$. At the smaller even size $N=2$, the interpolant is $F_2(x)=x$ and has no critical point.
