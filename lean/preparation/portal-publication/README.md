# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rouleux’s affine-determinant conjecture for alternating polynomials

## Original statement

    Let $d,r\in\mathbb{N}$. Regard $x_0,\ldots,x_{r-1}\in\mathbb{C}^d$ as vector arguments of a complex polynomial $f$ in their $rd$ coordinates. Call $f$ alternating if permuting the vector arguments by $\sigma$ multiplies $f$ by $\operatorname{sgn}(\sigma)$. For $r=d+1$, define the affine determinant
    $$
    D_d(x_0,\ldots,x_d)=\det(x_1-x_0,\ldots,x_d-x_0).
    $$
    
    Prove the following polynomial formulation of Rouleux’s two clauses.
    
    1. In $d+1$ vector arguments, $D_d$ is alternating and has total degree at most $d$. Every alternating polynomial of total degree at most $d$ in those arguments is $cD_d$ for some $c\in\mathbb{C}$. For $d\ge 2$, $D_d$ is non-degenerate in Rouleux’s sense. For every fixed family $x_1,\ldots,x_d\in\mathbb{C}^d$, if $D_d(x_0,x_1,\ldots,x_d)=0$ for all $x_0\in\mathbb{C}^d$, the complex affine span of $x_1,\ldots,x_d$ has dimension at most $d-2$.
    2. For $r\ge d+2$, every alternating polynomial in $r$ vector arguments of total degree at most $d$ is zero.

## Source or original work

    M. Rouleux, Multimode entanglement for fermions, arXiv:1910.04790v1, 10 October 2019. PDF p. 5, §3, “Affine antisymmetric forms in higher dimensions or of lower degree,” Definition 3 and the two numbered clauses in the paragraph beginning “Let us say that ω is non-degenerate”.

## Definitions and assumptions

    The scalars are complex. Alternation acts by permuting whole vector arguments while keeping the coordinate positions fixed. Total degree is taken jointly in all scalar coordinates, with no multilinearity assumption. The bound of at most $d$ includes the source’s homogeneous degree-$d$ case. The non-degeneracy clause is for $d\ge 2$, where containment in a $(d-2)$-dimensional affine subspace is equivalent to the affine-span dimension bound.
