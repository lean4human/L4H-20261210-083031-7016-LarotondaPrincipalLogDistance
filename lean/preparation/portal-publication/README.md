# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Larotonda’s principal-logarithm distance conjecture on the unitary group

## Original statement

    For each positive integer $n$, let $U(n)$ be the group of complex unitary $n\times n$ matrices and let $\mathfrak{u}(n)$ be its real Lie algebra of skew-Hermitian matrices. Let $F$ be an Ad-invariant Finsler norm on $\mathfrak{u}(n)$ satisfying $\|x\|_\infty\le F(x)$ for every $x\in\mathfrak{u}(n)$, where $\|\cdot\|_\infty$ denotes the operator norm induced by the Euclidean norm on $\mathbb C^n$.
    
    For $u,v\in U(n)$, define $d_F(u,v)$ as the infimum over all piecewise smooth curves $\gamma:[0,1]\to U(n)$ with $\gamma(0)=u$ and $\gamma(1)=v$ of the lengths
    $$L_F(\gamma)=\int_0^1 F\bigl(\gamma(t)^{-1}\gamma'(t)\bigr)\,dt.$$
    
    Must the following equality hold for every $z\in\mathfrak{u}(n)$ with $\|z\|_\infty\le\pi$?
    
    $$d_F(I,e^z)=F(z)$$

## Source or original work

    Gabriel Larotonda, Short curves in homogeneous spaces of the unitary group for unitarily invariant norms, arXiv:2610.31535v1 (22 October 2026), DOI 10.48550/arXiv.2610.31535. §4.1, final paragraph after Proposition 4.3, printed and PDF p. 7. The curve length and distance are defined in §2.1, p. 2. The normalization is the spectral domination condition in §4.1, as in (4) on p. 5.

## Definitions and assumptions

    On $\mathfrak{u}(n)$ the norm $F$ is nonnegative, vanishes exactly at $0$, is subadditive and is homogeneous for nonnegative real scalars. Ad-invariance means $F(uxu^*)=F(x)$ for every $u\in U(n)$ and $x\in\mathfrak{u}(n)$. The norm may be asymmetric, so the distance is taken from $I$ to $e^z$. The bound includes $\|z\|_\infty=\pi$.
    
    The Lean formulation uses a real-valued function on complex matrices whose norm axioms are restricted to $\mathfrak{u}(n)$. The curves are continuous and smooth on the pieces of a finite partition. In the length integral, $\gamma^{-1}=\gamma^*$ follows from unitarity.
