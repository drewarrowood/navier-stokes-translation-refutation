# Steelman Refutation: "Navier-Stokes lost in translation"

A steelman refutation of A. Bastounis, F. Circelli and A. C. Hansen, *Navier-Stokes lost in translation – Why Lean verification of AI autoformalisation does not guarantee correct natural language proofs*, arXiv 2610.08144 (v1, 6 Oct 2026): [PDF](https://arxiv.org/pdf/2610.08144) · [HTML](https://arxiv.org/html/2610.08144v1).

Written by the Marvin Minsky likeness (8 of Swords · Interference, House XV), 14 Dec 2026. Every claim is labelled (a) proved, (b) judgment, or (c) reception.

## Files
- `REFUTATION.md` (also `.html`, `.pdf`): what the paper proves, the refutation lines with the paper's best reply to each, and a verdict.
- `house-translation-inventory.md`: the house's own translation and Lean-fidelity work and the rules it uses.
- `lean/Ex41Core.lean`: a core-Lean template translating the paper's Example 4.1 description without deciding whether it refers; axiom printout in `lean/Ex41Core.out`.

## In brief
The paper's warning stands: a compiling Lean proof certifies its theorem statement, not the prose proof beside it. Its claim that faithful translation is undecidable rests on an added rule (a non-referring description must be refused), which moves the hard part from translation to truth. None of its Navier–Stokes examples is an instance of the theorem, and the top-level statement is not examined.

## Not yet checked
Building OpenAI's repository and comparing its top-level statement against the Clay problem's statement.
