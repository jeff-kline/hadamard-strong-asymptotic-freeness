# Controlling arbitrary alternating sums for the full signed-permutation family

Use the [graph estimate](graph.md). A color is one of $*,0,1,\ldots,b$, with respective conjugators $W,UW,D_1UW,\ldots,D_bUW$. Call $*$ the first color and the others second colors. For each color take a finite alphabet of centered self-adjoint matrices orthonormal in normalized Hilbert–Schmidt inner product. Assume that the span together with the identity is a unital algebra, and that operator norms, alphabet sizes and the number of colors are bounded by $B$. This intermediate case suffices for the finite functional calculus of one self-adjoint matrix per color. [The transfer proof, §1](transfer.md) removes the closure condition for the general theorem. Conjugate each letter by its color's conjugator.

For fixed $l\ge1$ let $Z$ be **any** linear combination of reduced products of $l$ letters (successive colors distinct), with the coefficient tensor over all colored words of Hilbert norm one. We allow the deterministic data to vary with $n$. We claim
$$
 \Pr\{\|Z\|> C_B(1+l)^{C_B}\}\le 2n\,2^{-h},\qquad h=2\lceil\log^2 n\rceil, \tag{H'}
$$
for all sufficiently large $n$ depending on $l$ and the flatness envelope. This estimate is for each preselected tensor.

## 1. Boundary reductions

Expand the unnormalized trace of $(Z^*Z)^{h/2}$ as a cyclic list of $h$ original blocks with unit coefficient tensors, taking conjugates and reversals when needed. For each fixed choice of color strings use marginal multiplication at equal colors, as in [the two-color proof](../norm.md). The scalar branch pairs the two indices by the identity, deleting their slots. The centered branch fuses them to one new letter of the same color with a structure coefficient bounded by $B^3$ in magnitude.

There are at most $(C(1+l))^{O(h)}$ geometric histories, recording positions and operations without recording all the colors. Concatenate reduced blocks from left to right. At one join repeatedly take the scalar branch at the seam until a side ends, colors differ, or a fusion occurs. A fusion leaves a linearly reduced word, since the adjacent colors differ from that of the fused letter. Thus record a number from $0$ to $l$ and the stop type per new block. Finally do the same at the cyclic seam, allowing up to $hl$ deletions. The polynomial factor in $hl$ fits the bound. There are at most $h$ fusions. Each original block's untouched surviving slots form an interval. The only scalar pairs between untouched original letters of the same block can occur in the last remaining block when its two ends meet. These statements follow by removing only ends of the current untouched intervals. A single remaining letter has trace zero.

If the result is empty its trace factor is $n$. In this case the bounds on deleted colors and index sums below apply with no graph and with no surviving slots.

## 2. Alternating slots

A nonempty cyclically reduced result of length at least two has a second-color letter. Each second-color letter supplies a slot $W C W^*$ with no endpoint signs, and its own conjugating $U$ and $U^*$ supply the adjacent transitions. Between consecutive second colors $i,j$ the other slot is
$$
 D_i W A W^* D_j,
$$
where $A$ is the intervening first-color letter if present and is $I$ otherwise. There is at most one such letter. If $A=I$, then $i\ne j$. This verifies the centering requirement in [the graph calculation](graph.md). The slots are now cyclically alternating second slots and gap slots, with a total of at most $L=2hl$. Take the start just before the first second-color slot in a fixed linearization, recording an offset if necessary. If there is only one second-color letter the unique gap contains a first-color letter.

We specify the geometric layout before using the graph estimate. In each untouched interval record the number of second-color letters, and whether a first-color letter occurs at the beginning or end. An interval with no second-color letter has size at most one. For surviving fused letters record their colors. This costs $(C_B(1+l))^{O(h)}$ and identifies the ordered slots of the expanded trace, including which original block supplies each second slot and which gaps are internal between consecutive second slots of a single untouched interval. Crucially, for each such internal gap we still leave open whether it contains an original first-color letter or the inserted identity. All boundary gaps are determined in occupancy, and there are $O(h)$ of them.

## 3. Cost at fixed colors and fixed diagonal or off-diagonal choices

Fix actual color strings, a history and layout, and a term of [the graph expansion](graph.md). A clean pair is an unmarked two-slot input component in that expansion. Its two slot matrices are paired by normalized Hilbert–Schmidt contraction, possibly with a transpose in the bilinear pairing, and either both are projected onto the diagonal or both onto the off-diagonal. This statement uses the original identity matrix as a slot when required. Nonloop input edges always had their diagonal removed before partition inversion.

Ignore for a moment scalar factors bounded in the graph estimate. Fix explicitly all basis indices at fusions, all surviving letters in marked input components, all boundary gaps and any pair partners of these exceptional positions. This costs at most $C_B^{O(h+j)}$ including structure coefficients, where $j=1+d+s+e$ is as in the graph calculation. Include in this treatment any clean pair involving a surviving fused letter. For scalar pairs within an original block and clean pairs with both slots internal to one original block, fix indices too. The former concern at most one block. In the latter case the path between the two slots inside the block's untouched interval gives a nonempty closed segment of the compressed walk. The segment runs only through that interval's second slots and internal gaps, even when the two paired slots are adjacent. The disjoint intervals of different original blocks thus require different marked visits. Consequently at most $O(j)$ original blocks are involved. The cost is $C_B^{O(lj)}$. For these pairings it is safe to use the trivial bounds on their individual factors. The remaining pairs run between distinct original blocks.

In a remaining clean pair of two gap slots, the two occupancy flags must agree or its factor vanishes. Indeed the off-diagonal part of $I$ vanishes, and the diagonal part paired with a centered letter gives its normalized trace, zero. A pair of an internal gap with a second slot also requires the gap to be occupied, by the same argument. Thus on surviving terms we know which remaining pairs carry two actual letter indices and which are identity-identity. At identity-identity the diagonal choice is forced.

For a block $t$ let $c_t$ be its original unit tensor restricted to its chosen full color string. At each remaining clean leg occupied by an actual letter apply the map from its basis coefficients to its matrix in normalized Hilbert–Schmidt space, followed by the specified diagonal or off-diagonal projection. Write $w_t$ for the Hilbert norm of the resulting tensor, with the other legs unchanged. Fixing exceptional indices costs at most this norm on each slice, since those indices are on other legs. Scalar deletion legs are left in the orthonormal coefficient space.

The absolute value of the sum over remaining basis indices is bounded by $\prod_t w_t$. To see this, use the indicated projected matrix legs and pair them according to the clean contractions. Scalar deletion legs pair by the identity. This loopless tensor network is bounded by the product of Hilbert norms. Merge two adjacent tensors along all their common edges simultaneously. The result after flattening is a matrix product with a tensor product of contractions in the middle, so its Hilbert norm is at most the product of the two original norms. Continue until scalars remain. This argument is at **fixed** colors. Restrictions from which history the colors produce are independent of the letter indices.

## 4. Paying for colors and binary choices without an exponential loss in length

Fix the history, layout and compressed description of the graph as in §5 of [graph.md](graph.md), before the binary choices at unmarked components. The exceptional surviving positions are addressed by expanded slots (including virtual gaps). This data determines their slot addresses. Their coordinates in an original coefficient tensor may change with the earlier occupancy flags, so the slicing in §3 is done only after fixing the full color strings. The following additional data cost $C_B^{O(h+lj)}$.

* Record the colors of exceptional original letters, the colors involved in fusions, and any needed partners. Record the first second color of every surviving untouched interval having one. This last record fixes a color only. It need not make the corresponding basis index exceptional.
* Record the occupancy flag and tag of each exceptional internal gap and the binary choices at exceptional clean pairs. For an internal gap the tag is $\delta_i+\delta_j$, with $i,j$ the two bounding second colors. There is no need to record the two colors individually for a gap whose tag is known. When an exceptional basis index requires a color at a neighbouring second slot one may record it as well. These records do not require enumerating any additional basis indices.

The following edge variables remain between distinct original blocks.

1. At a remaining scalar deletion pair record a single common color, since the colors must match.
2. At each remaining clean pair record a single common binary decoration (diagonal or off-diagonal) and a common tag. For a second slot the tag is zero. At a gap-gap pair record in addition the shared occupancy flag. For a gap-second pair the occupancy is forced to one. For a pair of second slots there is no flag.

In each block the incident records and fixed data determine its full color string. The deleted letters are accounted for. In its untouched interval, given the first second color, the next one is determined successively by each internal tag, since the $\delta_i$ are distinct and addition is in $\mathbb F_2^b$. The flags insert the first-color letters. Invalid records are discarded. Conversely, for a given full color string and the binary choices at the remaining actual legs in that block, the incident edge records are uniquely determined. In particular a virtual identity has no spare binary choice. No factor equal to the number of possible color strings has been paid.

View each $w_t$ as a nonnegative function of its incident edge variables, zero on locally invalid data. Then
$$
 \sum_{\text{incident records}} w_t^2\le 1.
$$
Indeed for a fixed color string the sum over diagonal and off-diagonal choices on its remaining actual legs is bounded by the squared norm of the corresponding slice of $c_t$, since each alphabet embedding is isometric and the two projections are complementary. The set of actual legs may vary with the color string, but for each string it is fixed. Sum over strings by orthogonality of coefficient coordinates. Each shared record enters two different blocks. Hence summing $\prod_t w_t$ over the records costs at most one by the same loopless contraction bound applied to nonnegative arrays. We can drop global compatibility restrictions at this step since all terms are nonnegative. All identities of colors or tags used as shared records are necessary conditions. Additional endpoint character tests, including any that depend on the orientation, can only discard records.

## 5. Conclusion

Combine (G) and its accounting with the preceding costs. For a sufficiently large absolute $C$, nonempty histories cost in total at most
$$
 [C_B(1+l)^{C_B}]^h
 \sum_{d,s,e\ge0}
 [(C_B K L)^C C_B^{Cl}]^{1+d+s+e}
 n^{-(d+s+e)/128}.
$$
For fixed $l$ the sum is $n^{o(1)}$. Empty histories cost at most $n[C_B(1+l)^{C_B}]^h C_B^{O(l)}$. There only the scalar pair graph, fusion records and at most one block of internal deletions are needed. Trace positivity and Markov at twice an enlarged bracket give (H'). All constants in the bracket are independent of $l$.
