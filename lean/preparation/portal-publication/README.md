# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meer–Weeks two-point extremal bounds for higher standardized moments

## Original statement

    For each integer $n\ge4$, fix the mean $m$, positive variance $\sigma^2$, and an almost-sure support interval $[L,U]$ for a real probability law. Write $D_n=\mathbb E[(X-m)^n]/\sigma^n$. In which orders can a two-point law with these same data attain the minimum or maximum of $D_n$ over all the admissible laws?
    
    With $Y=(X-m)/\sigma$, put $a=(m-L)/\sigma$ and $b=(U-m)/\sigma$. Every admissible two-point law for $Y$ has atoms $-d$ and $1/d$ with masses $1/(1+d^2)$ and $d^2/(1+d^2)$, where $1/b\le d\le a$. Its standardized moment is the value of Eq. (43) at $z=1/d$,
    $$
    B_n(d)=\frac{(-d)^n+d^2(1/d)^n}{1+d^2}.
    $$
    The paper asks whether the extrema from the two-point family extend to arbitrary laws. This problem formulates that question as a classification by order and by direction. The claim to verify is that, for every $n\ge4$, some such $B_n(d)$ attains the minimum for every feasible choice of $a,b$. Some such $B_n(d)$ attains the maximum for every feasible choice of $a,b$ exactly when $n$ is odd.

## Source or original work

    David J. Meer and Eric R. Weeks, Bounded distributions place limits on skewness and larger moments, arXiv:2308.05006v2 (15 January 2024), §3.3, Eq. (43), and §4. PLOS ONE 19(2), e0297862 (2024), DOI 10.1371/journal.pone.0297862.

## Definitions and assumptions

    Use Borel probability laws on $\mathbb R$ with $L\le X\le U$ almost surely, $L<m<U$, and $\sigma>0$. In the normalized coordinates used in Lean, the mean is zero, the variance is one, $a,b>0$, and feasibility is $ab\ge1$. The support is contained almost surely in $[-a,b]$. The interval is bounded and all absolute moments are finite.
