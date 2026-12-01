# Feature Specification: Complete CV with Two-Page A4 PDF

**Feature Branch**: `017-cv-complete-pdf`

**Created**: 2026-11-30

**Status**: Draft

**Input**: User description: "Improve cv.qmd to be a complete representation of my career and my hobbies. You can help you with files in cv/. It must render nicely in pdf for sharing across email easily. don't hesitate to ask complementary question and clarification."

## Context

`cv.qmd` is the single-source CV page of ggilles.dev, rendered both as the
HTML page and as a PDF. Its current content covers three roles (Senior
Financial Analyst and Statistician/Economist at Banque de France, adjunct
lecturer at INSEEC/ESSCA/ECE), five education entries, research interests and
three selected projects.

Reference material in `cv/` (three DOCX drafts — `cv-ats.docx`,
`cv-full.docx`, `Guillaume_Gilles_CV_EN.docx` — and the brainstorming note
`2026-11-26.txt`) shows career content that never made it into `cv.qmd`:

- the 2009 KPMG accounting role (first professional experience);
- independent developer work since 2023 on personal time (personal website,
  meal-booking web app, cybersecurity homelab, spec-driven development
  environment);
- ongoing MOOCs (cybersecurity, networks, machine learning);
- soft skills (teamwork, pedagogy, problem-solving, autonomy, curiosity);
- environment skills (web development, Shell/PowerShell, Unix/Linux, Windows,
  networking, Git/GitHub).

The user wants `cv.qmd` to become a complete representation of career **and**
hobbies, with a PDF that renders nicely for sharing by email.

## Clarifications

### Session 2026-11-30

- Q: The DOCX drafts carry a French mobile number (+33 6 34 99 79 74); what
  should the contact block contain? → A: Email only, in every format — no
  phone number in HTML or PDF.
- Q: Which language(s) for the shareable PDF? → A: English only (the French
  DOCX drafts stay reference material).
- Q: How long should the emailable PDF be? → A: Two A4 pages — page 1
  career (identity, profile, experience, education, skills), page 2 projects,
  research interests and hobbies.
- Q: Which hobbies should the CV represent? → A: Only the ones already visible
  on the site — cybersecurity homelab (`posts/homelab`), spec-driven
  development (`posts/spec-driven-dev`), personal website and side projects.
  Nothing invented; the user declined to add extra personal hobbies.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Recruiter reads the emailed PDF (Priority: P1)

A recruiter receives `cv.pdf` as an email attachment and opens it cold. Within
the first page they see who Guillaume Gilles is, how to reach him, his
profile, his full career (including the 2009 KPMG role) and his education.
Projects, research interests and hobbies sit on page 2. The document is
exactly two A4 pages, prints cleanly, and its links are clickable.

**Why this priority**: sharing a polished PDF by email is the stated primary
purpose of the feature; first-page clarity is where that value is delivered.

**Independent Test**: Render `cv.qmd` to PDF, open the resulting `cv.pdf`,
and verify page count, page size and presence of all key strings via text
extraction — no HTML page required.

**Acceptance Scenarios**:

1. **Given** the rendered `cv.pdf`, **When** opened in a PDF viewer, **Then**
   it has exactly 2 pages, each 210 × 297 mm (A4).
2. **Given** page 1 of `cv.pdf`, **When** read top to bottom, **Then** it
   contains the identity/contact block, profile, all professional positions
   (KPMG 2009, Banque de France 2011–2020 and 2020–present, lecturer
   2019–present), education & certifications, and skills.
3. **Given** page 2 of `cv.pdf`, **When** read, **Then** it contains projects,
   research interests and hobbies, and no third page exists.

---

### User Story 2 - Content parity with the cv/ reference drafts (Priority: P1)

The career content present in the `cv/*.docx` drafts but missing from
`cv.qmd` (KPMG 2009 role, 2023+ personal development work, ongoing MOOCs, soft
skills, environment skills) appears in both the HTML and the PDF.

**Why this priority**: "complete representation of my career" is the other
half of the request; without it the CV stays partial regardless of layout.

**Independent Test**: List every experience/education/skill item in
`cv/cv-full.docx` and `cv/Guillaume_Gilles_CV_EN.docx` and check each one is
present in `cv.qmd`.

**Acceptance Scenarios**:

