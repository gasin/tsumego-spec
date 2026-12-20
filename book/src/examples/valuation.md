# Resource calculations

## Mean and first-order correction

Each event has value +1 or −1. Let Sᵢ be the cumulative balance through event i, Aᵢ the sum of those balances and Bᵢ the sum of the A terms.

For a finite trace, n is its length. For an eventually periodic trace, m is the prefix length, ℓ is the period length and n = m + ℓ.

<div class="math-display">
\[
A_n=\sum_{i=1}^n S_i,\qquad B_n=\sum_{i=1}^n A_i
\]
</div>

<div class="math-display">
\[
\text{Finite:}\quad \mu=S_n,\quad \beta=A_n-nS_n
\]
</div>

<div class="math-display">
\[
\text{Periodic:}\quad \mu=\frac{A_n-A_m}{\ell},\quad \beta=\frac{B_n-B_m}{\ell}-\mu\left(m+\frac{\ell+1}{2}\right)
\]
</div>

The balance at the end of one period equals the balance at the start because the period has sum zero. See the [closed forms](../spec/formal-model.md#closed-forms).

## Results

The symbol ∅ denotes the empty sequence.

| ID | Prefix | Period | μ | β |
|---|---|---|---:|---:|
| VAL-001 | `∅` | `+-` | 1/2 | 1/4 |
| VAL-002 | `∅` | `-+` | −1/2 | −1/4 |
| VAL-003 | `++--` | `finite` | 0 | 4 |
| VAL-004 | `+-+-` | `finite` | 0 | 2 |
| VAL-005 | `-+` | `+-` | 1/2 | −7/4 |
| VAL-006 | `∅` | `+--+` | 0 | 1/2 |
| VAL-007 | `∅` | `-++-` | 0 | −1/2 |
| VAL-008 | `+--+` | `finite` | 0 | 0 |
| VAL-009 | `-++-` | `finite` | 0 | 0 |
| VAL-010 | `+` | `-+` | 1/2 | 1/4 |
| VAL-011 | `∅` | `+--+-++-` | 0 | 0 |
| VAL-012 | `∅` | `-++-+--+` | 0 | 0 |

VAL-001 and VAL-010 represent the same infinite trace. VAL-008 and VAL-009 are distinct finite traces with equal values.
