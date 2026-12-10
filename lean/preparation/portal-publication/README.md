# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The OEIS A229583 recurrence for one-defect width-5 three-colour strips

## Original statement

    For each positive integer $n$, colour the cells $(i,j)$ of an $n\times 5$ array with colours in $\{0,1,2\}$, using $0\le i<n$ and $0\le j<5$. Join $(i,j)$ to $(i,j+1)$ when $j+1<5$, and join $(i,j+1)$ to $(i+1,j)$ when $i+1<n$ and $j+1<5$. These are all the bonds. A bond is a defect if its endpoints have the same colour.
    
    Let $a(n)$ count the arrays with exactly one defect in which colours are introduced in order $0,1,2$ as the cells are read left to right and then top to bottom. Thus every occurrence of a colour $c$ must be preceded by an occurrence of each colour smaller than $c$. Unused colours are allowed.
    
    The empirical recurrence in A229583 asserts that for every integer $n\ge 5$,
    $$a(n)=30a(n-1)-261a(n-2)+540a(n-3)-324a(n-4).$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A229583 (entry dated 26 September 2013). OEIS A229583, first line of FORMULA. The sequence name defines the arrays and OFFSET gives 1,1. The fixed TrureTuring source note identifies OEIS revision 9. The formula line gives no lower bound, and the offset yields n ≥ 5.

## Definitions and assumptions

    The sequence starts at $n=1$. The width is fixed at five. The integer equality starts at $n=5$, the first index for which all four predecessors are defined.
