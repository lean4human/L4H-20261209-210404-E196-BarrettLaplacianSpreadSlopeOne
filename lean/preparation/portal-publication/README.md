# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barrett et al.’s Conjecture 6.7 on a slope-one bound for digraph Laplacian spread

## Original statement

    For a digraph $G$ on $n$ vertices, let $A_{ij}$ be $1$ if there is an arc from $i$ to $j$ and $0$ otherwise. Let $D$ be diagonal with $D_{ii}=\sum_j A_{ij}$, the out-degree of vertex $i$, and set $L=D-A$. On the sphere $S=\{x\in\mathbb{R}^{n}:\sum_{i=1}^n x_i=0,\ \|x\|_2=1\}$, define the Laplacian spread by
    
    $$\operatorname{sp}(G)=\max_{x\in S}x^{\mathsf T}Lx-\min_{x\in S}x^{\mathsf T}Lx.$$
    
    Does there exist a single real constant $C$ such that
    
    $$\operatorname{sp}(G)\le n+C$$
    
    for every $n\ge 2$ and every unweighted simple digraph $G$ on $n$ vertices?

## Source or original work

    Wayne Barrett, Thomas R. Cameron, Emily Evans, H. Tracy Hall, and Mark Kempton, On the Laplacian Spread of Digraphs, arXiv:2206.15410v1 (30 June 2022). §6, Conjecture 6.7, printed and PDF p. 16. See also §3, equation (3.2) and the sentence after it, p. 6.

## Definitions and assumptions

    The digraph is finite, unweighted and simple, with $n \ge 2$ vertices. There are no loops and there is at most one arc per ordered pair of distinct vertices. Both opposite arcs may be present.
