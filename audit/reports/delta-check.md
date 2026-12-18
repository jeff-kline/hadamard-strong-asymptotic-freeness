# Delta check: edits to paper/main.tex, 506e2e5 -> d73331e

Date: 2026-12-17. Read-only examiner; this file is the only write. No git state changes, no `make`.

Scope: `git diff 506e2e5 d73331e -- paper/main.tex` (18 hunks at default context, 63+/64-). Checked against audit/inputs/general/*.md, audit/inputs/diagonal/*.md, audit/reports/e2e-manuscript-audit.md (IDs P, A, S, C, H, FLAG) and audit/reports/claims-consistency.md (IDs F, H). The fix log was read only after every verdict below was formed. Provenance: `git show 506e2e5:paper/main.tex | shasum -a 256` = 394b6deb..., the file the e2e audit examined. The fix log names base d098d8d; its main.tex and README.md are identical to 506e2e5's (`git diff --stat` empty).

Line numbers "l." refer to main.tex at d73331e.

## 1. Hunk verdicts

A hunk's verdict is the worst verdict among its sub-items.

### Hunk 1 (@@ -41,21): abstract, intro paragraph 1, Voiculescu credit. CORRECT
- Abstract (l.44-48): "...Voiculescu showed that free probability predicts the limiting eigenvalue distribution..." through "...Without the random signs, the conclusion fails for the discrete Fourier matrix." This equals the final approved abstract word for word (see §3). A1 and A7 are moot because the method sentence is gone.
- l.52: "Voiculescu showed that the expected eigenvalue distribution of $A_n+VB_nV^*$ then converges" and "and, using additional random diagonal sign matrices, for several tuples conjugated together". These are A5(a) and A5(b). Both are correct: [Vo] is an expectation result, and Theorem 1 needs $D_{i,n}$ for colors beyond $*,0$.
- l.56: "asymptotically free in expectation, that is, in expected normalized traces." C1/A5a, correct. FLAG 1 comment removed.

### Hunk 2 (@@ -84,10): Theorem 1 D->N; novelty sentence. CORRECT
- l.85: $N\ge1$, $M_N(\C)$, $\mathrm{tr}_N$ (H1). Consistent.
- l.88: "to our knowledge, the convergence of operator norms, for arbitrary strongly convergent deterministic inputs, including noncommuting tuples, is new." This applies A4 and CC-F3.4. "To our knowledge" keeps it a bounded claim, matching P1-SEARCH-LOG ("General theorem: NONE LOCATED"). The two-point diagonal special case is known, but that does not make the general claim false, and the paper credits it at l.131.

### Hunk 3 (@@ -98,18): Corollary 3 statement; second novelty sentence. CORRECT
- l.99-103: "For each $n$ let $(X^{(n)}_i,Y^{(n)}_i)_{1\le i\le n}$ be independent copies of $(X,Y)$ ... The rows for different $n$ may be coupled arbitrarily; for example, they may be initial segments of one sequence." This is S1 verbatim. The stronger statement is exactly what the §8 proof establishes; see hunk 18. The diagonal note (theorem.md) states the nested case and says "No independence across dimensions is necessary"; general/README "Scope and limits" licenses any coupling. Deleting the orphaned clause "No independence across dimensions is necessary" is right.
- l.110: "To our knowledge it has not appeared before, apart from the independent two-point case noted in Section~\ref{sec:earlier}." This is bounded and consistent with the P1 log ("Diagonal corollary: NONE LOCATED (trace level only ...)"). The PDF renders the reference as "Section 1.2", which is the subsection that credits Jiang and Jiang–Xu for the two-point case. Correct.

### Hunk 4 (@@ -123,12): label, AF credit, method paragraph, faithful traces. IMPRECISE
- l.124: `\label{sec:earlier}` added. Fine.
- l.125: "the convergence of expected normalized traces in Theorem~\ref{thm:main}, for normalized Hadamard matrices, follows from Anderson and Farrell's Corollary~3.2 and Proposition~2.6 (see also their Remark~3.10.1 for bounded flatness)". This is A3 verbatim. It is now correctly scoped: expectation only, Hadamard only, bounded flatness by the remark. It no longer credits AF with the almost sure trace statement or with $K_n=n^{o(1)}$. CORRECT.
- l.127: "is bounded by a polynomial in $l$, outside an event of probability at most $2n\,2^{-2\lceil\log^2n\rceil}$, which is summable in $n$, for each preselected coefficient tensor". This removes the A2 overstatement ("uniformly in the dimension"). It still omits a quantifier that Proposition 5.1 (H') carries: "for all sufficiently large $n$ depending on $l$ and on the flatness envelope $K_n$". Read literally, the sentence asserts the probability bound at every $n$, and Proposition 5.1 does not. **IMPRECISE (minor).** Suggested fix: "..., for all large $n$ depending on $l$, outside an event ...". The README's Proposition 5.1 bullet already says "for all large n (depending on l)".
- l.129: "finitely many $C^*$-algebras with faithful tracial states" (A6). CORRECT.

### Hunk 5 (@@ -140,11): "marginal" defined; quotient D->N. CORRECT
- l.141: "Each $\A_i$ is called a \emph{marginal algebra}, or simply a \emph{marginal}" (H13). l.145: $M_N(\mathcal Q)$. Both are fine.

### Hunk 6 (@@ -158,9): Section 3 transitions $\Theta_i$, weight $\Omega(\pi)$. CORRECT
- l.159-161: "$\Theta_1,\ldots,\Theta_r$ alternate between $U$ and $U^*$", "$\Omega(\pi)=\sum_{a:\pi\to[n]}\prod(\Theta_i)_{a(b_i),a(b_{i+1})}$". The renames are pure; the blocks $b_i$ are untouched, as intended.

### Hunk 7 (@@ -175,15): Lemma 3.1(iii), FLAG 2 removal, leaf-count sentence. CORRECT
- l.176: "$|\Omega(\pi)|\le K^{O(j)}n^{-d/2-s/64}$" (C). Matches diagonal/core.md.
- l.183: "Indeed, each maximal path of unmarked vertices that contains a leaf contains exactly one, since the graph is connected and has a marked vertex, and its other end is joined to a marked vertex by an edge not used by any other such path." Re-derived. Unmarked vertices have simple degree 1 or 2, so maximal unmarked paths are disjoint. A path holding two $G$-leaves would be all of $G$, which contradicts the existence of a marked vertex. The far end therefore has degree 2 and, by maximality, a marked neighbour. These edges are distinct for distinct paths, so the count of unmarked leaves is at most the count of incidences at marked vertices. Correct.

### Hunk 8 (@@ -192,7): count $b\to\gamma$ in the proof of (C). CORRECT
- l.192: "let $\gamma$ be the number of other edge occurrences ... at most $n(K/\sqrt n)^\gamma$, in place of the naive $n^2(K/\sqrt n)^{\gamma+1}$". Pure rename; it removes the clash with the blocks $b_i$.

### Hunk 9 (@@ -205,19): Section 4 transitions and endpoint names. CORRECT
- l.205-217: "$\Theta_i\in\{U,U^*\}$", "left endpoint $(i,-)$ and a right endpoint $(i,+)$", "$\Theta_i$ goes from $(i,+)$ to $(i+1,-)$", "$(i,-)$ carries $\delta_{a_i}$ and $(i,+)$ carries $\delta_{b_i}$", and in (twosums) "$C_i[x_{i,-},x_{i,+}]$ ... $\Theta_i[y_{i,+},y_{i+1,-}]$". These match graph.md §1 under the renaming. The sign-character assignment is unchanged; the D factors sit outside $W$, as FLAG 4 verified. FLAG 4 comment removed.

### Hunk 10 (@@ -249,15): (G) with the $(CL)$ factor; proof pointer; incidence count. CORRECT
- l.249-254: "(G) $(CL)^{O(1+d+s+e)}\,n^{v-e-r/2}\,K^{O(1+d+s+e)}\,n^{-(s-8e)_+/64}$, where $C$ is an absolute constant", followed by "Here and below, ... in~\eqref{eq:G} they are collected in the first factor." This is S2 verbatim. The added factor is what the note's "factors polynomial in $L$ per exceptional position are harmless" means: the $(2L)^{O(\cdot)}$ costs, with $L$ as in §4 ($r\le L=O(\log^2n)$).
- **Item (e): does every downstream use still go through? Yes.** (G) is cited in three places.
  - Proposition 4.3 proof, l.285: uses only the power of $n$. Its prefactor $(C_BKL)^{O(j)}$ with $j=1+d+s+e$ absorbs $(CL)^{O(j)}$, taking $C_B\ge C$.
  - §5.6 conclusion, l.353-355: "Combine (G), Proposition 4.3 ...". The bracket $[(C_BKL)^CC_B^{Cl}]^{1+d+s+e}$ absorbs it the same way. It stays $n^{o(1)}$ for fixed $l$ because $L=2hl=O(l\log^2n)$, so the geometric sum and (H') are unaffected.
  - Lemma 7.1, l.450, via Proposition 4.3 at fixed length: $j\le1+3r$ is bounded and $L=O(\log^2 n)$, so the prefactor is $n^{o(1)}$. "$O_m(n^{o(1)})$" still holds.
  - No other use: `grep eq:G` gives l.249, 254, 273, 285, 353.
- l.257: "The proof is completed at the end of Section~\ref{sec:compressed}." (P1). Accurate: l.273 opens "This also completes the proof of (G)".
- l.259: incidence count. Checked step by step.
  - Large components have at most $3d$ slots, hence at most $6d$ endpoints, each with exactly one transition incidence. Every endpoint lies on exactly one $\Theta$.
  - There are at most $2s$ single-edge endpoints and at most $2e$ merged vertices. Outside large components they lie in two-edge components, since one-edge components vanish, so each has transition degree at most 4.
  - Neighbours are bounded by incidences, and a neighbour outside large components again has degree at most 4.
  - Total: $O(d+s+e)$. Correct, and the same argument as the e2e audit's P1.
- Note (not a defect): $C$ is also the letter of the slot matrices $C_i$ in §4. The paper already uses bare $C$ for absolute constants elsewhere (§5, l.310, l.353), so this follows existing convention.

### Hunk 11 (@@ -269,7): "clean pair" defined in §4.4. CORRECT
- l.271: "Call an unmarked two-edge component a \emph{clean pair}; its normalized input factor is the \emph{clean pair factor}." (H9). The term is now defined before its first use in Proposition 4.3 (l.278).

### Hunk 12 (@@ -283,7): FLAG 6 comment removed. CORRECT
- No text change. The exponent bookkeeping at l.285 was re-derived and is correct.

### Hunk 13 (@@ -308,7): FLAG 7 comment removed. CORRECT

### Hunk 14 (@@ -321,7): §5.3 refers back to the definition. CORRECT
- l.323: "Recall from Section~\ref{sec:compressed} that a clean pair is an unmarked two-slot input component". "Two-slot" and "two-edge" agree, because each input edge is one slot.

### Hunk 15 (@@ -386,25): §6.1 linearization, D->N, $b_i\to g_i$, slices. CORRECT
- l.388: "For $|t|$ small, realize $G(t)$ as the root entry of $(I-t\sum_iX_i)^{-1}$ with $X_i\in M_N(\A_i)$" (P2). Correct: the Neumann series needs small $|t|$, and the disk is reached afterwards through the identity theorem applied to the slices of $G(t)$, which is analytic on the whole disk.
- l.392-398: $g_i$ throughout, "$S_i=g_i(S-S_i)$", "the $N^2$ entries of $g_i$". This is a pure rename; the derivative $(\dot Z,(-\dot g_i)_i)$ is still right.
- l.404: "Near zero every slice lies in the span of the entries of $g_i$, taken at that $t$, since inner products of reduced simple tensors factorize." (FLAG 8). Correct; the identity-theorem step does not need the $g_i$ to be independent of $t$.
- l.406: "$N^2+1$ slices", "dimension at most $N^2$". Consistent.

### Hunk 16 (@@ -421,7): residual alphabet. CORRECT
- l.423: "letter pairs (one letter of the reduced expansion of $T$, one of $E_i(t)$)" (FLAG 9). This names the finite set correctly, and the set is independent of $l$.

### Hunk 17 (@@ -437,7): section title. CORRECT
- l.439: "\section{Proof of the main theorem}" (H10). No number and no \ref in the title.

### Hunk 18 (@@ -460,52): Lemma 7.2, §7.3, §7.4, Corollary 2 proof, §8, §9. CORRECT
- **Lemma 7.2, l.462** (FLAG 10): "Conditionally on the images already exposed, swapping two possible values for the next image in every completion is a measure-preserving bijection ..., and paired completions differ by one transposition." Correct. The map $\sigma\mapsto(a\,a')\circ\sigma$ fixes the earlier images, since $a,a'$ are not among them, and it preserves the uniform measure. So the martingale increments are $O(1/n)$, and there are $O(n)$ of them.
- **§7.3, l.467** (P5): "Each such product is a finite linear combination of monomials ... whose coefficients are deterministic, bounded, and determined by fixed data and the marginal traces at size $n$, so Lemma~\ref{lem:conc} applies termwise." Correct. The centering scalars $\tau_n(F)$ are traces of unconjugated deterministic inputs, so they are deterministic and bounded. A fixed finite union bound of summable tails is summable. (Item d.)
- **§7.4, l.474-476**: $M_N(\A)$; "all matrix dimensions $N$". Consistent with Theorem 1.
- **§7.5 title, l.478**: "Proof of the two-matrix corollary". No number.
- **Corollary 2 proof, l.479, 481** (P6; item d).
  - "weak convergence with uniformly bounded spectra also gives convergence of all moments": correct. Polynomials are bounded and continuous on a compact interval that contains every spectrum.
  - "since $\tau$ is faithful, the spectrum of $a+b$ is the support of $\mu_A\boxplus\mu_B$": correct. For a self-adjoint element under a faithful state, the spectrum equals the support of its distribution, and the reduced free product trace is faithful.
- **§8, Permutation version, l.486**: "so that $P_\sigma e_k=e_{\sigma(k)}$" (H7). With this convention, $P_\sigma\diag(x)P_\sigma^*e_{\sigma(k)}=x_ke_{\sigma(k)}$, which is $\diag(x\circ\sigma^{-1})$. The display is correct.
- **§8, Independent pairs, l.492-498** (P3; item b). Checked step by step.
  - The equality of laws at fixed $n$ is correct: a common permutation preserves the law of i.i.d. pairs. The new sentence "Equality of laws at each fixed $n$ does not by itself transfer almost sure convergence" closes the gap P3 identified.
  - "take the signed permutations $W_n$ independent across $n$ and of the rows": this makes the independence of $E_n$ explicit. Each $E_n$ is a measurable function of (row $n$, $W_n$), and these pairs are independent across $n$, so the $E_n$ are independent. $E_n$ is well defined: a deterministic limit ($\tau(P(a,b))$, $\|P(a,b)\|$), a fixed $\eps$, and a Borel function of the size-$n$ pair.
  - Marginal strong limits, entries: countably many entries, each almost surely in the support, so almost surely all are.
  - Marginal strong limits, empirical measures: for a fixed bounded test function, Hoeffding gives tails $2e^{-cn\eps^2}$, which are summable. A countable convergence-determining family on a compact interval gives weak convergence almost surely.
  - Applying the permutation version conditionally on the rows is valid. Theorem 1 allows any coupling of the $W_n$ across $n$, and Fubini applies.
  - Second Borel–Cantelli, contrapositive: the $E_n$ are independent and almost surely finitely often, so $\sum_n\PP(E_n)<\infty$. Correct.
  - $\PP(E_n)$ depends only on the size-$n$ law of $(A_n,B_n)$, which is the same under every coupling of the rows. The first Borel–Cantelli lemma then gives finitely many $E_n$ almost surely for any coupling, including the nested one. Correct.
  - The countable intersection over $P$ with rational coefficients, tolerances and matrix sizes, followed by continuity, is unchanged and correct.
- **§9, l.505-507** (P4, H6, H7, H8; item a). Checked step by step.
  - "Write $W_n=P_\sigma$, where $\sigma$ is a uniform permutation and $P_\sigma e_k=e_{\sigma(k)}$" defines $\sigma$ locally.
  - 1-based DFT: $(U_n)_{jk}=n^{-1/2}\omega^{(j-1)(k-1)}$ with $1\le j,k\le n$. Then $(U_n\mathbf 1)_j=n^{-1}\sum_k\omega^{(j-1)(k-1)}$, which is 1 at $j=1$ and 0 otherwise, so $U_n\mathbf 1=e_1$ and $U_n^*e_1=\mathbf 1$.
  - $Q_ne_1=U_nP_\sigma B_nP_\sigma^*\mathbf 1=U_nP_\sigma B_n\mathbf 1=U_n\mathbf 1=e_1$.
  - $\Pi_n=P_\sigma A_nP_\sigma^*$ projects onto $\mathrm{span}\{e_{\sigma(k)}:k\le m\}$, which is "coordinates $\sigma(\{1,\ldots,m\})$", consistent with the stated convention. $\PP(1\in\sigma(\{1..m\}))=m/n$ exactly.
  - On that event $\Pi_nQ_n\Pi_ne_1=e_1$, and since the norm is at most 1, it equals 1.
  - Last sentence: "with probability at least $m/n$, which tends to $1/4$, so it does not converge to $3/4$ in probability." This fixes the P4 ERROR and matches the statement at l.113. $m/n\ge1/7$ for $n\ge4$, so the failure is bounded away from 0 at every $n\ge4$.
  - $n\ge4$ gives $m\ge1$, as stated.
  - $\Pi_n$ is used consistently in both paragraphs, and no stale $P_n$ remains in §9.

## 2. Renames (full grep of main.tex at d73331e)

| Rename | Occurrences now | Verdict |
|---|---|---|
| D->N (matrix size) | $N$: l.85 (Thm 1), 145, 388, 394, 398, 406, 474, 476; no `M_D`, `tr_D`, `D^2`, bare `$D$` left | clean |
| $V_i\to\Theta_i$ (transitions) | $\Theta$: l.159, 161, 205, 207, 212, 215 only (§3–4); `V_i` bare: none; `V_{` l.76, 83, 119, 412, 446 are all conjugators | clean |
| $W(\pi)\to\Omega(\pi)$ | $\Omega$: l.161, 176 only; `W(` none | clean |
| $b\to\gamma$ (count, proof of (C)) | $\gamma$: l.192 only | clean |
| $(i,L)/(i,R)\to(i,-)/(i,+)$ | no `i,L`, `i,R` left; `x_{i,-}` l.215, 217; every remaining $L$ in §4 is $O(\log^2n)$ | clean |
| $b_i\to g_i$ (§6.1) | $g_i$: l.392, 394, 398, 404 only. Remaining $b_i$: l.159, 161, 165 (blocks, §3) and l.203–212 (`D_{b_i}`, slot indices, §4), both intended | clean |
| $P_n\to\Pi_n$ (§9) | $\Pi_n$: l.505, 507 only; $P_n$: l.412, 415, 434, 470, 472, all polynomial evaluations | clean |

Note (not counted): $N$ also appears at l.61–65 as the Hadamard order in the paraphrase of AF Corollaries 3.2 and 3.7, in AF's own notation, two paragraphs before Theorem 1 uses $N$ for the coefficient size. Both uses carry their intended meaning, and the e2e audit chose $N$ knowing this. Optional: a different letter, e.g. $M_k$, would avoid the overlap.

## 3. Abstract match

Script comparison after whitespace normalization of all three texts: the last section of audit/approved-prose-2026-12-17.md, the abstract environment in main.tex (l.44–48), and README.md l.7–11 (between the status paragraph and "## What is new").
- Paper vs approved: identical (`cmp` exit 0).
- README vs approved: identical (`cmp` exit 0).

## 4. README consistency with the edited paper

Agreements:
- The Proposition 4 bullet (README l.23) states $n\ge4$, the DFT, an unsigned permutation, the "range contains the constant vector" condition, probability "at least $\lfloor n/4\rfloor/n$, which tends to $1/4$", and free limit $3/4$. It matches l.113 and the corrected proof.
- The Proposition 5.1 bullet carries "for all large n (depending on l)" and summably small failure probability. This is consistent, and more precise than paper l.127.
- The "Earlier work" roles for Collins–Male, AF Cor 3.2/3.7/§8, Jiang, Jiang–Xu, Mingo–Speicher, Ricard–Xu and van Handel match the paper.

Findings:
- **R1 (must fix).** README l.30: "The trace (moment) form of Theorem 1 and Corollary 3 is due to Anderson and Farrell; see also Vazquez-Becerra." This is the overstated attribution that A3 removed from the paper. Paper l.125 now credits AF only with "the convergence of expected normalized traces in Theorem 1, for normalized Hadamard matrices". Theorem 1's trace statement is almost sure and allows $K_n=n^{o(1)}$, and AF Cor 3.7 is annealed. Suggested text: "Convergence of expected normalized traces in Theorem 1 (for normalized Hadamard matrices) and in Corollary 3 follows from Anderson and Farrell's results; see also Vazquez-Becerra."
- **R2 (should fix).** README l.22, Corollary 3 bullet: "independent copies of a bounded pair $(X,Y)$ ..., $\mathrm{diag}(X_i)$ and $U_n\mathrm{diag}(Y_i)U_n^*$ converge strongly to free variables." Two problems:
  - (a) "almost surely" is missing; the paper's Corollary 3 says "Almost surely".
  - (b) The nested indexing $X_i$ silently fixes one coupling. The edited statement allows rows coupled arbitrarily across $n$.
  It is not contradictory, but it drops a quantifier and understates the corrected statement.
- **R3 (optional).** README l.15 says "Anderson and Farrell proved asymptotic freeness in normalized trace ..." and l.41 says "Voiculescu proved that ... are asymptotically free". Neither says "in expectation", while paper l.56 and l.125 now do. Unchanged paper l.61 ("produce asymptotic freeness in normalized trace by conjugation") has the same looseness inside the paper. Suggest adding "in expectation" (or "in expected normalized trace") in all three places.

## 5. Hygiene

main.tex at d73331e:
- `WRITING-FLAG`: 0. No `%` comments remain.
- Process words outside "Role of AI": none. "candidates" at l.190 is the combinatorial term for matching candidates; "liberating" and "reviews" appear only in the bibliography and in Role of AI.
- Section titles: no hand-typed numbers and no `\ref` or `\cite` (all 30 sectioning lines checked).
- No grades or ratings.
- PDF (`pdftotext`): no `??`. The new reference renders as "Section 1.2".
- Informational, not counted: the "Draft" running head (l.11) and date line (l.38) are intentional for a draft, per claims-consistency H2 and the fix log. README process wording is confined to the status paragraph, the claim table and `audit/` link paths; "frozen notes" at l.57 is outside the listed word set.

## 6. Comparison with the fix log (read after the verdicts)

The fix log's 32 APPLIED IDs correspond one to one with the hunks above. No edit appears in the diff without a log entry, and no logged edit is missing from the diff. The log's skips (C2, C3, H7-optional, H11, H12) are optional items.

My only disagreement is A2. The log marks it APPLIED with the e2e audit's proposed wording. That wording also omits "for large $n$ depending on $l$", hence my IMPRECISE on hunk 4.

The log's "Downstream: Proposition 4.3 ... nothing else changes" for S2 is right but incomplete. §5.6 also cites (G) directly, and it absorbs the factor; see hunk 10.

The log does not cover README.md, so R1–R3 are outside its scope.

## Summary

HUNKS: 17 CORRECT / 1 IMPRECISE / 0 INCORRECT
RENAMES: CLEAN
ABSTRACT: MATCH
README: FINDINGS (3)
HYGIENE: CLEAN
OVERALL: READY AFTER FIXES (R1 README l.30 trace-form credit [must]; R2 README l.22 Corollary 3 bullet, add "almost surely" and the arbitrary coupling [should]; hunk 4 paper l.127 add "for all large n depending on l" [minor]; R3 "in expectation" in README l.15, l.41 and paper l.61 [optional])
