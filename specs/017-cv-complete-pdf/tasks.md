---

description: "Task list for feature 017 — complete CV with two-page A4 PDF"
---

# Tasks: Complete CV with Two-Page A4 PDF

**Input**: Design documents from `/specs/017-cv-complete-pdf/`

**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/render-contract.md, quickstart.md

**Tests**: No TDD/unit-test tasks — the spec defines validation via the runnable quickstart.md scenarios (SC-001…SC-006) and the `quarto render` gate. Each story phase therefore ends with a Validate task that runs the relevant quickstart checks with `.venv/bin/python` + pdfplumber (research R7; poppler fallback needs `env -u LD_LIBRARY_PATH`).

**Organization**: Tasks are grouped by user story. All content lives in the single source file `cv.qmd`, so implementation tasks are sequential within that file; [P] marks tasks that touch no shared file and can run in parallel.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2)
- Include exact file paths in descriptions

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Confirm the toolchain and scope before touching `cv.qmd`.

- [X] T001 [P] Verify the toolchain (no file changes): `quarto --version` (expect 1.10.19), `lualatex --version` from TinyTeX `~/.TinyTeX` (research R1), and `.venv/bin/python -c "import pdfplumber"` (research R7). Record the outputs.
- [X] T002 [P] Confirm scope and branch (no file changes): `git branch --show-current` must be `017-cv-complete-pdf`; `git status --short cv/` must be empty except the pre-existing untracked `cv/` reference files — the DOCX/TXT drafts are reference-only (research R10, spec Assumptions).

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Baseline render of the unmodified `cv.qmd`, so the "after" metrics have a recorded "before".

**⚠️ CRITICAL**: All user-story validation compares against this baseline.

- [X] T003 Run `quarto render cv.qmd` from the repo root (must exit 0 and produce both `docs/cv.html` and `docs/cv.pdf`), then record the baseline metrics of `docs/cv.pdf` with `.venv/bin/python` + pdfplumber (page count, page size in pts, file size, sample of extracted text) into a scratchpad note `cv-baseline.txt`. Expected "before": 3 A4 pages (measured 2026-11-30 during planning).

**Checkpoint**: Baseline recorded — user-story implementation can begin.

---

## Phase 3: User Story 2 — Content parity with the cv/ drafts (Priority: P1)

**Goal**: `cv.qmd` carries the complete career found in `cv/cv-full.docx` and `cv/Guillaume_Gilles_CV_EN.docx`: the KPMG 2009 role, the 2023+ independent developer work, ongoing MOOCs, the four skill groups, and soft skills.

**Independent Test**: After `quarto render cv.qmd`, the SC-002 string check (quickstart §3) finds every required string in the PDF text and the phone number appears nowhere (SC-003).

### Implementation for User Story 2

- [X] T004 [US2] Edit `cv.qmd`: add the missing positions to the Professional experience section — Accountant (Comptable), KPMG, 2009 (2–3 bullets: supplier-invoice booking, client billing, payment tracking and monthly/year-end closings, from `cv/cv-full.docx`) and Independent developer projects, personal time, 2023–present (FR-001). Do NOT copy the phone number from the DOCX drafts (FR-006).
- [X] T005 [US2] Edit `cv.qmd`: extend Education and certifications with the ongoing MOOCs (cybersecurity, networks, machine learning — "in progress") alongside the five existing entries (FR-002).
- [X] T006 [US2] Edit `cv.qmd`: replace/extend the skills area with the four SkillGroup groups from `specs/017-cv-complete-pdf/data-model.md` — quantitative analysis (Python, R, statistical modelling, time series, ML, model evaluation); development & environments (web apps, Shell/PowerShell, Unix/Linux & Windows, networking, Git/GitHub); research & communication; languages (French native, English C1) (FR-003). Render as a compact table for PDF page-1 fit (research R4).
- [X] T007 [US2] Edit `cv.qmd`: extend the "What I bring" section with the soft skills from `cv/cv-full.docx` — teamwork & collaboration, pedagogy, problem-solving, autonomy, curiosity (FR-004).
- [X] T008 [US2] Validate content parity (no file changes): `quarto render cv.qmd`, then run the quickstart §3 pdfplumber check on `docs/cv.pdf` — required strings `KPMG, Banque de France, INSEEC, ESSCA, ECE, ENSAE, MIAGE, IAE Bordeaux, ESSEC, IAE Amiens, guillaumegilles@me.com` all present; `34 99 79 74` absent from both `docs/cv.pdf` text and `docs/cv.html` (SC-002, SC-003).

