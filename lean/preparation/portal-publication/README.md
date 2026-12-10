# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Stacey’s question on Clifford invariance of the MUB autocorrelation operator norm in dimension five

## Original statement

    Let $\psi$ be a unit vector in $\mathbb C^5$. For each of the six Weyl–Heisenberg mutually unbiased bases, indexed by $m\in\mathbb F_5\cup\{\infty\}$, let $p_{m,j}(\psi)$ be the Born probability of outcome $j\in\mathbb F_5$ with the spectral labels specified below. Form the real $6\times5$ matrix
    $$
    A(\psi)_{m,k}=\sum_{j\in\mathbb F_5}p_{m,j}(\psi)\,p_{m,j+k}(\psi),\qquad k\in\mathbb F_5.
    $$
    Is the following equality valid for every Weyl–Heisenberg Clifford unitary $U$ and every such $\psi$?
    $$
    \|A(U\psi)\|_{2\to 2}=\|A(\psi)\|_{2\to 2}.
    $$
    Here $\|\cdot\|_{2\to 2}$ is the Euclidean operator norm from $\mathbb R^5$ to $\mathbb R^6$.

## Source or original work

    Blake C. Stacey, “SICs, the Stabilizer Polytope and Majorization”, arXiv:2509.16819v1 (2025). §III, printed and PDF p. 5, Eq. (15) and the paragraph following it, from “Acting upon” through the claim about “any unitarily invariant norm”. The registered instance takes dimension five and the Euclidean operator norm.

## Definitions and assumptions

    Write $\omega=e^{2\pi i/5}$ and $\tau=-e^{\pi i/5}=\omega^3$. In the computational basis, $X|j\rangle=|j+1\rangle$ and $Z|j\rangle=\omega^j|j\rangle$. Set $D(p,q)=\tau^{pq}X^pZ^q$ for $p,q\in\mathbb F_5$. Indices and outcome shifts are taken modulo $5$.
    
    The basis at $m=\infty$ is the eigenbasis of $D(1,0)=X$ and the basis at finite $m$ is the eigenbasis of $D(m,1)$. In either basis, outcome $j$ is the eigenvalue $\omega^j$. With $P_{m,j}$ its spectral projector, $p_{m,j}(\psi)=\langle\psi|P_{m,j}|\psi\rangle$.
    
    A Weyl–Heisenberg Clifford unitary is a unitary $U$ that normalizes the Weyl–Heisenberg group. Equivalently, each of $UXU^\dagger$ and $UZU^\dagger$ is a displacement $D(p,q)$ multiplied by a complex phase of modulus one.
