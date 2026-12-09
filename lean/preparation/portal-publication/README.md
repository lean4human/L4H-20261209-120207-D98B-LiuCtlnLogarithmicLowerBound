# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liu’s logarithmic lower-bound question for the CTLN stability threshold

## Original statement

    For each positive integer $n$, let $Q_n$ be the set of ratios $q$ for which some nondegenerate, non-clique combinatorial threshold-linear network (CTLN) on exactly $n$ neurons has a linearly stable full-support fixed point at legal parameters with ratio $q$. Let $q^*(n)=\sup Q_n$, with $q^*(n)=1$ when $Q_n$ is empty.
    
    Is $q^*(n)=\Omega(\log n)$? That is, do there exist a real $a>0$ and an integer $n_0\ge 1$ such that $q^*(n)\ge a\log n$ for every integer $n\ge n_0$? Equivalently, after allowing the constant and threshold to change, for every such $n$ one can find $q\in Q_n$ with $q\ge a\log n$. The logarithm is natural.

## Source or original work

    Weida Liu, “Unbounded Parameter Thresholds for Non-Clique Stable Fixed Points in Combinatorial Threshold-Linear Networks,” arXiv:2612.00072v2 (2 December 2026), DOI 10.48550/arXiv.2612.00072. §5, “Discussion and Open Questions,” p. 11, final sentence of the opening paragraph, the alternative $q^*(n)=\Omega(\log n)$. The threshold is defined in §1, p. 2. The matrix and witness conditions are in §2, p. 3, equation (3) and the paragraph before Lemma 2.1.

## Definitions and assumptions

    Take a loopless directed graph on $n$ vertices. Its binary non-edge matrix $N$ has zero diagonal and, for distinct $i,j$, has $N_{ij}=1$ exactly when the arc $j\to i$ is absent. A non-clique graph has at least one such missing arc. The parameters are real with $\varepsilon,\delta>0$ and $\varepsilon<\delta/(1+\delta)$. The exact ratio is $q=\delta(1-\varepsilon)/\varepsilon>1$.
    
    With the uniform external drive scaled to one, set $A=I-W=\varepsilon I+(1-\varepsilon)J+(\delta+\varepsilon)N$, where $J$ is the all-ones matrix. A linearly stable full-support fixed point is a vector $x$ with every $x_i>0$ and $Ax=\mathbf{1}$, with every complex eigenvalue of $A$ having positive real part. Nondegeneracy means that for every nonempty vertex subset, its principal submatrix of $A$ is nonsingular, as is each matrix obtained by replacing any single column of that submatrix by the all-ones vector.
