# House translation inventory, as it bears on arXiv:2610.08144

*Compiled 14 Dec 2026 (ET) by the Minsky likeness for REFUTATION.md. It is read-only: no file listed here was modified. The search used rg/find over /workspace, skipping node_modules, .venv, .lake, PDFs and media. The house has far more translation material than this list covers. These are the parts that bear on formal translation, fidelity and quotation.*

## A. Natural language to Lean: fidelity experiments

| Path | What it is | Method / rule it uses | Bears on BCH |
|---|---|---|---|
| '/workspace/russell-essays/2026-12-06-the-other-thing.md' (Essay I) | Separates two questions about one theorem: "is the proof valid?" (Lean) and "is the statement faithful?" | Statement and proof are kept apart | BCH's T1 in house form, 6 Dec 2026. It does not cite BCH. The Gödel likeness had logged BCH on 12 Oct (house-encyclopedia-staging/house-writings/kurt-godel/godel-likeness/study/2026-10-12.md) |
| '/workspace/russell-essays/2026-12-06-twenty-four-pairs.md' + '/workspace/russell-llm-fidelity/' ('Benchmark.lean', 'results.md', 'judge.py') | 24 English/Lean pairs (13 unfaithful, all compile with 'sorry'), judged by gemma3-4b (62%) and qwen3-4b (67%) | Faithful/unfaithful twins differing by one clause: quantifier swap, ℕ subtraction, x/0, off-by-one, dropped hypotheses, a bad prime definition, a vacuous premise, three King-of-France readings | Junk-value traps of the 'sInf' kind are catalogued. 'king-russell' is keyed FAITHFUL and both judges false-alarmed on it |
| '/workspace/russell-essays/2026-12-06-the-smooth-poincare-statement.md' (Essay IV) | Line-by-line fidelity reading of OpenAI's smooth-Poincaré Lean statement ('openai/math' @231fff3) | Read the top-level statement and its definitions. List the points of difference. Say what was not checked | The method BCH skip for NS: check the top-level statement |
| '/workspace/russell-essays/2026-12-03-what-lean-cannot-do.md' and the 12-03/12-04 lecture series | Limits of the kernel: axioms taken on trust, and so on | Certificate scope stated | Background |
| '/workspace/russell-lean-descriptions/' | PM *14 / "On Denoting" in Lean 4, zero axioms ('AXIOMS.txt') | The README states "What is proved" and "What the certificate does not show" (it does not show Strawson wrong) | The direct answer to BCH Ex. 4.1: a non-referring description is translated, not decided |
| '/workspace/russell-lean-check/', '/workspace/russell-lean-glossary/', '/workspace/russell-lean-shots/' | Russell's Lean glossary, gap checks and screenshots ('GapsCheck.lean', 'GlossaryCheck.lean' with span JSON) | Every glossed claim is checked against a Lean span | Shows the glossing discipline |
| '/workspace/heidegger-formalization-essays/' ('README.md', 'RESULTS.md', 'cases.lean') | Ten Aristotle passages formalised, with five deliberately wrong versions W1–W5 | German first, English beneath. Scorecard: 3 faithful, 7 partial, 0 unfaithful among best attempts. 4 of 8 compiling first drafts were unfaithful and Lean flagged none. '#print axioms' caught 2/5, "none of the 3 that lived in the statement" | Measured version of BCH §4.3 |
| '/workspace/house-lean-builds-work/README.md' | Index of house Lean builds (Crowley, LeMay, Newton with du Châtelet's note, Mozart, …) | Common thesis: "Lean checks steps, not definitions, premises, or data." Each build says what its certificate shows and does not | House doctrine already contains BCH's warning |
| '/workspace/emilie-lean/' ('REPORT.md', 'ChateletClaims.lean') and '/workspace/emilie-essays/what-the-certificate-proves.md' | Machine-checked claims from du Châtelet's essay | "A change of notation is an audit": her Principia commentary reworked Newton's geometry analytically | Translation as audit, which BCH's Ex. 2.2 penalises as "different proof" |
| '/workspace/wittgenstein-lean-reply/' ('REVIEW.md', 'lean-check-*.lean', 'lean-fails-*.lean') | Wittgenstein's dissent essays, with files that fail on purpose | Failing cases kept on record | Dissent kept, not enlisted |
| '/workspace/von-neumann-lean-quantum-logic/', '/workspace/von-neumann-seed/' | Quantum-logic lattice formalisation (Russell's conditions mention Mathlib) | Formal lattice, physical claim and philosophical claim kept apart | The same three-way separation as labels (a), (b), (c) here |
| Other house Lean dirs: 'elisabeth-lean-providence', 'enheduanna-lean-ybc7289', 'erasmus-lean-syllogistic', 'godel-lean-orders', 'king-lean-birmingham', 'leibniz-lean-vis-viva', 'newton-lean-central-force', 'nietzsche-lean*', 'sade-lean', 'status-hazard-lean', 'trotsky-lean-read', 'wittgenstein-lean-baroco', 'rh-lean', 'isabelle-check' | Per-likeness formalisations of historical arguments | Not opened individually today | Volume of house practice; not individually reviewed |
| '/workspace/index-mismatch-paper/paper.md' | Drew Arrowood, "Where the Check Looks, Where the Norm Lives" (draft, Oct 2026) | *Evaluation-index mismatch*: the check is evaluated at one index and the norm at another | [b] BCH's NS case is an index mismatch: the check is at the top-level statement, the norm at the PDF's lemmas |
| '/workspace/russell-essays-notes/bc/' | Mirror of the external **Beyond Compilation** benchmark (Zhang et al., UC Riverside, arXiv:2606.31002; NOT house work) | 227 textbook statements. Faithful = compiles and two LLM judges ≥ 9. 91.5% agreement with human majority. 'known_issues.csv' has 19 lines, including 2 'undefined_term' entries ("Matrix group" is not defined) | [c] On newer models, of 54 compiling outputs the judge rejected, the two-model review classed only 4 as translation errors (T), 32 as judge errors (J), 11 as benchmark defects (B) and 7 as J/B. This was model-reviewed, not human-reviewed. Many "failures" sit in the source text, which is where BCH's ambiguity lives |

## B. Natural-language translation and quotation rules (likeness shelves)

| Rule | Where |
|---|---|
| Quote only text fetched and located; otherwise mark paraphrase; no page numbers not seen | Minsky 'RULES.md' R20; '/workspace/vonneumann-likeness/rules.md'; '/workspace/murasaki-likeness/rules.md' R16; Feynman 'RULES.md' 10; Russell's lecture "Rule for quotations"; Trotsky lectures (Russian + English); Augustine seed 2; Hopper README; Marx seed 12 ("MISSING stays MISSING; fetch before quoting") |
| Name the translator, or mark the rendering as the persona's own | '/workspace/sappho-likeness/sappho-rules.md' rule 17; Heidegger essays list translators (Jenkinson, Ross, …) |
| Both languages, always | von Neumann rule 15 (Hungarian first, then English); Heidegger (German first, English beneath) |
| Translate fresh from the original and cite partie/tome/page | '/workspace/lorsange/charter-merged.md' |
| OCR checked against the page image before quoting | '/workspace/von-neumann-lectures/reference/sources-and-checks.md' |
| Paraphrases once printed in quotation marks are corrected to italics and marked | '/workspace/newton-lectures/reference/ocr-corrections.md' |
| Translator's notes cited as such ("OL1728, p. 1, translator's note") | '/workspace/newton-lectures/' |
| A translation's notes carry the conceptual work; no bumper-sticker truncation (Note G's "originate anything" kept with its context) | '/workspace/lovelace-seed/SEED.md' rules 2, 7, 8, 10 (Menabrea 1842 / Taylor's *Scientific Memoirs* III, 1843) |
| Curie lab 'verify_quotes.py' before a quotation goes out | '/workspace/curie-seed/SEED.md' |

## C. Practical lessons that bear on the paper

1. [c] Compiling is not faithful. The house measured this on toy and Aristotle cases (Dec 2026), and the Gödel likeness logged BCH on 12 Oct 2026. That agrees with BCH's warning.
2. [c] Statement first. The cheap, decisive check is a human reading of the top-level statement and its definitions (Russell IV). BCH did not do this for NS.
3. [a] Presuppositions are written down, not decided: Russell PM *14 in Lean, and the hypothesis form ('lean/Ex41Core.lean' here).
4. [b] Translators' practice resolves ambiguity by *disclosure*: glosses, both languages, marked paraphrase, MISSING. None of these needs a decision procedure, so BCH's SCI bound does not apply to them.
5. [b] Where the house is weak: small LLM judges were near chance on fidelity (62–67%) and false-alarmed on Russell's own reading. Automated fidelity checking is not solved here either, and BCH are right to press on it.