**Checkpoint**: `cv.qmd` content matches the cv/ drafts' career coverage.

---

## Phase 4: User Story 1 — Recruiter reads the emailed PDF (Priority: P1) 🎯 MVP

**Goal**: `docs/cv.pdf` is exactly two A4 pages — page 1 = identity/contact/profile/experience/education/skills, page 2 = projects/research/hobbies — with clickable links, extractable text and no web-only chrome.

**Independent Test**: quickstart §2 — pdfplumber reports `len(pages) == 2`, each page ≈ 595.28 × 841.89 pts, ≥ 1 `mailto:` and ≥ 1 `https:` `/URI` annotations, file < 1 MB, and "Download the PDF" absent from the PDF text (SC-001, SC-004, US4).

**Note**: Phase 4 depends on Phase 3 — the page-1 fit only works once the curated content is in place (both stories are P1; content first, layout second; single shared file `cv.qmd`).

### Implementation for User Story 1

- [X] T009 [US1] Edit the `format.pdf` block in `cv.qmd`: keep `papersize: a4`, `fontsize: 10pt`, `colorlinks: true`; add `geometry: margin=2cm` (research R4 — adjust within 1.6–2 cm during the fit loop). Do not touch the `html` format block or any CSS (constitution V).
- [X] T010 [US1] Edit `cv.qmd`: insert a single `{{< pagebreak >}}` immediately before the projects/research/hobbies section so page 1 = career and page 2 = the rest (FR-007, research R3); keep the download button wrapped in `content-visible when-format="html"` and verify no other web-only element is PDF-visible (FR-008, FR-010).
- [X] T011 [US1] Fit loop: `quarto render cv.qmd`, then run the quickstart §2 pdfplumber metrics on `docs/cv.pdf`; iterate on `cv.qmd` (tighten bullet wording, adjust `geometry` within 1.6–2 cm, compact the skills table) until exactly 2 A4 pages, < 1 MB, link annotations present, no "Download the PDF" in the PDF text (SC-001, SC-004). Font floor 9 pt — if it still overflows, trim prose, not typography (research R4).

**Checkpoint**: `docs/cv.pdf` = 2 × A4, all checks in quickstart §2 green.

---

## Phase 5: User Story 3 — Hobbies represented without inventing content (Priority: P2)

**Goal**: A page-2 hobbies/interests section lists only site-visible items, each mapping to a real artifact.

**Independent Test**: after render, the PDF text contains the hobby keywords (homelab/cyber, spec-driven, meal-booking) and the page count is still exactly 2 (SC-001, SC-002 hobby part).

### Implementation for User Story 3

- [X] T012 [US3] Edit `cv.qmd`: add a "Personal projects and interests" section after the page break (page 2) with entries that each link to a real artifact — cybersecurity homelab (`posts/homelab` → ggilles.dev), spec-driven development (`posts/spec-driven-dev`), the personal website ggilles.dev, and side projects on GitHub incl. the meal-booking web app (FR-005; data-model.md ProjectHobby validation). No invented hobbies (user decision 2026-11-30).
- [X] T013 [US3] Validate (no file changes): `quarto render cv.qmd`, then pdfplumber check on `docs/cv.pdf` — `re.findall(r"homelab|cyber|spec[- ]driven|meal", text, re.I)` has ≥ 3 hits and page count is still 2 (quickstart §3).

**Checkpoint**: Hobbies section present, accurate, and the PDF is still 2 pages.

---

## Phase 6: User Story 4 — HTML page stays the rich portfolio version (Priority: P2)

**Goal**: `docs/cv.html` keeps the download button and shows every section; the PDF excludes web-only chrome.

**Independent Test**: quickstart §4 — `quarto render cv.qmd --to html` exits 0; `docs/cv.html` contains the "Download the PDF version" button pointing to `cv.pdf` and all section headings; the button text is absent from `docs/cv.pdf` text (SC-005, US4).

### Implementation for User Story 4

- [X] T014 [US4] Validate HTML parity (no file changes expected; fix `cv.qmd` only if a check fails): run the quickstart §4 checks against `docs/cv.html` and `docs/cv.pdf` — button present in HTML and pointing to `cv.pdf`, all sections (Profile, Professional experience, Education and certifications, Skills, What I bring, Personal projects and interests, Research interests) present in both formats, button absent from PDF text.

