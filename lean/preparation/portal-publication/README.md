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
