# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peter Bala’s type 2 prime classification for OEIS A363412

## Original statement

    For each $n\ge 0$, define the integer coordinates $a(n)$ and $b(n)$ by
    
    $$
    \prod_{k=0}^{n}(1+k\sqrt{-3})=a(n)+b(n)\sqrt{-3}
    $$
    
    OEIS A363412 denotes $b(n)$ by $a(n)$. With $\sqrt{-3}=i\sqrt{3}$, $b(n)$ is the imaginary part divided by $\sqrt{3}$.
    
    Does the following equivalence hold for every prime $p$?
    
    $$
    \left(\exists c\in\mathbb{R},\ c>0:\ \lim_{n\to\infty}\frac{v_p(b(n))}{n}=c\right)\quad\Longleftrightarrow\quad p=2\ \text{or}\ p\equiv 1\pmod{6}
    $$

## Source or original work

    Peter Bala posed the classification in OEIS A363412 in 2023. This formulation takes the entry’s “asymptotically linear behavior” to mean a finite positive limit of the valuation divided by the index, following the form of Victor H. Moll’s Note 5.4 and Conjecture 5.5. The two following OEIS comments specify slopes for 2 and the split primes in separate conjectures.

## Definitions and assumptions

    For each prime $p$ and nonzero integer $z$, let $v_p(z)=\max\{e\in\mathbb{Z}_{\ge 0}:p^e\mid z\}$. The sequence starts at $n=0$, with $b(0)=0$, and $b(n)\ne 0$ for every $n\ge1$. The limit runs through all positive integer indices, for each fixed $p$.
