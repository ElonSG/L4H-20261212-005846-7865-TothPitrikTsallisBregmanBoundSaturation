# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equality in the Tóth–Pitrik bound for the optimized Tsallis Bregman divergence

## Original statement

    Characterize the pairs $(\rho,\sigma)$ for which the optimized bound in the paper's Equation One Hundred Forty-Four is attained. Here attainment means that the set
    $$
    \{G_q(\rho,\sigma):1<q\le 2\}
    $$
    has greatest element $K(\rho,\sigma)$.
    
    Prove or disprove the following proposed characterization. Attainment holds if and only if $\rho=\sigma$, or there is a two-dimensional complex subspace $W\subseteq\mathbb C^d$ containing the ranges of both matrices and their purities agree, $\operatorname{Tr}(\rho^2)=\operatorname{Tr}(\sigma^2)$.

## Source or original work

    Géza Tóth and József Pitrik, Quantum Wasserstein distance and its relation to several types of fidelities, sixth arXiv version, 2026. Section Five, Further Directions, page sixteen, Equation One Hundred Forty-Four and the question immediately following it.

## Definitions and assumptions

    Let $d\ge 1$ be an integer and let $\rho,\sigma\in M_d(\mathbb C)$ be arbitrary positive semidefinite matrices of trace one. Use the spectral calculus for the powers of these matrices, including the convention $0^a=0$ for $a>0$.
    
    For each real $q$ with $1<q\le 2$, put $f_q(x)=(x^q-x)/(q-1)$ and let $G_q$ be the normalized Tsallis Bregman divergence,
    $$
    G_q(\rho,\sigma)=\frac{q-1}{q}H_{f_q}(\rho,\sigma)
    =\frac{\operatorname{Tr}(\rho^q)}{q}
     +\frac{q-1}{q}\operatorname{Tr}(\sigma^q)
     -\operatorname{Tr}(\rho\sigma^{q-1}).
    $$
    
    Use the common-weight pure-state decompositions of $\rho$ and $\sigma$ to define
    $$
    K(\rho,\sigma)=\min\sum_{k=1}^{n} p_k\bigl(1-|\langle u_k,v_k\rangle|^2\bigr).
    $$
    The minimum ranges over every finite length $n\ge 1$, real weights $p_k\ge 0$ with $\sum_{k=1}^{n}p_k=1$, and unit vectors $u_k,v_k\in\mathbb C^d$ with
    $$
    \rho=\sum_{k=1}^{n}p_k u_k u_k^*,\qquad
    \sigma=\sum_{k=1}^{n}p_k v_k v_k^*.
    $$
    The paper identifies this minimum with $1-F_{\mathrm{S,sep}}(\rho,\sigma)$, $2D_{\mathrm{S,sep}}(\rho,\sigma)^2$, and $D_{\mathrm{BSF},2}(\rho,\sigma)^2$.
