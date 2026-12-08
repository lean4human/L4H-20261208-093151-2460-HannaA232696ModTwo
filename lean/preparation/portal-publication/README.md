# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Paul D. Hanna’s OEIS A232696 congruence modulo 2

## Original statement

    Let $A(x)\in\mathbb Q[[x]]$ be the normalized rational formal power series satisfying
    $$
    A(0)=1,\qquad A'(x)=A\bigl(x/A'(x)\bigr).
    $$
    Write $a(n)=n!\,[x^n]A(x)$ for the signed integer exponential coefficients at indices $n\ge0$. Prove the first congruence conjectured by Hanna in OEIS A232696.
    $$
    a(n)\equiv 0\pmod{2}\qquad\text{for every }n\ge4.
    $$

## Source or original work

    Paul D. Hanna, OEIS A232696 (2013). The first %C congruence under “CONJECTURES.” gives modulus 2 and cutoff 4. %N defines the exponential generating function.

## Definitions and assumptions

    The indices are natural numbers starting at $0$. The notation $[x^n]A(x)$ extracts the ordinary rational coefficient in degree $n$. Differentiation and composition are formal. The inner series $x(A'(x))^{-1}$ has constant term $0$, so the equation forces $A'(0)=1$ and the inverse is a formal multiplicative inverse. The normalization determines a unique formal solution. The Lean target quantifies over normalized solutions and gives one integer sequence representing $n!\,[x^n]A(x)$ in $\mathbb Q$ at every index.
