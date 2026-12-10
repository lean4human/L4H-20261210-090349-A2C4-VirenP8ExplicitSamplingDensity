# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    An explicit sampling density for uniform average mixing on the eight-vertex path

## Original statement

    Is there a natural explicit sampling density that gives exact uniform average mixing on $P_8$? Take $a=2\cos(2\pi/9)$, $b=2\cos(4\pi/9)$ and $\eta=1/1024$ and consider the following proposed construction.
    
    $$
    \begin{aligned}
    P(x,y,z)={}&\left(1-\frac{\cos(2x+y)+\cos(x+2y)+\cos(x-y)}{4}\right)\\
    &{}\times\left(1-\frac{\cos(x+y-z)+\cos(x+z)+\cos(y+z)}{3}\right),
    \end{aligned}
    $$
    
    $$
    f(t)=2\frac{\eta}{\pi}\operatorname{sinc}^{2}(\eta t)\,P(at,bt,t).
    $$
    
    Show that $f(t)\ge 0$ for every real $t$, that $f$ is $C^\infty$ and Lebesgue integrable on $(0,\infty)$, and that $\int_0^\infty f(t)\,dt=1$. The same density must give, for every ordered pair of vertices $u,v$,
    
    $$
    \int_0^\infty f(t)\,\bigl|(\exp(itA))_{uv}\bigr|^2\,dt=\frac18.
    $$
    
    Also establish the exact cosine moments for every ordered pair of mode indices $r,s$.
    
    $$
    \int_0^\infty f(t)\cos((\lambda_r-\lambda_s)t)\,dt
    =\begin{cases}
    1 & r=s,\\
    -1/8 & r\ne s\ \text{and}\ r\equiv s\pmod{2},\\
    0 & r\not\equiv s\pmod{2}.
    \end{cases}
    $$

## Source or original work

    Shourya Viren, Uniform average mixing on paths: the first unresolved cases and a computer-assisted classification, arXiv:2612.12347v1 (December 2026). DOI 10.48550/arXiv.2612.12347. §7, third question (#S7.p3.1), “Third, is there a natural explicit sampling density on P₈?” The mixing matrix and its average are defined in §1.1, equations (1.1)–(1.3).

## Definitions and assumptions

    Index the vertices of $P_8$ by $0,\ldots,7$. Its adjacency matrix $A$ has $A_{uv}=1$ if $|u-v|=1$ and $A_{uv}=0$ otherwise. Here $i$ is the imaginary unit, $\exp(itA)$ is the matrix exponential, and its squared entry moduli are the physical mixing probabilities. The mode indices are $r=0,\ldots,7$, with $\lambda_r=2\cos((r+1)\pi/9)$. Use $\operatorname{sinc}(x)=\sin(x)/x$ for $x\ne 0$ and $\operatorname{sinc}(0)=1$. The sampling law uses Lebesgue measure on $(0,\infty)$.
