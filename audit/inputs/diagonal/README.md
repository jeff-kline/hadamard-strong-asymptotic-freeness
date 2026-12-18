# Strong asymptotic freeness for random diagonals in two flat bases

**Private candidate, 17 December 2026.** Take any bounded pair of real variables, even two identical copies of one variable. Sample independent copies of the pair along the diagonal of two matrices. Conjugate the second matrix by any fixed normalized complex Hadamard matrix. Almost surely every fixed noncommutative polynomial in the resulting matrices approaches its free limit in both normalized trace and operator norm.

This is a proposed strong convergence theorem for the full diagonal model of [Anderson and Farrell, Corollary 3.7](https://arxiv.org/pdf/1302.5688#page=8), one of the two settings they name in [§8](https://arxiv.org/pdf/1302.5688#page=25). Norms detect even one exceptional eigenvalue of a self-adjoint polynomial. Such an eigenvalue can be invisible to every fixed normalized moment.

## Read the proof

1. [The theorem](theorem.md) includes arbitrary within-pair dependence, almost sure convergence, fixed matrix coefficients, complex unitaries with maximum entry $n^{-1/2+o(1)}$, and deterministic lists under one common random permutation with marginal support control.
2. [The alternating sum estimate](norm.md) is the main step. The number of different words of length $l$ can grow exponentially. Bounding the norm term by term would lose an exponential factor. We keep one coefficient tensor for each factor in a high trace moment and bound contractions between different tensors together. The cost per factor is polynomial in $l$, so it disappears on taking high powers.
3. [The closed walk estimate](core.md) adapts the method of [Jiang and Xu, §5](https://github.com/LabmemJiang/sampled-frame-edges/blob/f3f64cd78e1f41d63525010066ccd766641910ac/main.tex#L365-L520). The marks used to encode the walks also limit the number of tensors that can incur costly internal contractions.
4. [Several diagonal inputs](family.md) applies the theorem to the signed-permutation family of Corollary 3.2 under stated diagonal and support hypotheses. It gives an example with several free signs generated from a single shared diagonal and independent sign conjugations.
5. [Review ledger](audit/ledger.md) and [priority comparison](audit/priority.md). Verification is preliminary. Independent human review and a broader priority check remain open.

The result has a separate proof from the convex and algorithmic recovery conjectures. The branching estimates T1 and T2 are unnecessary here. This argument supplies no validation of those estimates. The general signed-permutation question with arbitrary deterministic input matrices remains outside the claim.
