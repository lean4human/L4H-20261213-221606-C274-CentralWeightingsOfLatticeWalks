# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Conjecture 21 on central weightings of lattice walks

## Original statement

    Suppose the generating functions for weighted and unweighted walks from the origin satisfy
    $$
    Q_a(x_1,\ldots,x_d;t)=Q(\alpha_1x_1,\ldots,\alpha_dx_d;\beta t)
    $$
    for real constants $\alpha_1,\ldots,\alpha_d,\beta$. Coefficient by coefficient, the hypothesis is
    $$
    C_a(\mathbf{i},n)=\left(\prod_{k=1}^d\alpha_k^{i_k}\right)\beta^n C_1(\mathbf{i},n)
    \qquad\text{for all }(\mathbf{i},n)\in\mathbb{Z}_{\ge 0}^d\times\mathbb{Z}_{\ge 0}.
    $$
    Must the weighting $a$ be central and satisfy the following formula for every $s\in S$ with the same constants?
    $$
    a_s=\beta\prod_{k=1}^d\alpha_k^{\pi_k(s)}
    $$
    Here $\pi_k(s)$ is the signed integer in the $k$th coordinate of $s$, so the powers in this last formula are integer powers.

## Source or original work

    Julien Courtiel, Stephen Melczer, Marni Mishna and Kilian Raschel, Weighted Lattice Walks and Universality Classes, arXiv:1609.05839v2, 3 June 2017. Printed page 30, Section 5.6.1, Conjecture 21.

## Definitions and assumptions

    In any dimension $d$, let $S\subseteq\mathbb{Z}^d$ be a finite step set and let $a$ assign a positive real weight $a_s$ to each $s\in S$. A walk with steps $s_1,\ldots,s_n\in S$ starts at a lattice point and successively adds these steps. Every vertex, including the initial and final vertices, lies in the nonnegative orthant $\mathbb{Z}_{\ge 0}^d$. The weight of the walk is $\prod_{j=1}^n a_{s_j}$, with empty product $1$.
    
    For each endpoint $\mathbf{i}=(i_1,\ldots,i_d)$ and length $n$, let $C_a(\mathbf{i},n)$ be the sum of the weights of the legal walks from the origin with that endpoint and length. Let $C_1(\mathbf{i},n)$ be their number, equivalently the sum under unit step weights. Both coefficients are zero if there are no such walks. These are the coefficients of $x_1^{i_1}\cdots x_d^{i_d}t^n$ in $Q_a$ and $Q$, respectively.
    
    The weighting is central if any two legal walks of the same length from the same arbitrary starting vertex to the same endpoint have equal weight.
