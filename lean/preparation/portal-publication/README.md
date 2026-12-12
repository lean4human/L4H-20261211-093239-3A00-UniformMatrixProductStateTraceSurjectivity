# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Surjectivity of the trace parametrization for uniform matrix product states

## Original statement

    For which positive integers $D,d,N$ does the complex trace parametrization fill the space of cyclically symmetric tensors? Equivalently, determine the least positive bond dimension for each physical dimension and length. The zero-padding argument in the paper gives monotonicity in the bond dimension, and the large-bond-dimension corollary guarantees a finite threshold.
    
    The formal target gives a uniform finite classification by the following rational linear system. Let $W=\{0,\ldots,d-1\}^{N}$ be the set of words, let $\rho$ rotate a word by one place, and let $I=\{0,\ldots,d-1\}\times\{0,\ldots,D-1\}^{2}$ index the entries of the matrix tuple. For a tuple of entries $x$ indexed by $I$, write $P_w(x)=\operatorname{tr}(M_{w_1}\cdots M_{w_N})$, where the entries of each $M_u$ come from $x$.
    
    For any finite index set $J$, put $A_k(J)=\{0,\ldots,k\}^{J}$ and write $z^a=\prod_{j\in J}z_j^{a_j}$. Use $\sqcup$ for disjoint union and define the integers and finite index sets below.
    $$
    \begin{aligned}
    B(m,s,e)&=\bigl(2(s+1)(e+1)\bigr)^{2^{m+2}},\\
    b_1&=B(dD^2,d^N,N),\\
    V&=W\sqcup\bigl(W\times A_{b_1}(I)\bigr),\\
    E&=W\sqcup A_{b_1+N}(I),\\
    b_2&=B(|V|,|E|,2).
    \end{aligned}
    $$
    Use the two summands of $V$ to index variables $T_w$ and $U_{w,a}$ and write $y=(T,U)$. The polynomials $G_\eta$ indexed by the two summands of $E$ are given below.
    $$
    \begin{aligned}
    G_w(y)&=T_{\rho w}-T_w &&(w\in W),\\
    G_x(y)&=\sum_{w\in W}\sum_{a\in A_{b_1}(I)}
     U_{w,a}x^a\bigl(P_w(x)-T_w\bigr)-1 &&(x\in A_{b_1+N}(I)).
    \end{aligned}
    $$
    For the given triple, prove that the trace parametrization is surjective onto the cyclic tensor space exactly when the following linear system has a rational solution in the unknowns $c_{\eta,\beta}$ shown below.
    $$
    \sum_{\eta\in E}\sum_{\beta\in A_{b_2}(V)}
           c_{\eta,\beta}y^\beta G_\eta(y)=1
           \qquad\text{for every }y\in A_{b_2+2}(V).
    $$
    This specifies every matrix entry and right-hand side using only the three input parameters. Testing consistency over the rationals classifies every triple and determines the least bond dimension by testing successive positive values.

## Source or original work

    Adam Czapliński, Mateusz Michałek and Tim Seynnaeve. Uniform matrix product states from an algebraic geometer’s point of view. First arXiv version, 2019. Section Three, subsection Two, opening paragraph on page ten.

## Definitions and assumptions

    The bond dimension $D$, physical dimension $d$, and number of sites $N$ are all positive. A complex tensor is given by its coordinate function $T:W\to\mathbb C$ in the standard tensor-product basis. It is cyclically symmetric when $T_{\rho w}=T_w$ for every word $w$. A trace realization uses a single tuple of $d$ arbitrary complex $D\times D$ matrices for all sites. For every cyclically symmetric $T$, surjectivity requires a tuple satisfying $\operatorname{tr}(M_{w_1}\cdots M_{w_N})=T_w$ simultaneously for every $w$.

## Source attribution

Authors: Adam Czapliński, Mateusz Michałek, Tim Seynnaeve

Location: Section Three, subsection Two, opening paragraph on page ten

Czapliński, Michałek and Seynnaeve posed the parameter question and proved a sufficient large bond dimension bound. The finite rational consistency criterion is the formulation of the present target, based on classical effective polynomial ideal membership degree bounds due to Grete Hermann.

Previous manuscript commit: `c116c7d7a685dd4c709b7f770141d04339797abf`

## 中文题面

对哪些正整数 $D,d,N$，复数上的迹参数化填满循环对称张量空间？等价地，对每个物理维数和长度，确定最小正键维数。论文中的补零论证给出了关于键维数的单调性，大键维数推论保证该阈值有限。

形式目标用下面的有限有理线性系统统一刻画所有参数。设 $W=\{0,\ldots,d-1\}^{N}$ 为指标字集合，$\rho$ 表示循环移位一位，$I=\{0,\ldots,d-1\}\times\{0,\ldots,D-1\}^{2}$ 为矩阵族的条目指标。对一组由 $I$ 索引的条目 $x$，记 $P_w(x)=\operatorname{tr}(M_{w_1}\cdots M_{w_N})$，其中各矩阵 $M_u$ 的条目取自 $x$。

对任意有限指标集 $J$，置 $A_k(J)=\{0,\ldots,k\}^{J}$，并记 $z^a=\prod_{j\in J}z_j^{a_j}$。以 $\sqcup$ 表示不交并，作如下定义。
$$
\begin{aligned}
B(m,s,e)&=\bigl(2(s+1)(e+1)\bigr)^{2^{m+2}},\\
b_1&=B(dD^2,d^N,N),\\
V&=W\sqcup\bigl(W\times A_{b_1}(I)\bigr),\\
E&=W\sqcup A_{b_1+N}(I),\\
b_2&=B(|V|,|E|,2).
\end{aligned}
$$
用 $V$ 的两部分分别索引变量 $T_w$ 和 $U_{w,a}$，并写 $y=(T,U)$。多项式 $G_\eta$ 由 $E$ 的两部分索引，定义如下。
$$
\begin{aligned}
G_w(y)&=T_{\rho w}-T_w &&(w\in W),\\
G_x(y)&=\sum_{w\in W}\sum_{a\in A_{b_1}(I)}
 U_{w,a}x^a\bigl(P_w(x)-T_w\bigr)-1 &&(x\in A_{b_1+N}(I)).
\end{aligned}
$$
证明对每组参数，迹参数化满射到循环张量空间，当且仅当下面以 $c_{\eta,\beta}$ 为未知量的线性系统有有理解。
$$
\sum_{\eta\in E}\sum_{\beta\in A_{b_2}(V)}
       c_{\eta,\beta}y^\beta G_\eta(y)=1
       \qquad\text{对每个 }y\in A_{b_2+2}(V).
$$
系统系数和右端完全由三个输入参数确定。判定有理线性系统是否相容即可分类所有三元组，依次测试正键维数即可确定最小值。
