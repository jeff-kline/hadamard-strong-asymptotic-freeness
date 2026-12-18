# A common signed permutation and several diagonal inputs

Additional corollary. This specializes the family in [Anderson–Farrell, Corollary 3.2](https://arxiv.org/pdf/1302.5688#page=6) to conjugation of diagonal data. We require joint regularity of the diagonal lists grouped on the same side.

## Two tuples

The [theorem](theorem.md) holds with $X$ and $Y$ finite tuples of bounded real coordinates. All first-side coordinates act in the first basis, and all second-side coordinates in the second. There are two limiting commutative algebras with their prescribed joint laws within each side. These two algebras are free from each other. In the deterministic permutation model require empirical convergence and the uniform no-outlier condition separately for each of the two vector lists, in their respective Euclidean spaces.

Indeed the finite alphabet proof already treats functions of one label on each side, so every coordinate is a linear combination of the same unit and centered functions. The alternating block count still has only two types. For discretization use a finite $\epsilon$-net of distinct points in each compact support. Choose additive offsets on the distance functions to the points so small that each point still wins on a neighbourhood of itself and all offsets have magnitude less than $\epsilon$. They can be chosen to make tie sets null since each pairwise distance difference has only countably many atoms. Assign each vector to the minimizer, breaking ties deterministically. This gives positive cell masses, null boundaries and distance at most the nearest-point distance plus $2\epsilon$. The rest of the approximation applies coordinatewise.

## The family

Let $A_n$ and $B_{0,n},\ldots,B_{r,n}$ be deterministic real diagonal matrices of uniformly bounded norm. Assume the list of entries of $A_n$ and the **joint** list of the $B$ entries satisfy the preceding hypotheses. Let $W_n$ be a uniform signed permutation and $D_{1,n},\ldots,D_{r,n}$ be independent uniform diagonal signs independent of $W_n$. Set $D_{0,n}=I$. Then the following matrices converge strongly almost surely to a free family with their respective marginal laws.
$$
 W_n A_n W_n^*,\qquad
 D_{i,n}U_nW_n B_{i,n} W_n^* U_n^*D_{i,n}
 \quad (0\le i\le r).
$$
In particular, all $B_{i,n}$ may be the same matrix.

To see this, attach independent sign tuples to the $A$ list before the common permutation. Their permuted versions have the required law, independently of the permutation. Almost surely the augmented list converges empirically to the product of the original law and uniform signs. For each bounded continuous test on a countable dense family, the fluctuation has exponentially small fixed-slack tails by independence and the mean converges by averaging over the finitely many signs. The no-outlier assertion follows from the product support. Condition on the augmented list and use the two-tuple result. For this argument one may take randomness independent between dimensions. Indeed the proof of the two-tuple result gives summable errors conditional on any such deterministic typical sequence. For arbitrary cross-dimension coupling one can instead use the uniform fixed-alphabet estimates of [§§1–4](theorem.md) on the event that all quantized frequencies are close to their limits. For each fixed quantization this event fails only with summable probability at any fixed tolerance, by the same concentration calculation. All constants in the high moments use only a lower bound on the marginal probabilities, and all fixed free moments are continuous in these probabilities.

In the limit let $\mathcal A$ contain $a$ and the independent commuting signs $d_i$, with $d_0=1$. Let $\mathcal B$ contain the $b_i$ and be free from $\mathcal A$. It remains to check freeness of $a$ and $d_i b_i d_i$. Take a cyclically alternating list of centered factors, each from a single indicated variable. Expand by conjugation and use cyclicity. Between successive centered $\mathcal B$ factors the intervening $\mathcal A$ factor is either $d_i d_j$ for $i\ne j$, or $d_i x d_j$ with $x$ a centered function of $a$. Each has trace zero by the product law. This includes $i=j$ when $x$ is present. Freeness of the two algebras gives zero. The single-variable case is immediate, and ordinary alternating lists follow by merging matching end types and centering recursively. Substitution of these polynomials in the two-tuple conclusion gives the asserted strong convergence.

## Concrete example

Let $S_n$ be one random diagonal of independent uniform signs. Independently of $S_n$, take diagonal matrices with all sign entries independent and uniform across indices and matrices, denoted by $D_1,\ldots,D_{k-2}$. Set $D_0=I$ separately. For any fixed $k\ge2$, the $k$ matrices
$$
 S_n,\quad D_i U_n S_n U_n^* D_i\qquad(0\le i\le k-2)
$$
converge strongly to free symmetric signs by the i.i.d. two-tuple result with $X=(S,D_1,\ldots,D_{k-2})$ and $Y=S$ at each label. In particular their sum has limiting norm $2\sqrt{k-1}$. The limit is adjacency on the $k$-regular tree, realized on reduced words in $k$ involutions. The root state is the faithful group trace. For the upper bound orient edges away from the root and use $2|uv|\le |u|^2/\sqrt{k-1}+\sqrt{k-1}|v|^2$ with parent value $u$. For the lower bound truncate $(k-1)^{-s/2}$ at distance $s\le R$ and take its Rayleigh quotient as $R\to\infty$. This is the classical regular-tree norm computation.
