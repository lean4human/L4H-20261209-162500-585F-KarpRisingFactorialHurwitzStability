# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp’s Conjecture 2 on Hurwitz stability of rising factorial polynomials

## Original statement

    Does every admissible choice of parameters make $Q_n^{\alpha,\beta}$ Hurwitz stable? In other words, must every $z\in\mathbb{C}$ satisfying $Q_n^{\alpha,\beta}(z)=0$ have $\operatorname{Re}(z)<0$?

## Source or original work

    Dmitrii Karp, Positivity of Toeplitz determinants formed by rising factorial series and properties of related polynomials, arXiv:1203.1482v1 (7 March 2012). Section 1, Conjecture 2 and equation (3), printed p. 2. See Section 1, the standing hypotheses following equation (2), p. 1, and Section 2, the opening nonzero convention, p. 3.

## Definitions and assumptions

    Take any integer $n\ge 3$, real shifts $\alpha,\beta>0$, and a real sequence $f_0,\ldots,f_n$ of nonnegative entries, at least one of which is nonzero. If $f_N=0$ for some $1\le N\le n$, require $f_k=0$ for every $N\le k\le n$. Assume strict log-concavity.
    
    $$
    f_k^2>f_{k-1}f_{k+1}\quad (1\le k<n)
    $$
    
    For a nonnegative integer $r$, write the rising factorial as follows, using the empty product when $r=0$.
    
    $$
    (x)_r=\prod_{j=0}^{r-1}(x+j),\qquad (x)_0=1
    $$
    
    Use the polynomial from equation (3).
    
    $$
    Q_n^{\alpha,\beta}(x)=
    \sum_{k=0}^{n} f_kf_{n-k}\binom{n}{k}
    \left[(x+\alpha)_k(x+\beta)_{n-k}-(x+\alpha+\beta)_k(x)_{n-k}\right]
    $$
