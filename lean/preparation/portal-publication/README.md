# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Polettini–Harunari–Dal Cengio–Lecomte conjecture on the span of rooted spanning-tree vectors

## Original statement

    For every graph and every choice of $n$ pinned reversible edges satisfying the assumptions, do the deletion-constriction vectors indexed by all roots satisfy
    
    $$\dim_{\mathbb{R}}\operatorname{span}_{\mathbb{R}}\{\tau_x\mid x\in X\}=n+1\,?$$

## Source or original work

    Matteo Polettini, Pedro E. Harunari, Sara Dal Cengio, and Vivien Lecomte, “Coplanarity of rooted spanning-tree vectors,” arXiv:2407.16093v1, 22 July 2024. The conjecture is in §1, p. 2, final paragraph. Section 2.1, pp. 5–6, specifies the graph and Definition 1. Section 3.1, pp. 13–14, discusses the condition that deleting the pinned edges preserves connectivity and gives the two-pin vector. Section 4, pp. 17–18, revisits the conjecture.

## Definitions and assumptions

    Let $N$ and $n$ be natural numbers and $X=\{0,\ldots,N-1\}$ be the vertex set. For each ordered pair $(a,b)$ let $r(a,b)$ be a nonnegative real rate. The graph has a directed arc from $a$ to $b$ when $r(a,b)>0$. Assume every vertex is reachable from every other vertex by directed arcs.
    
    Choose $n$ distinct unordered edges with different endpoints, each with positive rates in both directions. Fix a reference orientation for each chosen edge, called a pinned edge. Assume directed reachability between all pairs still holds after setting both rates of every pinned edge to zero.
    
    For each root $x\in X$, define $\tau_x\in\mathbb{R}^{3^n}$ using one coordinate for each assignment of statuses to the $n$ pins. A status specifies absence, presence in the reference direction, or presence in the reverse direction. The coordinate sums the weights of all spanning trees rooted at $x$ that realize the assignment. Each tree arc points along the path toward the root, and its tree's weight is the product of the rates of its arcs. The empty product is one.
