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

## Source attribution

Authors: Paul Erdős, Ronald L. Graham

Location: Erdős Problems, Problem 289, main question in the separated-interval formulation. Original interval-sum question in Erdős and Graham (1980), printed page 34.

Paul Erdős and Ronald L. Graham posed the interval-sum question. T. F. Bloom’s list records the separated formulation, discussed by Vjekoslav Kovač, who proved the literal version. Johan Land and Yuren Tang gave stronger affirmative results. Stijn Cambie, Johan Land and Yuren Tang provided a further proof and Lean formalization. The LEAP agent produced an independent Lean proof linked by Formal Conjectures.

Previous manuscript commit: `4f181ee3fe90cda3867aaf67391219faf0bc762d`

## 中文题名

用彼此分隔的调和和表示一（埃尔德什第 289 题）

## 中文题面

是否对每个充分大的整数 $k$，都存在恰好 $k$ 个两两不相交且不相邻的有限正整数区间 $I_1,\ldots,I_k$，每个区间都至少含两个整数，并且
$$
\sum_{i=1}^{k}\sum_{n\in I_i}\frac{1}{n}=1?
$$

## 中文假设

每个区间 $I_i=[a_i,b_i]\cap\mathbb{Z}$ 都包含两个端点，且 $1\le a_i<b_i$。对不同下标 $i,j$，分隔条件为 $b_i+1<a_j$ 或 $b_j+1<a_i$，即两区间之间至少漏掉一个整数。“每个充分大的 $k$”指存在统一阈值 $k_0$，使结论对所有满足 $k\ge k_0$ 的整数成立。

## 中文来源说明

T. F. Bloom 主编的《埃尔德什问题》第 289 题，采用彼此分隔的区间表述。原始表示问题见保罗·埃尔德什与罗纳德·L. 格雷厄姆 1980 年的《组合数论中的新旧问题与结果》，印刷页第 34 页。