1. **Given** the experience entries of `cv/cv-full.docx`, **When** compared
   with `cv.qmd`, **Then** every position appears: Comptable, KPMG (2009);
   Senior Financial Analyst, Banque de France (2011–2020); Statistician &
   Economist, Banque de France (2020–present); Adjunct Lecturer,
   INSEEC/ESSCA/ECE (2019–present); independent developer projects
   (2023–present, personal time).
2. **Given** the skills and soft-skills of the drafts, **When** compared with
   `cv.qmd`, **Then** data science/statistics, development & environments,
   research & communication, languages, and soft skills are all covered.

---

### User Story 3 - Hobbies represented without inventing content (Priority: P2)

A dedicated hobbies/interests section represents the personal side using only
what is already public on ggilles.dev or GitHub: the cybersecurity homelab,
spec-driven development, and the personal website with its side projects
(e.g. the meal-booking web app).

**Why this priority**: the user explicitly asked for hobbies to be part of
the CV, while refusing invented content — accuracy of representation matters
more than volume.

**Independent Test**: Each hobby bullet maps to a real artifact (a post on
ggilles.dev or a GitHub repository); no bullet lacks a backing artifact.

**Acceptance Scenarios**:

1. **Given** the hobbies section of the rendered CV, **When** each entry is
   checked, **Then** it corresponds to an existing post or repository.
2. **Given** that no extra personal hobbies were supplied, **When** the
   section is read, **Then** no invented hobby appears.

---

### User Story 4 - HTML page stays the rich portfolio version (Priority: P2)

The HTML render of `cv.qmd` keeps its current role as the online portfolio
page: visible "Download the PDF version" button, contact links, and all the
newly completed sections. PDF compactness must not degrade the HTML page.

**Why this priority**: the site page and the emailed PDF serve different
audiences; both must look intentional.

**Independent Test**: Render `cv.qmd` to HTML and check the button and all
sections are present; render to PDF and check web-only chrome is absent.

**Acceptance Scenarios**:

1. **Given** the HTML render of `cv.qmd`, **When** viewed in a browser,
   **Then** the "Download the PDF version" button is visible and every section
   (experience, education, skills, projects, hobbies) is shown.
2. **Given** the PDF render, **When** inspected, **Then** the download button
   and other web-only elements do not appear.

---

### User Story 5 - Single-source maintenance (Priority: P3)

Guillaume updates a fact once (a new certification, a new project) and both
the HTML page and the PDF reflect it. The `cv/*.docx` files remain historical
reference and are not edited.

**Why this priority**: the DOCX/qmd duplication in `cv/` is exactly the drift
this feature removes; keeping one source prevents it from returning.

**Independent Test**: Change one string in a shared section of `cv.qmd`,
re-render both formats, and observe the change in both outputs.

**Acceptance Scenarios**:

1. **Given** an edit to a section shared by both formats, **When** HTML and
   PDF are re-rendered, **Then** both outputs show the edit.
2. **Given** format-specific blocks, **When** each format is rendered,
   **Then** each format shows only its own blocks.

### Edge Cases

- **Content growth**: adding a new position or project must not silently push
  the PDF to a third page; the curated content must fit exactly 2 pages, and
  any overflow must be visible (an extra page), never clipped or shrunk into
  unreadability.
- **Text extraction**: all key strings (employers, credentials, email, hobby
  keywords) must survive copy/paste and `pdftotext` — no text rendered as
  images.
- **Links**: the `mailto:` and `https://` links must remain clickable link
  annotations inside the PDF.
- **Privacy**: the phone number present in the DOCX drafts must not appear in
  any rendered format.
- **Reproducibility**: `cv.qmd` must render on CI from the committed freeze
  cache without re-executing computations (it needs no code cells).
- **Email size**: the PDF must stay well under typical attachment limits
  (< 1 MB); no photo is embedded.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: `cv.qmd` MUST list the complete professional experience:
  Comptable, KPMG (2009); Senior Financial Analyst, Banque de France
  (2011–2020); Statistician & Economist, Banque de France (2020–present);
  Adjunct Lecturer, INSEEC/ESSCA/ECE (2019–present, one day per week);
  independent developer projects (2023–present, personal time).
- **FR-002**: `cv.qmd` MUST include all five education/certification entries
  (Data Scientist Certification, ENSAE-ENSAI/CEPE 2023; Master MIAGE,
  University of Bordeaux 2022; Master Finance, IAE Bordeaux 2019; Financial
  Analyst Certification, ESSEC 2016; Bachelor in Management Sciences, IAE
  Amiens 2009) plus ongoing learning (MOOCs in cybersecurity, networks,
  machine learning).
