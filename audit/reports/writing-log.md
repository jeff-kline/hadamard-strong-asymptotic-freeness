# Writing log: paper/main.tex

Writing lane, 2026-12-17. Sources read in full: audit/inputs/general/{README,graph,words,transfer}.md, audit/inputs/diagonal/{README,theorem,norm,core,family}.md, audit/draft-prose-2026-12-17.md. Style model: gaussian-threshold-random-hadamard-rows_release/paper/main.tex (layout only).

Bibliographic metadata check (no new sources added): titles/authors/journal refs of the arXiv items cited in the notes were taken from the arXiv API (export.arxiv.org, ids 1302.5688, 1105.4345, 0909.4277, math/0505302, 2006.08902, 2301.09543, 2507.00346); titles/authors of the two GitHub preprints from main.tex at the pinned commits via `gh api`. Anderson--Farrell has no journal_ref on arXiv, so the entry is arXiv-only.

## Progress
- Title, abstract (verbatim from audit/draft-prose-2026-12-17.md), Section 1 Introduction (statements and Method subsection): general/README.md (Statement, Two-matrix form, Scope and limits, The signs matter, Credit and status), diagonal/theorem.md (statement, Precedents), diagonal/README.md, draft-prose 'Not new'. AF quotes checked against arXiv:1302.5688v4 full text (reviews/k1-check-2026-12-17/priority-amp/src/1302.5688.txt).
- Section 2 Preliminaries: transfer.md §2 (reduced free product, L^2 decomposition), diagonal/theorem.md §3 (orthonormality of reduced words), transfer.md §3 (sequence quotient, unique coefficients), diagonal/norm.md §2 and general/words.md §3 (tensor network contraction, stated as Lemma 2.1).
- Section 3 Closed-walk estimate: diagonal/core.md (whole note).
- Section 4 Signed-permutation graph estimate: general/graph.md §§1-5 (with diagonal/core.md for the coding and bilinear steps).
- Section 5 Norm bound for alternating sums: general/words.md §§1-5; marginal multiplication rule from diagonal/norm.md §1; Proposition 5.6 (no closure) from general/transfer.md §1.
- Section 6 Approximate inverses from finite alphabets: general/transfer.md §2 (Proposition 6.1) and §3 (Proposition 6.2).
- Section 7 Proof of Theorem 1 (expected traces, concentration, trace convergence, norm convergence) and proof of Corollary 2: general/README.md 'Trace convergence and completion of the proof', 'Proof map' (self-adjoint parts) and 'Two-matrix form'; trace-recursion wording follows diagonal/theorem.md §2.
- Section 8 Diagonal model (proof of Corollary 3 via Theorem 1): general/README.md 'Scope and limits'; statement from diagonal/theorem.md (Theorem, Permutation version).
- Section 9 Signs are necessary (proof of Proposition 4): general/README.md 'The signs matter'.
- Role of AI: exact text supplied by the caller. References: only sources cited in the notes.

All sections drafted; none remain.

## WRITING-FLAGs (one per `% WRITING-FLAG n` comment in paper/main.tex)

