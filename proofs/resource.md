# Resource valuation

*Proof sketch*

## Existence and closed forms

For a sequence of signed events, let S be its running sum, A the running
sum of S and B the running sum of A. All three start at zero. The mean μ
is the Cesàro limit of S, and β is the Cesàro limit of the cumulative
deviation $C(j)=A_j-j\\mu$.

For a finite sequence of length m, append zeros. From m onward the balance
is constant, so $\\mu=S_m$ and $\\beta=A_m-mS_m$.

For a prefix of length m and a balanced period of length $\\ell$, write
$n=m+\\ell$. The balance repeats after the prefix, so its mean is
$\\mu=(A_n-A_m)/\\ell$. The deviations from the mean sum to zero over a
period. Their running sum therefore repeats as well. Averaging it gives

$$
\\beta=\\frac1\\ell\\sum_{j=m+1}^{m+\\ell}(A_j-j\\mu)
=\\frac{B_n-B_m}{\\ell}-\\mu\\left(m+\\frac{\\ell+1}{2}\\right).
$$

## Independence of representation

Two prefix-period pairs that expand to the same stream have identical
balances at every index. Both limits agree, so the closed forms agree too.

## Adding a common prefix

Let w have length h, total balance $S_w$ and sum of balances $A_w$.
At time h + j the balance of wx is $S_w+S_x(j)$. The finite initial segment
contributes nothing to the limiting average, giving

$$\\mu(wx)=S_w+\\mu(x).$$

The cumulative deviation at that time equals the cumulative deviation of x
at j plus the contribution from the prefix. Averaging gives

$$\\beta(wx)=\\beta(x)+A_w-h(S_w+\\mu(x)).$$

The ordering by μ is preserved. When means tie, both corrections shift by
the same constant. Applied separately to passes and ko threats, this preserves
the lexicographic order of $(\\mu_p,\\mu_k,\\beta_p,\\beta_k)$. A solver still
needs the repetition history to decide which sequences to evaluate.

## Discounted valuation

For $0<\\gamma<1$, let $D_\\gamma=\\sum_{n\\ge1}\\gamma^{n-1}x_n$.
Absolute convergence permits summation by parts.

$$D_\\gamma=(1-\\gamma)\\sum_{n\\ge1}\\gamma^{n-1}S(n).$$

Split S into its mean and deviation, then sum by parts again.

$$D_\\gamma=\\mu+(1-\\gamma)^2\\sum_{n\\ge1}\\gamma^{n-1}C(n).$$

C is bounded and eventually periodic with period mean β. The generating
function of $C-\\beta$ stays bounded as $\\gamma$ approaches 1 because the
period numerator vanishes at 1, canceling the zero of $1-\\gamma^\\ell$.
It follows that

$$D_\\gamma=\\mu+(1-\\gamma)\\beta+O((1-\\gamma)^2).$$

The same argument applies to finite sequences padded with zeros.
