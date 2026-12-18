# Strong asymptotic freeness under Hadamard conjugation and a shared signed permutation

Private candidate theorem, 17 December 2026. This extends the [two-diagonal result](../README.md) to non-diagonal matrices and noncommuting input families. The proof uses the two-basis walk count, with a different expansion for the signed permutation. It does not assume the recovery theorems K1 or K2.

## Statement

Let $U_n$ be any deterministic complex unitary of order $n$ with
$$
 \max_{a,b}|(U_n)_{ab}|\le n^{-1/2+o(1)}.
$$
In particular one may take any complex Hadamard matrix divided by $\sqrt n$. Let $W_n$ be a uniform signed permutation matrix. Independently let $D_{1,n},\ldots,D_{b,n}$ have mutually independent uniform diagonal signs. Put $D_{0,n}=I$. The conjugators are
$$
 V_{*,n}=W_n,\qquad V_{i,n}=D_{i,n}U_nW_n\quad(0\le i\le b).
$$
Use the **same** $W_n$ for the whole family. There is no independence requirement across sizes.

**Theorem.** For each of these finitely many indices $i$ take a fixed finite tuple $T_{i,n}$ of deterministic complex matrices, converging strongly in star distribution to a tuple $t_i$ in a unital $C^*$-algebra with faithful tracial state. Strong convergence here means that normalized traces and operator norms of all star polynomials converge. No commutativity is required within a tuple, and no joint convergence across distinct tuples is required. Embed the limiting tuples as free families in their reduced tracial free product. Then almost surely
$$
 (V_{i,n}T_{i,n}V_{i,n}^*)_i\quad\longrightarrow\quad(t_i)_i
$$
strongly in star distribution, including fixed matrix-valued polynomial coefficients. Conjugation acts on every member of the indicated tuple. The assertion is for each preselected array of tuples.

**Two-matrix form.** If $A_n,B_n$ are deterministic Hermitian matrices, it suffices for each to have a compactly supported limiting spectral distribution with every eigenvalue at distance $o(1)$ from that support uniformly. The two matrices
$$
 A_n,\qquad (W_n^*U_nW_n) B_n (W_n^*U_nW_n)^*
$$
then converge strongly to a free pair. Indeed empirical convergence puts eigenvalues in every fixed neighbourhood of a point of the support eventually. Together with the no-outlier hypothesis this implies scalar polynomial norm convergence by continuity, giving marginal strong convergence. Conjugate the first two outputs of the theorem together by $W_n^*$. Thus, for example, no eigenvalue of their sum can remain a positive distance from the support of the limiting free additive convolution. Apply uniform polynomial approximation to a continuous function vanishing on that support and equal to one outside a chosen neighbourhood on a common compact interval.

## Proof map

First replace all input coordinates by their real and imaginary self-adjoint parts. Call one conjugator and its input tuple a color. All operator bounds below are uniform in size for fixed polynomials of the input matrices.

1. [The graph estimate](graph.md) expands a cyclically reduced trace. Signs force even degrees. The uniform permutation contributes **two** sums with distinct labels, one involving the deterministic inputs and one involving transitions between bases. After removing distinctness separately, the first graph is Eulerian. Collapse its connected components into the vertices of a walk in the second graph. The leading components each pair two matrix slots.
2. [The alternating sum estimate](words.md) bounds the operator norm of a prescribed unit combination of reduced words of length $l$ by a polynomial in $l$, with summably small failure probability. The main risk is exponential loss from summing over the different colors and the diagonal versus off-diagonal choices. Two successive Hilbert space contractions avoid it.
3. [The transfer argument](transfer.md) handles the general tuple case. Products within one tuple can produce increasingly many distinct matrices. For each spectral parameter outside the norm bound, the proof finds one fixed finite set of marginal elements spanning the letters of an inverse at all reduced lengths. The resulting approximate inverse excludes even a single outlier. Section 1 there removes the algebra-closure assumption of the intermediate word calculation.
4. Trace convergence and the final probability statement follow below.

## Trace convergence and completion of the proof

Let $F_1,\ldots,F_m$ be fixed marginal polynomial evaluations centered using their actual normalized traces at size $n$. Their norms are bounded. For any fixed cyclically alternating list of colors of length at least two, use §2 of [the word proof](words.md) to rewrite the product of conjugates as alternating slots and transitions. The expected unnormalized trace is $O_m(n^{o(1)})$ by [the graph estimate](graph.md). Indeed at this fixed length there are boundedly many partitions and decorations, the input pair factors are bounded, and the exponent of $n$ in §5 is nonpositive. A centered singleton has trace zero. A linearly alternating list whose first and last colors match reduces by cyclicity, splitting their product into scalar and centered terms. The centered term gives a cyclically alternating list and the scalar term leaves a shorter nonempty alternating list. Induction gives vanishing of the expected normalized trace. This argument also works for uniformly bounded deterministic centered matrices varying with $n$.

