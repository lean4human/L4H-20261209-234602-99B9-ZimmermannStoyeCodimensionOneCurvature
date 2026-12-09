# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zimmermann–Stoye Conjecture 1 on Euclidean sectional curvature of codimension-one Stiefel manifolds

## Original statement

    For every integer $n\ge 4$, let $p=n-1$. On the real Stiefel manifold $\operatorname{St}(n,p)=\{U\in\mathbb R^{n\times p}:U^\top U=I_p\}$ with the induced Euclidean metric, every orthonormal tangent pair $X,Y$ at any point satisfies
    $$
    -\tfrac12\le K_e^{\mathrm{St}}(X,Y)\le\tfrac12.
    $$
    Both bounds are sharp in each dimension $n$. There is an orthonormal tangent pair attaining $-\tfrac12$ and one attaining $\tfrac12$.

## Source or original work

    Ralf Zimmermann and Jakob Stoye, High curvature means low-rank: On the sectional curvature of Grassmann and Stiefel manifolds and the underlying matrix trace inequalities, arXiv:2403.01879v3 (19 April 2024), DOI 10.1137/24M1655755. §3.3, p. 17, Conjecture 1 immediately after Theorem 10(6).

## Definitions and assumptions

    The metric is induced by the Frobenius inner product $\langle X,Y\rangle_F=\operatorname{tr}(X^\top Y)$. Left multiplication by orthogonal matrices acts transitively by isometries, so one can compute at $U_0=\begin{bmatrix}I_p\\0\end{bmatrix}$. Write $X=\begin{bmatrix}A_1\\B_1\end{bmatrix}$ and $Y=\begin{bmatrix}A_2\\B_2\end{bmatrix}$ there, with $A_i\in\mathbb R^{p\times p}$, $A_i^\top=-A_i$, and $B_i\in\mathbb R^{1\times p}$. The orthonormality conditions are
    $$
    \|A_i\|_F^2+\|B_i\|_F^2=1\quad(i=1,2),\qquad
    \operatorname{tr}(A_1^\top A_2)+\operatorname{tr}(B_1^\top B_2)=0.
    $$
    
    With $[A_1,A_2]=A_1A_2-A_2A_1$ and $\|\cdot\|_F$ the Frobenius norm, the curvature of the plane spanned by $X,Y$ is given by equation (26).
    $$
    \begin{aligned}
    K_e^{\mathrm{St}}(X,Y)
    ={}&\|B_1 A_2-B_2 A_1\|_F^2
      +\tfrac12\|B_1 B_2^\top-B_2 B_1^\top\|_F^2 \\
     &-\tfrac12\|B_1^\top B_2-B_2^\top B_1\|_F^2 \\
     &+\tfrac14\|[A_1,A_2]-(B_2^\top B_1-B_1^\top B_2)\|_F^2 .
    \end{aligned}
    $$
    Because $B_1,B_2$ are row matrices, $B_1B_2^\top-B_2B_1^\top=0$.
