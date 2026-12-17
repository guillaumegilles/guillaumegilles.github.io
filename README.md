# ggilles.dev

![License](https://img.shields.io/github/license/guillaumegilles/guillaumegilles.github.io)
![Stars](https://img.shields.io/github/stars/guillaumegilles/guillaumegilles.github.io?style=social)
![Issues](https://img.shields.io/github/issues/guillaumegilles/guillaumegilles.github.io)

> Personal website combining a blog, teaching course materials, and an AI-powered résumé chat.

---

## ✨ Features

- **Blog** — articles on data science, AI, and software engineering
- **Teaching** — course materials for statistics, financial analysis, maths, and AI
- **AI Worker** — Cloudflare-hosted chat widget that answers questions about the résumé

---

## 📸 Demo

🔗 [ggilles.dev](https://ggilles.dev)

---

## 🚀 Getting Started

### Prerequisites

- [Quarto](https://quarto.org) 1.x or higher
- Python 3.12 or higher
- Node.js (for the Cloudflare Worker)

### Installation

```bash
git clone https://github.com/guillaumegilles/guillaumegilles.github.io.git
cd guillaumegilles.github.io
quarto add qmd-lab/closeread   # installs _extensions/ (git-ignored, needed by scrollytelling posts)
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

> **Note:** the `_extensions/` directory is git-ignored, so a fresh clone does
> not contain it. Without `quarto add qmd-lab/closeread`, `quarto preview` /
> `quarto render` fail on any page using the Closeread filter with
> `ERROR ... cannot open ../../_extensions/qmd-lab/closeread/closeread.lua: No such file or directory`.

### Running locally

```bash
quarto preview
```

Open [http://localhost:4321](http://localhost:4321) in your browser.

---

## 📄 CV

`cv.qmd` renders to two targets: a web page (`docs/cv.html`) and a Typst PDF
(`docs/Guillaume-Gilles-CV.pdf`, named via `output-file` so recruiters don't
receive yet another `cv.pdf`). It is built in variants so that personal contact
details are never published:

| Variant | Command | Output | Contact details |
|---|---|---|---|
| **Public** (website) | `quarto render cv.qmd` | `docs/Guillaume-Gilles-CV.pdf`, `docs/cv.html` | City and email only |
| **Private** (job applications) | `quarto render cv.qmd --to typst --profile private` | `_private/Guillaume-Gilles-CV.pdf` | City, email and phone |
| **Private, no photo** (UK/US applications) | `CV_PHOTO=false quarto render cv.qmd --to typst --profile private -o Guillaume-Gilles-CV-no-photo.pdf` | `_private/Guillaume-Gilles-CV-no-photo.pdf` | City, email and phone |

How it works:

- The phone number is read from the `CV_PHONE` environment variable through
  Quarto's `{{< env CV_PHONE >}}` shortcode. The Typst header only prints the
  phone line when the variable is non-empty.
- `_environment` (committed) sets `CV_PHONE=` to empty, so public builds never
  contain a phone number.
- `_quarto-private.yml` defines the `private` profile, which writes to
  `_private/` instead of `docs/`.
- `_environment-private` is loaded only with `--profile private`. It holds the
  phone number and sets `PROFILE_README_RUNNING=1` to skip the post-render
  GitHub profile README push.
- `_environment-private` and `_private/` are git-ignored. **Never commit them**,
  and never send `docs/Guillaume-Gilles-CV.pdf` for applications: use the
  `_private/` version.
- `CV_PHOTO` (default `true` in `_environment`) toggles the photo. Command-line
  variables take precedence over environment files.

Layout conventions (Typst):

- Type scale: name 22pt > section headings 13pt > job titles 11pt > body 10pt.
  The name size is set by wrapping Quarto's `article` function in
  `include-in-header`, because the template hard-codes the title at 1.5em.
- Right-aligned dates: write ``**Employer** `#h(1fr)`{=typst}[2020–Present]{.cv-date}``.
  The raw Typst spacer pushes the date to the margin in the PDF and is dropped
  in HTML, where `.cv-date` (in `assets/custom.scss`) floats it right.
- Footer: page `n / total` on every page, plus "Guillaume Gilles · CV" from
  page 2. PDF metadata sets author and `keywords` for search and ATS indexing.
- Hyphenation and justification are off: hyphenation splits keywords in ATS
  text extraction, and justification without it leaves uneven word gaps.

On a fresh clone, create the private environment file before building the
private variant:

```bash
cat > _environment-private <<'EOF'
CV_PHONE=+33 6 XX XX XX XX
PROFILE_README_RUNNING=1
EOF
```

Writing guidelines (kept here, not in `cv.qmd`: HTML comments are copied into
the public page source):

- Bullets: action verb + scope (how many, how big, for whom) + result. Current
  roles in the present tense, past roles in the past tense.
- Replace every `[bracket]` with a real, defensible figure, or delete the
  clause. Delete any bullet you cannot back up in an interview.
- Each project in *Selected projects* must be evidence for a skill claimed
  above. Use absolute, visible links so they work in the printed PDF.
- Internal projects: describe methods and gains, never non-public data or
  figures.
- To hide a block without deleting it, wrap it in `::: {.content-hidden}`,
  which removes it from every output. Do not use `<!-- -->`.

Privacy guidelines: publish the city and country only (never a street
address), keep the phone out of every public file (`docs/`, `README.md`,
`about.qmd`, the AI worker's context), and prefer a dedicated email alias that
can be rotated if it attracts spam.

---

## 🛠 Tech Stack

| Layer | Technology |
|---|---|
| Site generator | [Quarto](https://quarto.org) |
| Styling | Custom SCSS (`assets/custom.scss`) |
| Comments | [Giscus](https://giscus.app) |
| Edge Worker | Cloudflare Workers (AI résumé chat) |
| Deployment | GitHub Pages (`docs/` directory) |

---

## 🗺 Roadmap

- [ ] Expand teaching materials (AI & dev course)
- [ ] Improve Cloudflare Worker AI responses
- [ ] Add more blog posts

---

## 🤝 Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) to get started.

---

## 📄 License

Distributed under the GPL-3.0 License. See [LICENSE](LICENSE) for more information.

---

## 🌟 Stargazers

Thanks to everyone who has starred this project!

[![Stargazers](https://reporoster.com/stars/guillaumegilles/guillaumegilles.github.io)](https://github.com/guillaumegilles/guillaumegilles.github.io/stargazers)
