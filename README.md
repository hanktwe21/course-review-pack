# course-review-pack

A portable **skill** that turns a course's own material into a polished, exam-focused
review pack — and a one-sheet A4 cheat sheet for exams that allow one page.

Written for the DeepSeek Harness (DSH) skill format: one `SKILL.md` plus optional
templates. It also works as a plain prompt/playbook for any LLM agent that can read
files and run `typst`.

## What it produces

A single A4 PDF (typically 40–80 pages) with a fixed 8-part structure:

1. Front matter — exam intel (format, marks, scope, language) + knowledge map
2. –6. One chapter per teaching unit: one-line summary → knowledge map → concepts and
   formulas *with validity conditions* → step-by-step recipes → worked examples
   (verified) → common traps → self-test list
7. Formula cheat card — every formula with a "when to use it" column
8. Mock exam — past paper or self-made problems, full solutions, answer key, scoring rubric

Optional: a two-page two-sided A4 cheat sheet (grayscale-safe) for open-note exams.

## What makes it different from "summarise my slides"

- **Asks for the full material inventory first** — slides, notes, textbook, homework
  (with/without solutions), past papers, recordings, exam rules — then reports what is
  missing and what that implies.
- **Writes for an average student**: no "obviously", every formula carries its
  precondition, every problem type gets a numbered recipe.
- **No study-plan filler**: no "7-day timetable" unless explicitly requested.
- **Verified**: worked examples are re-derived and checked by substitution.
- **Language follows the reader**; for English-medium exams it adds copy-ready English
  solution blocks and phrase cards on top of the native-language explanation.
- Ships hard-won **Typst 0.15 pitfalls** (collapsed blocks, unusable page columns,
  tables without `width`, Σ/∫ row height, …) and tool fallbacks for macOS.

## Install (DSH)

```bash
git clone https://github.com/hanktwe21/course-review-pack.git
mkdir -p ~/.dsh/skills/course-review-pack
cp course-review-pack/SKILL.md ~/.dsh/skills/course-review-pack/SKILL.md
```

The skill appears in the session skill list as `course-review-pack` and triggers on
"make review material for <course>", "midterm/final review", "cheat sheet", etc.

## Use without DSH

Paste `SKILL.md` into your agent as the system/developer prompt and point it at the
course folder. `templates/` contains a ready-to-compile Typst scaffold:

```bash
typst compile templates/main.typ out.pdf     # needs typst >= 0.13
```

- `templates/template.typ` — page setup + macros (`kw` / `fx` / `tip` / `warn` / `ex` / `ans` / `fig` / `tag` / `chk`)
- `templates/template-en.typ` — same, plus `eng` / `cn` / `term` / `phrase` / `hwtag` for English-medium courses
- `templates/preview.typ` — compile a single chapter: `typst compile --input ch=ch2 preview.typ ch2.pdf`
- `examples/brief-template.md` — the 10-section brief the skill asks you to fill in before writing
- `examples/brief-example-probability.md` — a filled example (probability & statistics, English exam, Chinese notes)

## Repository layout

```
SKILL.md                     the skill itself
templates/                   Typst scaffold (Chinese + English variants)
examples/                    brief template and a filled example
LICENSE                      MIT
```

## Requirements

- [Typst](https://typst.app) ≥ 0.13 (tested on 0.15.1; a static binary is enough, no LaTeX)
- Python 3 with `pypdf` for PDF inspection (optional but recommended)
- On macOS, `sips` is handy for rasterising scanned pages

## License

MIT — see [LICENSE](LICENSE). Use it, fork it, adapt it to your school.
