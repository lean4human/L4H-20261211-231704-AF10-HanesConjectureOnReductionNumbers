# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanes’s conjecture on reduction numbers under flat local extensions

## Original statement

    Hanes conjectured that for every flat local extension $(R,\mathfrak m)\subseteq(S,\mathfrak n)$ of commutative Noetherian Cohen–Macaulay local rings with infinite residue fields,
    $$
    r(\mathfrak m) \le r(\mathfrak n).
    $$
    Here $r(J)$ is the absolute reduction number of the ideal $J$ in its ambient ring.

## Source or original work

    Cleto B. Miranda-Neto, Douglas S. Queiroz, and Rafael H. Trajano, Dao Numbers of Reductions, Blowup Algebras, and a Conjecture of Hanes, arXiv:2612.03737v1, 2 December 2026. DOI 10.48550/arXiv.2612.03737. Conjecture Five dot One in Section Five, printed page twenty-three. The authors attribute the conjecture to D. Hanes, citing page fourteen of the paper by N. KC and J. Pollitz. The reduction numbers are defined in Definition Two dot Four on printed page five.

## Definitions and assumptions

    The extension is given by an injective unital ring homomorphism $f\colon R\to S$ with $f^{-1}(\mathfrak n)=\mathfrak m$, and $S$ is flat as an $R$-module via $f$. Both $R/\mathfrak m$ and $S/\mathfrak n$ are infinite fields.
    
    For an ideal $J$, a reduction is an ideal $I\subseteq J$ such that $IJ^e=J^{e+1}$ for some integer $e\ge 1$. A minimal reduction is minimal among reductions of $J$ under inclusion. For a reduction $I$, define
    $$
    r_I(J)=\min\{s\in\mathbb Z_{\ge 0}: IJ^s=J^{s+1}\},
    \qquad
    r(J)=\min\{r_I(J): I\text{ is a minimal reduction of }J\}.
    $$
