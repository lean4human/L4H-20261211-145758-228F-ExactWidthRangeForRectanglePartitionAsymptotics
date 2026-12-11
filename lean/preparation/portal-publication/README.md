# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact width range for rectangle partition asymptotics

## Original statement

    For integers $1\le m\le n$, let $p(m,n)$ count the multisets of rectangles with positive integer side lengths that admit an axis-parallel tiling of $[0,m]\times[0,n]$. A rectangle type is identified with its quarter-turn, and each realizable multiset is counted once. Let $H_m=\sum_{a=1}^{m}\frac1a$ and write the leading term in the paper's Theorem One dot Two as
    
    $$
    \mathcal L_m(mn)=
    \frac{(m!)^{m-\frac12}\pi^{\binom m2}}{2\sqrt{2^m mn}}
    \left(\frac{H_m}{6mn}\right)^{\frac{m^2+1}{4}}
    \exp\!\left(\pi\sqrt{\frac23\,mnH_m}\right).
    $$
    
    Prove that this leading term remains an asymptotic equivalent along a width sequence satisfying the assumptions precisely under the following condition.
    
    $$
    \frac{p(m(n),n)}{\mathcal L_{m(n)}(m(n)n)}\longrightarrow 1
    \quad\Longleftrightarrow\quad
    \frac{m(n)^7 H_{m(n)}}{n}\longrightarrow 0
    \qquad (n\to\infty).
    $$

## Source or original work

    Krystian Gajdzica, Robin Visser, Maciej Zakarczemny, and Błażej Żmija, Asymptotics for the Rectangle and Box Partition Functions, first arXiv version. The second sentence of the first item in Section Six asks for the exact width range.

## Definitions and assumptions

    Let $m\colon\mathbb N_{>0}\to\mathbb N_{>0}$ be arbitrary with $m(n)\le n$ for every positive integer $n$. The sequence may be bounded or oscillate. Both limits are through positive integers.
