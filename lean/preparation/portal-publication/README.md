# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wiseman’s partition-count conjecture in OEIS A387118

## Original statement

    For each $n\ge 0$, let $a(n)$ be the number of partitions of $n$ whose initial intervals admit no system of distinct representatives. Let $b(n)$ be the number of non-superdiagonal reversed partitions of $n$. Gus Wiseman conjectured that $a(n)=b(n)$ for every $n\ge 0$.

## Source or original work

    Gus Wiseman added the conjecture to the comments of OEIS A387118 in revision 11 on October 4, 2025. Revision 18 retains the original comment. The definition of superdiagonality appears in OEIS A388712.

## Definitions and assumptions

    A partition consists of positive integer parts with sum $n$. Write its parts in weakly decreasing order as $(y_1,\ldots,y_k)$. The interval for $y_i$ is $\{1,\ldots,y_i\}$. The initial intervals admit distinct representatives if there are pairwise distinct positive integers $z_1,\ldots,z_k$ with $z_i\le y_i$ for each $i$. The reversed partition lists the same parts in weakly increasing order $(x_1,\ldots,x_k)$. It is non-superdiagonal if $x_i<i$ for some $i\in\{1,\ldots,k\}$. At $n=0$, the empty partition has a system of distinct representatives and is superdiagonal.
