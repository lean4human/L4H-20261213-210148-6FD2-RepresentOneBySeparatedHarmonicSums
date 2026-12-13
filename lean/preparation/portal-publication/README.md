# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 289 on representing one by separated harmonic sums

## Original statement

    Is it true that, for every sufficiently large integer $k$, there are exactly $k$ pairwise disjoint, nonadjacent finite intervals $I_1,\ldots,I_k$ of positive integers, each containing at least two integers, such that
    $$
    \sum_{i=1}^{k}\sum_{n\in I_i}\frac{1}{n}=1?
    $$

## Source or original work

    T. F. Bloom, Erdős Problems, Problem 289, the separated-interval formulation. The underlying question was posed by Paul Erdős and Ronald L. Graham in Old and new problems and results in combinatorial number theory (1980), printed page 34.

## Definitions and assumptions

    Each $I_i=[a_i,b_i]\cap\mathbb{Z}$ contains both endpoints, with $1\le a_i<b_i$. For distinct indices $i,j$, the separation condition is $b_i+1<a_j$ or $b_j+1<a_i$, so at least one integer is omitted between the intervals. “For every sufficiently large $k$” means that a single threshold $k_0$ works for all integers $k\ge k_0$.
