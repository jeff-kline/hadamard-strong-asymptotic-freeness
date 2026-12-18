# From bounded alphabets to arbitrary noncommuting tuples

The usual power trick with a fixed finite-dimensional marginal algebra does not directly apply to several noncommuting inputs. As the power grows, the number of letters needed within one marginal can explode. We use a fixed alphabet for an approximate inverse at each spectral parameter instead.

## 1. No algebra closure in the word bound

[Estimate (H')](words.md) holds for any fixed finite collection of centered self-adjoint orthonormal letters per color, without closure under multiplication. To see this, in the seam reduction at same-color matrices $F,G$ use the two terms
$$
 FG=\tau_n(FG)I+[FG-\tau_n(FG)I].
$$
Treat the centered expression as **one** new formal letter, possibly non-self-adjoint. It stays in that color by conjugation. Whenever two original untouched letters cancel to a scalar the contraction remains the identity on their basis indices. Fix and sum explicitly all original indices involved in any fusion and any partners of fused letters in scalar deletions. Each fusion consumes at most two original letters and all scalar deletions involving fused letters consume at most one additional original letter per fusion. These are exactly the same boundary costs as before. Each centered multiplication increases the product of the two input norm bounds by at most a factor two, and a terminal scalar costs at most the corresponding product. Over disjoint fusion trees the product of all such costs, including norms of surviving fused matrices, is $C_B^{O(h)}$, since at most $h$ fusions occur. In the graph estimate count each surviving fused letter's norm bound only once, by first rescaling that input to norm at most one and pulling out the factor. The graph uses no self-adjointness. Zero terms can be dropped. Thus the constants in (H') still depend only on the original alphabet bounds.

## 2. Finite slot spaces for the inverse

Use the reduced free product $(\mathcal A,\tau)$ of finitely many unital tracial $C^*$-algebras $(\mathcal A_i,\tau_i)$ with faithful traces, with $H_i=L^2(\mathcal A_i,\tau_i)\ominus\mathbb C1$. Its $L^2$ space is the orthogonal direct sum of the scalar space and tensor products of $H_i$ over strings of adjacent distinct colors. Let $T$ be a finite linear combination of products of at most $d\ge1$ marginal elements, including possible scalars. For
$$
 G(t)=(1-t^d T)^{-1},\qquad |t|^d\|T\|<1,
$$
we claim that for each fixed $t$ every reduced coefficient tensor of $G(t)$ uses only a single finite-dimensional subspace $E_i(t)\subset \mathcal A_i\cap H_i$ at **every** occurrence of color $i$, uniformly over all string lengths. The subspaces may depend on $T,t$.

**Near zero.** Realize $G(t)$ as the root entry of $(I-t\sum X_i)^{-1}$ with $X_i\in M_D(\mathcal A_i)$ for one fixed $D$. Use a root and for each monomial a private directed path of length $d$ from the root back to itself. Pad with identities and put the scalar coefficient on one edge. Assign each edge to its factor's marginal, choosing any color for scalars. Use source as row and destination as column and add entries on parallel edges. Paths returning to the root concatenate whole monomials, which proves the formula by the Neumann series. This includes $d=1$.

For small $t$ write
$$
 I-t\sum X_i = Z\left(I-\sum_i b_i(I+b_i)^{-1}\right)
$$
where $Z\in M_D(\mathbb C)$ is near identity and $b_i\in M_D(\mathcal A_i)$ have entrywise mean zero and are near zero. Indeed work in the Banach direct sum of scalar matrices and centered marginal matrices, separating each marginal expression on the right into its scalar and centered parts. At $(I,0,\ldots,0)$ the derivative is $(\dot Z,(-\dot b_i)_i)$, an isomorphism. The complex inverse function theorem applies. In a small ball the inverse of the parenthesis equals
$$
 I+\sum_{l\ge1}\sum_{i_1\ne i_2\ne\cdots\ne i_l} b_{i_1}\cdots b_{i_l}
$$
where only adjacent inequalities are imposed. The series converges absolutely. If $S$ denotes the series and $S_i$ its terms starting with $i$, then $S_i=b_i(S-S_i)$, proving the formula. Multiply on the right by $Z^{-1}$. Every entry of every product is a sum of reduced words. Thus $D^2$ entries of $b_i$ suffice to span the required space for color $i$.

**On the disk.** For each fixed color $i$ take all contexts $y,x$ of reduced centered marginal words on the left and right, possibly empty, with the last color of $y$ and first of $x$ different from $i$ when present. Take the slices
$$
 s_{y,x}(t)=E_i^\circ(y^*G(t)x^*).
$$
Here $E_i^\circ$ is the marginal conditional expectation with its scalar part removed. It takes values in the centered subspace of the marginal algebra by continuity from algebraic words. Equivalently compress left multiplication to $L^2(\mathcal A_i)$ and remove the scalar. For any centered $c\in\mathcal A_i$ the trace pairing with $c$ gives $\tau((y c x)^*G(t))$ by traciality. These are precisely one-slot slices at simple tensor test vectors, whose span is dense in the other slots.

All slices are analytic as marginal-valued functions in the indicated disk. Every determinant of evaluations of $D^2+1$ such slices against $D^2+1$ fixed bounded linear functionals vanishes near zero. By the identity theorem it vanishes throughout the disk. Thus at each $t$ their common span has dimension at most $D^2$ by separation of finite-dimensional subspaces by linear functionals. Orthogonal projection onto its complement in any one slot kills the coefficient tensor, by density of the context tests. This proves the claim. One can enlarge the spaces by adjoints and take an orthonormal self-adjoint basis by ordinary real Gram–Schmidt.

## 3. Excluding excess spectrum

Fix $T=P^*P$ in the free product for a polynomial in the limiting tuples and choose any real $\lambda>\|T\|$. Take $t=\lambda^{-1/d}$. Let $G_{\le l}$ be the reduced word truncation of $G(t)$ at length $l$. It is an algebraic element by §2. If $q=\|T\|/\lambda<1$, the Neumann polynomial up to power $\lfloor l/d\rfloor$ has reduced length at most $l$, so
$$
 \|G(t)-G_{\le l}\|_2\le q^{\lfloor l/d\rfloor+1}/(1-q).
$$
Consequently each residual $(1-T/\lambda)G_{\le l}-1$ and $G_{\le l}(1-T/\lambda)-1$ has the same bound times $1+q$ in tracial $L^2$. Both have length at most $l+d$ and use **one fixed finite alphabet independent of $l$**. Expand $T$ once in reduced words. At a junction with a reduced term of $G_{\le l}$, successive scalar cancellations can be followed by at most one centered multiplication, which ends the reduction. Include the centered products of the finitely many letter pairs in both orders and take the self-adjoint span as above. The scalar case $T=0$ is immediate with the same reasoning.

To pass to matrices use the quotient of bounded matrix sequences by those tending to zero in norm. For each color, strong convergence of its original tuple with faithful limiting trace supplies a trace-preserving (in the sense of ordinary limits of normalized traces) isometric unital star homomorphism of its generated marginal algebra into this quotient after random conjugation. This follows first on polynomials, then by completion. The maps extend algebraically to the unital algebraic free product. No continuity for the reduced product norm is assumed. The norm of a sequence class is its limsup norm. The finite sums of reduced words have unique coefficients in the trace Hilbert space by faithfulness of marginal traces.

For any fixed finite centered self-adjoint orthonormal marginal alphabet take bounded deterministic matrix representatives before conjugation. They can be chosen self-adjoint by taking real parts, centered by subtracting normalized traces, and exactly orthonormal for large $n$ by multiplying by the inverse square root of their real Gram matrix tending to identity. All adjustments vanish in operator norm. Apply (H') at each positive length to the normalized coefficient tensors of each residual. In the quotient the norm of the residual image is therefore bounded, almost surely, by
$$
 C(1+l+d)^C\sqrt{1+l+d}\ (1+q)q^{\lfloor l/d\rfloor+1}/(1-q).
$$
Here we used Cauchy–Schwarz over lengths and orthogonality of reduced tensors. Both images eventually have norm below one. Thus the image of $1-T/\lambda$ has a left and a right inverse in the quotient, hence is invertible there.

There is a quantifier issue if we do this separately for uncountably many $\lambda$. For each $\lambda$ choose one sufficiently large $l$ giving residual bounds below $1/4$ almost surely. The quotient norms of the image of $T$ and this fixed $G_{\le l}$ are bounded deterministically by sums of products of marginal norms. Thus the same approximate inverse gives both residuals below one on a deterministic open interval about $\lambda$, by the triangle inequality. Take a countable subcover of $(\|T\|,\infty)$. This excludes all excess spectrum of the positive image at once, giving $\limsup\|P_n\|\le\|P\|$.

For fixed matrix coefficients apply the same proof in a matrix algebra over the free product, using one path construction with a root for each matrix index, private paths per monomial entry from its source to its destination, and taking the root submatrix of the inverse. Apply the slice argument to all entries together. Use the normalized matrix trace tensored with $\tau$, and bound the norm of each residual matrix by its fixed size times the largest entry norm. Entrywise $L^2$ norms lose at most the square root of this size. The amplification of the sequence quotient at fixed size is the quotient of the amplified sequences, by entrywise membership in its norm-null ideal. All losses are fixed and the residual still tends to zero.
