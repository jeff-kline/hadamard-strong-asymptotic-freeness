# Strong asymptotic freeness with less randomness

Jeffery Kline

**Status: version 1.0.0 admitted 2026-12-18.** Tag [`v1.0.0`](https://github.com/jeff-kline/hadamard-strong-asymptotic-freeness/releases/tag/v1.0.0), version DOI [10.5281/zenodo.25382985](https://doi.org/10.5281/zenodo.25382985), all versions [10.5281/zenodo.25382984](https://doi.org/10.5281/zenodo.25382984). The archive has been verified. The proofs passed process-separated AI reviews; admission is a release decision, not peer review, and independent expert review is pending. [Read the paper (PDF)](paper/main.pdf) · [Release record](ADMISSION.md) · Also on [Hexagon](https://hexagonmath.org/abs/2612.03894).

The eigenvalues of two Hermitian matrices do not determine the eigenvalues of their sum. The relative orientation of their eigenvectors matters. When that orientation is uniformly random, Voiculescu showed that free probability predicts the limiting eigenvalue distribution of the sum, and of every self-adjoint polynomial in the two matrices. Collins and Male showed that, under suitable assumptions on the inputs, no eigenvalue stays a positive distance from the predicted spectrum.

Anderson and Farrell showed that the same limiting distributions arise with far less randomness. A fixed complex Hadamard matrix and a random signed permutation suffice, requiring about $n\log_2 n$ random bits. But convergence of distributions can miss even a persistent exceptional eigenvalue. They asked for a Hadamard analogue of Collins and Male's theorem.

We prove such an analogue. For strongly convergent deterministic inputs, the resulting matrices converge almost surely to free families in normalized trace and in the operator norm of every fixed noncommutative polynomial. Each input may be a finite tuple of noncommuting matrices. Additional tuples require only additional random diagonal signs. The Hadamard matrix may be replaced by any unitary whose entries have absolute value at most $n^{-1/2+o(1)}$. Without the random signs, the conclusion fails for the discrete Fourier matrix. Lean 4 checks finite steps of the proofs, including the counterexample's norm-one event and a lower bound on its probability; the main argument is proved on paper.

## What is new

Before this paper, Collins and Male proved strong asymptotic freeness for deterministic matrices conjugated by independent Haar unitaries, which also controls operator norms. Anderson and Farrell proved asymptotic freeness in expected normalized trace when the Haar unitaries are replaced by a fixed complex Hadamard matrix with random signs and a random permutation, and asked for a Hadamard analogue of Collins and Male's theorem. The table summarizes what changes; the results and credits are detailed below it.

| Question | Before this paper | This paper |
|---|---|---|
| Limiting eigenvalue distributions with a fixed Hadamard matrix, random signs and a random permutation | Known in expected normalized trace (Anderson and Farrell, Corollary 3.2 with Proposition 2.6) | Included in Theorem 1, almost surely; the trace-level result is not claimed as new |
| Operator norms of fixed polynomials, so no persistent outlying eigenvalue | Known for Haar unitaries and strongly convergent inputs (Collins and Male); posed for the Hadamard family (Anderson and Farrell, §8) | Proved for the Hadamard family, with the same randomness (Theorem 1, Corollary 2) |
| Several tuples of noncommuting matrices | Trace level, without joint convergence of the tuples (Anderson and Farrell, Corollary 3.2 with Proposition 2.6) | Strong convergence, also without joint convergence (Theorem 1) |
| Diagonal matrices of samples of a dependent pair, even $X=Y$, with no further randomness | Trace level (Anderson and Farrell, Corollary 3.7); norms deducible for independent two-point inputs (Jiang; Jiang and Xu) | Strong convergence (Corollary 3) |
| Unitaries other than exact Hadamard matrices | Trace level for entries of size $O(n^{-1/2})$, noted by Anderson and Farrell (Remark 3.10.1) | Strong convergence for entries at most $n^{-1/2+o(1)}$ (Theorem 1) |
| Dropping the random signs | Not needed for the diagonal model (Anderson and Farrell, Corollary 3.7); general inputs not addressed in the sources searched | Norm convergence fails for general deterministic inputs: a Fourier counterexample (Proposition 4) |

In short, for strongly convergent inputs, conjugation by a fixed unitary with entries of size at most $n^{-1/2+o(1)}$, such as a normalized Hadamard matrix, combined with a random signed permutation (about $n\log_2 n$ random bits), gives the same limiting distributions as conjugation by Haar unitaries, and almost surely no eigenvalue of a fixed self-adjoint polynomial stays away from the predicted spectrum. The conclusion concerns the conjugated matrices; the conjugators themselves do not behave as independent Haar unitaries (Remark 5).

The paper contributes the following.

- **Strong asymptotic freeness for the Anderson–Farrell family (principal result, Theorem 1).**
  - Setting: let $U_n$ be any deterministic unitary whose entries have absolute value at most $n^{-1/2+o(1)}$. Let $W_n$ be a uniform random signed permutation matrix and $D_{1,n},\dots,D_{b,n}$ independent random diagonal sign matrices.
  - Assign to each conjugator $W_n$, $U_nW_n$ and $D_{i,n}U_nW_n$ a finite tuple of deterministic matrices that converges strongly to a limit with a faithful trace. Within a tuple the matrices need not commute, and the tuples need not converge jointly.
  - Conclusion: almost surely the conjugated tuples converge strongly to free families, also for polynomials with fixed matrix coefficients.
- **Sums without outliers (Corollary 2).** Let $A_n$ and $B_n$ be Hermitian, each with a compactly supported limiting spectral distribution and every eigenvalue within $o(1)$ of its support. Then $A_n$ and $V_nB_nV_n^*$, with $V_n=W_n^*U_nW_n$, converge strongly to a free pair. In particular, no eigenvalue of a self-adjoint polynomial in them, such as their sum, stays away from the limiting spectrum.
- **The diagonal model (Corollary 3).** For $U_n$ as in Theorem 1, let each row consist of $n$ independent copies of a bounded pair $(X,Y)$ of real random variables, which may be dependent and even equal; rows of different sizes may be coupled arbitrarily. Then almost surely the diagonal matrix of the $X$ coordinates and $U_n$ times the diagonal matrix of the $Y$ coordinates times $U_n^*$ converge strongly to free variables. This is the strong form of Anderson and Farrell's Corollary 3.7. The same holds for deterministic lists under one common random permutation, provided no entry stays away from the limiting support.
- **The signs are needed (Proposition 4).** Take $n\ge4$, the discrete Fourier matrix and a uniform permutation without signs. Let $A_n$ project onto the first $\lfloor n/4\rfloor$ coordinates and let $B_n$ be a projection of the same rank whose range contains the constant vector. Then the norm of the compression equals 1 with probability at least $\lfloor n/4\rfloor/n$, which tends to $1/4$, while the free limit is $3/4$.
- **The conjugators do not behave like Haar unitaries (Remark 5).** The conclusion concerns the conjugated matrices. The conjugators themselves do not behave as independent Haar unitaries: for $i\ge1$ they satisfy $(V_iV_0^*)^2=I$.
- **Two reusable tools.**
  - A norm bound for word sums (Proposition 5.1): the operator norm of a combination of reduced words of length $l$ in these matrices is at most a polynomial in $l$ times the Hilbert norm of the coefficients, for all large $n$ (depending on $l$). The constant depends only on bounds for the letters. For each coefficient tensor fixed in advance, the bound fails only with summably small probability.
  - Approximate inverses from finite alphabets (Section 6): for each spectral parameter outside the norm of a polynomial in free variables, one fixed finite set of marginal elements spans every letter of the inverse at all word lengths.

The following are not new.
- For normalized Hadamard matrices, convergence of expected normalized traces in Theorem 1 follows from Anderson and Farrell's Corollary 3.2 and Proposition 2.6, and the trace form of Corollary 3 is their Corollary 3.7; see also Vazquez-Becerra.
- The passage from a polynomial norm bound to norm convergence is the standard rapid decay argument, as in van Handel's survey.
- The graph estimates follow the graph-sum bounds of Mingo and Speicher and the marked-chain method of Jiang and Xu.
- For norm inequalities on reduced free products in the limit, see Ricard and Xu.
- For independent two-point inputs, the norm conclusion of Corollary 3 can be deduced from the projection results of Jiang and of Jiang–Xu.
- No priority is claimed for linearization or for the individual tools; the contributions are the combined signed-permutation count, the polynomial bound for sums of many colored words, and the inverse argument for arbitrary tuples.

These statements are bounded by the sources we searched. The [prior-work record](audit/P1-SEARCH-LOG.md) lists the searches.

## Earlier work

Voiculescu proved that deterministic matrices conjugated by independent Haar unitaries are asymptotically free in expectation. Collins and Male proved strong asymptotic freeness of Haar unitaries adjoined to strongly convergent deterministic matrices; their method uses the Haar measure, and Anderson and Farrell noted that it has "no obvious analogue" for Hadamard matrices. Anderson and Farrell introduced asymptotically liberating sequences, including the Hadamard family of their Corollary 3.2 and the diagonal model of their Corollary 3.7, and posed the strong convergence question in their §8. Vazquez-Becerra studied fluctuation moments for such ensembles. Kunisky studied products of projections and the edges of their spectra; Jiang proved the extreme singular values of random restrictions of flat unitary matrices, and Jiang and Xu proved spectral edges of sampled projections with a graph-counting method that this paper adapts. Mingo and Speicher gave sharp bounds for sums associated with graphs of matrices. Ricard and Xu proved Khintchine-type inequalities for reduced free products. van Handel's survey of strong convergence describes the rapid decay argument used at the end of the proof. [Voiculescu (1991)](https://doi.org/10.1007/BF01245072) · [Collins and Male (2014)](https://arxiv.org/abs/1105.4345) · [Anderson and Farrell (2014)](https://arxiv.org/abs/1302.5688) · [Vazquez-Becerra (2020)](https://arxiv.org/abs/2006.08902) · [Kunisky (2023)](https://arxiv.org/abs/2301.09543) · [Jiang (2026)](https://github.com/LabmemJiang/farrell-fourier-minors/blob/617493b8375b821df531f6ca0f1efc6f31c418bc/main.tex#L58-L124) · [Jiang and Xu (2026)](https://github.com/LabmemJiang/sampled-frame-edges/blob/f3f64cd78e1f41d63525010066ccd766641910ac/main.tex#L365-L520) · [Mingo and Speicher (2012)](https://arxiv.org/abs/0909.4277) · [Ricard and Xu (2006)](https://arxiv.org/abs/math/0505302) · [van Handel (2025)](https://arxiv.org/abs/2507.00346)

## Paper and verification

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex).
- Section 1 states the results and credits earlier work, and Section 2 sets up reduced free products.
- Sections 3 and 4 bound expected traces: the closed-walk estimate, then the signed-permutation graph estimate.
- Section 5 proves the norm bound for word sums, and Section 6 builds approximate inverses.
- Section 7 proves Theorem 1 and Corollary 2.
- Section 8 treats the diagonal model, and Section 9 the counterexample without signs.

