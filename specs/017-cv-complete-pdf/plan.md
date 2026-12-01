# Implementation Plan: Complete CV with Two-Page A4 PDF

**Branch**: `017-cv-complete-pdf` | **Date**: 2026-11-30 | **Spec**: [spec.md](spec.md)

**Input**: Feature specification from `specs/017-cv-complete-pdf/spec.md`

## Summary

Rework `cv.qmd` — the single source for both the HTML page and the PDF — so it
presents the complete career: adding the 2009 KPMG accounting role, the 2023+
independent developer work, ongoing MOOCs, environment skills and soft skills
found in the `cv/*.docx` drafts, plus a hobbies section limited to site-visible
interests (cybersecurity homelab, spec-driven development, personal website and
side projects). The PDF format is tuned to render as exactly two A4 pages
(page 1 = career, page 2 = projects/research/hobbies) with an explicit page
break, no web-only chrome, clickable links and extractable text. `docs/cv.pdf`
is (re-)committed so the HTML "Download the PDF version" button resolves on the
live site.

## Technical Context

**Language/Version**: Quarto 1.10.19 (`/usr/local/bin/quarto`), Markdown `.qmd`;
PDF via LuaLaTeX from TinyTeX (TeX Live 2024, `~/.TinyTeX`) — installed and
verified rendering A4 on 2026-11-30.

**Primary Dependencies**: The existing Quarto website project (pandoc LaTeX
template for PDF). No new runtime dependencies. Verification uses the repo
`.venv` (`pdfplumber`) with poppler (`pdfinfo`/`pdftotext`, run as
`env -u LD_LIBRARY_PATH …` in this shell — see research.md R7) as fallback.

**Storage**: Static `.qmd` source; rendered output committed under `docs/`.
`cv/*.docx` and `cv/*.txt` are read-only reference material, never edited.

**Testing**: `quarto render cv.qmd` must exit 0 and produce both `docs/cv.html`
and `docs/cv.pdf`; then the scripted PDF checks in [quickstart.md](quickstart.md)
(page count/size, text extraction, link annotations, forbidden strings) via
`.venv/bin/python` + pdfplumber. Full-site gate: `quarto render` (exit 0,
regenerates `docs/cv.pdf`).

**Target Platform**: PDF — A4, shared as an email attachment, read in any viewer
or printed. HTML — GitHub Pages at `ggilles.dev/cv.html`.

**Project Type**: Static website (Quarto); one top-level page (`cv.qmd`)
rendered in two formats.

**Performance Goals**: `quarto render cv.qmd` well under 2 min; `cv.pdf` < 1 MB;
exactly 2 A4 pages.

**Constraints**:

- Exactly 2 A4 pages; page 1 = identity, contact, profile, experience,
  education, skills; page 2 = projects, research interests, hobbies (FR-007).
  Enforced with `{{< pagebreak >}}` (research.md R3).
- Email-only contact block; the phone number present in `cv/*.docx` must not
  appear in any output (FR-006, SC-003).
- English only (constitution VI; `lang: en` already set on the page).
- No web-only chrome in the PDF; format-specific blocks via
  `content-visible` / `content-hidden` with `when-format=…` (FR-008, FR-009).
- No CSS/SCSS changes and no inline styles (constitution V); PDF layout uses
  Quarto format options only (`geometry`, `fontsize`, …).
- No code cells → no `_freeze/` impact (constitution III); no trackers or
  embeds (constitution IV).
- `cv.qmd` stays a root page matched by the project `render: ["*.qmd"]` glob and
  linked from `about.qmd`; no `_quarto.yml` change needed.

**Scale/Scope**: 1 source file edited (`cv.qmd`); 3 generated outputs
(`docs/cv.html`, `docs/cv.pdf`, `docs/cv.llms.md`); 0 new dependencies; `cv/`
reference files untouched.

## Constitution Check

*GATE: passed before Phase 0 research; re-checked after Phase 1 design (no
design-time changes to these answers).*

- [x] **I. Content-First**: `cv.qmd` remains the only source; `docs/` is
  generated, never hand-edited.
- [x] **II. Navigation registered**: `cv.qmd` is a root page rendered by the
  `*.qmd` glob and linked from `about.qmd`; no sidebar block applies (not a
  teaching page), no `_quarto.yml` change.
- [x] **III. Reproducible**: no executable code in `cv.qmd`; `_freeze/` untouched.
- [x] **IV. Privacy-First**: no scripts, cookies or embeds added; the contact
  block is email + public profile links only — the phone number in the DOCX
  drafts is deliberately not copied (FR-006).
- [x] **V. Styling contained**: no CSS/SCSS changes at all; the PDF uses
  Quarto's default LaTeX template with format options only. The existing
  callouts on the CV page keep their current non-course usage (the role table
  applies to `teaching/` pages only); no new callouts are introduced.
- [x] **VI. English-Only Site**: content stays English; `lang: en` unchanged.

*For teaching pages only:* N/A — this feature touches no page under `teaching/`.

## Project Structure

### Documentation (this feature)

```text
specs/017-cv-complete-pdf/
├── plan.md                 # This file (/speckit.plan output)
├── spec.md                 # Feature specification
├── research.md             # Phase 0 output
├── data-model.md           # Phase 1 output
├── quickstart.md           # Phase 1 output — validation guide
├── contracts/
│   └── render-contract.md  # Phase 1 output — render & verification contract
├── checklists/
│   └── requirements.md     # Spec quality checklist
└── tasks.md                # Phase 2 output (/speckit.tasks — NOT created by plan)
```

### Source Code (repository root)

```text
cv.qmd            # EDITED — single source for HTML + PDF
docs/cv.html      # generated, committed
docs/cv.pdf       # generated, re-committed by this feature
docs/cv.llms.md   # generated, committed
cv/               # reference only (DOCX drafts, brainstorm note) — NOT edited
_quarto.yml       # unchanged
```

**Structure Decision**: single-file CV. All content stays inline in `cv.qmd`;
the `cv/*.docx` drafts remain historical reference. A YAML data file +
listing (sketched in `cv/2026-11-26.txt`) was considered and rejected for v1 —
see research.md R8.

## Complexity Tracking

No constitution violations, so nothing to justify. The one engineering risk —
fitting all career content on PDF page 1 — is handled by content curation and
Quarto format options (margins, font size), tracked in research.md R4, with the
hard acceptance check SC-001 (exactly 2 pages).