1. Intro, Collins--Male paragraph. Source: general/README.md "Scope and limits" ("concerns adjoining independent Haar unitaries themselves") and the draft abstract. The wording of CM Theorem 1.4 was not checked against arXiv:1105.4345; the paper's one-sentence paraphrase needs checking against the source.
2. Section 3, sentence after Lemma 3.1 (and Section 5.2, "the transitions alternate between U^* and U"). Source: diagonal/core.md assumes transitions alternate U, U^*; general/graph.md says only "U or U^*" and applies the core.md coding argument to the compressed walk. I checked by routine algebra that in the words.md layout the transitions do alternate (D_iUW C W^*U^*D_i ...), and that parts (i)-(ii) of the lemma do not use the transitions. Added as connective text; please confirm.
3. Section 3, proof of Lemma 3.1 (marks/chains). Source: diagonal/core.md paragraphs 3-4. The leaf count ("at most as many unmarked leaves as incidences at marked vertices, by connectedness and the degree sum") and the reversal argument ("forces a reversal on the other side at its second visit"; "two such interior vertices ... trap ... a separate closed tour") are terse; transcribed as written, not expanded.
4. Section 4.1, sign tests. Source: general/graph.md §1. I made explicit that endpoint (i,L) carries character delta_{a_i} and (i,R) carries delta_{b_i}, and that the even-degree test comes from the signs of W; the note states the tests without naming the endpoint characters. Routine, but an expansion.
5. Section 4.3, end of proof of Lemma 4.3 (G). Source: general/graph.md §3 last paragraph. The K-power marking paragraph is "for clarity" and defers its justification to §4 ("The following more precise chain description justifies the remaining estimate"); the proof of (G) is thus split between §3 and §4 of the note, and the paper mirrors that split. The precise incidence count O(d+s+e) is asserted, not derived.
6. Section 4.5, proof of Proposition 4.4. Source: general/graph.md §5. The exponent bookkeeping n^{-v} n^{c} n^{v-e-r/2} = n^{-d/2-e} and the case split (s<=16e vs s>16e) giving the exponent (d+s+e)/128, and "(n)_v^{-1}<=2n^{-v} since v<=2L", are my routine expansions; the note states the inequalities without derivation.
7. Section 5.1, history count. Source: general/words.md §1, which defers "marginal multiplication ... as in the two-color proof" to diagonal/norm.md §1. I wrote the multiplication rule as f_i f_j = delta_ij I + sum_k m_ijk f_k with m_ijk = tau_n(f_k f_i f_j) (noncommutative adaptation of norm.md's E(f_i f_j f_k), valid under the closure assumption with self-adjoint orthonormal letters). The count (C(1+l))^{O(h)} follows words.md's per-join record (0..l plus stop type) and "the polynomial factor in hl fits the bound" is asserted in the note, not derived.
8. Section 6.1, proof of Proposition 6.1, "Near zero every slice lies in the span of the entries of b_i." Source: general/transfer.md §2. The note says "Thus D^2 entries of b_i suffice to span the required space" and then that the determinants "vanish near zero"; the link (slices are coefficients of reduced words of S Z^{-1} at the slot of color i, by the freeness inner product) is my connective sentence.
9. Section 6.2, proof of Proposition 6.2, residual alphabet. Source: general/transfer.md §3 first paragraph. "Include the centered products of the finitely many letter pairs in both orders and take the self-adjoint span as above" is terse; transcribed. Also I added "and use the Borel--Cantelli lemma" when applying (H') (the note says "almost surely").
10. Section 7.2, proof of Lemma 7.2 (concentration). Source: general/README.md "Trace convergence and completion". The coupling for exposing permutation images ("Two choices for an image can be coupled by transposing the two values in the remaining completion including that image") is terse; transcribed. The explicit Azuma tail exp(-c eps^2 n) is my routine expansion.
11. Section 7, proof of Corollary 2. Source: general/README.md "Two-matrix form". Expanded: marginal strong convergence from empirical convergence plus no-outlier; the polynomial approximation of f with tolerance 1/4 and the resulting bound ||f(...)||<=3/4. Expansion beyond the note's two-sentence sketch.
12. Section 8, proof of Corollary 3 via Theorem 1. Source: general/README.md "Scope and limits" (four sentences). Expanded: the identity W diag(x) W^* = diag(x o sigma^{-1}) (signs cancel), the law identity under a common permutation of i.i.d. pairs, the a.s. marginal strong limits of i.i.d. diagonals (entries in the support a.s.; empirical convergence), and the Borel--Cantelli coupling with events E_n. (A draft sentence paraphrasing diagonal/family.md was removed; family.md is not transcribed.)
13. Section 9, proof of Proposition 4. Source: general/README.md "The signs matter". Expanded: DFT maps the normalized constant vector to e_1; probability m/n. The explicit formula alpha+beta-2alpha beta+2 sqrt(alpha beta(1-alpha)(1-beta)) (value 3/4) is attributed to [Ku, p. 3] as the note's link does, but I did not read Ku p. 3; I checked the formula against Anderson--Farrell eq. (22) in the arXiv text instead. The condition alpha+beta<=1 is my addition (needed to exclude the atom at 1).
14. Section 7.3, trace convergence paragraph. Source: general/README.md ("Centering and marginal moment convergence now give joint trace convergence") and diagonal/theorem.md §2 (recursion wording). The countability remark (rational coefficients) and the recursion sentence are my expansion.

## Citations wanted but not added

- None beyond the notes' sources. Possible additions for the author to consider: a page/section pointer for CM Theorem 1.4 and for AF Proposition 2.6 (I removed an unverified page number); Anderson--Farrell journal reference (Adv. Math., 2014) not added because arXiv lists no journal_ref and I did not verify it; AF eq. (22) could be cited alongside Kunisky for the free two-projection norm 3/4.

## Notes on presentation choices

- Lemma 2.1 (tensor network contraction) is stated once in Preliminaries from diagonal/norm.md §2 and general/words.md §3 and used in Sections 5.3 and 5.4.
- Diagonal corollary is proved via Theorem 1 only (per general/README.md "Scope and limits"); the separate diagonal proof (diagonal/theorem.md, norm.md) is not transcribed except the closed-walk lemma (core.md). family.md is not transcribed.
- Section titles contain no \ref or \cite ("Proof of Theorem 1" and "Proof of Corollary 2" are hard-coded numbers; check them if numbering changes).
- Process words (agent, audit, reviewer, candidate, lane, pass) do not occur in the paper outside the required Role of AI text ("reviews").

## Final status

- Pages: 19.
- `make paper`: success (exit 0). build/main.log: 0 matches for "undefined", 0 for "Rerun to", 0 Overfull boxes.
- `pdffonts paper/main.pdf`: all Type 1 (one Type 3 TS1 bitmap from text-mode \S was removed by writing $\S$).
- `pdftotext paper/main.pdf - | head -40`: title, author, date, "Draft, not yet approved.", abstract (verbatim match to draft prose checked by script, 3/3 paragraphs identical), start of Introduction.