| Result | Proof in the paper | Formalized in Lean 4 |
|---|---|---|
| Theorem 1 | yes | no |
| Corollaries 2 and 3 | yes | no |
| Proposition 4 | yes | yes, except the limit 1/4 of the probability bound, the free-limit norm 3/4 and the failure of norm convergence |
| Remark 5 | yes | no |
| Lemmas 2.1, 3.1 and 4.2 | yes | partial: steps of the proofs (see below) |
| Lemma 4.1 | yes | no |
| Proposition 4.3 | yes | partial: two averaging identities behind equation (2) (see below) |
| Lemmas 7.1 and 7.2 | yes | no |
| Propositions 5.1 and 5.2 (norm bound for word sums) | yes | no |
| Propositions 6.1 and 6.2 (approximate inverses from finite alphabets) | yes | no |

Lean checks finite steps of the proofs: the counterexample event of Proposition 4 and a lower bound on its probability at each size $n$, norm inequalities and kernel bounds inside the proofs of Lemmas 2.1, 3.1 and 4.2, and two averaging identities behind equation (2) of Section 4. Formalizing the rest (free products, strong convergence, the matching, expansion and norm estimates of Sections 3 to 6, the probabilistic tail bound and every passage to a limit in $n$) would take a much larger formalization, which was outside the budget for this release.