- **FR-003**: `cv.qmd` MUST include a skills section covering data science &
  statistics (Python, R, statistical modelling, time series, machine
  learning, model evaluation), development & environments (web apps,
  Shell/PowerShell, Unix/Linux & Windows, networking, Git/GitHub), research &
  communication (report writing, documentation, teaching), and languages
  (French native, English fluent C1).
- **FR-004**: `cv.qmd` MUST include a soft-skills / "what I bring" element
  (teamwork & collaboration, pedagogy, problem-solving, autonomy, curiosity,
  and the decade-plus experience connecting financial information with
  professional judgement).
- **FR-005**: `cv.qmd` MUST include a hobbies/interests section limited to
  site-visible hobbies: cybersecurity homelab, spec-driven development,
  personal website and side projects (e.g. the meal-booking web application).
- **FR-006**: The contact block MUST contain only the email address, the
  personal website, GitHub and LinkedIn — no phone number in any format.
- **FR-007**: The PDF format MUST be A4, English, exactly two pages, with
  page 1 = identity, contact, profile, professional experience, education,
  skills, and page 2 = projects, research interests, hobbies.
- **FR-008**: The PDF MUST NOT contain web-only elements (site navbar,
  download button, comment widget) and MUST keep clickable links and
  extractable text.
- **FR-009**: HTML and PDF MUST be rendered from the same `cv.qmd` source,
  with format-specific blocks toggled via Quarto `when-format` visibility
  (`content-visible` / `content-hidden`).
- **FR-010**: The HTML page MUST keep a visible "Download the PDF version"
  button linking to `cv.pdf`.
- **FR-011**: The PDF MUST be produced by the standard site render
  (`quarto render`), landing as `cv.pdf` next to `cv.html`, ready to attach to
  an email.

### Key Entities *(include if feature involves data)*

- **Person**: identity, headline, contact links (email, website, GitHub,
  LinkedIn), profile summary.
- **Position**: title, employer, period, achievement bullets.
- **Education / Certification**: credential, institution, year; ongoing
  learning items.
- **Skill group**: category and items (quantitative, technical, communication,
  languages).
- **Project / Hobby**: title, short description, optional link to a ggilles.dev
  post or GitHub repository.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Rendering `cv.qmd` to PDF succeeds and yields a `cv.pdf` of
  exactly 2 pages, each 210 × 297 mm (A4), verified by PDF page count/size
  inspection.
- **SC-002**: Text extraction from `cv.pdf` contains every career item from
  the `cv/` DOCX drafts: "KPMG", "Banque de France", "INSEEC", "ESSCA", "ECE",
  all five credentials (ENSAE-ENSAI/CEPE 2023, MIAGE 2022, Finance 2019,
  ESSEC 2016, IAE Amiens 2009), the email address, and each hobby keyword
  (homelab/cybersecurity, spec-driven, website, meal-booking).
- **SC-003**: The phone number present in the DOCX drafts does not appear in
  `cv.html` or `cv.pdf`.
- **SC-004**: `cv.pdf` contains working link annotations for the `mailto:` and
  `https://` links, and its file size is under 1 MB.
- **SC-005**: Rendering `cv.qmd` to HTML succeeds, shows the download-PDF
  button, and contains the same content sections as the PDF.
- **SC-006**: A full site `quarto render` succeeds with `cv.pdf` regenerated
  and no new warnings attributable to `cv.qmd`.

## Assumptions

- English-only CV (user decision, 2026-11-30); the French DOCX drafts in
  `cv/` remain reference material and are not edited.
- Email-only contact block (user decision); no phone number in any format,
  even though the DOCX drafts contain one.
- Two A4 pages is a hard constraint for the PDF; content is curated to fit
  rather than auto-flowed to a third page.
- Hobbies are limited to what is already public on ggilles.dev or GitHub;
  nothing is invented.
- No photo is embedded in the PDF (consistent with the site's privacy-first
  principle; not requested by the user).
- `cv.qmd` remains a top-level page of the site; the rendered `cv.pdf` is
  served alongside `cv.html`.
- The existing Quarto PDF pipeline (A4, 10pt, colour links) is retained; only
  format options, layout and content change.
