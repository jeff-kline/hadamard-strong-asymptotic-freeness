# Signed-permutation trace expansion

Private candidate. Use unnormalized traces. Fix an $n$ by $n$ complex unitary $U$ with maximum entry $K/\sqrt n$, $1\le K=n^{o(1)}$. Let $W$ be one uniform signed permutation, with independent fair signs. Let $D_1,\ldots,D_b$ be independent diagonal matrices of independent fair signs, independent of $W$, and $D_0=I$. Write $\delta_i$ for the indicator vector of character $i$ in $\mathbb F_2^b$, with $\delta_0=0$.

Consider a cyclic product of $r\le L=O(\log^2 n)$ slots
$$
 D_{a_i} W C_i W^* D_{b_i}
$$
with one deterministic transition $U$ or $U^*$ between each two successive slots. Each $C_i$ is deterministic of norm at most $B\ge2$. Require that $C_i$ be traceless if $a_i=b_i$. The tag of a slot is $\delta_{a_i}+\delta_{b_i}$. We give a bound on the expectation and, more importantly, describe its pair factors. The transition choices are fixed in the application once the alternating slots are laid out.

## 1. Exact expansion

Each slot has two endpoints, left and right. The matrix joins them by an input edge. Transitions go from right to next left. Partition all endpoints by exact equality of their labels, obtaining $\pi$ with $v$ vertices. This partition is the same before and after the permutation. At every vertex the number of endpoints must be even by the signs of $W$. Also the sum in $\mathbb F_2^b$ of the incident endpoint characters must be zero by the $D$ signs. When these tests pass the term equals
$$
 \frac{1}{(n)_v}
 \left(\sum_{x:\pi\hookrightarrow[n]}\prod_i C_i[x_{i,L},x_{i,R}]\right)
 \left(\sum_{y:\pi\hookrightarrow[n]}\prod_i V_i[y_{i,R},y_{i+1,L}]\right),\quad V_i\in\{U,U^*\}.
$$
Here $x_{i,L}$ denotes the label at the block of endpoint $(i,L)$, and $(n)_v$ is the falling factorial. A permutation carries the first injection to the second with exactly this probability. Test signs only on $\pi$.

Replace every input on a nonloop of $\pi$ by its off-diagonal part, and every loop by its diagonal part. This is exact before removing injectivity, and all operator norms are at most $2B$. Remove injectivity on both sides separately by ordinary partition inversion.

Write $\rho,\sigma$ for coarsenings of $\pi$ on the input and transition sides, with unrestricted label sums. For $a=v-|\rho|,\ e=v-|\sigma|$, the two Möbius coefficients together have magnitude at most $(2L)^{a+e}$ by the product of $(t-1)!$ over merged classes of size $t$. Discard immediately any $\rho$ identifying the endpoints of a nonloop input edge of $\pi$. That summand is identically zero because the input matrix on this edge has zero diagonal. For fixed $\pi$ the choices are at most $(2L)^{2(a+e)}$ by pairwise merges.

## 2. Input components