The paper's proofs were checked by process-separated AI audits; independent human expert review is pending.

The directory [`lean/`](lean/) holds a Lean 4 formalization. The 42 declarations listed in `lean/StrongFreenessAudit.lean` depend only on Lean's standard axioms. Run `make lean` (needs `elan`; downloads the Mathlib cache), or see the CI run named in [VERIFICATION.md](VERIFICATION.md).
- **Proposition 4 (counterexample without signs).** For every $n\ge4$, every $B_n$ fixing the constant vector, and every permutation with $1\in\sigma(\{1,\dots,\lfloor n/4\rfloor\})$, the compression fixes $e_1$ and so has norm at least one (`fourier_counterexample`, [`Theorems.lean`](lean/StrongFreeness/Theorems.lean)). This holds with probability at least $\lfloor n/4\rfloor/n$ over a uniform permutation (`fourier_counterexample_probability`, `fourier_counterexample_probability_real`). When $B_n$ is an orthogonal projection, of any rank, the norm equals one on that event (`fourier_counterexample_norm_eq_one`, `fourier_counterexample_probability_eq_one`). The arithmetic $3/8+3/8=3/4$ behind the free-limit value is checked (`three_quarters`), but the limit $1/4$ of the probability bound, the free limit itself, the strong convergence of $A_n$ and $B_n$, and the failure of norm convergence are not.
- **Steps inside the proof of Lemma 2.1 (not the lemma).** The norm inequalities for one merge and for two arrays (`merge_step` in [`Theorems.lean`](lean/StrongFreeness/Theorems.lean); `frobNorm_mul_transpose_mul_le`, `kronecker_opNorm_le`, `bilinear_le` in [`Statements.lean`](lean/StrongFreeness/Statements.lean)). The flattening of arrays, the sesquilinear case and the induction over a general network are not checked.
- **Steps inside the proofs of Lemmas 3.1 and 4.2 (not the lemmas).** The row, column and entry bounds for chain kernels and their products (`kernel_unitary_pair`, `chain_product`), and the $\sqrt n$ saving (`sqrt_saving`). The proof of Lemma 4.2 reuses these steps for the transition sum. The matching argument and the bookkeeping of the lemmas are not checked.
- **Steps inside the derivation of equation (2) in Section 4.1.** The permutation average and the sign average, in generic form for arbitrary functions of the labels (`signed_perm_factorization`, `sign_avg_of_even`). Their combination, their instantiation to the trace expansion and the rest of Section 4 are not checked.
- **Not formalized.** Theorem 1, Corollaries 2 and 3, Remark 5, the results of Sections 5 to 8, and the matching and expansion arguments of Sections 3 and 4. These are proved or cited in the paper only. No result depends on a numerical computation. The diagonal case also has a separate, shorter proof in the frozen notes ([`audit/inputs/diagonal/`](audit/inputs/diagonal/)).

Jeffery Kline directed the work and used AI in deriving, checking and writing it.

## Citation

Jeffery Kline, *Strong asymptotic freeness with less randomness*, version 1.0.0, [doi:10.5281/zenodo.25382985](https://doi.org/10.5281/zenodo.25382985). All versions: [doi:10.5281/zenodo.25382984](https://doi.org/10.5281/zenodo.25382984). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

The paper is also deposited on Hexagon as [hexagon:2612.03894](https://hexagonmath.org/abs/2612.03894) under CC BY 4.0. Hexagon does not assign DOIs, so please cite the version DOI.

The paper and code are available under GPL-3.0-only. The paper itself (`paper/main.tex` and `paper/main.pdf`) is also available under CC BY 4.0. [License](LICENSE) · [Citation metadata](CITATION.cff) · [Corrections and versions](CORRECTIONS.md)
