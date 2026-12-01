# Quickstart — Validate the complete CV (HTML + two-page A4 PDF) end to end

Feature 017. Prerequisites: Quarto 1.10.19 installed; TinyTeX present
(`~/.TinyTeX` provides `lualatex` — already required by the repo's committed
`docs/cv.pdf` history); repo `.venv` with `pip install -r requirements.txt`
(provides `pdfplumber` for the PDF checks).

## 1. Render the page in both formats

```bash
cd /home/guillaume/www
quarto render cv.qmd        # must exit 0
ls -la docs/cv.html docs/cv.pdf
```

Expected: exit 0, no errors; both outputs present and freshly modified.

## 2. Check PDF structure: exactly 2 A4 pages, links, size (SC-001, SC-004)

```bash
.venv/bin/python - <<'PY'
import os, pdfplumber
with pdfplumber.open("docs/cv.pdf") as pdf:
    assert len(pdf.pages) == 2, f"pages={len(pdf.pages)}"
    for p in pdf.pages:
        assert abs(p.width - 595.28) < 1 and abs(p.height - 841.89) < 1, "not A4"
    uris = [a["A"]["URI"] for p in pdf.pages for a in (p.annots or [])
            if isinstance(a.get("A"), dict) and "URI" in a["A"]]
    assert any(u.startswith("mailto:") for u in uris), "no mailto link"
    assert any(u.startswith("https://") for u in uris), "no https link"
assert os.path.getsize("docs/cv.pdf") < 1_000_000
print("SC-001 / SC-004 OK;", len(uris), "link annotations")
PY
```

Poppler alternative: `env -u LD_LIBRARY_PATH pdfinfo docs/cv.pdf | grep Pages`
(the `env -u LD_LIBRARY_PATH` prefix is required in this shell — see
research.md R7).

## 3. Check content parity and privacy (SC-002, SC-003, US4)

```bash
.venv/bin/python - <<'PY'
import re, pdfplumber
with pdfplumber.open("docs/cv.pdf") as pdf:
    text = "\n".join(p.extract_text() or "" for p in pdf.pages)
html = open("docs/cv.html", encoding="utf-8").read()
required = ["KPMG", "Banque de France", "INSEEC", "ESSCA", "ECE", "ENSAE",
            "MIAGE", "IAE Bordeaux", "ESSEC", "IAE Amiens",
            "guillaumegilles@me.com"]
for s in required:
    assert s in text, f"missing in PDF text: {s}"
hobbies = re.findall(r"homelab|cyber|spec[- ]driven|meal", text, re.I)
assert len(hobbies) >= 3, f"hobby keywords missing in PDF: {hobbies}"
assert "Download the PDF" not in text, "web-only button leaked into PDF"
for blob, name in [(text, "cv.pdf"), (html, "cv.html")]:
    assert "34 99 79 74" not in blob, f"phone number leaked into {name}"
print("SC-002 / SC-003 / US4 OK")
PY
```

## 4. Check the HTML page (SC-005)

Open `docs/cv.html`: the "Download the PDF version" button is visible and
points to `cv.pdf`; all sections are present (Profile, Professional
experience, Education, Skills, Projects, Research interests, Hobbies/What I
bring). The same sections must be in the PDF text from step 3.

## 5. Full-site gate and deployment artifact (SC-006)

```bash
quarto render               # must exit 0 and regenerate docs/cv.pdf
git add docs/cv.pdf         # commit the PDF so the live button resolves
```

Expected: exit 0, `docs/cv.pdf` regenerated (2 A4 pages per step 2), no new
warnings mentioning `cv.qmd`.

## Troubleshooting

- `lualatex: command not found` → install TinyTeX once: `quarto install tinytex`.
- poppler tools crash with a `GLIBCXX` error → prefix with
  `env -u LD_LIBRARY_PATH`, or use the pdfplumber snippets above.
- PDF has 3 pages → content overflow: tighten bullets and margins per
  research.md R4 (geometry ≈ 1.6–2 cm, 10 pt); do not drop below 9 pt. The
  explicit `{{< pagebreak >}}` must stay before the projects section.
