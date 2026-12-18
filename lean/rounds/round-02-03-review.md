# Rounds 2 and 3: coordinator review (18 December 2026)

Reviewed commit: 7d4cd4a (branch `lean`). CI run 50237982503 on that commit:
conclusion `success`, strict mode (`lean/ALLOW_SORRY` deleted).

## Checks performed

| Check | How | Result |
|---|---|---|
| CI conclusion | `gh run view 50237982503 --json conclusion,headSha` | success, head 7d4cd4a |
| Strict placeholder check | CI log, step "Check for placeholders and extra axioms" | "No placeholders found; every audited declaration uses only the standard axioms." |
| Axioms | `#print axioms` lines in the same CI log | 41 of 41 audited declarations: `[propext, Classical.choice, Quot.sound]` |
| Audit coverage | `#print axioms` lines in `StrongFreenessAudit.lean` | 41 = 32 pinned statements + 9 final names |
| Forbidden tokens | grep of every `.lean` file for `sorry`, `admit`, `native_decide`, `axiom`, `implemented_by`, `@[extern]`, `opaque` | none |
| `Basic.lean` unchanged | `cmp` against the frozen round-1 copy (573cfc8) | identical |
| Pinned statements unchanged | signature text (declaration head up to `:=`, comments stripped, whitespace normalized) compared with the frozen round-1 copies of `Statements.lean` and `Theorems.lean` | 32/32 and 6/6 unchanged |
| Workflow and Lake config unchanged | `git diff --stat 573cfc8 7d4cd4a` on `.github`, `lakefile.toml`, `lean-toolchain`, `lake-manifest.json` | no changes |

## New declarations (round 3)

- `fourier_counterexample_norm_eq_one`: the hypotheses of `fourier_assembly`
  plus `B.IsHermitian` and `B * B = B`; conclusion: the compressed operator has
  operator norm exactly 1. These hypotheses are jointly satisfiable:
  `fourier_assembly_nonvacuous` exhibits them at n = 4.
- `fourier_counterexample_probability`: `(n/4) * (n-1)! ≤` the number of
  permutations for which the norm is at least 1, for every `B` fixing the
  constant vector, `n ≥ 4`.
- `fourier_counterexample_probability_real`: the same as
  `⌊n/4⌋/n ≤ card/n!`.

These close two of the three Proposition 4 differences recorded in the round-1
statement-fidelity audit (norm equal to one; the assembled probability bound).
The remaining difference stands: the non-vacuity example is at n = 4 only.

The three new statements were read by the coordinator against Proposition 4
and Section 9; a separate cold check is recorded in the review workspace
outside this repository.

## Deviations accepted

- Helper imports: `Saving` imports `Network`; `Fourier` imports `Network` and
  `SignedPerm`. The import graph is acyclic; no pinned statement depends on it.
- `Fourier.lean`: `fourier_assembly_aux` split into `fourier_fixed_aux` and a
  one-line application, so `Prop4.lean` can reuse it. No pinned statement
  changed.
- Module-doc heading in `Statements.lean`/`Theorems.lean` reworded (it said
  "all proofs are `sorry`").

## Not yet done

- Deprecation warnings (`push_neg`, `if_pos`, `mul_le_one₀`) remain; not errors.
- Integration into the release (merge to `main`, `make lean`, VERIFICATION and
  README wording, cold `audit/lean-prose-check.md`) awaits the author's
  decision. The formalization does not block version 1.0.0.

CI usage, rounds 1 to 3: 14 runs, about 66 minutes.
