# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hetyei’s Conjecture 6.10 on the Flat Bernoulli Game

## Original statement

    Let $\kappa_n$ count the kernel positions of rank $n$ in the flat Bernoulli game, where a kernel position is losing for the player to move. Prove that every integer $n\ge 12$ satisfies
    $$
    n\kappa_{n-1}>\kappa_n.
    $$

## Source or original work

    Gábor Hetyei, Enumeration by Kernel Positions for Strongly Bernoulli Type Truncation Games on Words, arXiv:0912.0573v1 (3 December 2009). §6, Conjecture 6.10, printed and PDF p. 19. The game rules are in §6, p. 16. Journal DOI 10.1016/j.jcta.2010.01.003.

## Definitions and assumptions

    A position of rank $n\ge 0$ is a word $u_1\cdots u_n$ of integers with $1\le u_i\le i$ for every $1\le i\le n$. A legal move cuts the word to its prefix of length $m$ with $1\le m<n$ and $u_{m+1}<u_j$ for every $m+1<j\le n$. The player with no legal move loses.
