# A norm bound for alternating sums

Fix a joint law $(X,Y)$ with finite marginal supports. In each marginal choose a real orthonormal basis of centered functions for the probability inner product. The letters are basis functions on the first or second marginal, evaluated respectively as $\operatorname{diag}(f(X_i))$ and $U\operatorname{diag}(g(Y_i))U^*$, using independent copies of the pair. All letters are self-adjoint. The second moments between the two bases form a rectangular contraction, by Cauchy–Schwarz with the joint law. Let $B\ge 2$ bound the alphabet sizes and the sup norms of all letters. Take $U$ as in [the closed walk estimate](core.md). Use unnormalized trace.

For a fixed positive length $l$ and a fixed alternating type string of that length let $Z$ be the sum of the corresponding products with an arbitrary fixed complex coefficient tensor $c$ on the letter indices, normalized by $\|c\|_2=1$. We claim, for some $C_B$ independent of $l$, almost surely
$$
 \limsup_n\|Z\|\le C_B (1+l)^{C_B}. \tag{H}
$$
The same probability bound below holds for laws and deterministic unit tensors varying with size under a common bound $B$. We will not need an optimal power. The point is to avoid any exponential cost in $l$ per copy of $Z$.

Take $h=2\lceil\log^2 n\rceil$, $L=hl$. Expand $\operatorname{Tr}((Z^*Z)^{h/2})$ as a cyclic list of $h$ blocks of $l$ letters, each carrying a unit Hilbert norm tensor (conjugate and reverse for $Z^*$). There are two steps.

## 1. Reduce equal-type neighbours, retaining the coefficient tensors

In the cyclic list, choose a deterministic first adjacent pair of equal type, using the positions alone. At such a pair of letters use the exact marginal multiplication rule
$$
 f_i f_j=\delta_{ij}1+\sum_k m_{ijk} f_k,
 \qquad m_{ijk}=\mathbb E(f_i f_j f_k).
$$
This is an identity also after unitary conjugation. Use trace cyclicity at the seam. Branch on scalar deletion versus centered replacement (fusion), leaving indices symbolic. Stop at an empty list, a singleton, or a cyclically alternating list. A singleton has zero expected trace.

There are at most $h$ fusions. The number of equal-type bonds starts at most $h$, does not increase under scalar deletion and decreases by at least one under fusion, counting zero bonds for lists of length at most one. Indeed after deletion the two exterior neighbours make at most one new bond. For lists of length two and three the claim follows directly. The reduction has at most $hl$ steps, so there are $(C(1+l))^{O(h)}$ possible histories by the binomial bound on locations of the fusions, including possible stopping lengths. More explicitly, pad the history by deletion symbols to length $hl$. The deterministic stopping rule recovers the end. Thus at most $\sum_{i=0}^h\binom{hl}{i}\le l^h(1+1/l)^{hl}\le(el)^h$ histories occur. Neither the choices of pairs nor stopping depend on the letter indices.

Call a slot untouched if it is an original letter still present and never fused. Within each initial block its untouched surviving letters form an interval of the original block, occurring consecutively in the cyclic list. Only an end can be touched next, since the internal types alternate. Two untouched letters of the same block can be deleted together only when that block occupies the entire remaining list, at a meeting of its ends. Such internal scalar pairs therefore concern at most one initial block, even counting all deletion steps.

## 2. Cumulants and index contractions

For a nonempty terminal list of length $r\ge2$, its expected trace at fixed surviving indices is
$$
 \sum_{\pi} W(\pi)\prod_{v\in\pi}\kappa(f_i:i\in v).
$$
Here $f_i$ denotes the function at slot $i$, evaluated on the same abstract pair within a cumulant. This follows by expanding in the two bases and using the classical joint moment-cumulant identity. Independence between different sampled pairs forces indices equal within each cumulant block. Distinct blocks have no inequality restrictions. Centering removes singleton blocks. In particular the weight in [the walk estimate](core.md) is independent of all letter indices.

Fix one history and partition. Use $d,s,j$ from the walk estimate. Blocks of the partition of size at least three occupy at most $3d$ slots. Their cumulants cost $(C_B L)^{O(d)}$ in absolute value by the partition formula. For a block of size $t$ one may use $B^t t^t t!$ and sum $t\le3(t-2)$ over these blocks. Two-slot cumulants are contractions on the letter indices, including pairs of different types. Scalar deletions give identity contractions. An internal two-slot cumulant between untouched letters in the same initial block forces a positive-length closed walk segment inside its surviving interval. Each such initial block therefore contains a marked visit. There are at most $O(j)$ such initial blocks. The intervals of distinct initial blocks are disjoint on the cycle, including endpoints.

Here is the full cost for summing the coefficient indices.

* Fix and sum explicitly the indices at all inputs and outputs of fusions and all higher cumulants, and at both ends of any pair involving a fusion output. There are $O(h+d)$ such indices. The multiplication coefficients are bounded by $B^3$. The same counting prescription fixes only these particular uses of indices, without identifying two formal slots merely because they have equal numerical indices.
* Fix both indices on every remaining pair internal to one coefficient tensor. The preceding two paragraphs about internal pairs bound this by $O(lj)$ indices, including the possible last block of the deletion step.
* After this, the only indices still to be summed are paired between distinct coefficient tensors by matrices of norm at most one. For clarity, if one endpoint of an original pair was fixed, sum its partner explicitly as well, within the same order of costs. Every sliced coefficient tensor has Hilbert norm at most one. Contracting this loopless network costs at most one. Indeed merge any two tensors sharing edges, taking **all** edges between them at once. Flatten their shared indices against the rest. The contracted tensor is a matrix product with the tensor product of the edge maps between the two matrices. Its Hilbert–Schmidt norm is at most the product of the two Hilbert–Schmidt norms. This also works for bilinear pairings with complex entries. Continue component by component. No self-edge is created.

Thus the summed coefficient factor costs at most
$$
 C_B^{O(h+lj)}(C_B L)^{O(d)} .
$$
The empty terminal list has factor at most $C_B^{O(h+l)}$ by the same deletion and fusion analysis, with trace $n$ and no cumulants.

## 3. High moments

By (C), after summing partitions at each $d,s$, the nonempty cost per history is bounded by
$$
 C_B^{O(h)}\sum_{d,s\ge0}
   \big[(2L)^C K^C C_B^{C l}\big]^{1+d+s}
   n^{-d/2-s/64},
$$
for an absolute $C$ after adjusting $C_B$. Since $l$ and the law are fixed, the bracket is $n^{o(1)}$ and the sum is $n^{o(1)}$ by geometric summation. In particular no factor depending exponentially on $l$ has been raised to $h$. Including empty histories and the count of all histories gives, for sufficiently large $n$ depending on $l$,
$$
 \mathbb E\operatorname{Tr}((Z^*Z)^{h/2})
 \le 2n\,[C_B(1+l)^{C_B}]^h .
$$
Markov at twice the bracket gives a summable bound. Enlarging $C_B$ gives (H) by Borel–Cantelli.
