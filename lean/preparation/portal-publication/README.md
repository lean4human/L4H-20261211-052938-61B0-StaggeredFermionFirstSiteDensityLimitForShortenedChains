# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    First-site density limit for the shortened open staggered fermion chain

## Original statement

    Let $n$ run over the positive integers. For the open staggered fermion chain of length $N=3n-1$ with staggering pattern two, let $\rho_n^{(1)}(y)$ be the probability that the first site is occupied in the zero-energy ground state in the $n$-particle sector, as defined below. For every fixed real $y$ with $t=|y|>0$ and $t\ne1$, prove that the sequence converges and that its limit is
    $$
    \lim_{n\to\infty}\rho_n^{(1)}(y)=
    \begin{cases}
    \displaystyle\frac{1+12t^2+24t^4-(1+8t^2)^{3/2}}{32t^2}, & 0<t<1,\\[6pt]
    \displaystyle\frac{1-4t^2+8t^4-8t(t^2-1)^{3/2}}{16t^2}, & t>1.
    \end{cases}
    $$
    The weak-coupling branch is the expression conjectured for length $3n$ in Equation Seven of the source. Here the conjecture asserts convergence to that explicit value for length $3n-1$.

## Source or original work

    Matteo Beccaria and Christian Hagendorf, A staggered fermion chain with supersymmetry on open intervals, Journal of Physics A: Mathematical and Theoretical 45 (2012), article 365201. Section Four, subsection Two, part Three, printed page eighteen, conjectures for the first-site density in the weak- and strong-coupling regimes. The weak-coupling expression is Equation Seven on printed page thirteen.

## Definitions and assumptions

    Use the orthonormal occupation basis of configurations $s=(s_1,\dots,s_N)$ with $s_j\in\{0,1\}$ and no two adjacent sites occupied. The exterior sites $0$ and $N+1$ are fixed empty. The dressed annihilation operator $d_j=P_{j-1}c_jP_{j+1}$ uses the empty-site projectors $P_j=1-c_j^\dagger c_j$ with $P_0=P_{N+1}=1$. On an occupied site in an admissible configuration, $d_j$ removes the particle with sign $(-1)^{\sum_{i<j}s_i}$. On an empty site it is zero. Set $\lambda_j=1$ when $3$ divides $j$ and $\lambda_j=y$ otherwise. Define
    $$
    Q=\sum_{j=1}^{N}\lambda_jd_j,\qquad H=QQ^\dagger+Q^\dagger Q .
    $$
    The dagger is the adjoint in the occupation basis. For each $n$ and the fixed $y$, take any nonzero state $\Psi_n(y)=\sum_s\psi_n(s)|s\rangle$ with $H\Psi_n(y)=0$ and coefficients supported on configurations with exactly $n$ particles. The source cites finite-chain existence and uniqueness up to scalar for nonzero couplings. Define
    $$
    \rho_n^{(1)}(y)=\frac{\langle\Psi_n(y),c_1^\dagger c_1\Psi_n(y)\rangle}{\|\Psi_n(y)\|^2}
    =\frac{\sum_{s:\,s_1=1}|\psi_n(s)|^2}{\sum_s|\psi_n(s)|^2}.
    $$
    The limit is required for every such choice of states. Multiplying each occupation vector by $(-1)^{\sum_{j:\,3\nmid j}s_j}$ conjugates the supercharge at $y$ to that at $-y$ and preserves occupation probabilities. Thus using $t=|y|$ expresses the same weak- and strong-coupling branches for either sign of $y$.
