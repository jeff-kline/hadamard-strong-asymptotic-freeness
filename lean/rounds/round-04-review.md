# Round 4: coordinator review (18 December 2026)

Reviewed commit: 39ebcb6 (branch `lean`). CI run 50239718693 on that commit:
conclusion `success`, strict mode; the log prints "No placeholders found;
every audited declaration uses only the standard axioms."

- New theorem `fourier_counterexample_probability_eq_one`: for n ≥ 4 and an
  orthogonal projection B (Hermitian, idempotent) with B𝟏 = 𝟏, the fraction of
  the n! permutations for which the compression has operator norm exactly 1 is
  at least ⌊n/4⌋/n. Its statement is the text specified by the coordinator,
  unchanged. It is the paper's Proposition 4 probability sentence, without the
  rank condition (not used) and without the free-limit value 3/4 (not
  formalized; only the arithmetic identity `three_quarters` is).
- Axioms: 42 of 42 audited declarations `[propext, Classical.choice, Quot.sound]`.
- `Basic.lean` identical to the round-1 copy; all 32 pinned statements and the
  9 earlier final names unchanged (signature comparison); no forbidden tokens;
  `Statements.lean`, workflow and Lake configuration unchanged since 2bad56a.

CI usage, rounds 1 to 4: 16 runs, about 76 minutes.