For each fixed monomial, changing one sign or transposing two permutation values changes each conjugator by a matrix of bounded rank and bounded norm. Telescoping therefore changes the normalized trace by $O(1/n)$. Expose the independent signs and then the permutation images in sequence. Two choices for an image can be coupled by transposing the two values in the remaining completion including that image. The Doob martingale thus has $O(n)$ increments bounded by $O(1/n)$. Apply Azuma to real and imaginary parts to obtain summable tails for each fixed positive tolerance. Centering and marginal moment convergence now give joint trace convergence to the free product trace.

For each fixed star polynomial $P$, [§3 of the transfer proof](transfer.md) gives the almost sure upper bound on its limsup norm. For the reverse bound use normalized traces of $(P^*P)^k$, taking first the limit in $n$ then the $2k$th root limit as $k$ tends to infinity. The free product trace is faithful. The same reasoning uses the normalized matrix trace for fixed amplifications. Intersect over all matrix dimensions and the countable polynomials with rational real and imaginary parts of coefficients. Uniform boundedness of the generators and polynomial continuity extend the conclusions to every fixed polynomial on that single event.

## Scope and limits

[Anderson and Farrell, §8](https://arxiv.org/pdf/1302.5688#page=25) ask for a Hadamard analogue of strong convergence, pointing to [Corollaries 3.2](https://arxiv.org/pdf/1302.5688#page=6) and [3.7](https://arxiv.org/pdf/1302.5688#page=8). The proposed theorem upgrades the conjugated-family conclusion of their Proposition 2.6 for the specific ensemble of Corollary 3.2. The earlier [diagonal theorem](../theorem.md) gives the strong version of Corollary 3.7 directly. It also follows here by conditioning on bounded i.i.d. pairs of diagonal lists, which have marginal strong limits almost surely. A common random permutation preserves their distribution. To allow any coupling across sizes, first take independent rows across sizes. For each polynomial and tolerance, convergence then forces summability of its failure probabilities by the second Borel–Cantelli lemma. The first lemma transfers this to any coupling.

[Collins and Male's Theorem 1.4](https://arxiv.org/pdf/1105.4345#page=3) concerns adjoining independent Haar unitaries themselves. The corresponding assertion for these conjugators would be false. For example $(V_i V_0^*)^2=I$ for $i\ge1$. The result here concerns what happens to the inputs after conjugation. It is not a theorem for every abstract asymptotically liberating ensemble.

**The signs matter.** For $n\ge4$, if $W_n$ were only a permutation, take $U_n$ equal to the normalized discrete Fourier matrix. Let $A_n$ project onto the first $\lfloor n/4\rfloor$ coordinates and $B_n$ be any projection of that rank containing the constant vector in its range. Then $U_nW_n B_n W_n^*U_n^*$ contains the first coordinate vector in its range, and $W_n A_n W_n^*$ does so with probability tending to $1/4$. The compression norm is then one, whereas the free limit is $3/4$ by the [two-projection law](https://arxiv.org/pdf/2301.09543#page=3). Already convergence in probability fails without signs for this example.

## Credit and status

The trace result for normalized Hadamards has prior foundations in [Anderson and Farrell, §§2–3](https://arxiv.org/pdf/1302.5688#page=4) and [Vazquez-Becerra, Lemma 6](https://arxiv.org/pdf/2006.08902#page=6). The graph argument uses [Mingo and Speicher's graph sum estimate](https://arxiv.org/pdf/0909.4277#page=6) and the [marked chain and matching method of Jiang and Xu](https://github.com/LabmemJiang/sampled-frame-edges/blob/f3f64cd78e1f41d63525010066ccd766641910ac/main.tex#L365-L520). For norm inequalities on the reduced free product see [Ricard and Xu](https://arxiv.org/abs/math/0505302). The finite-dimensional approximation here must control the matrices before taking that limit. The proposed contributions are the combined signed-permutation count, the polynomial bound for sums of many colored words, and the inverse argument for arbitrary tuples. No separate priority claim is made for linearization or the individual tools.

See the [review ledger](audit/ledger.md) and [source comparison](audit/priority.md). This is an internal proof candidate. The general formulation and inverse method need further priority review. No human review, formalization, or publication is claimed.
