# Approved prose

Approved by the author on 2026-12-17 ("approved"). The author proposed the title and the first version of the abstract; the coordinator's revision, with credit and scope fixes, is the approved wording.

## Title

Strong asymptotic freeness with less randomness

## Abstract (verbatim; also the README introduction)

The eigenvalues of two matrices do not determine the eigenvalues of their sum; the relative orientation of their eigenvectors matters. When the orientation is uniformly random, Voiculescu showed that every polynomial in the two matrices has the eigenvalue distribution of the corresponding polynomial in free variables, and Collins and Male showed that, in addition, no eigenvalue strays outside the limiting spectrum.

We show that this behavior survives with far less randomness. A single fixed complex Hadamard matrix together with a random signed permutation, about $n\log_2 n$ random bits, suffices. Anderson and Farrell proved that this construction, and a family built from it with random diagonal signs, gives the free limiting distributions, and they asked for an analogue of Collins and Male's theorem, which must also control exceptional eigenvalues that the limiting distribution cannot detect. We prove such an analogue: for arbitrary strongly convergent tuples of deterministic matrices, the conjugated tuples converge almost surely to free families, in normalized trace and in the operator norm of every fixed noncommutative polynomial. The result holds for every unitary whose entries have absolute value at most $n^{-1/2+o(1)}$. Without the random signs the conclusion fails for the discrete Fourier matrix, and the conjugating matrices themselves do not become free; the theorem concerns the conjugated matrices.

## Revised abstract, approved by the author 2026-12-17 ("approved"); supersedes the abstract above

It follows outside feedback: four paragraphs, with spectral claims restricted to self-adjoint polynomials. The earlier approved wording is kept above for the record.

The eigenvalues of two Hermitian matrices do not determine the eigenvalues of their sum; the relative orientation of their eigenvectors matters. When that orientation is uniformly random, Voiculescu showed that free probability predicts the limiting spectrum of the sum, and of every self-adjoint polynomial in the two matrices, as the dimension grows. Collins and Male showed that, in addition, no eigenvalue strays outside the predicted spectrum.

We show that the same spectral predictions hold with far less randomness. A fixed complex Hadamard matrix and a random signed permutation suffice, about $n\log_2 n$ random bits.

Anderson and Farrell proved that this construction gives the predicted limiting distributions. Such convergence can miss a persistent exceptional eigenvalue, and they asked for a Hadamard analogue of Collins and Male's theorem.

We prove such an analogue. For strongly convergent deterministic inputs, the resulting matrices converge almost surely in normalized trace and in the operator norm of every fixed noncommutative polynomial. Each input may be a finite tuple of noncommuting matrices. More than two tuples are handled by adding random diagonal signs, as in Anderson and Farrell's construction. The Hadamard matrix may be replaced by any unitary whose entries have absolute value at most $n^{-1/2+o(1)}$. Without the random signs the conclusion fails for the discrete Fourier matrix. The proof bounds the norm of a sum of words of length $l$ by a polynomial in $l$, and builds inverses at every word length from one fixed finite set of elements of each matrix algebra.

## Final abstract, approved by the author 2026-12-17 ("approved"); supersedes both versions above

This version follows a second round of outside feedback. It puts the narrative in the order classical result, Anderson–Farrell construction, question, answer. It drops the method sentence. The coordinator made two edits: "asked for" in place of "asked whether ... holds", and "free families" in place of "free variables".

The eigenvalues of two Hermitian matrices do not determine the eigenvalues of their sum. The relative orientation of their eigenvectors matters. When that orientation is uniformly random, Voiculescu showed that free probability predicts the limiting eigenvalue distribution of the sum, and of every self-adjoint polynomial in the two matrices. Collins and Male showed that, under suitable assumptions on the inputs, no eigenvalue stays a positive distance from the predicted spectrum.

Anderson and Farrell showed that the same limiting distributions arise with far less randomness. A fixed complex Hadamard matrix and a random signed permutation suffice, requiring about $n\log_2 n$ random bits. But convergence of distributions can miss even a persistent exceptional eigenvalue. They asked for a Hadamard analogue of Collins and Male's theorem.

We prove such an analogue. For strongly convergent deterministic inputs, the resulting matrices converge almost surely to free families in normalized trace and in the operator norm of every fixed noncommutative polynomial. Each input may be a finite tuple of noncommuting matrices. Additional tuples require only additional random diagonal signs. The Hadamard matrix may be replaced by any unitary whose entries have absolute value at most $n^{-1/2+o(1)}$. Without the random signs, the conclusion fails for the discrete Fourier matrix.

## Lean sentence added to the abstract, approved by the author 2026-12-18 ("approved; c")

The author chose option (c) of three (no sentence; "Lean 4 checks the finite norm and averaging steps of the proof and of the counterexample."; the sentence below). It ends the abstract's last paragraph and the README introduction. The same message approved the README Lean text and the paper's section *Formal verification* as committed in d5fd008.

Lean 4 checks finite steps of the proofs, including the counterexample's norm-one event and its probability; the main argument is proved on paper.

Repaired the same day after a cold claims check of the sentence: "its probability" could be read as the exact value, while Lean proves (and the paper states) only the lower bound $\lfloor n/4\rfloor/n$. The author chose the repaired version ("the repaired version"). Final sentence:

Lean 4 checks finite steps of the proofs, including the counterexample's norm-one event and a lower bound on its probability; the main argument is proved on paper.

## Release text approved by the author 2026-12-18 ("yes, yes and yes")

Re-dating to 18 December 2026 (status line, title page, build date) was approved together with the two items below.

About line:

Proves strong asymptotic freeness when Haar unitaries are replaced by a fixed complex Hadamard (or flat) unitary and a random signed permutation, answering Anderson and Farrell's question; Lean 4 checks finite steps of the proofs.

GitHub release notes for v1.0.0: a bold link "Read the v1.0.0 preprint (PDF)" to `paper/main.pdf` at the tag, followed by the abstract verbatim (the README introduction), with no changes needed for GitHub math.
