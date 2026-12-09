# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Brown–Mol Conjecture 4.2 on the Annulus for Subtree Roots

## Original statement

    For a finite tree $T$ of order $n$, let $s_k(T)$ be the number of $k$-vertex subsets that induce connected subgraphs. Its subtree polynomial is $\Phi_T(x)=\sum_{k=1}^{n}s_k(T)x^k$.
    
    Determine whether, for every finite tree $T$ of order $n\ge 2$ and every $z\in\mathbb{C}$ such that $\Phi_T(z)=0$, the following bounds hold.
    
    $$\frac12\le\left|z+\frac12\right|\le\frac12+(n-1)^{1/(n-1)}.$$

## Source or original work

    Jason I. Brown and Lucas Mol, On the roots of the subtree polynomial, arXiv:1810.08655v1 (19 October 2018). Conjecture 4.2 in §4, p. 14. The subtree polynomial is defined in §1, p. 1.

## Definitions and assumptions

    $T$ is a finite simple undirected tree with $n=|V(T)|\ge2$. Each nonempty vertex set inducing a connected subgraph contributes one monomial, with exponent equal to its size.
