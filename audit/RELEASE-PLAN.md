# Release plan

Paper: *Strong asymptotic freeness with less randomness* (title approved 2026-12-17). Slug: `hadamard-strong-asymptotic-freeness` (private GitHub repository created 2026-12-17). Version 1.0.0. License GPL-3.0-only. The sequence follows the author's standard prose-first release prompt. Presentation model: `jeff-kline/gaussian-threshold-random-hadamard-rows` v1.0.0.

## Ownership

- The coordinating session integrates findings and edits the release files.
- Audit lanes are read-only, except for their named report files.
- The author controls each of the following, and each needs its own approval: GitHub repository creation and visibility, every push, the tag, the GitHub Release, the Zenodo integration and the site entry.

## Sources

The proof notes are frozen in `inputs/`, with hashes in `INPUTS-2026-12-17.sha256`. There are two sets.

- `inputs/general/`: the theorem for general tuples (README.md, graph.md, words.md, transfer.md).
- `inputs/diagonal/`: the earlier two-diagonal theorem, with its own proof (theorem.md, norm.md, core.md, family.md). `general/graph.md` uses `diagonal/core.md`.

Neither set has had an independent proof audit. The notes' own review ledgers record checks by AI reviewers from the same pipeline that wrote the proof.

## Obstacle and reach (Stage A, gate 12)

- **Obstacle: CITED.** Anderson and Farrell, arXiv:1302.5688, §8, p. 25: "Corollaries 3.2 and 3.7 suggest the interesting problem of proving a 'Hadamard analogue' of the strong convergence result of [10]. New tools may have to be developed to solve this problem since there is no obvious analogue of the slick method used in [10]." Reference [10] is Collins and Male.
- **Reach: MISSING.** The diagonal model of Corollary 3.7 is the second setting of the same question, not a separate problem.
  - Candidate checks: Kunisky's questions on edges of products of projections (arXiv:2301.09543, §1.4), for deterministic projections in Hadamard-conjugated position; and outlier-free free additive convolution for fast structured conjugation.
  - Kunisky's Conjecture 1.13 itself was already proved by Jiang (LabmemJiang/kunisky-projection-edges), so it is not reach.
  - The author decides whether to proceed on the result's standalone merits or to hold for a bounded reach check.

## State: ADMITTED, 2026-12-18 (tag v1.0.0, version DOI 10.5281/zenodo.25382985)

1. Prose checkpoint: the author proposed the title *Strong asymptotic freeness with less randomness* and an abstract (2026-12-17). The coordinator proposed a revision with credit and scope fixes. The final four-paragraph abstract was APPROVED 2026-12-17 (see `approved-prose-2026-12-17.md`, last section); earlier versions are recorded there and in `draft-prose-2026-12-17.md`.
2. Paper assembly, DONE 2026-12-17: paper/main.tex, 19 pages, builds cleanly with no Type 3 fonts. It has 14 WRITING-FLAGs, listed in reports/writing-log.md; these are the agenda for the end-to-end audit. The coordinator checked Proposition 4 (the sign counterexample): the free limit is 3/4 at alpha=beta=1/4 (c=3/8, D=3/16), and the constant vector maps to e_1. It was earlier planned that a writing lane would transcribe the frozen notes into `paper/main.tex`. The diagonal theorem appears as a corollary of the general theorem, and the separate diagonal proof stays in the record.
3. Audits:
   - P1 search, with full texts (`P1-SEARCH-LOG.md`, `reports/priority.md`).
   - Proof audit of the frozen notes by a different provider: Stage 1, isolated attack on the statement packet; Stage 2, proof audit.
   - End-to-end proof audit of `paper/main.tex`.
   - Claims-consistency audit.
4. Integrate the findings, freeze the candidate, then: manifest, clean-extraction build, `release_audit.py --state candidate`.
5. Stages, each on a separate approval: private GitHub repository, pre-publication P1 rescan, public, tag and release (Zenodo GitHub integration), archive verification, site entry, living metadata, ADMITTED.

## Gates

- P1: PARTIAL. Full-text pass and pre-publication rescan (2026-12-17) found NONE LOCATED; Scholar and zbMATH not searched.
- A1: PASS. Codex proof audit VERIFIED; end-to-end audit fixes applied (`reports/fix-log.md`); delta check READY AFTER FIXES, fixes applied (`reports/delta-check.md`); claims-consistency fixes applied.
- R1: candidate records written; tag, archive and DOI pending.

## Lean

Tier A formalization developed on branch `lean`: four prover rounds (Sonnet lane), 16 CI runs, about 76 CI minutes, strict-green at 39ebcb6 (run 50239718693), 42 audited declarations with standard axioms only. On 18 December 2026 the author decided to include it in version 1.0.0; merged into `main` at c8df1ad. Remaining before the freeze: the author's approval of the Lean sentences (paper section *Formal verification*, README, VERIFICATION) and of any abstract sentence; then `audit/lean-prose-check.md` committed with its verdict.
