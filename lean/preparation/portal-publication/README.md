# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 5 on even Catalan power Hankel determinants at offset 1+m

## Original statement

    For integers $n,k\ge 1$ and $m\ge -1$ with $k+m\ge 1$, prove the following identity.
    
    $$
    (-1)^{n\binom{k+m}{2}}\,
    D_{2k+2m,\,-m}\bigl((k+m)n+1+m\bigr)
    =
    (-1)^{\binom{m+1}{2}}(n+1)^{k-1}.
    $$

## Source or original work

    Johann Cigler, Some experimental observations about Hankel determinants of convolution powers of Catalan numbers, arXiv:2308.07642v2 (2023), DOI 10.48550/arXiv.2308.07642. §2.1, p. 4, Conjecture 5, second identity of (18). Coefficients and determinants are defined on p. 1, equations (1) and (2).

## Definitions and assumptions

    For a positive integer $r$, let $C_{r,j}$ be the degree-$j$ coefficient of the $r$th power of the Catalan generating function. Extend it by zero to negative integers $j$. For an integer shift $s$ and a nonnegative order $N$, use the following definitions.
    
    $$
    C_{r,j}=\begin{cases}
    \dfrac{r}{2j+r}\binom{2j+r}{j}, & j\ge 0,\\
    0, & j<0.
    \end{cases}
    \qquad
    D_{r,s}(N)=\det\bigl(C_{r,i+j+s}\bigr)_{0\le i,j<N},
    \qquad D_{r,s}(0)=1.
    $$
    
    In the identity, the shift $s=-m$ is taken in $\mathbb Z$. The assumption $k+m\ge 1$ ensures the convolution power $2k+2m$ is positive, as required by the source definition.
