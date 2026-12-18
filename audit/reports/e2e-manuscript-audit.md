# End-to-end manuscript fidelity audit: paper/main.tex

Date: 2026-12-17. Scope: fidelity of paper/main.tex to the frozen, separately audited notes, plus the correctness of every addition. This audit is read-only. The only file written is this report.

## 0. Provenance checks

- `shasum -a 256 paper/main.tex` = 394b6deb1d47d1012d40bcd115023c0abd33f30c587af5b9b7f23ea63d49e8d3 (matches).
- `cd audit/inputs && shasum -a 256 -c ../INPUTS-2026-12-17.sha256`: 9/9 OK.
- `make paper`: exit 0. build/main.log has 0 "undefined", 0 "Rerun to" and 0 Overfull. The PDF has 19 pages. `pdfinfo` Title is "Strong asymptotic freeness with less randomness", so the stale-metadata remark in the editorial feedback no longer applies.
- PDF numbering checked with pdftotext: Theorem 1, Corollary 2, Corollary 3, Proposition 4, Remark 5; Lemma 2.1, 3.1, 4.1 (Euler), 4.2 (G); Proposition 4.3 (accounting), 5.1 (H'), 5.2 (no closure, in §5.6), 6.1, 6.2; Lemma 7.1, 7.2. The numbers in writing-log.md (Lemma 4.3, Prop 4.4, Prop 5.6) are stale; this affects the log only, not the paper.
- External sources checked: Anderson–Farrell arXiv:1302.5688v4 local text (reviews/k1-check-2026-12-17/priority-amp/src/1302.5688.txt); Collins–Male arXiv:1105.4345 and Kunisky arXiv:2301.09543, fetched PDFs, text extracted with pdftotext.
- Not read before the verdicts: audit/reports/codex-proof-audit.md, priority.md, ledgers. They were not read afterwards either; see the end.

Severity: ERROR = mathematically wrong or a changed claim; GAP = a missing step the reader needs; FIX = wording, notation or citation; NOTE = optional.

## 1. Statement fidelity

| Paper item | Source | Verdict |
|---|---|---|
| Setup (1), conjugators, same W_n, no cross-size independence | general/README Statement; graph.md | Faithful. "max ≤ n^{-1/2+o(1)}" is written as K_n/√n with 1≤K_n=n^{o(1)}, which is equivalent. |
| Theorem 1 | general/README Theorem | Faithful: faithful tracial states, no commutativity within a tuple, no joint convergence across tuples, reduced free product, conjugation of every member, fixed matrix coefficients (made explicit with tr_D⊗τ_n), "for each preselected array". |
| Corollary 2 | general/README Two-matrix form | Faithful. "No eigenvalue can remain a positive distance" is restated as "for every ε>0, a.s. eventually within ε", which is equivalent. |
| Corollary 3 | diagonal/theorem.md Theorem + Permutation version | Faithful in content. See S1. |
| Proposition 4 | general/README "The signs matter" | The statement is correct and slightly sharper than the note: "probability at least ⌊n/4⌋/n" rather than "tending to 1/4". The event e_1 ∈ range(W A W^*) has probability exactly m/n, and the norm-one event contains it. See P4 for the proof's last sentence. |
| Remark 5 | general/README Scope | Faithful; the identity (V_iV_0^*)^2 = D_i^2 = I was checked. |
| Lemma 2.1 | diagonal/norm.md §2, general/words.md §3 | Correct consolidation. Merging all shared legs at once never creates a self-pairing, and HS(c·(⊗contractions)·c') ≤ ‖c‖_2‖c'‖_2. |
| Lemma 3.1 (i)–(iii) | diagonal/core.md Claim | Faithful. The definition of "closed segment" was added and matches "endpoints included". |
| Lemma 4.1, Lemma 4.2 (G), Prop 4.3 | general/graph.md §§2,3,5 | Faithful: n^{v-e-r/2}K^{O(1+d+s+e)}n^{-(s-8e)_+/64}; (C_BKL)^{O(j)}n^{-d/2-e-(s-8e)_+/64} ≤ (C_BKL)^{O(j)}n^{-(d+s+e)/128}; j=1+d+s+e. See S2. |
| Prop 5.1 (H') | general/words.md (H') | Faithful: h=2⌈log² n⌉, 2n·2^{-h}, n large depending on l and the flatness envelope, "for each preselected tensor", closure assumption stated in the text. |
| Prop 5.2 | transfer.md §1 | Faithful. |
| Prop 6.1 | transfer.md §2 claim | Faithful. The added precise meaning (projection onto E_i(t)^⊥ in any one slot kills each tensor summand) is the note's own final sentence. |
| Prop 6.2 | transfer.md §3; general/README | Faithful, including matrix coefficients. |
| Lemma 7.1, 7.2 | general/README "Trace convergence and completion" | Faithful. In Lemma 7.1, length m≥1 linear lists are the note's induction target. |

Findings:

- **S1 (FIX), Corollary 3 statement, main.tex l.101 and l.109.** "Let (X_i,Y_i)_{i≥1} be independent copies … A_n=diag(X_1,…,X_n)" fixes the nested coupling. "No independence across dimensions is necessary" then has no object. The note has the same wording, so this is not a fidelity change, but the proof (§8, third paragraph) actually proves the statement for an arbitrary coupling of rows. Proposed text: "For each n let (X_i^{(n)},Y_i^{(n)})_{1≤i≤n} be independent copies of a bounded pair of real random variables …; put A_n=diag(X_1^{(n)},…,X_n^{(n)}) and B_n=U_n diag(Y_1^{(n)},…,Y_n^{(n)})U_n^*. The rows for different n may be coupled arbitrarily; for example, they may be initial segments of one sequence."
- **S2 (FIX), Lemma 4.2, l.250–254.** The sentence "Here and below, factors polynomial in L per exceptional position are harmless" sits inside the lemma statement, so the displayed bound (G), read literally, omits those factors. Proposed fix: state (G) as "at most (CL)^{O(1+d+s+e)} n^{v-e-r/2} K^{O(1+d+s+e)} n^{-(s-8e)_+/64}" and move the "harmless" sentence after the lemma. Proposition 4.3 already carries (C_BKL)^{O(j)}, so nothing downstream changes.

STATEMENTS: FINDINGS (2)

## 2. Proof fidelity (Sections 2–9)

I compared each section paragraph by paragraph with its note. No step present in the notes is missing from the paper. The diagonal-only proof (diagonal/theorem.md §§1–5, norm.md, family.md) is deliberately not transcribed: Corollary 3 is derived from Theorem 1, as general/README "Scope and limits" licenses, and the paper makes no claim that relies on the untranscribed notes.

Constants and exponents checked against the notes, all matching:
- n^{-d/2-s/64} in (C); induced matching ≥ s/32; "at most eight vertices … four candidates each";
- 3d high visits and 6d single edges at high vertices;
- (2L)^{a+e} Möbius and (2L)^{2(a+e)} choices; "at most 2e vertices … destroy at most 8e";
- (s-8e)_+/32 matching and n^{-(s-8e)_+/64};
- n^{-d/2-e-(s-8e)_+/64} ≤ n^{-(d+s+e)/128}; n^{(p-1)-p}=n^{-1} for chain interiors;
- h=2⌈log² n⌉, L=2hl, structure coefficients ≤B^3, C_B^{O(h+j)}, C_B^{O(lj)}, C_B^{O(h+lj)};
- the final sum [(C_BKL)^C C_B^{Cl}]^{1+d+s+e} n^{-(d+s+e)/128}; empty histories n[…]^h C_B^{O(l)};
- the residual bound C(1+l+d)^C √(1+l+d)(1+q)q^{⌊l/d⌋+1}/(1-q); Azuma O(n) increments of size O(1/n).

Independent re-derivations done in this audit, all correct:
- the Möbius bound ∏(t−1)! ≤ (2L)^a;
- (n)_v^{-1} ≤ 2n^{-v} for v ≤ L = O(log² n);
- the power count n^{-v}·n^c·n^{v-e-r/2} = n^{-d/2-e}, using d = r−2c;
- the case split s≤16e or s>16e;
- the marginal multiplication rule;
- the history count, including the cyclic seam: after a seam fusion the neighbours have different colors;
- alternation of the transitions U^*, U in the §5.2 layout;
- the sign tests (endpoint characters);
- the identity S_i = b_i(S−S_i) ⇒ (I−Σb_i(I+b_i)^{-1})S = I;
- the inverse-function derivative;
- the Neumann truncation, ‖G−G_{≤l}‖_2 ≤ ‖G−N_{⌊l/d⌋}‖ because G_{≤l} is the L² projection;
- the quantifier argument over λ;
- the transposition coupling for permutation exposure;
- the trace recursion;
- the faithful-trace lower bound;
- the Corollary 2 polynomial-approximation step;
- the Section 8 law identity W diag(x)W^* = diag(x∘σ^{-1}), valid for P_σe_k = e_{σ(k)};
- the Section 9 DFT computation.

Findings:

- **P1 (FIX), proof of Lemma 4.2, l.257–261 (FLAG 5).** The proof environment closes after "The chain description in Section 4.4 justifies the remaining estimate". The K-power and n-power bookkeeping is completed only in the last paragraph of §4.4 (l.274). Proposed fix: open the proof with "The proof is completed at the end of Section 4.4." Optionally, move Lemma 4.2's statement to the end of §4.4. Also add a justification of "O(d+s+e) incidences": large components contain ≤3d slots, hence ≤6d endpoints; the 2s single-edge endpoints and ≤2e merged vertices outside large components each have transition degree ≤4; neighbours add at most the degree of each marked vertex.
- **P2 (NOTE), proof of Prop 6.1, Linearization, l.389.** The root-entry formula via the Neumann series holds for small |t|; that is all the proof uses, since the disk is reached through the identity theorem applied to the slices of G(t). Proposed text: "For |t| small, realize G(t) as …".
- **P3 (FIX), proof of Corollary 3, "Independent pairs", l.496–498 (FLAG 12).** The sentence "Hence for each n the pair (A_n,B_n) has the same law as …, and the permutation version applies conditionally on the pairs" reads as if it finished the nested case. Equality in law at each fixed n does not transfer almost sure convergence. The third paragraph does finish the argument, but it uses the second Borel–Cantelli lemma on events E_n that are independent only if the permutations σ_n are also taken independent across n. That choice is not stated. Proposed replacement for the end of paragraph 2 and the start of paragraph 3: "… has the same law as (W_n diag(X)W_n^*, U_nW_n diag(Y)W_n^*U_n^*). Equality of laws at each fixed n does not by itself transfer almost sure convergence, so we argue as follows. Take independent rows across sizes, that is, a fresh sample of n pairs for each n, and permutations σ_n independent across n and of the rows. Such rows have marginal strong limits almost surely (for each test function in a countable dense family, Hoeffding's inequality gives summable deviations), so the permutation version, applied conditionally on the rows, gives almost sure convergence of the permuted model. For each polynomial P and ε>0 let E_n be the event … in that model. The E_n are independent, so the second Borel–Cantelli lemma gives Σ_n P(E_n) < ∞. Since P(E_n) depends only on the law at size n, which equals the law of (A_n,B_n) under any coupling, the first Borel–Cantelli lemma gives the conclusion for every coupling, including initial segments of one sequence."
- **P4 (ERROR), proof of Proposition 4, last sentence, l.508 (FLAG 13).** "Without the signs, the norm equals one with probability tending to 1/4" is not proved and may be false for some B_n: the norm is one whenever range P_n ∩ range Q_n ≠ {0}, which can happen through vectors other than e_1. The proof establishes only P ≥ m/n. Proposed text: "Without the signs, the norm equals one with probability at least m/n, which tends to 1/4, so it does not converge to 3/4 in probability." The proposition statement (l.115) is already correct.
- **P5 (FIX), §7.3 Trace convergence, l.469 (FLAG 14).** Lemma 7.2 is stated for fixed monomials. The alternating products here have factors centered with n-dependent scalars τ_n(F), and after recombining runs the coefficients depend on n. Proposed sentence after "Borel–Cantelli lemma": "Each such product is a finite linear combination of monomials in the conjugated inputs whose coefficients are deterministic, bounded, and determined by fixed data and the marginal traces at size n, so Lemma 7.2 applies termwise." With that sentence the countability clause is accurate; fixed monomials are already countable.
- **P6 (FIX), proof of Corollary 2, l.482–484 (FLAG 11).** Two one-line steps are implicit. (a) Strong convergence also needs τ_n(p(A_n)) → ∫p dμ_A. Weak convergence plus uniformly bounded spectra (from the no-outlier hypothesis) gives this. (b) "‖p(a+b)‖ ≤ 1/4" uses spec(a+b) = supp(μ_A⊞μ_B), which holds because τ is faithful on C^*(a+b). Proposed additions: after "by continuity" add "; weak convergence with uniformly bounded spectra also gives convergence of all moments"; after "Then" add "since τ is faithful, the spectrum of a+b is the support of μ_A⊞μ_B, so".

PROOFS: FINDINGS (6)

## 3. WRITING-FLAGs

| # | Location | Verdict | Reasoning / exact fix |
|---|---|---|---|
| 1 | l.58–59, Collins–Male paraphrase | **OK** | Checked against arXiv:1105.4345, Theorem 1.4: p-tuple U_N of independent Haar unitaries; q-tuple Y_N, "possibly random but independent of U_N"; faithful-trace limit; "If y is the strong limit in distribution of Y_N, then (u,y) is the strong limit in distribution of (U_N,Y_N)". The paper's paraphrase is a correct specialization to deterministic Y_N. |
| 2 | l.183; §5.2 "transitions alternate U^*,U" | **OK** | Compressed vertices are input components with ≥2 edges, since one-edge components vanish, so every vertex is visited ≥2 times. The marks, chains and coding in Lemma 3.1 (i)–(ii) use only the walk. In the §5.2 layout the product reads …D_iU[WFW^*]U^*D_i[WAW^*]D_jU[WF'W^*]U^*D_j…, so after a second slot comes U^* and after a gap slot comes U: they alternate. |
| 3 | l.186–189, leaf count and reversals | **OK** (optional expansion) | The leaf count is correct. Unmarked vertices have simple-graph degree 1 or 2, so components of the unmarked subgraph are paths or cycles. A path containing a G-leaf has at most one leaf, because otherwise it would be all of G, yet one vertex is marked. Its other end joins a marked vertex by an edge. Distinct paths use distinct edges, so #unmarked leaves ≤ #incidences at marked vertices. Optional one-sentence expansion: "Each maximal path of unmarked vertices that contains a leaf contains exactly one, since G is connected and has a marked vertex, and its other end is joined to a marked vertex by an edge not used by any other such path." The reversal argument is a faithful transcription and adequate given the citation to [JX, §5]. |
| 4 | l.215, endpoint characters | **OK** | The D factors sit outside W, so (i,L) carries δ_{a_i} and (i,R) carries δ_{b_i}. W's signs give a factor ε_x per endpoint, hence even multiplicity; E∏D-signs ≠ 0 iff each D_k occurs an even number of times, i.e. the characters sum to 0 in F_2^b. |
| 5 | l.260, split proof of (G) | **FIX** | See P1: say at the start of the proof that it is completed at the end of §4.4, and add the O(d+s+e) incidence count. |
| 6 | l.286, exponent bookkeeping | **OK** | Re-derived. (n)_v ≥ n^v(1−v²/2n) ≥ n^v/2 for v ≤ L = O(log² n). n^{-v}n^c n^{v-e-r/2} = n^{-d/2-e}. If s≤16e then e ≥ (s+e)/17; if s>16e then (s−8e)/64 ≥ s/128 and the e term covers e/128. "since v≤2L" is true but loose (v ≤ r ≤ L). |
| 7 | l.305–311, multiplication rule and history count | **OK** | For self-adjoint orthonormal centered letters in a unital algebra span: f_if_j = τ_n(f_if_j)I + Σ_k⟨f_k,f_if_j⟩f_k with τ_n(f_if_j) = δ_ij and ⟨f_k,f_if_j⟩ = τ_n(f_kf_if_j); |m_ijk| ≤ B³. Count: (3(l+1))^{h−1} linear joins times 3(hl+1) at the seam, which is (C(1+l))^{O(h)}. |
| 8 | l.405, "Near zero every slice lies in the span of the entries of b_i" | **OK** (optional clarity) | Correct. Near 0, G(t) = Σ_q (S)_{root,q}(Z^{-1})_{q,root}, an L²-convergent sum of reduced words whose color-i letters are entries of b_i(t). The inner product of reduced simple tensors factorizes, so ⟨c, s_{y,x}(t)⟩ = Σ_w (scalar)·⟨c, w_{|y|+1}⟩ and s_{y,x}(t) lies in the closure of the finite-dimensional span of the entries of b_i(t). Optional: write "…of the entries of b_i(t), at that t, since inner products of reduced simple tensors factorize". The determinant/identity-theorem step does not need t-independence of b_i. |
| 9 | l.424 residual alphabet; "use the Borel–Cantelli lemma" | **OK** | At a junction of a reduced term u of T with a reduced term w of G_{≤l}, scalar cancellations peel matching letters, and one centered product (fg)° ends the reduction because its neighbours have other colors. The letters therefore lie in F_i + E_i(t) + span{(fg)°,(gf)°: f∈F_i, g∈E_i(t)}, where F_i is the finite set of letters in the reduced expansion of T. This is finite-dimensional and independent of l. Optional: name the pairs "(one letter of the reduced expansion of T, one of E_i(t))". Adding Borel–Cantelli is correct: 2n·2^{-h} is summable and the tensor is fixed. |
| 10 | l.463–464, permutation coupling and Azuma | **OK** | Conditionally on the first k−1 images, swapping the values a and a' in a completion is a measure-preserving bijection between completions with σ(k)=a and with σ(k)=a', and paired completions differ by one transposition. Increments are therefore O(1/n), and there are n + n + bn = O(n) of them. Azuma: 2exp(−ε²/(2·O(n)·O(n^{-2}))) = exp(−cε²n) up to a constant factor. Optional: insert the bijection sentence verbatim. |
| 11 | l.482–484, Corollary 2 proof | **FIX** | See P6: moments and spec(a+b) = supp(μ_A⊞μ_B) by faithfulness. The 1/4, 1/2, 3/4 approximation argument is correct. |
| 12 | l.490–498, Corollary 3 proof | **FIX** | The permutation-version paragraph is correct (signs cancel on diagonals; Theorem 1 requires no joint convergence). The coupling paragraph needs P3: independent σ_n across n, an explicit statement that per-n equality in law does not transfer a.s. convergence, and Hoeffding for the independent-row marginal limits. |
| 13 | l.506–508, Proposition 4 proof | **FIX** | (a) P4: "tending to 1/4" should be "at least m/n → 1/4". (b) Index convention (H8). (c) σ is undefined in §9 (H7). (d) Citation verified: Kunisky arXiv:2301.09543 p.3, Definition 1.1 and eq. (2), gives r_± = α+β−2αβ ± 2√(α(1−α)β(1−β)) and right edge r_+ when α+β ≤ 1 (1 if α+β>1), so the added condition α+β≤1 is right. AF Corollary 3.9 eq. (22) gives the same λ_±. Value at α=β=1/4: 3/8+3/8 = 3/4, checked. Strong convergence of the rank-m projections A_n, B_n is correct: spectrum {0,1}, masses 3/4 and 1/4 in the limit. |
| 14 | l.469, trace convergence | **FIX** | See P5: one sentence saying Lemma 7.2 applies to the alternating products as finite combinations of monomials with deterministic bounded n-dependent coefficients. The recursion sentence is correct. |

FLAGS: OK 9 / FIX 5 / GAP 0 (OK: 1,2,3,4,6,7,8,9,10; FIX: 5,11,12,13,14)

## 4. Text added beyond the notes

Checked and correct:
- Randomness count (l.61): log₂(2^n n!) = n + n log₂ n − n log₂ e + O(log n) = n log₂ n + O(n). Each diagonal sign matrix costs n bits. With fixed b, the total remains n log₂ n + O(n), consistent with "about n log₂ n" in the abstract.
- Abstract spectral claims are restricted to self-adjoint polynomials (l.44). The norm claim is stated for every polynomial, which is correct for norms.
- "Without the random signs the conclusion fails for the discrete Fourier matrix" is supported by Proposition 4.
- Proposition 4 statement: probability at least ⌊n/4⌋/n and free value 3/4. The proof's last sentence is P4.
- AF quotations (l.63, l.67) match arXiv:1302.5688v4: Corollary 3.2 on p.6 (D_i: "i.i.d. family of uniformly distributed random N-by-N diagonal signed permutation matrices"); Corollary 3.7 statement begins on p.8; the §8 quotation is verbatim on p.25; AF's [10] is Collins–Male.

Findings:

- **A1 (FIX), abstract, last sentence, l.50.** "…builds inverses at every word length from one fixed finite set of elements of each matrix algebra" is inaccurate in two ways. Section 6 builds *approximate* inverses, and the finite-dimensional spaces E_i(t) lie in the limiting marginal algebras A_i, not in matrix algebras. Proposed text: "…and builds approximate inverses whose letters, at every word length, come from one fixed finite set of elements of each limiting marginal algebra."
- **A2 (FIX, changed claim), Method paragraph, l.129.** "…is bounded by a polynomial in l, uniformly in the dimension" overstates Proposition 5.1. That result is a probabilistic bound for each preselected tensor, failure probability 2n·2^{-h}, for n large depending on l. The note (README Proof map) says "with summably small failure probability". Proposed text: "…is bounded by a polynomial in l, outside an event of probability at most 2n·2^{-h} (summable in n), for each preselected coefficient tensor."
- **A3 (FIX, overstated attribution), l.127.** "the trace (moment) form of Theorem 1 is due to Anderson and Farrell" is not in the notes and overstates. AF's moments are taken in the state A ↦ N^{-1}E tr A (AF §2; Corollary 3.7 is "annealed"), for Hadamard matrices or, by their Remark 3.10.1, bounded max|H(i,j)|. Theorem 1's trace part is almost sure and allows K_n = n^{o(1)}. Proposed text: "the convergence of expected normalized traces in Theorem 1, for normalized Hadamard matrices, follows from Anderson and Farrell's Corollary 3.2 and Proposition 2.6 (see also their Remark 3.10.1 for bounded flatness)."
- **A4 (FIX), l.90.** "for arbitrary deterministic inputs and noncommuting tuples" should read "for arbitrary strongly convergent deterministic inputs, including noncommuting tuples".
- **A5 (FIX), intro opening, l.54 and l.58.** (a) Voiculescu's 1991 theorem concerns expected normalized traces. "the eigenvalue distribution … converges" should say "the expected eigenvalue distribution converges", or cite a later almost-sure result; I did not verify a specific almost-sure reference, so none is proposed. (b) "and for several tuples conjugated together (Theorem 1)" omits that several tuples require the extra diagonal signs. Add "using additional random diagonal sign matrices".
- **A6 (FIX), "The third part may be of independent interest", l.131.** Correct and in scope (Prop 6.1; linearization, inverse function theorem, identity theorem; truncation), but "finitely many tracial C*-algebras" must say "with faithful tracial states", since Prop 6.1 assumes faithfulness and uses it for unique coefficients. Optional: "approximate inverses" is already used there; good.
- **A7 (NOTE), abstract paragraph 2, l.46.** Grammar: "suffice, about n log₂ n random bits" should read "suffice; together they use about n log₂ n random bits".

Proofs of Corollaries 2 and 3 and the Azuma paragraph are covered by FLAGs 10–12 above.

ADDED-TEXT: FINDINGS (7)

## 5. Citations

Verified against sources:
- CM Theorem 1.4 (FLAG 1).
- Kunisky p.3 (FLAG 13).
- AF Corollary 3.2 p.6, Corollary 3.7 p.8, §8 p.25, Proposition 2.6 (exists, p.5, conjugated-family freeness in moments).

Match the notes, but the source was not reopened here: VB Lemma 6; MS Theorem 6(1); JX §5, Theorem 4.1, §7.2; Ji Theorem 1.1; vH Lemma 2.26; RX.

Findings:

- **C1 (FIX), Voiculescu [Vo], l.44, 54, 58.** The notes do not cite Voiculescu, so this citation is unsupported by the audited inputs. Bibliographic data (Invent. Math. 104 (1991) 201–220, "Limit laws for random matrices and free products") agrees with my knowledge, but this is not verified here. From memory, also unverified, that paper proves asymptotic freeness *in expected normalized trace* of independent Haar unitaries and constant matrices, stated for constant diagonal matrices. For a single Hermitian A_n and B_n this suffices by unitary invariance, so l.54 and l.58 are correct as used, provided the mode is stated (A5a). Action: the author should confirm the theorem in [Vo] that is meant and add "in expectation"; also consider whether l.58's "deterministic matrices" should say "deterministic Hermitian matrices".
- **C2 (NOTE), Proposition 4 and Corollary 3.** AF Remark 3.10.3 (p.12) notes that for *diagonal* inputs an unsigned permutation already gives asymptotic liberation. Citing it beside Proposition 4 tells the reader why B_n there is non-diagonal (its range contains the constant vector), and beside Corollary 3's permutation version.
- **C3 (NOTE), bibliography [AF].** arXiv-only. The writing log notes a possible journal version that was not verified. Leave it as is unless verified.

CITATIONS: FINDINGS (3)

## 6. Reader-facing hygiene

- **H1 (FIX), D clash.** D_{i,n}, D_k and D_0 are diagonal sign matrices (§1, §4, §5), while M_D(ℂ) (Thm 1, l.87; §7.4) and M_D(A_i), D² (§6.1) use D for a matrix size. Rename the size, e.g. M_N (N appears only inside the AF quotation, in AF's notation) or another unused letter, in Thm 1, §6.1, §6.2 and §7.4.
- **H2 (FIX), L clash in §4.1.** Endpoints (i,L), (i,R) and labels x_{i,L}, y_{i,R} share the letter with L = O(log² n) in the same section. Use (i,−),(i,+) or roman (i,\mathrm l),(i,\mathrm r).
- **H3 (FIX), b overloaded.** b is the number of sign colors; b_i is a slot index (D_{b_i}, §4), a block (§3), a matrix in M_D(A_i) (§6.1), and b is the free element (Cor 2, 3). The worst collision is inside the proof of Lemma 3.1 (l.195): "let b be the number of other edge occurrences" while b_i denotes blocks. Rename that count (e.g. β) and §6's b_i (e.g. β_i or g_i).
- **H4 (FIX), V clash.** V_i are transitions in §3–4 and V_{i,n} are conjugators in §1, §6.2 and §7 (and V_n in Cor 2). Rename the transitions, e.g. Θ_i ∈ {U,U^*}.
- **H5 (FIX), W clash.** The weight W(π) in §3 and the signed permutation W in §4–5. Rename the weight, e.g. Ω(π).
- **H6 (FIX), P_n clash.** P_n is a polynomial evaluation (§6.2, §7.4) and a projection (§9). Rename the §9 projection, e.g. Π_n.
- **H7 (FIX), σ undefined or overloaded.** σ is a transition-side coarsening (§4) and the permutation (§8–9). §9 uses σ without defining it, since W_n there is unsigned. §8 relies on the convention P_σe_k = e_{σ(k)} without stating it. Fix: in §8 write "P_σ e_k = e_{σ(k)}"; in §9 write "W_n = P_σ with σ uniform"; optionally rename the coarsening σ.
- **H8 (FIX), §9 index convention, l.506.** The DFT is indexed 0≤j,k<n, so U_n**1** is the coordinate vector of index 0, yet it is called e_1. A_n projects onto "the first ⌊n/4⌋ coordinates" and P_n onto σ({1,…,m}), which is 1-based. Mathematically harmless (the probability is m/n under any consistent convention) but inconsistent. Fix: use 1-based indices as in AF eq. (9), (U_n)_{jk} = n^{-1/2}ω^{(j-1)(k-1)} for 1≤j,k≤n, so that (U_n**1**)_j = 1 iff j = 1; keep e_1 and {1,…,m}.
- **H9 (FIX), "clean pair" used before definition.** It appears in the Proposition 4.3 statement (l.279) and is defined in §5.3. Define it in §4.4: "Call an unmarked two-edge component a *clean pair*; its normalized input factor is the clean pair factor."
- **H10 (FIX), hand-typed numbers in section titles.** "Proof of Theorem 1" (l.440) and "Proof of Corollary 2" (l.480). Use `\section{Proof of \texorpdfstring{Theorem~\ref{thm:main}}{Theorem 1}}` and similarly for the corollary.
- **H11 (NOTE), mixed counters.** Global "Proposition 4" coexists with "Proposition 4.3", and "Proposition 5.2" sits in §5.6 while §5.2 is a different subsection. Consider per-section numbering for everything, or renaming Proposition 4 (e.g. "Proposition 1.4").
- **H12 (NOTE), other overloads.** t is the spectral parameter, the limit tuples t_i (they coexist in §6.2), block sizes t_v and the block index t (§5.3). Z is the word sum (§5) and Z ∈ M_D(ℂ) (§6.1). S is the series (§6.1) and the sign matrix (§8). Also q, c, e (merge count vs e_1) and a. At minimum, rename the spectral parameter in §6, e.g. ζ.
- **H13 (NOTE), "marginal" undefined.** Define it once in §2: "the algebra A_i of a color is called a marginal (algebra)", plus its matrix-side counterpart.

No broken cross-references (log clean). No symbol is used before definition other than H7 and H9.

HYGIENE: FINDINGS (13)

## 7. Post-verdict comparison

audit/reports/codex-proof-audit.md, priority.md and the ledgers were not read, before or after the verdicts. No disagreements are recorded.

## Summary

STATEMENTS: FINDINGS (2)
PROOFS: FINDINGS (6)
FLAGS: OK 9 / FIX 5 / GAP 0 (OK: 1,2,3,4,6,7,8,9,10; FIX: 5,11,12,13,14)
ADDED-TEXT: FINDINGS (7)
CITATIONS: FINDINGS (3)
HYGIENE: FINDINGS (13)
OVERALL: READY AFTER FIXES (must fix: P4 [ERROR, Prop 4 proof last sentence], A1, A2, A3, A4, A5, P3, P5, P6, P1, S1, S2, C1, H1–H10; optional: P2, A6, A7, C2, C3, H11–H13, flag expansions 3/8/9/10)
COVERAGE: all of main.tex read (abstract, §§1–9, Role of AI, bibliography); all 9 frozen notes read in full; diagonal/norm.md, diagonal/theorem.md §§1–5 and diagonal/family.md proofs were compared only for scope because they are not transcribed; external sources not reopened: VB, MS, JX, Ji, vH, RX, Voiculescu.