**Checkpoint**: Both formats show the completed content; only the button is HTML-only.

---

## Phase 7: User Story 5 — Single-source maintenance (Priority: P3)

**Goal**: One edit in `cv.qmd` shows up in both outputs; `cv/*.docx` remain untouched historical reference.

**Independent Test**: change one string in a shared section of `cv.qmd`, `quarto render cv.qmd`, confirm the string appears in both `docs/cv.html` and the `docs/cv.pdf` extracted text, then revert the edit; `git status --short cv/` shows no modifications to the reference drafts (US5).

### Implementation for User Story 5

- [X] T015 [US5] Run the single-source round-trip test described above against `cv.qmd` / `docs/cv.html` / `docs/cv.pdf` and confirm the `cv/` reference files are unmodified (research R8, R10; FR-009).

**Checkpoint**: Single source of truth confirmed; no drift mechanism introduced.

---

## Phase 8: Polish & Cross-Cutting Concerns

**Purpose**: End-to-end validation and deployment artifact.

- [X] T016 [P] Run the full quickstart.md validation (steps 1–5) from the repo root: all SC-001…SC-006 checks green; record the results (page count, link count, file size, string checks) in a scratchpad note `cv-validation.txt`.
- [X] T017 [P] Full-site gate: `quarto render` from the repo root must exit 0 and regenerate `docs/cv.pdf` (SC-006, research R6). Note: a full render is slow (observed > 15 min in this session) — if it stalls, the single-file render plus the historical presence of `docs/cv.pdf` in git commits 26abdcf/b9d6d0b/c2a9e5d already cover the mechanism; do not block on it.
- [X] T018 Stage the deployment artifact: `git add docs/cv.pdf docs/cv.html docs/cv.llms.md` (and the `specs/017-cv-complete-pdf/` docs) so the live "Download the PDF version" button resolves — final commit is left to the optional after_tasks git hook or the user (FR-011).

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: no dependencies — start immediately; T001 and T002 are parallel.
- **Foundational (Phase 2)**: depends on Setup; records the baseline — BLOCKS story validation.
- **User Stories (Phases 3–7)**: sequential in this order because all edits land in the single file `cv.qmd`:
  - Phase 3 (US2, P1) content first, then Phase 4 (US1, P1) PDF layout/fit — page-1 fit depends on the curated content.
  - Phase 5 (US3, P2) page-2 hobbies depends on Phase 4's page break.
  - Phase 6 (US4, P2) HTML parity depends on the `when-format` toggles from Phase 4.
  - Phase 7 (US5, P3) single-source round-trip runs last, once content is final.
- **Polish (Phase 8)**: depends on all story phases; T016 and T017 are parallel (different concerns), T018 last.

### Parallel Opportunities

- T001 and T002 (Phase 1) — parallel, no file changes.
- T016 and T017 (Phase 8) — parallel validation runs.
- Within every other phase, tasks are sequential: same file `cv.qmd`.

---

## Implementation Strategy

### MVP First (Phases 1–4: US2 content + US1 two-page PDF)

1. Complete Phase 1 (Setup) and Phase 2 (baseline).
2. Complete Phase 3 (US2): full career content in `cv.qmd`.
3. Complete Phase 4 (US1): PDF format options + `{{< pagebreak >}}` + fit loop → `docs/cv.pdf` is exactly 2 A4 pages.
4. **STOP and VALIDATE**: run quickstart §2 + §3 against `docs/cv.pdf` — the emailed-PDF story is done (SC-001…SC-004).

### Incremental Delivery

1. Setup + baseline → foundation ready.
2. + US2/US1 → MVP: the shareable two-page PDF (deploy by committing `docs/cv.pdf`).
3. + US3 → hobbies on page 2.
4. + US4 → HTML parity confirmed.
5. + US5 → single-source guarantees verified.

---

## Notes

- [P] tasks = different files / no file changes, no dependencies.
- [Story] labels map tasks to spec.md user stories for traceability.
- Every implementation task names `cv.qmd` as its file path; validation tasks name the rendered outputs `docs/cv.html` / `docs/cv.pdf`.
- Hard constraints to respect while editing: no phone number anywhere (FR-006/SC-003); English only (constitution VI); no CSS/SCSS or inline styles (constitution V); no code cells, so `_freeze/` is untouched (constitution III); `cv/*.docx` and `cv/*.txt` are never edited (research R10); `docs/` is never hand-edited (constitution I).
- Commit after each phase or logical group.
