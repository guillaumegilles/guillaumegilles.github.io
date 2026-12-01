# Phase 1 Data Model — Complete CV with Two-Page A4 PDF (017)

Source of truth: `spec.md` (Key Entities + FR-001..FR-011). All entities live
as structured sections inside the single file `cv.qmd` (research.md R8) — no
database, no external data files are read at render time.

## Entities

### Person
- Fields: `name` (document title), `headline` (subtitle), `location`,
  `contact` = {email, website, github, linkedin}, `profile` (2–3 sentences),
  `date` (`last-modified`, shown in both title blocks — research.md R5).
- Validation: the email is present and rendered as a `mailto:` link (FR-006).
  **No phone field exists** — the DOCX phone number must not be introduced
  (FR-006, SC-003).

### Position — 5 entries, chronological

| # | title | employer | period |
|---|-------|----------|--------|
| 1 | Accountant (Comptable) | KPMG | 2009 |
| 2 | Senior Financial Analyst | Banque de France | 2011–2020 |
| 3 | Statistician & Economist | Banque de France | 2020–present |
| 4 | Adjunct Lecturer | INSEEC, ESSCA, ECE | 2019–present, 1 day/week |
| 5 | Independent developer projects | personal time | 2023–present |

- Fields: `title`, `employer`, `period`, `bullets[]` (2–3 achievement bullets).
- Validation: all five present (FR-001); bullets are verifiable achievements,
  not duty lists (advice from `cv/2026-11-26.txt`).

### EducationEntry — 5 entries, plus ongoing learning
- Fields: `credential`, `institution`, `year`.
- The five: Data Scientist Certification (ENSAE-ENSAI/CEPE, 2023); Master MIAGE
  (University of Bordeaux, 2022); Master Finance (IAE Bordeaux, 2019);
  Financial Analyst Certification (ESSEC, 2016); Bachelor in Management
  Sciences (IAE Amiens, 2009).
- `OngoingLearning`: MOOCs — cybersecurity, networks, machine learning, status
  "in progress" (FR-002).

### SkillGroup — 4 groups
- Quantitative analysis: Python, R, statistical modelling, time series,
  machine learning, model evaluation.
- Development & environments: web apps, Shell/PowerShell, Unix/Linux & Windows,
  networking, Git/GitHub.
- Research & communication: report writing, documentation, teaching,
  knowledge transfer.
- Languages: French native, English fluent (C1).
- Validation: all four groups present (FR-003).

### SoftSkills ("What I bring")
- teamwork & collaboration, pedagogy, problem-solving, autonomy, curiosity,
  and decade-plus experience connecting financial information with professional
  judgement (FR-004).

### ProjectHobby — page-2 section
- Fields: `title`, `description` (1–2 lines), optional `link`.
- Validation: every entry maps to a real artifact on ggilles.dev or GitHub —
  cybersecurity homelab (`posts/homelab`), spec-driven development
  (`posts/spec-driven-dev`), the personal website, the meal-booking web app
  (FR-005, US3). No invented hobbies (user decision 2026-11-30).

### FormatBlock — format-conditional wrapper
- `html-only`: the "Download the PDF version" button (FR-010).
- `pdf-only`: reserved for any PDF-specific tweak (FR-009).
- Validation: button present in `docs/cv.html`, absent from `docs/cv.pdf`
  (US4, verified by text extraction).

### Rendered outputs (generated, committed — not hand-edited)
- `docs/cv.html`, `docs/cv.pdf` (exactly 2 × A4), `docs/cv.llms.md`.
