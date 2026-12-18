# Draft prose for the prose checkpoint (NOT YET APPROVED)

## Title

A Hadamard analogue of strong asymptotic freeness

Alternative: Strong asymptotic freeness under Hadamard conjugation and a random signed permutation

## Abstract (also the README introduction)

Collins and Male proved that deterministic matrices conjugated by independent Haar unitaries are strongly asymptotically free: the normalized trace and the operator norm of every fixed noncommutative polynomial in them converge to those of free variables. Anderson and Farrell showed that a single deterministic complex Hadamard matrix, combined with a random signed permutation and random diagonal signs, already produces asymptotic freeness in normalized trace, and they asked for a Hadamard analogue of the strong convergence theorem.

We prove such an analogue. Let $U_n$ be a complex Hadamard matrix of order $n$ divided by $\sqrt n$, let $W_n$ be a uniform random signed permutation matrix, and let $D_{1,n},\dots,D_{b,n}$ be independent random diagonal sign matrices. Assign to each of the conjugators $W_n$, $U_nW_n$ and $D_{i,n}U_nW_n$ a finite tuple of deterministic matrices that converges strongly. Then, almost surely, the conjugated tuples converge strongly to free families. No commutativity is required within a tuple, and the theorem holds for every unitary whose entries have absolute value at most $n^{-1/2+o(1)}$. For example, if $A_n$ and $B_n$ are Hermitian matrices with limiting spectral distributions and no eigenvalues outside the limiting supports, then almost surely every eigenvalue of $A_n+V_nB_nV_n^*$, where $V_n=W_n^*U_nW_n$, eventually lies within any fixed distance of the support of the free additive convolution. For diagonal inputs the theorem gives the strong form of Anderson and Farrell's result for diagonal matrices of independent copies of a bounded pair of real random variables, which may be dependent within each pair.

The random signs are needed: for the discrete Fourier matrix and a uniform permutation without signs, norm convergence fails already in probability. The conjugators themselves do not become free, so the theorem concerns the conjugated matrices. The proof bounds the operator norm of a combination of reduced words of length $l$ by a polynomial in $l$ times the Hilbert norm of the coefficients, uniformly in the dimension. It then builds approximate inverses from a fixed finite set of elements of each marginal algebra at every spectral parameter.

## What is new (README), draft bullets

- **The theorem (principal result).** Statement as in the abstract, with the hypotheses: $\max_{a,b}\lvert(U_n)_{ab}\rvert\le n^{-1/2+o(1)}$; one shared $W_n$; tuples converging strongly with faithful limiting traces; almost sure strong convergence of the conjugated family, including fixed matrix coefficients.
- **The diagonal case.** For i.i.d. bounded real pairs $(X_i,Y_i)$, possibly dependent, $\mathrm{diag}(X_i)$ and $U_n\mathrm{diag}(Y_i)U_n^*$ converge strongly to free variables; this is the strong form of Anderson and Farrell's Corollary 3.7. It has a separate, shorter proof, recorded in the repository.
- **A norm bound for reduced words.** The operator norm of a sum of reduced words of length $l$ with a unit coefficient tensor is at most a polynomial in $l$, uniformly in $n$, with summably small failure probability.
- **Approximate inverses from finite alphabets.** For each spectral parameter outside the norm of a polynomial, one fixed finite set of marginal elements spans every letter of an inverse at all reduced lengths.
- **Necessity of the signs** (counterexample with the discrete Fourier matrix) and **failure for the conjugators themselves** ($(V_iV_0^*)^2=I$).

Not new: the trace (moment) form of the theorem is Anderson and Farrell's; the final passage from polynomial norm bounds to norm convergence is the standard rapid decay argument; the graph method follows Jiang and Xu and Mingo and Speicher; the free product norm inequalities follow Ricard and Xu.
