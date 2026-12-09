# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 3.3 on Hankel series of central binomial coefficients

## Original statement

    For every integer $m\ge 0$, is there a symmetric polynomial $V_m(x,2,1)$ with positive coefficients such that
    $$
    D_m(x,2,1)=\frac{V_m(x,2,1)}{(1-x)^{\binom m2+1}},
    \qquad
    \deg_x V_m(x,2,1)=\binom{m-1}{2}+1\quad\text{for }m>0?
    $$
    The identity is in the ring of real formal power series in $x$. Symmetry means that the coefficients of $x^i$ and $x^{d-i}$ agree for each $0\le i\le d$, where $d=\deg_x V_m$.
    
    The paper lists the first four numerators as $1$, $1+x$, $1+6x+x^2$, and $1+28x+70x^2+28x^3+x^4$, for $m=1,2,3,4$ respectively.
    

## Source or original work

    Johann Cigler, Some remarks and conjectures about Hankel determinants of polynomials which are related to Motzkin paths, arXiv:2204.09910v4 (2022), DOI 10.48550/arXiv.2204.09910. §3.2, p. 13, Conjecture 3.3, equation (3.15) and the numerator conditions immediately below it. See also §3.1–§3.2, pp. 10 and 12, for the weights, moments and normalization.

## Definitions and assumptions

    For $n\ge 0$, consider all lattice paths from $(0,0)$ to $(n,0)$, with negative heights allowed. An up step $(1,1)$ has weight $1$, a horizontal step $(1,0)$ has weight $t$, and a down step $(1,-1)$ has weight $s$. The path weight is the product of its step weights, and the total weight is
    $$
    T_n(t,s)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom n{2j}\binom{2j}j t^{n-2j}s^j=[z^n](1+tz+sz^2)^n.
    $$
    For integers $m\ge 0$ and $n>0$, put
    $$
    d_m(n,t,s)=\det\bigl(T_{m+i+j}(t,s)\bigr)_{0\le i,j<n}.
    $$
    At size zero set $d_m(0,t,s)=1$ for $m>0$ and $d_0(0,t,s)=\tfrac12$. With these conventions $d_0(n,t,s)=2^{n-1}s^{\binom n2}$, and equation (3.13) defines
    $$
    D_m(x,t,s)=\sum_{n\ge 0}\frac{d_m(n,t,s)}{2d_0(n,t,s)}x^n
              =\sum_{n\ge 0}\frac{d_m(n,t,s)}{2^n s^{\binom n2}}x^n.
    $$
    In the conjecture set $(t,s)=(2,1)$, so $T_n(2,1)=\binom{2n}{n}$ and the normalizing divisor is $2^n$.
    
