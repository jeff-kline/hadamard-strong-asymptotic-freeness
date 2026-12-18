# Lean prose-versus-code check (18 December 2026)

Auditor: process-separated Claude Sonnet agent, cold and read-only, working against the Lean source in `lean/`, the evidence file and CI run 50239718693 (commit 39ebcb6, branch `lean`). Scope: every sentence describing the formalization in `paper/main.tex` (section *Formal verification*), `README.md` (*Paper and verification*: the Lean bullets, the paragraph after them and the status-table row), `VERIFICATION.md` (*Lean formalization*), and the `Makefile` `lean` target with `evidence/lean-axioms.txt`.

First pass: PASS WITH CHANGES. It found no false or overstated claim about a Lean statement. Findings and dispositions:

| Finding | Label | Disposition |
|---|---|---|
| Paper bullet 1: $\|P\|$ not tied to a named norm | documentation | "where $\|P\|$ is the operator norm" |
| Paper bullet 1: not-formalized list omits flattening of arrays and the sesquilinear case | documentation | Added to the sentence on the network induction |
| Paper bullet 2: "two matrices" (Lean: square, one index type) | documentation | "two square matrices" |
| Paper bullet 3: the permutation and sign identities are separate Lean statements | documentation | "These are two separate statements; their combination, …" |
| Paper, first paragraph: not-formalized list omits Remark 5 and Sections 5–8 | documentation (incomplete) | Both named |
| Paper bullet 4: strong convergence of $A_n,B_n$ and failure of norm convergence not named | documentation (incomplete) | Sentence added |
| README bullet 2: chain products not named | documentation | "for chain kernels and their products" |
| README bullet 4: $n\ge4$ not stated | documentation | "and every $n\ge4$" |
| README: not-formalized sentence incomplete | documentation (incomplete) | Remark 5, Sections 5 to 8 and the strong convergence in Proposition 4 added |
| VERIFICATION: "merged into `main` at c8df1ad" (c8df1ad is the branch tip) | documentation (misdescribed) | "The branch (tip c8df1ad) was merged into `main` in merge commit e1efff5." |
| Workflow branch filter, fidelity audits and PDF hash uncommitted or stale | release mechanics | Committed and refreshed with these records |

Checked and confirmed in the first pass: the 42 `#print axioms` names in `lean/StrongFreenessAudit.lean` match `evidence/lean-axioms.txt` line for line, and that file is byte-identical to the 42 axiom lines of the CI run's log; every line lists only `propext`, `Classical.choice` and `Quot.sound`; the run concluded `success` at 39ebcb6; since that run only `lean/rounds/round-04-review.md` changed under `lean/`.

Recheck of the revised sentences: PASS (every revised sentence SUPPORTED).

The author approved the Lean sentences above on 18 December 2026.

## Abstract sentence (18 December 2026)

The author then added a closing Lean sentence to the abstract (and so to the README introduction): "Lean 4 checks finite steps of the proofs, including the counterexample's norm-one event and its probability; the main argument is proved on paper." A separate cold Sonnet check of it against Proposition 4, Section 9, the section *Formal verification* and the Lean statements (`fourier_counterexample`, `fourier_counterexample_norm_eq_one`, `fourier_counterexample_probability`, `_probability_real`, `_probability_eq_one`) marked "the counterexample", "norm-one event", "finite steps of the proofs" and "the main argument is proved on paper" SUPPORTED. It marked "its probability" loose: it can be read as the exact value, while Lean proves, and the paper states, only the lower bound $\lfloor n/4\rfloor/n$ (PASS WITH CHANGES). Disposition: "a lower bound on its probability", chosen by the author.

Verdict: PASS (after the changes above, approved by the author).
