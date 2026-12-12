# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are the avoidance bases for all Atkinson stacks finite?

## Original statement

    For positive integers $r$ and $s$, let $C_{r,s}$ be the class of permutations sortable by an $(r,s)$-stack. Let $B_{r,s}$ be its avoidance basis, the set of permutations outside $C_{r,s}$ whose every proper pattern belongs to $C_{r,s}$. Is
    $$
    \forall r,s\in\mathbb{Z}_{\ge 1},\qquad |B_{r,s}|<\infty
    $$
    true? Atkinson's results cover the cases $r=1$ or $s=1$, so the remaining question is equivalent to asking for finiteness for all $r,s\ge 2$.

## Source or original work

    Vincent Vatter, An Assortment of Problems in Permutation Patterns: Unimodality, Equivalence, Derangements, and Sorting, arXiv preprint 2602.16355, version two, 2026. Page 27, the sentence immediately preceding Problem Five dot Ten that asks whether all the bases are finite.

## Definitions and assumptions

    A permutation of length $n$ is a word containing each of $1,\ldots,n$ once, with the empty word allowed for $n=0$. A pattern is obtained by taking a subsequence and replacing its values with their relative ranks. A proper pattern has smaller length.
    
    The machine begins with an empty stack. With $h$ entries currently in the stack, it may place the next unread input in any of the first $\min(r,h+1)$ insertion positions counted from the top, or move any of the first $\min(s,h)$ entries counted from the top to the output. A permutation is sortable if some legal sequence of such moves consumes it and produces $1,\ldots,n$ in order, leaving the stack empty. The other stack entries retain their relative order on each move. Deleting entries and their moves from a sorting sequence can only move the surviving operations closer to the top, so each sorting class is closed under taking patterns.
