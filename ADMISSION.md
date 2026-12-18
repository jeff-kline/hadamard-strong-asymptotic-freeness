# Release record

Current verdict: NOT YET ADMITTED

December 17, 2026. This is the release candidate draft for version 1.0.0 of *Strong asymptotic freeness with less randomness*. The author approved the title on 17 December 2026. The author approved the abstract, which is also the README introduction, the same day ([approved text](audit/approved-prose-2026-12-17.md)); it replaced two earlier versions approved that day. Jeffery Kline's [public research standard](https://jeff-kline.github.io/posts/research-program/index.html) governs the release decision. Independent human expert review remains outstanding.

| Gate | Result | Evidence |
| --- | --- | --- |
| P1 · Prior work and attribution | PARTIAL (accepted by the author, 18 December 2026) | See below. |
| A1 · Claims and verification | PASS (pending final rerun at freeze) | See below. |
| R1 · Reproduction and archive | PENDING (tag, archive, DOI) | `make paper` builds the PDF; `MANIFEST.sha256` lists the tracked files. Tag, archive and DOI are pending. [Verification](VERIFICATION.md) |

**P1.** A logged search of 17 December 2026 ([log](audit/P1-SEARCH-LOG.md), [report](audit/reports/priority.md)) covered:
- GitHub repositories and code, with a passing control, including clones of the closest repositories;
- arXiv, through targeted identifiers and web search;
- the Hexagon listings for November and December 2026, and aiXiv;
- Zenodo;
- all 47 works citing Anderson and Farrell and all 171 works citing Collins and Male, screened by title and abstract;
- the workspace;
- a 2015 thesis on the same model.

It found no earlier statement of the strong convergence in Theorem 1 or Corollary 3, of the polynomial norm bound, or of the inverse argument. The credited earlier work is:
- the trace-level results of Anderson and Farrell;
- for independent two-point inputs, the norm conclusion of Corollary 3, which follows from projection results of Jiang and of Jiang and Xu;
- the graph method of Jiang and Xu, the Mingo–Speicher graph-sum bound, and the Ricard–Xu inequality.

The following were not performed:
- arXiv export-API title searches, which returned empty;
- Google Scholar and zbMATH;
- the full texts of citing works beyond their abstracts;
- the Hexagon RSS feed.

A pre-publication rescan the same day ([report](audit/reports/p1-rescan-2026-12-17.md)) found nothing relevant. It covered the arXiv listings (math.PR for December 2026, and recent math.OA and math.FA), arXiv API queries, the Hexagon feed, aiXiv, GitHub code and repository searches (with a passing control), and recent works citing Anderson and Farrell. The Hexagon feed held only its latest items, so the earlier December Hexagon coverage rests on the listing pages screened in the first search. Google Scholar, zbMATH and citing works' full texts remain unsearched, so P1 stays PARTIAL. The author accepted P1 as partial on 18 December 2026.

**A1.**
- **Proof audit of the frozen notes.** A cross-provider audit (OpenAI Codex, maximum reasoning effort; [report](audit/reports/codex-proof-audit.md)) first attempted an isolated attack on the statements and did not break them. It then verified every component of both proofs: the norm bound for words, the graph estimate, the closed-walk estimate, the norm bound, the transfer, the completion and the diagonal theorem.
  - It noted one discrepancy in a source, not in our proof. The preprint of Anderson and Farrell prints the normalization $U=N^{-1}W^{*}HW$ in its §3.4, which disagrees with the $HW/\sqrt N$ used in their Corollary 3.5. Only the diagonal notes cite that section; the paper cites neither §3.4 nor Corollary 3.5.
- **End-to-end audit of the assembled paper** ([report](audit/reports/e2e-manuscript-audit.md)). It found the manuscript faithful to the notes, with one error in the last sentence of the proof of Proposition 4 (a probability stated as a limit rather than a lower bound) and wording, notation and citation fixes. All were applied ([log](audit/reports/fix-log.md)). A cold check of the edits ([report](audit/reports/delta-check.md)) found 17 of 18 changed passages correct and one imprecise, and three README statements that lagged the corrected paper; all four were fixed. Three wording changes from an outside reading of the manuscript followed: the random-bit count is stated as entropy, the sentence on dropping the signs is restricted to general deterministic inputs, and the two-projection formula states $0<\alpha,\beta$. A second outside reading of the pushed candidate (18 December 2026) led to four README corrections: the paper link moved into the status line, the expansion identity cited as equation (2) of Section 4.1 (it had been called (4.1), also in one Lean comment), the word-sum bound qualified as holding for each coefficient tensor fixed in advance, and the review status updated to completed AI audits with human review pending. A before-and-after table, suggested by the same reader, now opens the README's *What is new*, with a shorter opening paragraph and a summary sentence; a cold claims check against the paper and Anderson and Farrell's text found four overstatements and one misdescription, all fixed, and also led to the Remark 5 bullet using the paper's wording (the conjugators "do not behave as independent Haar unitaries") instead of "are not free".
- **Claims-consistency audit** ([report](audit/reports/claims-consistency.md)). Its fixes were applied to the README and the paper.
- **Lean formalization.** On 18 December 2026 the author decided to include the Lean 4 formalization in version 1.0.0. It checks finite steps of the proofs, listed in the paper's section *Formal verification*; it is not a formal proof of Theorem 1. The strict CI run, the axiom report and the merge are recorded in [VERIFICATION.md](VERIFICATION.md). The statement-fidelity audits ([round 1](audit/lean-fidelity-R1.md), [round 2](audit/lean-fidelity-R2.md)) found no false statement; the differences they recorded for Proposition 4 were closed by the corollaries of rounds 3 and 4, except that the non-vacuity example is at $n=4$ only. A cold check of the sentences that describe the formalization is recorded in [`audit/lean-prose-check.md`](audit/lean-prose-check.md).

**Obstacle and reach.**
- **Obstacle: CITED.** Anderson and Farrell (arXiv:1302.5688, §8) pose the problem of a "Hadamard analogue" of Collins and Male's strong convergence theorem, and write that "new tools may have to be developed".
- **Reach: MISSING.** The diagonal model of Corollary 3 is the second setting of the same question, not a separate problem. On 18 December 2026 the author decided to proceed on the result's standalone merits with reach missing.

**Scope.** Theorem 1, Corollaries 2 and 3, Proposition 4 and Remark 5, with the supporting results of Sections 2–9, and the Lean formalization in `lean/` of the finite steps listed in the paper. The separate proof of the diagonal theorem in the frozen notes is part of the record, not of the paper.

**Repository.** The repository is jeff-kline/hadamard-strong-asymptotic-freeness on GitHub. It was private from 17 December 2026 and was made public on 18 December 2026, with the author's approval, after a scan of every pushed commit on `main` and `lean` for private paths, addresses, grades and third-party texts found none. Its first push was one squashed commit, from which a local path had been removed. The archive route is Zenodo's GitHub integration. The author controls visibility, push, tag, release and any result-site update, and enables the integration in Zenodo. Admission requires a public archive with verified version metadata and file identity.
