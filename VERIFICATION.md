# Reproducing the paper

The paper has no numerical component: every theorem is proved on paper. A Lean 4 formalization checks finite steps of the proofs (see below); no claim of the paper depends on it.

Run `make paper` to rebuild [the PDF](paper/main.pdf) with pdfLaTeX (packages geometry, amsmath, amssymb, amsthm, fancyhdr, xcolor, microtype, hyperref), using three passes and a fixed timestamp. Two builds give identical bytes.

The release manifest gives SHA-256 digests of the tracked files. Run `shasum -a 256 -c MANIFEST.sha256` in an extracted candidate to verify them. [Manifest](MANIFEST.sha256)

## Lean formalization

`make lean` builds the Lean 4 project in `lean/` (Lean v4.36.0, Mathlib pinned in `lean/lake-manifest.json`), prints the axioms of the 42 declarations listed in `lean/StrongFreenessAudit.lean`, and compares that report with [`evidence/lean-axioms.txt`](evidence/lean-axioms.txt), printing a MATCH line. It was not run on the author's laptop (no Lean install, and the Mathlib cache is several gigabytes). The evidence is GitHub Actions run 50239718693 on commit 39ebcb6 of branch `lean`: success, no placeholders (`sorry`, `admit`, `native_decide`, `axiom`), and every listed declaration depends only on `propext`, `Classical.choice` and `Quot.sound`; `evidence/lean-axioms.txt` is that run's axiom report. The branch (tip c8df1ad) was merged into `main` in merge commit e1efff5. The same build on `main`, run 50292658547 at commit 5d0554f, also succeeded, and its axiom report is byte-identical to `evidence/lean-axioms.txt`. Since run 50239718693 the only changes under `lean/` are a review record (`lean/rounds/round-04-review.md`) and one comment in `lean/StrongFreeness/Statements.lean` (the paper's equation number); the workflow's branch filter now includes `main`. No Lean statement or proof changed. The statement-fidelity audits are [`audit/lean-fidelity-R1.md`](audit/lean-fidelity-R1.md) and [`audit/lean-fidelity-R2.md`](audit/lean-fidelity-R2.md); the prover's round logs and the coordinator's reviews are in [`lean/rounds/`](lean/rounds/).

## Candidate record

The working notes given to the reviewers are frozen in [`audit/inputs/`](audit/inputs/) with SHA-256 digests ([inputs](audit/INPUTS-2026-12-17.sha256)). The reading copy `paper/main.pdf` has SHA-256 `d52dd4e3844fbc789e4087cb8c098e42e939d0468fa6c40af466a1641e976f21`. Its title page carries the version DOI; the PDF tagged as v1.0.0, without it, has SHA-256 `3e2cc7a061e4fba97ed3e04875b427ba206fbbce4063e4920d0a5d2176330dea`, and `make paper` on the Zenodo archive reproduces it.
