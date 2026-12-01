# Render & Verification Contract — CV (017)

Static site: there is no HTTP API. The contract is input → command → outputs →
checks, mapped to the spec's success criteria.

## Render contract

- **Input**: `cv.qmd` (the only file edited). `cv/` is reference material and
  is not read at render time.
- **Commands**:
  - Single page: `quarto render cv.qmd` → produces `docs/cv.html` +
    `docs/cv.pdf` (+ `docs/cv.llms.md`), exit 0.
  - Full-site gate: `quarto render` → exit 0 and regenerates `docs/cv.pdf`.
- **Outputs** (generated, committed to git — the repo deploys by committing
  `docs/`): `docs/cv.html`, `docs/cv.pdf`, `docs/cv.llms.md`.

## Verification contract

Primary tooling: repo `.venv` → `.venv/bin/python` with `pdfplumber`
(pages, page size, text, link annotations). Poppler fallback:
`env -u LD_LIBRARY_PATH pdfinfo/pdftotext` (research.md R7).

| Check | Spec criterion | Assertion |
|---|---|---|
| `docs/cv.pdf` exists, exactly 2 pages, each 210 × 297 mm (A4) | SC-001 | pdfplumber: `len(pdf.pages) == 2`; `abs(width−595.28) < 1` and `abs(height−841.89) < 1` per page (pts) |
| All career items present in extracted PDF text | SC-002 | text contains: `KPMG`, `Banque de France`, `INSEEC`, `ESSCA`, `ECE`, `ENSAE`, `MIAGE`, `IAE Bordeaux`, `ESSEC`, `IAE Amiens`, `guillaumegilles@me.com`, plus hobby keywords (homelab/cybersecurity, spec-driven, meal-booking) |
| No phone number in any output | SC-003 | neither PDF text nor `docs/cv.html` contains `34 99 79 74` |
| Clickable links, small file | SC-004 | ≥ 1 `/URI` annotation with `mailto:` or `https:` across pages; file size < 1 MB |
| HTML parity + download button | SC-005 | `quarto render cv.qmd --to html` exit 0; `docs/cv.html` contains the "Download the PDF" button and every section heading; the button text is absent from the PDF text |
| Full-site render regenerates the PDF | SC-006 | `quarto render` exit 0; `docs/cv.pdf` freshly written; no new warnings mentioning `cv.qmd` |

Runnable versions of these checks are in [../quickstart.md](../quickstart.md).
