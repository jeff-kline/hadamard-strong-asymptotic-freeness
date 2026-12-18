# Round 1 review (orchestrator)

Reviewed commit 573cfc8; CI run 50229583488 green with only `sorry` warnings.

Each pinned statement was read against the brief and the paper:
- the definitions `opNorm`, `frobNorm`, `vecNorm`, `dft`, `onesVec`, `quarterProj` and `permW`;
- statements A1–A3, B1–B3, C1–C2, D1–D4 and E1–E5.

Every statement is true as written, quantifies as the brief requires, and has no vacuous hypothesis.

The checks behind that verdict:
- The convention `permW σ e_k = e_{σ k}` holds: `Equiv.Perm.permMatrix σ` sends `e_k` to `e_{σ⁻¹ k}`.
- `fourier_assembly` is more general than the paper: `B` needs only to fix the constant vector.
- D4 follows from D2 by grouping on the kernel partition.
- The added hypotheses (`0 < k` in B3; `NeZero n` in E1 and E4) are needed.

Known differences from the paper, to be checked by the fidelity audit:
- Lemma 2.1 (general networks) appears only as its merge step (A2) and the two-array case (A3).
- E5 shows that the hypotheses of E3 can be met at n = 4. It does not restate the conclusion.

Verdict: statements accepted for the proof round.
