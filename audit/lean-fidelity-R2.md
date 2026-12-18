# Lean statement-fidelity audit, round 2 (Proposition 4 corollaries)

Copied from the review workspace, with a note on round 4 added at the end.

---


Saved by the coordinator from a read-only Sonnet subagent's final message (statements only, commit 7d4cd4a).

| name | verdict | note |
|---|---|---|
| fourier_counterexample_norm_eq_one | EQUAL (slightly more general) | norm exactly 1 on the event (some k < floor(n/4) with sigma k = 0) for any orthogonal projection B with B1=1; rank hypothesis dropped; witness at n=4 |
| fourier_counterexample_probability | DIFFERENT (counting form; event is norm >= 1) | >= floor(n/4)(n-1)! permutations give norm >= 1, any B with B1=1 |
| fourier_counterexample_probability_real | EQUAL up to ">= 1" vs "= 1" | floor(n/4)/n <= card/n! |

Conventions checked: 0-based dft = paper's 1-based U_n shifted; Lean coordinate 0 = paper e_1; quarterProj = first floor(n/4) coordinates; permW sigma e_k = e_{sigma k} (docstring; Prop4.lean proves (permW)^T permW = 1 and ^H = ^T); opNorm is the L2 operator norm.

Not formalized: free-limit norm 3/4 (only the arithmetic identity three_quarters), rank m condition, failure of norm convergence, "tends to 1/4". No single theorem states "norm exactly 1 with probability >= floor(n/4)/n for projection B"; a reader must combine theorems 1 and 3.

README sentences proposed by the auditor:
1. For every n>=4, every orthogonal projection B with B1=1 (any rank), and every permutation sigma that maps some index below floor(n/4) to index 0, the compression (WAW*)(UWBW*U*)(WAW*) has operator norm exactly 1.
2. For n>=4 and any matrix B with B1=1, at least floor(n/4)(n-1)! of the n! permutations give a compression of operator norm at least 1.
3. For n>=4 and any B with B1=1, the fraction of permutations giving norm at least 1 is at least floor(n/4)/n.

## Round 4 (coordinator)

`fourier_counterexample_probability_eq_one` combines the first and third theorems above: for $n\ge4$ and an orthogonal projection $B$ (Hermitian, idempotent) with $B\mathbf 1=\mathbf 1$, the fraction of permutations for which the compression has norm exactly 1 is at least $\lfloor n/4\rfloor/n$. Its statement was written by the coordinator and checked unchanged in the build (see `lean/rounds/round-04-review.md`). It is the probability sentence of Proposition 4 without the rank condition, which the norm statement does not use. This check was not repeated by a cold auditor; the prose check (`audit/lean-prose-check.md`) covers the sentences describing it.
