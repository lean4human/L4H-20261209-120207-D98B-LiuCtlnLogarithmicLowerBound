# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liu’s logarithmic lower-bound question for the CTLN stability threshold

## Original statement

    For each positive integer $n$, let $Q_n$ be the set of ratios $q$ for which some nondegenerate, non-clique combinatorial threshold-linear network (CTLN) on exactly $n$ neurons has a linearly stable full-support fixed point at legal parameters with ratio $q$. Let $q^*(n)=\sup Q_n$, with $q^*(n)=1$ when $Q_n$ is empty.
    
    Is $q^*(n)=\Omega(\log n)$? That is, do there exist a real $a>0$ and an integer $n_0\ge 1$ such that $q^*(n)\ge a\log n$ for every integer $n\ge n_0$? Equivalently, after allowing the constant and threshold to change, for every such $n$ one can find $q\in Q_n$ with $q\ge a\log n$. The logarithm is natural.

## Source or original work

    Weida Liu, “Unbounded Parameter Thresholds for Non-Clique Stable Fixed Points in Combinatorial Threshold-Linear Networks,” arXiv:2612.00072v2 (2 December 2026), DOI 10.48550/arXiv.2612.00072. Section Five, page eleven, final sentence of the opening paragraph, the logarithmic lower-bound alternative. Section One on page two defines the threshold. Section Two on page three gives the matrix formula in Equation Three and the witness conditions in the paragraph before Lemma Two dot One.

## Definitions and assumptions

    Take a loopless directed graph on $n$ vertices. Its binary non-edge matrix $N$ has zero diagonal and, for distinct $i,j$, has $N_{ij}=1$ exactly when the arc $j\to i$ is absent. A non-clique graph has at least one such missing arc. The parameters are real with $\varepsilon,\delta>0$ and $\varepsilon<\delta/(1+\delta)$. The exact ratio is $q=\delta(1-\varepsilon)/\varepsilon>1$.
    
    With the uniform external drive scaled to one, set $A=I-W=\varepsilon I+(1-\varepsilon)J+(\delta+\varepsilon)N$, where $J$ is the all-ones matrix. A linearly stable full-support fixed point is a vector $x$ with every $x_i>0$ and $Ax=\mathbf{1}$, with every complex eigenvalue of $A$ having positive real part. Nondegeneracy means that for every nonempty vertex subset, its principal submatrix of $A$ is nonsingular, as is each matrix obtained by replacing any single column of that submatrix by the all-ones vector.

## Source attribution

Authors: Weida Liu

Location: Weida Liu, arXiv:2612.00072v2. Section Five, page eleven, final sentence of the opening paragraph, the logarithmic lower-bound alternative. The threshold is defined in Section One, page two. The matrix and witness conditions are in Section Two, page three, Equation Three and the paragraph before Lemma Two dot One.

Weida Liu posed the logarithmic lower-bound question and established qualitative divergence in Theorem One dot One. Liu credits J. Geneson for the linear upper bound. Trureturing proves the logarithmic lower bound by constructing a witness at each sufficiently large integer size.

Previous manuscript commit: `fe7c39ec2dba55c968676c5b3e5b8ca3d480b95e`

## 中文题面

对每个正整数 $n$，记 $Q_n$ 为满足下述条件的比值 $q$ 所成的集合。存在一个恰有 $n$ 个神经元的非退化组合阈值线性网络（CTLN），其底层有向图并非团，且在比值为 $q$ 的合法参数下具有线性稳定的全支撑不动点。令 $q^*(n)=\sup Q_n$，并约定当 $Q_n$ 为空时 $q^*(n)=1$。

是否有 $q^*(n)=\Omega(\log n)$？也就是说，是否存在实数 $a>0$ 和整数 $n_0\ge 1$，使每个整数 $n\ge n_0$ 都满足 $q^*(n)\ge a\log n$？允许调整常数和门槛时，这等价于对每个充分大的整数 $n$ 都能找到 $q\in Q_n$ 满足 $q\ge a\log n$。这里取自然对数。

## 中文来源说明

Weida Liu，《Unbounded Parameter Thresholds for Non-Clique Stable Fixed Points in Combinatorial Threshold-Linear Networks》，arXiv:2612.00072v2（2026 年 12 月 2 日），DOI 10.48550/arXiv.2612.00072。第十一页第五节首段末句中的对数下界子问。第二页第一节定义阈值。第三页第二节的式三给出矩阵公式，引理二点一前一段给出见证条件。
