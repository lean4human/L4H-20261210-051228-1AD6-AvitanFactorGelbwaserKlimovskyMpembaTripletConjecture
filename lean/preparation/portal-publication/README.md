# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Avitan–Factor–Gelbwaser-Klimovsky conjecture on Markovian Mpemba triplets at positive bath temperature

## Original statement

    Consider an $N$-level system, $N\ge 3$, with energies $E_1<\cdots<E_N$, finite bath inverse temperature $\beta_b>0$, and positive transition rates $a_{ij}$ for $i\ne j$ satisfying detailed balance
    $$a_{ij}=a_{ji}e^{-\beta_b(E_i-E_j)}.$$
    The population generator has entries $M_{ij}=a_{ij}$ for $i\ne j$ and $M_{jj}=-\sum_{i\ne j}a_{ij}$.
    
    For each ordered triplet $i<j<k$, retain the rates from the full system. Put $x=e^{-\beta_b(E_j-E_i)}$, $y=e^{-\beta_b(E_k-E_j)}$, and $\kappa=(a_{ik}+a_{jk})/[a_{ij}(1+x)]$. The three-level condition (3) holds for that triplet if at least one of the following two conjunctions holds:
    $$\begin{aligned}
    &\kappa\ge1,\quad a_{ik}(1+xy/2)-a_{jk}(1+y/2)>a_{ij}(1-x),\\
    &\kappa\le1,\quad a_{ik}x>a_{jk}.
    \end{aligned}$$
    
    Let $\lambda<0$ be the largest nonzero eigenvalue of $M$ and let $\ell\ne0$ span its left eigenspace, so $\ell^T M=\lambda\ell^T$. For $\beta>0$ define $\Pi_i(\beta)=e^{-\beta E_i}/\sum_j e^{-\beta E_j}$ and $b(\beta)=\ell^T\Pi(\beta)$. The Markovian Mpemba effect in this slow-mode formulation occurs if there exist $\beta_1,\beta_2$ on the same side of $\beta_b$ with
    $$0<\beta_1<\beta_2<\beta_b\quad\text{or}\quad\beta_b<\beta_2<\beta_1,$$
    and $|b(\beta_1)|<|b(\beta_2)|$. Thus the state farther from the bath temperature has the smaller slow-mode amplitude.
    
    Is it true that, for every such system and slow mode, if every triplet violates condition (3), then the system exhibits no Markovian Mpemba effect in this sense?

## Source or original work

    Ido Avitan, Roee Factor and David Gelbwaser-Klimovsky, Necessary conditions for the Markovian Mpemba effect, arXiv:2603.04567v1 (4 March 2026). p. 4, “Numerics for non-zero temperature baths”, paragraph beginning “Inspired by the theorem above”, conjecture beginning “Based on this numerical result and our zero-temperature theorem”. Definitions in pp. 2–3, Eqs. (1)–(3), and the unmodified-rate triplet protocol (p. 3).

## Definitions and assumptions

    The target uses finite positive bath inverse temperature, strictly ordered energies, strictly positive off-diagonal rates, detailed balance, and a one-dimensional left eigenspace for the slowest nonzero eigenvalue. Triplets use the original rates of the full generator.
