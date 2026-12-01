# Phase 0 Research — Complete CV with Two-Page A4 PDF (017)

Format: Decision / Rationale / Alternatives considered. Every item was
verified empirically in this repo on 2026-11-30 unless noted.

## R1 — PDF engine: keep LaTeX (LuaLaTeX via TinyTeX)

- **Decision**: keep Quarto's default PDF engine (LaTeX). `quarto render cv.qmd
  --to pdf` runs `lualatex` from `~/.TinyTeX` (TeX Live 2024) and produced A4
  output, exit 0.
- **Rationale**: TinyTeX is already installed here and `docs/cv.pdf` exists in
  git history (commits 26abdcf, b9d6d0b, c2a9e5d), so the LaTeX toolchain is a
  pre-existing repo requirement, not a new dependency. LaTeX gives precise
  page control (`geometry`, `{{< pagebreak >}}`).
- **Alternatives**: Typst (bundled at `/opt/quarto/bin/tools/x86_64/typst`) —
  rejected: would need a new typst template for a CV layout; the LaTeX path is
  already proven in this repo. WeasyPrint — rejected: HTML-derived PDF with
  weaker page control.

## R2 — Format-conditional content: `content-visible` / `content-hidden` with `when-format`

- **Decision**: use `::: {.content-visible when-format="html"}` /
  `when-format="pdf"}` divs for format-specific blocks.
- **Rationale**: already in use on `cv.qmd`; measured on the current render —
  the HTML-only "Download the PDF version" button is absent from the PDF text,
  and a scratch test doc confirmed `content-visible when-format="pdf"` content
  renders into the PDF.
- **Alternatives**: separate `.qmd` files per format — rejected: breaks the
  single-source requirement (FR-009) and constitution I.

## R3 — Enforcing the page split: `{{< pagebreak >}}`

- **Decision**: one explicit `{{< pagebreak >}}` before the
  projects/research/hobbies section (FR-007).
- **Rationale**: verified in a scratch `.qmd` — renders exactly 2 pages under
  LuaLaTeX. Keeps page 1 = career and page 2 = the rest regardless of content
  growth; overflow surfaces as a page 3, so SC-001 fails loudly instead of
  clipping (edge case "content growth").
- **Alternatives**: raw LaTeX `\newpage` — same effect, less portable;
  letting content flow — rejected: violates the fixed page-1/page-2 layout.

## R4 — Fitting page 1: curation + geometry, never tiny fonts

- **Decision**: page 1 fits via (a) curated, tight bullets; (b)
  `format.pdf.geometry` margins ≈ 1.6–2 cm; (c) `fontsize: 10pt` (already set);
  (d) skills as a compact table rather than prose. Font floor: 9 pt. If
  content still overflows, trim prose — not typography.
- **Rationale**: the unmodified `cv.qmd` already renders 3 A4 pages at Quarto
  defaults (measured: `pdfinfo` Pages = 3), so margins + compaction must absorb
  roughly a page, and the newly added content (KPMG role, 2023+ dev work,
  MOOCs, soft skills) makes curation mandatory anyway.
- **Alternatives**: two-column LaTeX layout or custom template — rejected for
  v1 (complexity, maintenance); `documentclass: scrartcl` — rejected, no gain
  over `article` here.

## R5 — The `date: last-modified` line in the PDF title block

- **Decision**: keep it. The PDF title block shows the ISO date (measured:
  "2026-11-11"), which doubles as a freshness marker on an emailed CV; the
  HTML page is unchanged.
- **Rationale**: Quarto metadata is document-level; a per-format `date` is not
  supported without hacks.
- **Alternatives**: drop `date` everywhere and re-add an HTML-only "last
  updated" line — rejected: loses the freshness signal in the PDF for free.

## R6 — Getting `cv.pdf` deployed

- **Decision**: rely on the standard site render — `quarto render` produces
  `docs/cv.pdf` because the document declares both formats (historical commits
  confirm; a full local `quarto render` was launched during planning to
  re-confirm). This feature re-commits `docs/cv.pdf` so the HTML download
  button resolves on the live site.
- **Rationale**: the repo deploys by committing `docs/` (no CI workflows are
  present), and the mechanism already exists — the file is simply missing from
  the current HEAD.
- **Alternatives**: CI-only PDF build, or copying the PDF via `resources:` —
  rejected: no CI in this repo, and `resources:` would copy a stale artifact.

## R7 — PDF verification tooling in this environment

- **Decision**: verify with the repo `.venv` — `.venv/bin/python` with
  `pdfplumber` (already in requirements.txt) for page count/size, text
  extraction and `/URI` link annotations. Fallback: poppler
  `pdfinfo`/`pdftotext`, but they must be run as
  `env -u LD_LIBRARY_PATH pdfinfo …` because the interactive shell's
  `LD_LIBRARY_PATH` makes poppler crash with a GLIBCXX version error
  (observed 2026-11-30).
- **Rationale**: pdfplumber is already a project dependency; poppler is present
  but broken under the current shell env.
- **Alternatives**: adding `pypdf` to requirements.txt — unnecessary, pdfplumber
  covers all checks.

## R8 — Single source: inline in `cv.qmd`, no YAML data file

- **Decision**: keep all CV content inline in `cv.qmd`; no `cv-data.yml` +
  listing.
- **Rationale**: ~6 entity types; a second file adds maintenance for little
  gain. The `cv/2026-11-26.txt` brainstorm sketches YAML listings
  (Quarto-Vitae-style) — noted as the path if per-application CV variants are
  ever needed.
- **Alternatives**: YAML data + EJS listing — deferred; not needed for a
  curated two-page CV.

## R9 — Phone number

- **Decision**: no phone number anywhere (user decision, 2026-11-30). The
  `+33 6 34 99 79 74` present in `cv/*.docx` is NOT copied into `cv.qmd`;
  SC-003 greps both rendered outputs for it.

## R10 — Scope guard

- **Decision**: `cv/*.docx` and `cv/*.txt` are reference-only — not edited,
  moved or deleted by this feature; `docs/` is never hand-edited (constitution
  I).
