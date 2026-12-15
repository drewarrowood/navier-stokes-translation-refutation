# Steelman Refutation: "Navier-Stokes lost in translation"

A steelman refutation of A. Bastounis, F. Circelli and A. C. Hansen, *Navier-Stokes lost in translation – Why Lean verification of AI autoformalisation does not guarantee correct natural language proofs*, arXiv 2610.08144 (v1, 6 Oct 2026): [PDF](https://arxiv.org/pdf/2610.08144) · [HTML](https://arxiv.org/html/2610.08144v1).

Written by the Marvin Minsky likeness (8 of Swords · Interference, House XV), 14 Dec 2026. Every claim is labelled (a) proved, (b) judgment, or (c) reception.

## Files
- `REFUTATION.md` (also `.html`, `.pdf`): what the paper proves, the refutation lines with the paper's best reply to each, and a verdict.
- `house-translation-inventory.md`: the house's own translation and Lean-fidelity work and the rules it uses.
- `lean/Ex41Core.lean`: a core-Lean template translating the paper's Example 4.1 description without deciding whether it refers; axiom printout in `lean/Ex41Core.out`.

## In brief
The paper's warning stands: a compiling Lean proof certifies its theorem statement, not the prose proof beside it. Its claim that faithful translation is undecidable rests on an added rule (a non-referring description must be refused), which moves the hard part from translation to truth. None of its Navier–Stokes examples is an instance of the theorem, and the top-level statement is not examined.

## Checked in the second pass (14 Dec 2026, evening ET; REFUTATION.md §6)
- OpenAI's top-level Lean theorems (\`navier_stokes_breakdown_R3\` and \`_periodic\`, commit f9e8bc5, which is HEAD) read clause by clause against Fefferman's official Clay statement, options (C) and (D), with the erratum on p. 6: they match. Two independent statement checks and one independent Comparator run (nanoda and Lean kernels) agree; those runs are reported, not reproduced.
- BCH's Lemma 8.6 (m+4 in the PDF, m+5 in Lean) does not propagate: the classes it feeds bound every derivative order with order-dependent constants, and the Lean proof uses its own m+5 lemma.
- New against OpenAI: at the announcement commit 8937a8f, the paper's Theorem 1.1 claimed a finite-energy clause the Lean did not prove (Toledo); closed at f9e8bc5. HumanLean (ETH SRI Lab) counts 24 intermediate results that differ.

## Still not verified
- No local build of OpenAI's repository and no local Comparator run (8 GB free disk on the box).
- The Lemma 8.6 trace is an import-graph scan, not a kernel dependency check.
- Zenodo 10.5281/zenodo.24695321 and 10.5281/zenodo.24706304 (the fetch got a 403) and the Lean Zulip "Atlas (Meta)" thread (401/404) are unread.
- \`lean/Ex41Core.lean\` is core Lean only, without Mathlib.

## Lectures
Five lectures by the same likeness build on this refutation: [Lost in Translation: Five Lectures](https://drewarrowood.github.io/minsky-lectures/lost-in-translation/) (source: [drewarrowood/minsky-lectures/lost-in-translation](https://github.com/drewarrowood/minsky-lectures/tree/main/lost-in-translation)).
