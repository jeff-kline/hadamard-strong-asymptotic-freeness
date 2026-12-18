# Fix log: paper/main.tex

Date: 2026-12-17. Base: commit d098d8d (clean tree). Sources of the work list: audit/reports/e2e-manuscript-audit.md (IDs P, A, S, C, H, FLAG), audit/reports/claims-consistency.md (IDs prefixed CC-: F3.4, H1), audit/approved-prose-2026-12-17.md (final abstract). Files written: paper/main.tex, this log, and build output. Line numbers "old" refer to main.tex at d098d8d (pristine copy kept outside the repo for diffing); "new" refers to the file after all edits.

Status key: APPLIED, MOOT, SKIPPED, DISPUTED.

## Entries

### ABSTRACT (approved-prose, final section): APPLIED
- Location: abstract environment, old l.44-50 (4 paragraphs) -> new l.44-48 (3 paragraphs).
- Old: "The eigenvalues of two Hermitian matrices do not determine the eigenvalues of their sum; the relative orientation ... builds inverses at every word length from one fixed finite set of elements of each matrix algebra."
- New: the "Final abstract, approved by the author 2026-12-17" verbatim, inserted by script from audit/approved-prose-2026-12-17.md (no retyping). Script check: 3/3 paragraphs identical after whitespace normalization; approved text is pure ASCII.

### A1 (old abstract, last sentence): MOOT
- The sentence "...builds inverses at every word length from one fixed finite set of elements of each matrix algebra" is not in the approved final abstract, which drops the method sentence.

### A7 (old abstract, paragraph 2 grammar): MOOT
- "suffice, about n log2 n random bits" is replaced by the approved "suffice, requiring about $n\log_2 n$ random bits".

### CC-H1 (14 WRITING-FLAG comments): APPLIED
- Old l.58, 182, 186, 215, 260, 286, 311, 405, 424, 463, 468, 481, 489, 505 (flags 1-14). Standalone comment lines (flags 2, 14, 11, 12, 13) deleted; trailing " % WRITING-FLAG n" removed from the others (flags 1, 3-10). A trailing comment and a line end both produce one space, so the typeset text is unchanged. `grep -c WRITING-FLAG paper/main.tex` = 0.
- "Draft" kept in the running head (l.11) and in the date line (l.38), as instructed.

### A5(a) + C1 (Voiculescu: mode of convergence), intro paragraph 1: APPLIED
- Location: old l.54 -> new l.52.
- Old: "Voiculescu~\cite{Vo} showed that the eigenvalue distribution of $A_n+VB_nV^*$ then converges"
- New: "Voiculescu~\cite{Vo} showed that the expected eigenvalue distribution of $A_n+VB_nV^*$ then converges"

### A5(b) (several tuples need extra signs), intro paragraph 1: APPLIED
- Location: old l.54 -> new l.52.
- Old: "and for several tuples conjugated together (Theorem~\ref{thm:main})."
- New: "and, using additional random diagonal sign matrices, for several tuples conjugated together (Theorem~\ref{thm:main})."