Every connected component of the input graph on $\rho$ is Eulerian. With $q$ edges, its unrestricted sum is bounded by $n(2B)^q$. Indeed follow an Euler circuit, transposing matrices when traversing backwards. Fix a starting label. At each first visit to a repeated vertex save its label in an ancillary tensor factor by the isometry $e_i\mapsto e_i\otimes e_i$. At revisits check agreement with that register by the coordinate equality projection, using the adjoint copy map at the last visit to erase it. Use the initial and final occurrence of the starting label as boundary vectors, checking any intermediate visits there against the fixed label. The resulting scalar is the specified sum, and the extra maps are contractions. Sum over the initial label. This is the Eulerian case of the graph-sum bound of [Mingo and Speicher, Theorem 6(1)](https://arxiv.org/pdf/0909.4277#page=6).

A one-edge component vanishes. Its original edge is a loop since a sole nonloop violates evenness, and the sign test forces zero tag. Write $c$ for the number of components and $d=r-2c\ge0$. Components larger than two contain at most $3d$ slots. A two-edge component on $\rho$ is one of the following.

* Two loops on one vertex. On $\pi$ these may have shared that vertex or been two separate loops joined by $\rho$.
* Two parallel nonloop edges. The two endpoints each have degree two, so neither vertex was split on $\pi$.

In either case the input factor after removing $n$ is a normalized Hilbert–Schmidt bilinear pairing on diagonal parts or on off-diagonal parts, with a possible transpose. The two slots have the same tag since the character parity sums to zero over the component. This is necessary even when additional individual tests apply. We retain these pair factors for the coefficient calculation.

## 3. Transition estimate

Count multiplicity on unordered vertex pairs irrespective of direction. Let $s$ count single nonloop transition edges on $\pi$ between vertices belonging to two-edge input components on $\rho$, allowing both vertices in the same component. These endpoints have transition degree at most four. The unrestricted transition sum on $\sigma$ is at most
$$
 n^{v-e-r/2}\ K^{O(1+d+s+e)}
 n^{-(s-8e)_+/64}. \tag{G}
$$
Here and below factors polynomial in $L$ per exceptional position are harmless.

Indeed at most $2e$ vertices of $\pi$ participate in a nontrivial transition merge. They destroy at most $8e$ of the specified singles. The others are still single, since neither endpoint was merged. Select an induced matching of at least $(s-8e)_+/32$ among these remaining edges, using adjacency in the entire underlying simple graph. The two endpoint neighbourhoods together have at most eight vertices, each incident to at most four eligible edges. With other labels fixed the bilinear bound saves at least $\sqrt n$ from the naive estimate per selected pair, as in [the diagonal proof](../core.md). Loops count as one factor and can be absorbed into the corresponding endpoint vector.

For clarity about powers of $K$, initially mark every vertex of a large input component, every endpoint of a counted single, every vertex taking part in a transition merge, and their neighbours on the transition side. This marks $O(d+s+e)$ incidences, since all vertices outside the large input components and merges have degree at most four and the exceptional total degree is $O(d+e)$. One may first apply the matching bound conditional on other labels, charging its incident factors separately. The following more precise chain description justifies the remaining estimate.

## 4. Compressed walk and decorations

Collapse each input component of $\rho$ into one vertex. The cyclic list of slots now visits each compressed vertex as many times as the component size, with transitions as edges. Mark the large vertices and the endpoints of each single nonloop compressed edge. The latter edges between two small components are counted by $s$ since they were single on $\pi$ too. Edges touching large components have only $O(d)$ occurrences. The [closed walk coding argument](../core.md) therefore gives at most $(2L)^{O(1+d+s)}$ compressed partitions, with $O(1+d+s)$ marked visits. It also marks the leaves, reversals and return-chain cuts. Every nonempty closed segment of the compressed walk contains a marked visit.

Additionally mark compressed vertices incident to any of the $s$ singles and any vertices with endpoints merged in $\sigma$. Mark compressed neighbours of matched endpoints, so the factors used for bilinear savings are all between marks. This leaves $O(j)$ marked visits for $j=1+d+s+e$. All choices of extra marks cost $(2L)^{O(j)}$. Marked components involve $O(j)$ slots. Record their full endpoint partitions and orientation data at cost $(2L)^{O(j)}$. In particular, large components require no structural assumptions.

Every remaining unmarked vertex is a pair with two distinct compressed neighbours. Each neighbour connection is traversed twice, once at each visit, by straight passage. Each such double edge must still be double at the level of $\pi$ when the neighbour is a small component, or it would have been charged to $s$. Also mark every compressed neighbour of a large component, which costs $O(d)$ further visits and leaves straight passages. Consequently the endpoints facing one neighbour must agree in the two visits, and the same holds on the other side. A split pair of loops on $\pi$ is impossible here. The only choice is one original vertex (diagonal pairing), or two original vertices (off-diagonal pairing) with orientation **forced** by the two passages. This binary choice is left free and paid for by the tensor estimate in [the word proof](words.md), not counted in $(2L)^{O(j)}$. All nontrivial input merges are confined to the marked components, so $a=O(j)$.

This also completes (G). On chains between marks, cut at every unmarked off-diagonal pair. The two faces of such a pair have separate free transition labels. Consecutive double edges run through unmarked diagonal pairs whose two faces use one common free label. Each double edge gives an absolute kernel with row and column sums at most one by Cauchy–Schwarz and maximum entry $K^2/n$, in either orientation. Summing interiors of a path of $p$ double edges with two fixed endpoints costs $K^2/n$ instead of the naive power $n^{p-1-p}=n^{-1}$. With one free endpoint it costs at most one, and with two free endpoints at most $n$, precisely the naive powers. Only $O(j)$ paths can have both endpoints fixed, as cuts create free ends. Any remaining edges between marks cost their entry bounds, except for the preceding matching savings. Thus every power of $n$ is accounted for and no factor $K$ is charged per unmarked off-diagonal pair.

## 5. Accounting

For each compressed description excluding the free binary choices, the common scalar bound for the Möbius factors, permutation denominator, transition sum, and input sum with normalized clean pair factors left out, is
$$
 (C_B K L)^{O(j)} n^{-d/2-e-(s-8e)_+/64}
 \le (C_B K L)^{O(j)} n^{-(d+s+e)/128}.
$$
Indeed $(n)_v^{-1}\le 2n^{-v}$ for large $n$, and we extract $n^c$ on the input side. Here marked pair factors may also be bounded by a constant per pair. The count of descriptions fits the same prefactor. To make the summation convention precise, fix $d,s,e$ first, then encode the compressed graph and all marks, the marked data and the transition merges. For each binary decoration of the rest there is at most one reconstructed triple $(\pi,\rho,\sigma)$. Some choices may fail sign or graph tests and are omitted. This formulation does not assert that $s$ or the mark locations are unchanged if one changes a decoration arbitrarily.
