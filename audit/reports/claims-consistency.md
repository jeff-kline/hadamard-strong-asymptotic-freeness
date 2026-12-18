# Claims-consistency audit (read-only; proofs not judged)

Scope: README.md, paper/main.tex (and paper/main.pdf, 19 pages, not rebuilt: the PDF and TeX share a timestamp, and rebuilding would write into build/ and paper/), audit/approved-prose-2026-12-17.md, audit/P1-SEARCH-LOG.md.

## 1. Abstract match
Method: README lines 7-13, the paper's abstract environment and the last section of approved-prose (the four-paragraph revised abstract) were split into paragraphs, whitespace-normalised and compared by script. TeX math is already `$...$` in the README, so no conversion was needed.
- README introduction vs approved abstract: identical (4 of 4 paragraphs).
- Paper abstract vs approved abstract: identical (4 of 4).
- README vs paper: identical.
- Raw whitespace (line wrapping) was normalised. No character-level difference otherwise.
- PDF metadata title: "Strong asymptotic freeness with less randomness" (matches).

## 2. "What is new" vs paper
Matches: Theorem 1 setting (flatness K_n/sqrt n with K_n=n^{o(1)}, one W_n shared by all conjugators, faithful limiting traces, no commutativity within tuples, no joint convergence across tuples, almost sure, fixed matrix coefficients); Corollary 2 hypotheses and conclusion; Corollary 3 (independent copies, dependent or equal pair, strong form of AF Cor 3.7, deterministic lists under one common permutation); Proposition 4 probability wording "at least floor(n/4)/n, tends to 1/4, free limit 3/4" (paper p. Prop 4 says the same); Remark 5 ((V_i V_0^*)^2 = I for i>=1); Section 6 summary.
Findings (all minor):
- F2.1 Proposition 4 in README omits two paper hypotheses: n>=4 and that B_n is any projection of rank floor(n/4) *whose range contains the constant vector*. README says only "For projections of rank floor(n/4)". Reads as if it held for all such projections.
- F2.2 Proposition 5.1 in README says the bound "holds uniformly in n". Paper: (H') holds "for all sufficiently large n depending on l and on K_n", for finite orthonormal centered alphabets with norms, alphabet sizes and number of colors bounded by B, constant C_B depending on B, "for each preselected tensor". README drops the alphabet bound and the dependence of the threshold on l.
- F2.3 Theorem 1 says "The assertion is for each preselected array of tuples" (null set depends on the inputs). Neither README nor the abstract carries this quantifier. Low risk (inputs are deterministic and fixed), but it is a stated hypothesis.
- F2.4 README Corollary 3 bullet does not state that U_n must satisfy the flatness condition (it is defined in the Theorem 1 bullet above it).
- F2.5 README Corollary 2 bullet claims "no eigenvalue of a self-adjoint polynomial in them ... stays away from the limiting spectrum". The paper's Corollary 2 states this only for A_n+V_nB_nV_n^*; the general self-adjoint polynomial statement is in the introduction (line 54, "the same holds for every self-adjoint polynomial") and follows from strong convergence, but no numbered statement says it.
Count: 5 (F2.1-F2.5; F2.3 and F2.4 are the weakest).

## 3. Credits
Paper "Method and earlier work" and Section 9 vs README:
- Voiculescu, Collins-Male, Anderson-Farrell (Cor 3.2, 3.7, Prop 2.6, section 8 question): same roles. README does not mention Prop 2.6 (fine).
- Mingo-Speicher (Eulerian graph sums), Jiang-Xu (marked chain and matching method), Ricard-Xu, van Handel (rapid decay), Jiang and Jiang-Xu (two-point diagonal norm): present in both with same roles, except as noted below.
- "Not new" list vs the paper's contribution sentence ("combined signed-permutation count, polynomial bound for sums of many colored words, inverse argument for arbitrary tuples"): consistent in substance.
Findings:
- F3.1 Ricard-Xu: paper says "For norm inequalities on the reduced free product see Ricard and Xu; the finite-dimensional approximation here must control the matrices before taking that limit." README says "Norm inequalities for reduced free products in the limit are due to Ricard and Xu." Role is the same (limit-algebra norm inequalities), but "due to" is stronger than "see" and "in the limit" is README-only wording.
- F3.2 Kunisky: paper uses Kunisky's two-projection law for the free-projection norm 3/4 in the Prop 4 proof (its only role). README "Earlier work" describes Kunisky as having studied "products of projections and the edges of their spectra" and does not say the 3/4 value is taken from him. Vazquez-Becerra: paper credits Lemma 6 as a foundation of the trace result; README says only "fluctuation moments" / "see also". Role statements differ in specificity, not in kind.
- F3.3 The paper says "No separate priority claim is made for linearization or for the individual tools." README does not repeat this, and heads its tools bullet "Two reusable tools" under "The paper contributes the following." Mild tension: the paper's contribution is the combined estimate and the inverse argument, not claimed priority for each tool.
- F3.4 Scope bound: the README ends the not-new list with "These statements are bounded by the sources we searched" and links the P1 log, which matches the log's scope statement. The paper has no such qualifier, yet says "the new content is the convergence of operator norms, for arbitrary deterministic inputs and noncommuting tuples" (line 90) and "the strong form of Anderson and Farrell's Corollary 3.7" (line 112). These are unqualified novelty claims in the paper. The P1 log records "NONE LOCATED" for the general theorem, diagonal corollary and method, and lists searches NOT PERFORMED (Google Scholar, zbMATH, arXiv title API, citer full texts beyond abstracts). The "none located" verdicts support the README's bounded wording but not the paper's unbounded wording. Also README line 17 "Before this paper, ..." and "The paper contributes" are covered by the README bound.
Count: 4 (F3.1-F3.4; F3.4 is the substantive one).

## 4. Numbers
- n log2 n random bits: abstract (README and paper) and paper intro (log2(2^n n!) = n log2 n + O(n)); consistent.
- 1/4 and 3/4: README Prop 4, paper Prop 4 and proof (alpha=beta=1/4 gives 3/4); consistent. floor(n/4)/n identical.
- Anderson-Farrell: Corollary 3.2 (Hadamard + signed permutation + diagonal signs), Corollary 3.7 (diagonal model), section 8 (question): same in README and paper.
- Section numbers (PDF headings: 1 Introduction, 2 Preliminaries, 3 closed-walk, 4 signed-permutation graph estimate, 5 norm bound for alternating sums, 6 approximate inverses, 7 Proof of Theorem 1, 8 diagonal model, 9 signs are necessary): README "Paper and verification" list matches exactly. Proposition 5.1 in the PDF is the word-sum norm bound and Proposition 6.1 the slot spaces, as the README implies.
- Theorem 1, Corollaries 2 and 3, Proposition 4, Remark 5 numbering identical.
- Theorem/Corollary quantity "O(n)" etc. not present in README.
No findings.

## 5. Hygiene
Reader-facing prose (README, rendered paper) for agent / audit / reviewer / lane / pass / candidate / "another model" / grade / rating / score:
- README: no hits except permitted ones: "audit/..." link paths, the "Status" paragraph. No grade, rating or score anywhere in tracked files (grep of README, paper, audit/*.md, reports).
- Paper rendered text: "Role of AI" section (unnumbered) says "Process-separated AI reviews checked the proofs and certificates ... The release repository records the sources, the reviews and their dispositions." This is process-history language ("reviews"), though it is a disclosure, and writing-log.md calls it required. Reported as an informational item, not an error.
- README table row: "review outside the drafting process under way" and README line 58 "the frozen notes": process-history wording, outside the listed words. Informational.
- paper/main.tex contains 14 `% WRITING-FLAG n` comments (and a header "Draft" and the date line "Draft."). They are not in the PDF text but are tracked and public in the source. README links the TeX source ("inspect the TeX source").
Findings: H1 (WRITING-FLAG comments in the linked TeX source; 14), H2 (paper "Draft" header and date line, intentional for a draft but should be removed at release), H3 (README status paragraph and "Role of AI" use process wording; informational). Count: 3 (H1 is the only one that conflicts with the listed rule; H2 and H3 informational).

## 6. Abstract claim to supporting result
1. Orientation determines the spectrum of a sum; Voiculescu: free probability predicts limit spectrum of the sum and of every self-adjoint polynomial; Collins-Male: no outliers. Cited background, intro paragraphs lines 54-59. OK. (Corollary 2 is the paper's own statement for the sum.)
2. Same spectral predictions with a fixed Hadamard matrix and random signed permutation: Corollary 2 (sum) and Theorem 1 (polynomials). OK; for general self-adjoint polynomials the spectrum statement is not a numbered result (F2.5).
3. About n log2 n random bits: intro (cost of a signed permutation, 2^n n! elements). OK.
4. Anderson-Farrell proved the limiting distributions for this construction and asked for an analogue: intro, Cor 3.2 and section 8 quotation. OK.
5. Trace-only convergence can miss an exceptional eigenvalue: intro paragraph defining strong convergence. OK.
6. Almost sure convergence in normalized trace and operator norm for every fixed noncommutative polynomial, strongly convergent deterministic inputs: Theorem 1. OK.
7. Each input may be a finite tuple of noncommuting matrices: Theorem 1 ("No commutativity is required within a tuple"). OK.
8. More than two tuples via random diagonal signs, as in Anderson-Farrell: Theorem 1 with D_{1,n},...,D_{b,n}. OK.
9. Any unitary with entries at most n^{-1/2+o(1)}: eq. (flat), Theorem 1. OK.
10. Without signs the conclusion fails for the discrete Fourier matrix: Proposition 4 (failure for particular projections, shown in probability). OK.
11. Norm of word sums bounded by a polynomial in l: Proposition 5.1. OK.
12. Inverses at every word length from one fixed finite set of elements of each matrix algebra: Proposition 6.1. OK.
All twelve claims are supported.

## Final summary
ABSTRACT-MATCH: README yes; paper yes (no character-level differences after whitespace normalisation; PDF title metadata correct)
WHAT-IS-NEW: FINDINGS (5)
CREDITS: FINDINGS (4)
NUMBERS: CONSISTENT
HYGIENE: FINDINGS (3)
ABSTRACT-SUPPORT: all supported
OVERALL: PASS AFTER FIXES (F2.1 add n>=4 and "range contains the constant vector" to README Prop 4; F2.2 qualify README Prop 5.1 "uniformly in n" and add bounded-alphabet hypothesis; F3.4 add the source-scope qualifier to the paper's novelty sentences at lines 90 and 112, or soften them; F3.1 change README "due to" to "see" for Ricard-Xu; H1 strip the 14 WRITING-FLAG comments from main.tex and decide whether to keep "Draft" in header and date line; optional: F2.3, F2.4, F2.5, F3.2, F3.3)
