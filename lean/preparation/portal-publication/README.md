# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Márquez González’s weak transpose-factorization question for unital qutrit channels

## Original statement

    Does every unital qutrit channel $\Upsilon\colon M_3(\mathbb C)\to M_3(\mathbb C)$ admit the weak transpose factorization in Eq. (48)? For each such $\Upsilon$ and each finite Kraus family $(K_i)_{i\in S}$ representing it, ask whether there exist a positive complex-linear map $\mathcal F$ and a completely positive complex-linear map $\mathcal E$ on $M_3(\mathbb C)$ satisfying
    $$\Upsilon^T=\mathcal F\circ\Upsilon\circ\mathcal E,\qquad \Upsilon^T(X)=\sum_{i\in S} K_i^T X\overline{K_i}.$$
    The equality is required on every $X\in M_3(\mathbb C)$.

## Source or original work

    Samuel A. Márquez González, Feasibility Ordering of Entanglement-Source Placement for Qubit Channels, arXiv:2609.18803v1 (16 September 2026), DOI 10.48550/arXiv.2609.18803. §VI, p. 5, Eq. (48), restricted to dimension three. §II.D, p. 2, Eqs. (15)–(16) define channel transposition.

## Definitions and assumptions

    The channel $\Upsilon$ is complex-linear, completely positive, trace-preserving and unital, so $\Upsilon(I)=I$. The finite family satisfies $\Upsilon(X)=\sum_{i\in S}K_i X K_i^\dagger$ for all $X$. Transposition and entrywise conjugation use the fixed standard basis of $\mathbb C^3$. Positivity means preservation of positive semidefiniteness, and complete positivity means that this holds after tensoring with $\operatorname{id}_{M_n(\mathbb C)}$ for each positive integer $n$. The filters are subject only to their stated positivity conditions.
