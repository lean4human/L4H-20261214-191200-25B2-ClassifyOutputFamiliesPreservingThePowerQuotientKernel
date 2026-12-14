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

## Source attribution

Authors: Fırat Ateş

Location: Section seven, problem seven dot two, printed page thirty-three. 第七节，问题七点二，印刷页第三十三页。

Fırat Ateş posed the classification problem, determined the kernel in theorem five dot thirteen, and proved the equivalence with trivial intersection in remark five dot fifteen. Fırat Ateş 提出该分类问题，在定理五点一三确定了核，并在备注五点一五证明了它与平凡交条件的等价性。

Previous manuscript commit: `d08e9e1551f3a172a247e3fa4fce290e63597579`

## 中文题面

对于上述任意 $G$、$H$ 和 $n$，用 $\kappa$ 刻画满足对每个 $x\in X$ 均有 $\theta_x(N)\subseteq N$ 的可容许族。刻画可以使用相对于右横截面 $T$ 的参数 $\rho$ 和 $(c_t)_{t\in T}$。

等价地，刻画 $M_n$ 中嵌入的 $G/N$ 的像何时与 $\overline K$ 交于平凡子群。这里 $\overline K$ 是原自由因子 $F(X)$ 的像。