### C1 (Voiculescu citation) + task item 3, intro paragraph 3: APPLIED
- Location: old l.58 -> new l.56.
- Old: "...conjugated by independent Haar unitary matrices, are asymptotically free in normalized trace."
- New: "...conjugated by independent Haar unitary matrices, are asymptotically free in expectation, that is, in expected normalized traces."
- No theorem number added; \cite{Vo} and its bibitem unchanged. "deterministic matrices" kept (C1 raised "Hermitian" only as a question; Voiculescu's setting is not limited to Hermitian inputs, so no change). Open for the author, as C1 says: confirm which theorem of [Vo] is meant.

### H1 (D clash, matrix size), Theorem 1: APPLIED (rename D -> N)
- Location: old l.87 -> new l.85.
- Old: "for every $D\ge1$ ... coefficients in $M_D(\C)$ ... $(\mathrm{tr}_D\otimes\tau_n)(P)$ ... $(\mathrm{tr}_D\otimes\tau)(P(t))$ ... $\mathrm{tr}_D$ is the normalized trace on $M_D(\C)$"
- New: same with N: "$N\ge1$", "$M_N(\C)$", "$\mathrm{tr}_N$" (5 occurrences).
- Grep before rename: N occurs only in the Anderson-Farrell quotation (intro, l.61-65), as AF's matrix order; no other N. Further D -> N renames in Sections 2, 6 and 7 are logged below.

### A4 + CC-F3.4 (novelty sentence after Theorem 1): APPLIED
- Location: old l.90 -> new l.88.
- Old: "...of their Corollary~3.2: the new content is the convergence of operator norms, for arbitrary deterministic inputs and noncommuting tuples."
- New: "...of their Corollary~3.2: to our knowledge, the convergence of operator norms, for arbitrary strongly convergent deterministic inputs, including noncommuting tuples, is new."

### S1 + task item 6 (Corollary 3 statement, arbitrary coupling of rows): APPLIED
- Location: old l.101-103 and l.109 -> new l.99-103 and l.107.
- Old: "Let $(X_i,Y_i)_{i\ge1}$ be independent copies of a bounded pair of real random variables; the two coordinates may be arbitrarily dependent, including $X_i=Y_i$. Put A_n=diag(X_1,...,X_n), B_n=U_n diag(Y_1,...,Y_n) U_n^*." ... "No independence across dimensions is necessary, and the conclusion holds also for fixed matrix coefficients."
- New: "Let $(X,Y)$ be a bounded pair of real random variables; the two coordinates may be arbitrarily dependent, including $X=Y$. For each $n$ let $(X^{(n)}_i,Y^{(n)}_i)_{1\le i\le n}$ be independent copies of $(X,Y)$, and put A_n=diag(X^{(n)}_1,...,X^{(n)}_n), B_n=U_n diag(Y^{(n)}_1,...,Y^{(n)}_n) U_n^*. The rows for different $n$ may be coupled arbitrarily; for example, they may be initial segments of one sequence." ... "The conclusion holds also for fixed matrix coefficients."
- The dropped clause "No independence across dimensions is necessary" is now carried by the coupling sentence. Matches the e2e audit's proposed text. Note: the task brief called this "per S2"; in the e2e audit the Corollary 3 item is S1 (S2 is Lemma 4.2), and S1 was applied here.

### CC-F3.4 (novelty sentence after Corollary 3): APPLIED
- Location: old l.112 -> new l.110.
- Old: "Corollary~\ref{cor:diag} is the strong form of Anderson and Farrell's Corollary~3.7, including dependent pairs. The signs..."
- New: "Corollary~\ref{cor:diag} is the strong form of Anderson and Farrell's Corollary~3.7, including dependent pairs. To our knowledge it has not appeared before, apart from the independent two-point case noted in Section~\ref{sec:earlier}. The signs..."
- Added \label{sec:earlier} to "\subsection{Method and earlier work}" (new l.124) for this reference. The two-point exception is the Jiang / Jiang-Xu case already described in that subsection; it keeps the bounded claim consistent with the paper's own credits.

### A3 + task item 4 (AF trace-form credit): APPLIED
- Location: old l.127 -> new l.125.
- Old: "...; the trace (moment) form of Theorem~\ref{thm:main} is due to Anderson and Farrell."
- New: "...; the convergence of expected normalized traces in Theorem~\ref{thm:main}, for normalized Hadamard matrices, follows from Anderson and Farrell's Corollary~3.2 and Proposition~2.6 (see also their Remark~3.10.1 for bounded flatness)~\cite{AF}."
- Remark 3.10.1 was checked in the local AF text (reviews/k1-check-2026-12-17/priority-amp/src/1302.5688.txt, l.651-657): "it suffices merely ... to have H/sqrt(N) unitary ... and max |H(i,j)| be a bounded function of N".

### A2 (Method paragraph: probabilistic form of the word bound): APPLIED
- Location: old l.129 -> new l.127.
- Old: "is bounded by a polynomial in $l$, uniformly in the dimension (Section~\ref{sec:words})."
- New: "is bounded by a polynomial in $l$, outside an event of probability at most $2n\,2^{-2\lceil\log^2n\rceil}$, which is summable in $n$, for each preselected coefficient tensor (Section~\ref{sec:words})."
- h is not defined in the introduction, so it is written out as $2\lceil\log^2n\rceil$, as in (H').

### A6 (faithful traces in the "independent interest" paragraph): APPLIED (optional, one-line)
- Location: old l.131 -> new l.129.
- Old: "from finitely many tracial $C^*$-algebras"
- New: "from finitely many $C^*$-algebras with faithful tracial states"

### H13 ("marginal" undefined), Section 2: APPLIED (optional, one-line)
- Location: old l.143 -> new l.141.
- Old: "The index $i$ of a marginal algebra is called its \emph{color}."
- New: "Each $\A_i$ is called a \emph{marginal algebra}, or simply a \emph{marginal}, and its index $i$ is called its \emph{color}."
- The suggested matrix-side counterpart was not added: Lemma 7.1 already defines "marginal polynomial evaluations" in place.

### H1 (D clash, matrix size), Section 2 sequence quotient: APPLIED (rename D -> N)
- Location: old l.147 -> new l.145. "For fixed $D$, the amplification $M_D(\mathcal Q)$" -> "For fixed $N$, the amplification $M_N(\mathcal Q)$".

### H4 (V clash: transitions vs conjugators), Sections 3-4: APPLIED (rename V_i -> \Theta_i)
- Old l.161, 163 (Section 3) and l.208, 210, 215, 218 (Section 4) -> new l.159, 161, 205, 207, 212, 215.
- "$V_1,\ldots,V_r$" -> "$\Theta_1,\ldots,\Theta_r$"; "(V_i)_{a(b_i),a(b_{i+1})}" -> "(\Theta_i)_{...}"; "$V_i\in\{U,U^*\}$" -> "$\Theta_i\in\{U,U^*\}$"; "D_{b_i}V_i\bigr)" -> "D_{b_i}\Theta_i\bigr)"; "the transition $V_i$ goes from" -> "the transition $\Theta_i$ goes from"; "\prod_iV_i[y_...]" -> "\prod_i\Theta_i[y_...]".
- Grep before: \Theta unused. Diff check: 7 transition occurrences changed, 7 \Theta now; V_{ (10) and V_n (19) counts unchanged, so no conjugator was touched.

### H5 (W clash: weight vs signed permutation), Section 3: APPLIED (rename W(\pi) -> \Omega(\pi))
- Old l.163, 178 -> new l.161, 176. "W(\pi)=\sum..." -> "\Omega(\pi)=\sum..."; "$|W(\pi)|\le" -> "$|\Omega(\pi)|\le". Grep before: \Omega unused; W(\pi) occurred only these 2 times.

### FLAG 3 (leaf count expansion), proof of Lemma 3.1: APPLIED (optional, one sentence, from the e2e audit's verified text)
- Location: old l.186 -> new l.183.
- Inserted after "...at most as many unmarked leaves as incidences at marked vertices.": "Indeed, each maximal path of unmarked vertices that contains a leaf contains exactly one, since the graph is connected and has a marked vertex, and its other end is joined to a marked vertex by an edge not used by any other such path." ("G" in the audit's wording replaced by "the graph", since G denotes (G) and G(t) in the paper.)

### H3 (b overloaded), part 1, proof of Lemma 3.1: APPLIED (rename count b -> \gamma)
- Location: old l.195 -> new l.192.
- Old: "let $b$ be the number of other edge occurrences ... at most $n(K/\sqrt n)^b$, in place of the naive $n^2(K/\sqrt n)^{b+1}$."
- New: "let $\gamma$ be the number ... $n(K/\sqrt n)^\gamma$ ... $n^2(K/\sqrt n)^{\gamma+1}$."
- Grep before: \gamma unused. \beta (the e2e suggestion) was not used because Section 9 uses \beta for a projection trace. Blocks b_i in Section 3 unchanged.

### H2 (L clash: endpoints vs L=O(log^2 n)), Section 4.1: APPLIED (rename (i,L),(i,R) -> (i,-),(i,+))
- Old l.215, 218, 220 -> new l.212, 215, 217. Endpoints "(i,L)","(i,R)","(i+1,L)" -> "(i,-)","(i,+)","(i+1,-)"; labels "x_{i,L},x_{i,R}" -> "x_{i,-},x_{i,+}", "y_{i,R},y_{i+1,L}" -> "y_{i,+},y_{i+1,-}", "$x_{i,L}$" -> "$x_{i,-}$". Grep after: no ",L}", ",R}", ",L)", ",R)" remain; every $L$ meaning O(log^2 n) unchanged.

### S2 (Lemma 4.2 statement omits polynomial-in-L factors): APPLIED
- Location: old l.250-254 -> new l.247-254.
- Old: "(G): n^{v-e-r/2} K^{O(1+d+s+e)} n^{-(s-8e)_+/64}. Here and below, factors polynomial in $L$ per exceptional position are harmless." (sentence inside the lemma)
- New: "(G): (CL)^{O(1+d+s+e)} n^{v-e-r/2} K^{O(1+d+s+e)} n^{-(s-8e)_+/64}, where $C$ is an absolute constant." The sentence moved after the lemma: "Here and below, factors polynomial in $L$ per exceptional position are harmless; in~\eqref{eq:G} they are collected in the first factor."
- Downstream: Proposition 4.3 already carries (C_BKL)^{O(j)} and uses (G) only for the power of n, so nothing else changes.

### P1 (Lemma 4.2 proof split; O(d+s+e) incidences): APPLIED
- Location: old l.257, 260 -> new l.257, 259.
- Added at the start of the proof: "The proof is completed at the end of Section~\ref{sec:compressed}."
- Old: "This marks $O(d+s+e)$ incidences, since all vertices outside the large input components and the merges have degree at most four and the exceptional total degree is $O(d+e)$."
- New: "This marks $O(d+s+e)$ incidences. Indeed, large input components contain at most $3d$ slots, hence at most $6d$ endpoints, each with one transition incidence. The at most $2s$ endpoints of counted single edges and the at most $2e$ merged vertices outside large components lie in two-edge components, so each has transition degree at most four. Each marked vertex has at most as many neighbours as incidences, and a neighbour outside the large components again has transition degree at most four."
- Content is the e2e audit's justification. The optional move of the statement to the end of Section 4.4 was not done (the pointer suffices).

### H9 ("clean pair" used before definition): APPLIED
- Section 4.4, old l.272 -> new l.271: after "Every remaining unmarked vertex is a pair (a two-edge component) with two distinct compressed neighbours." inserted "Call an unmarked two-edge component a \emph{clean pair}; its normalized input factor is the \emph{clean pair factor}."
- Section 5.3, old l.324 -> new l.323: "A \emph{clean pair} is an unmarked two-slot input component in that expansion." -> "Recall from Section~\ref{sec:compressed} that a clean pair is an unmarked two-slot input component in that expansion."

### H1 (D clash, matrix size), Section 6.1: APPLIED (rename D -> N)
- Old l.389, 395, 399, 407 -> new l.388, 394, 398, 406. "M_D(\A_i)$, for one fixed $D$" -> "M_N(\A_i)$, for one fixed $N$"; "Z\in M_D(\C)" -> "Z\in M_N(\C)"; "M_D(\A_i)" (for the b_i) -> "M_N(\A_i)"; "$D^2$" (2x) -> "$N^2$"; "$D^2+1$" (2x) -> "$N^2+1$". Done by a script restricted to lines 387-407.

### H3 (b overloaded), part 2, Section 6.1: APPLIED (rename b_i -> g_i)
- Old l.393-405 -> new l.392-404. "b_i(I+b_i)^{-1}" -> "g_i(I+g_i)^{-1}"; "b_i\in" -> "g_i\in"; "(-\dot b_i)_i" -> "(-\dot g_i)_i"; "b_{i_1}\cdots b_{i_l}" -> "g_{i_1}\cdots g_{i_l}"; "S_i=b_i(S-S_i)" -> "S_i=g_i(S-S_i)"; "entries of $b_i$" (2x) -> "entries of $g_i$".
- Grep before: g_i unused. b_i count went 15 -> 8; the 7 removed are exactly these, and the blocks b_i (Section 3) and slot indices D_{b_i} (Section 4) are unchanged.

### P2 (linearization formula holds for small |t|): APPLIED (optional, one-line)
- Location: old l.389 -> new l.388. "\emph{Linearization.} Realize $G(t)$ as" -> "\emph{Linearization.} For $|t|$ small, realize $G(t)$ as".

### FLAG 8 (slices near zero): APPLIED (optional, one-line clarity)
- Location: old l.405 -> new l.404. "Near zero every slice lies in the span of the entries of $g_i$." -> "...of the entries of $g_i$, taken at that $t$, since inner products of reduced simple tensors factorize."

### FLAG 9 (residual alphabet): APPLIED (optional, one-line)
- Location: old l.424 -> new l.423. "Include the centered products of the finitely many letter pairs in both orders" -> "Include the centered products of the finitely many letter pairs (one letter of the reduced expansion of $T$, one of $E_i(t)$) in both orders".

### H10 + task item 5 (hand-typed numbers in section titles): APPLIED
- Old l.440 -> new l.439: "\section{Proof of Theorem~1}\label{sec:proof}" -> "\section{Proof of the main theorem}\label{sec:proof}".
- Old l.480 -> new l.478: "\subsection{Proof of Corollary~2}" -> "\subsection{Proof of the two-matrix corollary}".
- The e2e audit proposed \texorpdfstring{\ref}; the task required number-free, \ref-free titles, which were used instead. No other title contains a number.

### FLAG 10 (permutation coupling for Azuma), proof of Lemma 7.2: APPLIED (optional, one sentence)
- Location: old l.463 -> new l.462.
- Old: "Two choices for an image can be coupled by transposing the two values in the remaining completion including that image."
- New: "Conditionally on the images already exposed, swapping two possible values for the next image in every completion is a measure-preserving bijection between the completions taking either value there, and paired completions differ by one transposition."

### P5 (Lemma 7.2 applied to n-dependent coefficients), Section 7.3: APPLIED
- Location: old l.469 -> new l.467. Inserted after "...once the polynomials are restricted to rational coefficients.": "Each such product is a finite linear combination of monomials in the conjugated inputs whose coefficients are deterministic, bounded, and determined by fixed data and the marginal traces at size $n$, so Lemma~\ref{lem:conc} applies termwise."

### H1 (D clash, matrix size), Section 7.4: APPLIED (rename D -> N)
- Old l.476, 478 -> new l.474, 476. "faithful on $M_D(\A)$" -> "faithful on $M_N(\A)$"; "all matrix dimensions $D$" -> "all matrix dimensions $N$".
- After all H1 renames: no M_D, tr_D, $D$ or D^2 remain; D_{ (11), D_k, D_0, D_1, D_b, D_i, D^{(N)} counts are unchanged from the original.

### P6 (Corollary 2 proof: moments; spectrum = support), Section 7.5: APPLIED
- Old l.482 -> new l.479: "...for every scalar polynomial $p$, by continuity. Hence" -> "...by continuity; weak convergence with uniformly bounded spectra also gives convergence of all moments. Hence".
- Old l.484 -> new l.481: "Then $\|p(a+b)\|\le1/4$, so almost surely eventually" -> "Then, since $\tau$ is faithful, the spectrum of $a+b$ is the support of $\mu_A\boxplus\mu_B$, so $\|p(a+b)\|\le1/4$; hence almost surely eventually".

### H7 (sigma convention), Section 8: APPLIED
- Location: old l.490 -> new l.486. "with $P_\sigma$ the permutation matrix of a uniform permutation $\sigma$ and $S$" -> "with $P_\sigma$ the permutation matrix of a uniform permutation $\sigma$, so that $P_\sigma e_k=e_{\sigma(k)}$, and $S$".
- The optional rename of the Section 4 coarsening sigma: SKIPPED (see below).

### P3 + task item 6 (Corollary 3 proof: per-n law equality vs a.s.; independent sigma_n; Hoeffding; transfer to any coupling): APPLIED
- Location: old l.496-498 -> new l.492-498.
- Old paragraph 2: "The pairs have marginal strong limits almost surely: ... Hence for each $n$ the pair $(A_n,B_n)$ has the same law as $(W_n\diag(X)W_n^*, ...)$, and the permutation version applies conditionally on the pairs."
- Old paragraph 3: "To allow any coupling across sizes, first take independent rows across sizes ...; such rows still have marginal strong limits almost surely. ... With independent rows the events $E_n$ are independent, ... The first Borel--Cantelli lemma transfers this to any coupling."
- New paragraph 2: defines rows $X^{(n)},Y^{(n)}$; states the per-n equality of laws (as a display, to avoid an overfull line) "with $W_n$ independent of the row"; adds "Equality of laws at each fixed $n$ does not by itself transfer almost sure convergence, so we argue as follows."
- New paragraph 3: independent rows across sizes and signed permutations $W_n$ independent across $n$ and of the rows; marginal strong limits via "almost surely every entry lies in the support ...; and for each test function in a countable dense family Hoeffding's inequality gives summable deviations of the empirical averages, so the empirical measures ... converge weakly ... almost surely"; the permutation version conditionally on the rows; $E_n$ defined in that model; "The events $E_n$ are independent and almost surely occur only finitely often, so the second Borel--Cantelli lemma gives $\sum_n\PP(E_n)<\infty$. Since $\PP(E_n)$ depends only on the law at size $n$, which equals the law of $(A_n,B_n)$ under any coupling of the rows, the first Borel--Cantelli lemma gives the conclusion for every coupling, including initial segments of one sequence." Closing sentence (intersect over countable families) unchanged.
- Route checked against general/README.md "Scope and limits": condition on bounded i.i.d. diagonal lists, common permutation preserves the law, independent rows first, second Borel-Cantelli, then first Borel-Cantelli for any coupling.

### H7 + H8 + H6 (Section 9: W_n = P_sigma; 1-based DFT; P_n -> Pi_n): APPLIED
- Location: old l.506, 508 -> new l.505, 507.
- H7: inserted "Write $W_n=P_\sigma$, where $\sigma$ is a uniform permutation and $P_\sigma e_k=e_{\sigma(k)}$."
- H8: "$(U_n)_{jk}=n^{-1/2}\omega^{jk}$ ... indices $0\le j,k<n$ ... $(U_n\mathbf 1)_j=n^{-1}\sum_k\omega^{jk}$ equals $1$ for $j=0$" -> "$(U_n)_{jk}=n^{-1/2}\omega^{(j-1)(k-1)}$ ... indices $1\le j,k\le n$ ... $(U_n\mathbf 1)_j=n^{-1}\sum_k\omega^{(j-1)(k-1)}$ equals $1$ for $j=1$". e_1 and {1,...,m} kept.
- H6 (rename P_n -> \Pi_n, Section 9 only): "$P_n=W_nA_nW_n^*$" -> "$\Pi_n=W_nA_nW_n^*$"; "$P_nQ_nP_ne_1=e_1$" -> "$\Pi_nQ_n\Pi_ne_1=e_1$"; "compression $P_nQ_nP_n$" -> "compression $\Pi_nQ_n\Pi_n$"; "$\|P_nQ_nP_n\|\to" -> "$\|\Pi_nQ_n\Pi_n\|\to". Grep before: \Pi unused. P_n count 14 -> 7; the 7 in Sections 6.2 and 7.4 (polynomial evaluation) unchanged.

### P4 (ERROR: Proposition 4 proof, last sentence): APPLIED
- Location: old l.508 -> new l.507.
- Old: "Without the signs, the norm equals one with probability tending to $1/4$, so it does not converge to $3/4$ in probability."
- New: "Without the signs, the norm equals one with probability at least $m/n$, which tends to $1/4$, so it does not converge to $3/4$ in probability."
- The Proposition 4 statement was already correct and is unchanged.

### C1 (Voiculescu citation): APPLIED (see the intro entries above)
- Mode of convergence added at both intro locations. No theorem number added and the reference kept, as instructed. The author still has to confirm which theorem of [Vo] is meant; this lane did not open the source.

### C2 (cite AF Remark 3.10.3 beside Proposition 4 / Corollary 3): SKIPPED
- This would add a new citation claim, not fix wording or notation. The text exists (local AF text l.667-670: for diagonal inputs in Corollary 3.5, an unsigned permutation suffices for asymptotic liberation), so the author can add it later.

### C3 (AF bibliography arXiv-only): SKIPPED
- The e2e audit recommends leaving it unchanged unless a journal version is verified. No action.

### H7 optional part (rename the Section 4 coarsening sigma): SKIPPED
- sigma is used as a coarsening throughout Sections 4-5 (e = v-|sigma|, the triple (pi,rho,sigma), "transition sum on sigma"). After the required fixes, sigma is defined locally in Sections 8 and 9, so the clash is between distant sections. A many-occurrence rename was not judged a one-line fix.

### H11 (mixed theorem counters): SKIPPED
- Changing counters renumbers all results and requires README and report cross-checks. This is not a one-line fix.

### H12 (other overloads: t, Z, S, q, c, e, a): SKIPPED
- The minimal suggestion (rename the spectral parameter t in Section 6) touches more than twenty occurrences, including G(t), E_i(t) and s_{y,x}(t). The task's required rename list did not include it, and the overloads are section-local.

### Pre-existing text noted, not changed
- "candidates" in the proof of Lemma 3.1 (old l.193, new l.190; matching candidates) is mathematical usage from before these edits; no new process-history word was added (grep of added lines is clean).

## Verification

- `make paper`: exit 0. build/main.log: 0 "undefined", 0 "Rerun to", 0 Overfull; the 2 Underfull boxes are in the unchanged bibliography (Jiang-Xu entry), and the original source compiled separately shows the same 2.
- `pdffonts paper/main.pdf`: 18 fonts, all Type 1; 0 Type 3.
- `grep -c WRITING-FLAG paper/main.tex` = 0.
- Abstract: script (~/.venvs/claude/bin/python -I) extracts the "Final abstract" section of audit/approved-prose-2026-12-17.md and the abstract environment of main.tex, normalizes whitespace per paragraph, and compares: 3/3 paragraphs, MATCH.
- PDF: 20 pages (was 19). pdfinfo Title "Strong asymptotic freeness with less randomness".
- Rename checks: occurrence counts before and after for D_{, D_k, D_0, D_1, D_b, D_i, D^{(N)}, V_{, V_n, Q_n, e_1 are unchanged; changed counts match the logged renames exactly (b_i -7, P_n -7, sigma +6 from the new conventions).
- Git: only paper/main.tex, paper/main.pdf (make output) and this log changed; no git state changes.

## Summary

- APPLIED (32 distinct IDs, 37 log entries): ABSTRACT, CC-H1, CC-F3.4 (2 sentences), P1, P2, P3, P4, P5, P6, S1, S2, A2, A3, A4, A5 (a and b), A6, C1, H1 (Thm 1, Sec 2, Sec 6.1, Sec 7.4), H2, H3 (2 parts), H4, H5, H6, H7 (Sec 8, Sec 9), H8, H9, H10, H13, FLAG 3, FLAG 8, FLAG 9, FLAG 10.
- MOOT (2): A1, A7 (the old abstract was replaced by the approved final abstract).
- SKIPPED (5): C2, C3, H7-optional (coarsening rename), H11, H12.
- DISPUTED (0).
- Renames: D -> N (matrix size; Thm 1 new l.85, Sec 2 l.145, Sec 6.1 l.388-406, Sec 7.4 l.474-476); V_i -> \Theta_i (transitions; l.159-161, 205-215); W(\pi) -> \Omega(\pi) (l.161, 176); b -> \gamma (count in proof of Lemma 3.1, l.192); (i,L),(i,R) -> (i,-),(i,+) and x_{i,L}... -> x_{i,-}... (Sec 4.1, l.212-217); b_i -> g_i (Sec 6.1, l.392-404); P_n -> \Pi_n (Sec 9, l.505-507).
- Build: make exit 0; 0 undefined, 0 rerun, 0 overfull; no Type 3 fonts; 20 pages.
- Abstract match: MATCH (3/3 paragraphs, whitespace-normalized).
