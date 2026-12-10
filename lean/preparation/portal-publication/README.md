# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s Lambert W coefficient congruence modulo 6 (OEIS A386655)

## Original statement

    Let $W(x)$ be the formal Lambert W series at $x=0$, and define the coefficients $a(n)$ of OEIS A386655 by
    
    $$
    W(x)=\sum_{j\ge 1}\frac{(-j)^{j-1}}{j!}x^j,\qquad
    \sum_{n\ge 0}a(n)\frac{x^n}{n!}
    =\sum_{k\ge 0}\frac{(2^k x+W(x))^k}{k!}.
    $$
    
    Show that for every natural number $n\ge 6$, the coefficient $a(n)$ is an integer with least nonnegative residue
    $$
    a(n)\bmod 6=r_{(n-6)\bmod 6},\qquad (r_0,r_1,r_2,r_3,r_4,r_5)=(1,0,3,0,3,2).
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A386655 (entry dated 23 August 2025), COMMENTS, first sentence, and FORMULA (1).

## Definitions and assumptions

    Work in $\mathbb{Q}[[x]]$ and index the sequence from $n=0$. In particular, $a(n)$ is $n!$ times the coefficient of $x^n$ on the right. Since $W(0)=0$, only the summands with $0\le k\le n$ contribute.
