# Strong asymptotic freeness for random diagonals in two flat bases

17 December 2026. Private candidate proof. This addresses the diagonal model in [Anderson and Farrell, Corollary 3.7 and §8](https://arxiv.org/pdf/1302.5688#page=8).

Let $U_n$ be deterministic complex unitaries of order $n$ such that
$$
 \max_{i,j}|(U_n)_{ij}|\le K_n/\sqrt n,\qquad 1\le K_n=n^{o(1)} .
$$
This includes every sequence of normalized complex Hadamard matrices. Use normalized traces $\tau_n$ and the usual operator norm.

**Theorem.** Let $(X_i,Y_i)$ be independent copies of any bounded real pair. The two coordinates may be arbitrarily dependent, including $X_i=Y_i$. Put
$$
 A_n=\operatorname{diag}(X_1,\ldots,X_n),\qquad
 B_n=U_n\operatorname{diag}(Y_1,\ldots,Y_n)U_n^*.
$$
Let $a,b$ be freely independent self-adjoint elements with the two marginal laws in a tracial space with faithful trace $\tau$. Almost surely, for every noncommutative complex star polynomial $P$,
$$
 \tau_n(P(A_n,B_n))\longrightarrow\tau(P(a,b)),\qquad
 \|P(A_n,B_n)\|\longrightarrow\|P(a,b)\|.
$$
No independence across dimensions is necessary. The conclusion holds also for fixed matrix coefficients.

**Permutation version.** The same conclusion holds if the input consists instead of two deterministic uniformly bounded real lists $x^{(n)},y^{(n)}$ of length $n$, subjected to one common uniform random permutation before forming the two matrices. Assume each list's empirical measure converges weakly to its respective compactly supported marginal, and each entry lies at distance $o(1)$ from that support uniformly over the list. No assumption on convergence of their joint empirical measures is needed. This covers the diagonal-input specialization of the fake Haar conjugation in [Corollary 3.5](https://arxiv.org/pdf/1302.5688#page=8). Indeed conjugate the pair by the common signed permutation. Its signs disappear on both diagonal inputs.

## 1. Finite alphabets and the high-moment inputs

First take fixed finite sets of possible values for each marginal. Allow the joint law to vary with $n$ provided the two marginals converge to strictly positive probabilities at every point of their respective alphabets. Ignore finitely many initial sizes. Use real orthonormal bases of centered marginal functions. Their sup norms are uniformly bounded by the inverse square root of the smallest atom probability, with no dependence on joint atom probabilities. A one-point alphabet contributes no centered letters.

We use the [alternating sum estimate (H)](norm.md) with the [closed walk proof (C)](core.md). For clarity, at a fixed length $l$ and a fixed starting type, combine all alternating products of basis letters, with scalar coefficient tensor $c_n$ of Hilbert norm one, into a single matrix $Z_n$. For a constant $C$ depending only on the alphabet and marginal bounds,
$$
 \Pr\{\|Z_n\|>C(1+l)^C\}\le 2n\,2^{-2\lceil\log^2 n\rceil}
$$
for sufficiently large $n$ depending on $l$. The proof of (H) is pointwise in the choices of law, bases and unit tensor at size $n$. They may vary deterministically. The same applies to any fixed finite collection of such sums by a union bound. This probability statement does not take a supremum over tensors inside the event.

## 2. Trace convergence

For a fixed cyclically alternating word of centered letters of length $r\ge2$, the normalized trace $T$ satisfies, for every fixed positive integer $u$,
$$
 \mathbb E |T|^{2u}\le n^{-2u+o(1)}.
$$
Indeed the $2u$ walks contain $2ur$ index slots. Any label appearing just once among them gives zero expectation by centering, counting both types together. There are at most $ur$ distinct labels, at most $C_{r,u}n^{ur}$ assignments and $2ur$ transition entries of size at most $K_n/\sqrt n$. All function values are bounded. The normalization contributes $n^{-2u}$. A single centered letter is a sample average with $2u$th moment $O_u(n^{-u})$ by the same singleton argument.

Thus each such trace vanishes with probability of a fixed excess smaller than any prescribed inverse polynomial, choosing $u$ accordingly. In an alternating word whose two ends have the same type, cyclically combine them and split their product into a scalar and a centered letter combination. The scalar leaves a shorter odd alternating word, the centered terms are cyclically alternating. This proves vanishing of all nonempty reduced words. Expanding any fixed polynomial by the marginal multiplication rules now gives the free joint moments for the marginals at size $n$, up to an error tending to zero almost surely. The free moments converge to the desired limits by the ordinary centering recursion. For each fixed polynomial the reduction has boundedly many terms and uniformly bounded coefficients.

## 3. Removing the polynomial loss

Fix a scalar polynomial $P$ of degree at most $d$. For an arbitrary fixed integer $t\ge1$ set $S=(P^*P)^t$, of degree at most $2dt$. Expand $S$ in the scalar and alternating centered word basis for the *free* product of the marginal laws at size $n$. The same expansion is exact on the random matrices since it uses only multiplication within one marginal. The alternating words together with the unit are orthonormal in the free product trace. Indeed, in the inner product of two words, different adjacent types at the join give zero. Equal types give a scalar contraction plus a centered term with vanishing trace by freeness. Continue with the shorter words.

The squared sum of all expansion coefficients therefore equals the free trace of $S^*S$ at size $n$. There are at most $1+4dt$ groups by length and starting type. Normalize the tensor in each nonzero group and apply (H), followed by Cauchy–Schwarz over the groups. Almost surely
$$
 \limsup_n\|P(A_n,B_n)\|^{2t}
 \le C(1+2dt)^C\sqrt{1+4dt}\,
       \tau\big((P(a,b)^*P(a,b))^{2t}\big)^{1/2}.
$$
The coefficient norms converge in aggregate by moment convergence of the free laws, so no continuity theorem for free product norms is required. Take the $2t$th root, then $t\to\infty$, intersecting only countably many events. This gives the upper bound by $\|P(a,b)\|$. The reverse bound follows from trace convergence applied to powers of $P^*P$ and faithfulness, which gives the norm as the limit of the corresponding trace roots. This use of polynomial growth followed by high powers is the usual rapid decay argument.

For fixed matrix coefficients of order $D$, apply the same upper argument entrywise to $(P^*P)^t$. Its matrix norm is at most $D$ times the largest entry norm. In the free limit the $L^2$ norm of each entry is at most $\|P(a,b)\|^{2t}$. The factor $D$ disappears on taking roots. For the lower bound use the faithful normalized matrix trace tensored with $\tau$.

## 4. Permutation sampling

For two finite lists use their actual empirical joint law at size $n$ for the independent pairs. Condition on their exact joint counts. Every sequence of pairs of these counts is equiprobable, exactly as under a common permutation. For at most $J$ joint cells the conditioning event has probability at least $(n+1)^{-J}$. Indeed the vector of integer means is a multinomial mode. From any positive-probability count vector different from the means, moving one observation from an above-mean cell to a below-mean cell increases its probability by the ratio of the two counts (with one added to the receiving count) times the ratio of the receiving and giving probabilities, which is greater than one. Zero-probability cells can be omitted. There are at most $(n+1)^J$ possible vectors. All fixed-slack probability bounds in §§1–2 survive division by this polynomial, with summability to spare. Repeat §3.

## 5. Bounded laws

For a compact marginal support choose a finite net of distinct support points within $\epsilon$ of all support points. Partition by nearest point with cutpoints moved slightly into the gaps between consecutive net points so that the marginal gives them zero mass. Move them by at most $\epsilon$ and keep each net point interior to its own cell. Each cell has positive probability. On the support the quantization error is at most $3\epsilon$ and for entries within $o(1)$ of the support it is at most $3\epsilon+o(1)$, by comparing with a nearest net point. Use constant tails beyond the extreme cuts. In the permutation model the marginal proportions converge by the zero boundary mass property.

Apply the finite results to quantized variables, with the same maps applied to the free variables by Borel functional calculus in a faithful tracial von Neumann realization. The quantized free variables are free and approximate the originals in norm. The matrix perturbations obey the same bounds by unitarity. Fixed polynomials are uniformly norm-continuous on these bounded sets by telescoping. Intersect the events for a sequence of accuracies tending to zero, all matrix sizes and a countable dense set of coefficients, then extend by continuity. This proves both statements.

## Scope

The assertion is for two diagonal algebras in flat relative position. It addresses the model of Corollary 3.7 for all bounded real pairs and arbitrary deterministic complex Hadamards. It leaves the full signed-permutation liberation problem with general deterministic input matrices open. It uses randomness in the diagonal data or their common permutation. The argument does not require K1 or K2, or their branching-tree estimates.

## Precedents and relation to the question

[Anderson and Farrell, §8](https://arxiv.org/pdf/1302.5688#page=25) ask for a Hadamard analogue of [Collins and Male, Theorem 1.4](https://arxiv.org/pdf/1105.4345#page=3), pointing to both Corollaries 3.2 and 3.7. Their Corollary 3.7 supplies the moment model, including dependent pairs. Their Remark 3.10.1 discusses the bounded flatness extension. The main proposed advance is the almost sure operator norm conclusion for every polynomial in that model. The [additional corollary](family.md) gives a diagonal-input version for the family in Corollary 3.2 under a joint support assumption.

For **independent two-point inputs**, the norm conclusion already follows from projection results. See [Jiang, Theorem 1.1](https://github.com/LabmemJiang/farrell-fourier-minors/blob/617493b8375b821df531f6ca0f1efc6f31c418bc/main.tex#L58-L124) for flat restrictions and [Jiang and Xu, Theorem 4.1](https://github.com/LabmemJiang/sampled-frame-edges/blob/f3f64cd78e1f41d63525010066ccd766641910ac/main.tex#L272-L332) with [§7.2](https://github.com/LabmemJiang/sampled-frame-edges/blob/f3f64cd78e1f41d63525010066ccd766641910ac/main.tex#L691-L710). Reduce to projections by affine substitutions. In the two-projection decomposition each nontrivial plane is determined continuously by the compression eigenvalue in $[0,1]$. The limiting distribution and interior edge bounds give convergence of these parameters as compact sets. The intersection dimensions control the scalar blocks, with any critical corners included by continuity at the endpoints. Taking the maximum block norm gives the polynomial conclusion. See the [detailed comparison](audit/priority.md). Independence is used when conditioning on the column sample.

The proof uses [Jiang and Xu's §5 graph estimates](https://github.com/LabmemJiang/sampled-frame-edges/blob/f3f64cd78e1f41d63525010066ccd766641910ac/main.tex#L365-L520). The [norm argument](norm.md) retains the coefficient tensors of whole alternating sums. It uses the marked visits to limit expensive pairings within any one tensor. This gives polynomial growth in word length for the approximating matrices. The last power argument is standard, compare [van Handel, Lemma 2.26 and proof](https://arxiv.org/pdf/2507.00346#page=24). This work does not supply the deterministic construction discussed in §6.4 of that survey.
