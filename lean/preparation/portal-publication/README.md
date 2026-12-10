# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Song’s Question 4 on normalized transfer times of connected regular mixed graphs

## Original statement

    Classify the finite sets $\Lambda\subseteq\mathbb R/\mathbb Z$ containing $0$ and satisfying the rational cosine condition in Theorem 1.1(iv) that occur as the entire normalized perfect state transfer time set of a nonstationary periodic vertex in a connected regular mixed graph.
    
    Prove the classification that precisely the finite sets containing $0$ and satisfying
    $$
    \cos(2\pi(x-y))\in\mathbb Q\qquad(x,y\in\Lambda)
    $$
    are realizable in this way.

## Source or original work

    Xingkun Song, Perfect state transfer on mixed graphs: complete classes and transfer times, arXiv:2610.08333v1 (2026), DOI 10.48550/arXiv.2610.08333. Section 8, Question 4, first sentence. Theorem 1.1(iv) and Section 2 specify the input and transfer convention.

## Definitions and assumptions

    All graphs are finite, simple and unweighted. Each pair of distinct vertices has either no edge, a single undirected edge or a single directed arc. Connectivity and regularity refer to the underlying undirected graph, whose vertices all have the same degree. The Hermitian adjacency matrix $H$ has zero diagonal and off-diagonal entries in $\{0,1,\mathrm i,-\mathrm i\}$, with $H_{ba}=\overline{H_{ab}}$. The unitary evolution is $U_H(t)=\exp(-\mathrm i tH)$.
    
    The source $a$ is nonstationary, meaning its evolution does not remain on its initial coordinate line for all real times. Its minimum vertex period $T$ is the least positive real $t$ such that $|U_H(t)_{aa}|=1$, which allows any unit-modulus return phase. This least period entails nonstationarity, since return at $T/2$ is impossible. Perfect state transfer from $a$ to $b$ occurs at $t$ exactly when $|U_H(t)_{ba}|=1$.
    
    The complete normalized time set is
    $$
    \Lambda=\bigl\{\,t/T+\mathbb Z\mid t\in\mathbb R,\ \exists b\in V,\ |U_H(t)_{ba}|=1\,\bigr\}.
    $$
    The target may equal the source. Every real time is included, so irrational residues and singleton classes are allowed. The cosine condition is evaluated using any real representatives of the residues.
