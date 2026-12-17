# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Harmonic least common multiple avoidance and the Erdős–Szemerédi sunflower conjecture

## Original statement

    For each fixed integer $k\ge 3$, the Erdős–Szemerédi sunflower conjecture fails at $k$ if and only if the largest admissible reciprocal sum has logarithmic exponent one. Precisely,
    $$\mu_k^{\mathrm S}=2\quad\Longleftrightarrow\quad
    \lim_{N\to\infty}\frac{\log f_k(N)}{\log\log N}=1.$$
    The right-hand condition is the order $f_k(N)=(\log N)^{1-o(1)}$ in the conjecture.

## Source or original work

    KoishiChan, Erdős Problems discussion 856, post 2136, 10 December 2025. Quanyu Tang and Shengtong Zhang state and prove the capacity formulation in Theorem 1.4 of Harmonic LCM Patterns and Sunflower-Free Capacity.

## Definitions and assumptions

    Fix an integer $k\ge 3$. For each positive integer $N$, consider subsets $A\subseteq\{1,\ldots,N\}$. A set is admissible if it contains no distinct elements $a_1,\ldots,a_k$ with
    $$\operatorname{lcm}(a_i,a_j)=\operatorname{lcm}(a_1,a_2)\qquad(1\le i<j\le k).$$
    Let $f_k(N)$ be the maximum of $\sum_{a\in A}1/a$ over all admissible sets $A$.
    
    Let $F_k(n)$ be the largest size of a family of subsets of $\{1,\ldots,n\}$ that contains no $k$ distinct members whose pairwise intersections are all equal. Define its sunflower-free capacity by
    $$\mu_k^{\mathrm S}=\limsup_{n\to\infty}F_k(n)^{1/n}.$$
    The fixed-$k$ Erdős–Szemerédi sunflower conjecture asserts $\mu_k^{\mathrm S}<2$. Since $\mu_k^{\mathrm S}\le 2$, its failure at this $k$ means $\mu_k^{\mathrm S}=2$.
