# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ateş’s classification problem for families preserving the kernel after imposing power relations

## Original statement

    For every choice of $G$, $H$, and $n$ as above, characterize in terms of $\kappa$ the admissible families for which every $x\in X$ satisfies $\theta_x(N)\subseteq N$. Relative to a right transversal $T$, the parameters $\rho$ and $(c_t)_{t\in T}$ may be used in the characterization.
    
    Equivalently, characterize when in $M_n$ the embedded image of $G/N$ has trivial intersection with $\overline K$. Here $\overline K$ is the image of the original free factor $F(X)$.

## Source or original work

    Fırat Ateş, Relations among coset generators in Zappa–Szép products, preprint, version one, 2026. Section seven, problem seven dot two, printed page thirty-three.

## Definitions and assumptions

    Let $G$ be a finite group, $H\le G$, and $n\ge 2$ an integer. Write $X=\{x_{Ha}:Ha\in H\backslash G\}$ for the states indexed by the right cosets. A family $(\theta_x)_{x\in X}$ of bijections $G\to G$ is admissible if it satisfies
    $$\theta_{x_{Ha}}(g_1g_2)=\theta_{x_{Ha}}(g_1)\theta_{x_{Hag_1}}(g_2)\qquad(a,g_1,g_2\in G).$$
    
    Put $\kappa=\theta_{x_H}$ and assume that every $g\in G$ satisfies $\kappa(g)\in Hg$. Set $\rho=\kappa|_H\in\operatorname{Aut}(H)$. Choose a right transversal containing $1$, and denote it by $T$. For its elements write $\kappa(t)=c_t t$ with $c_t\in H$ and $c_1=1$. Then for $h\in H$ and $t\in T$ we have $\kappa(ht)=\rho(h)c_t t$, and for $a,g\in G$ we have $\theta_{x_{Ha}}(g)=\kappa(a)^{-1}\kappa(ag)$.
    
    Let $M_n$ be the quotient of the coset-generator Zappa–Szép product $G\bowtie F(X)$ by imposing, for each $x\in X$, the relation $x^n=1$. Theorem 5.13 identifies the kernel of the natural map $G\to M_n$ as the smallest normal subgroup $N$ with these properties. It contains, for every $h\in H$, the element $\rho^n(h)h^{-1}$ and, for every $t\in T$, the element $\nu(c_t)$. It also satisfies $\rho(N\cap H)\subseteq N$. The product is
    $$\nu(c)=\rho^{n-1}(c)\cdots\rho(c)c\qquad(c\in H).$$
    Powers of maps denote iteration.
