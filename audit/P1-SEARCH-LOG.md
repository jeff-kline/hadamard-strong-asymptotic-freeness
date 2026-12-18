# Prior-work search log

Scope statement (adopted by the author 2026-12-16):

> We search for and credit papers and preprints (journals, arXiv, Hexagon,
> aiXiv), and repositories or archives devoted to a result that the searches
> we log can find. When we find an earlier result anywhere else, such as a
> note inside a larger repository, we credit it, say where it appears and how
> we found it. We do not undertake to search for such results, and our
> novelty statements do not cover them.

## Root-agent GitHub searches, 2026-12-17

- **Control:** `gh search code CirculantHadamard --owner openai` returned the openai/math files.
- `gh search code Anderson Farrell liberating`: no results.
- `gh search code asymptotically liberating`: 13 results.
  - `rom1504/math`, `artifacts/transfer_director_sparse_restriction_audit_2026_09_06.md`, was read. It cites Corollaries 3.5 and 3.7 for free-projection limits at fixed retention in trace, and says they do not cover vanishing retention. It has no norm or strong-convergence statement, so it does not overlap.
  - The other results are bibliography entries (`tecnarayan/cs768-2025-assignment`, `stefanosGerschKoutsogiannis/informationRetrieval`, and `rom1504/math` archives of `universalityAMP.bbl`).
- These queries returned no results: `gh search code Collins Male Hadamard`, `strong asymptotic freeness Hadamard`, `strong convergence signed permutation Hadamard`, `Hadamard analogue strong convergence`.
- `gh search repos` returned nothing relevant for `strong asymptotic freeness`, `asymptotically liberating` or `Anderson-Farrell`.
- **Caveat:** code search does not index recent repositories reliably. On 2026-12-17 the query `gh search code --owner LabmemJiang Farrell` returned nothing, although `farrell-fourier-minors/main.tex` contains the word.
  - To cover this, the following LabmemJiang repositories were cloned and grepped for strong convergence, Anderson–Farrell, liberation and Collins–Male: `math` (commit f15b468, 2026-12-16), `farrell-fourier-minors`, `sampled-frame-edges`, `kunisky-projection-edges`, `finite-etf-moments`, `low-pass-spectrum` and `statistical-rip`.
  - They contain extreme singular values of independent two-point restrictions (Jiang; Jiang–Xu) and a proof of Kunisky's Conjecture 1.13. None states a polynomial norm or strong convergence result.

## Earlier records

- `inputs/diagonal/` and `inputs/general/`: the notes' own priority audits (`audit/priority.md` in the source folders, not copied here) searched the web and arXiv for strong convergence, strong asymptotic freeness, asymptotically liberating sequences, random diagonal matrices, a Hadamard analogue, deterministic Fourier and Walsh bases, random restrictions, MANOVA and spectral edges.
- `reviews/k1-check-2026-12-17/priority-amp/report.md` (workspace): full texts of 14 sources. van Handel's 2025 survey (arXiv:2507.00346) never mentions Hadamard models.

## Delegated full-text pass, 2026-12-17

The report is `reports/priority.md` (69 lines), checked on disk by the coordinator. Raw downloads are outside the repository.

- **Verdicts:**
  - General theorem: NONE LOCATED.
  - Diagonal corollary: NONE LOCATED (trace level only: Anderson–Farrell Corollary 3.7, and the 2024 AMP-universality tensor-network freeness).
  - Method: NONE LOCATED.
- **Citers screened:** Anderson–Farrell 47/47 (OpenAlex) and Collins–Male 171/171, plus the titles found only in Semantic Scholar.
- **Coordinator follow-up on one citer the pass left unread:** Vazquez Becerra, *Asymptotic Liberation in Free Probability*, MSc thesis, Queen's University, 2015 (qspace.library.queensu.ca, handle 1974/12711).
  - Downloaded and grepped for strong convergence, norm convergence, Collins–Male and "Hadamard analogue".
  - The only operator-norm hits are definitions and topology remarks. There is no strong-convergence statement.
- **NOT PERFORMED:** arXiv export-API title searches (they returned empty), Google Scholar, zbMATH, and citer full texts beyond their abstracts.

## Pre-publication rescan, 2026-12-17

A delegated rescan filled the gaps of the first pass; its table of 21 searches is in [reports/p1-rescan-2026-12-17.md](reports/p1-rescan-2026-12-17.md). Verdicts: general NONE LOCATED, diagonal NONE LOCATED, tools NONE LOCATED. Not performed: Hexagon RSS coverage before the feed's latest items; Semantic Scholar (rate-limited; OpenAlex used); math.OA and math.FA listings before 11 December.
