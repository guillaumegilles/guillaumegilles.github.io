// Simple numbering for non-book documents
#let equation-numbering = "(1)"
#let callout-numbering = "1"
#let subfloat-numbering(n-super, subfloat-idx) = {
  numbering("1a", n-super, subfloat-idx)
}

// Theorem configuration for theorion
// Simple numbering for non-book documents (no heading inheritance)
#let theorem-inherited-levels = 0

// Theorem numbering format (can be overridden by extensions for appendix support)
// This function returns the numbering pattern to use
#let theorem-numbering(loc) = "1.1"

// Default theorem render function
#let theorem-render(prefix: none, title: "", full-title: auto, body) = {
  if full-title != "" and full-title != auto and full-title != none {
    strong[#full-title.]
    h(0.5em)
  }
  body
}
// Some definitions presupposed by pandoc's typst output.
#let content-to-string(content) = {
  if content.has("text") {
    content.text
  } else if content.has("children") {
    content.children.map(content-to-string).join("")
  } else if content.has("body") {
    content-to-string(content.body)
  } else if content == [ ] {
    " "
  }
}

#let horizontalrule = line(start: (25%,0%), end: (75%,0%))

#let endnote(num, contents) = [
  #stack(dir: ltr, spacing: 3pt, super[#num], contents)
]

#show terms.item: it => block(breakable: false)[
  #text(weight: "bold")[#it.term]
  #block(inset: (left: 1.5em, top: -0.4em))[#it.description]
]

// Some quarto-specific definitions.

#show raw.where(block: true): set block(
    fill: luma(230),
    width: 100%,
    inset: 8pt,
    radius: 2pt
  )

#let block_with_new_content(old_block, new_content) = {
  let fields = old_block.fields()
  let _ = fields.remove("body")
  if fields.at("below", default: none) != none {
    // TODO: this is a hack because below is a "synthesized element"
    // according to the experts in the typst discord...
    fields.below = fields.below.abs
  }
  block.with(..fields)(new_content)
}

#let empty(v) = {
  if type(v) == str {
    // two dollar signs here because we're technically inside
    // a Pandoc template :grimace:
    v.matches(regex("^\\s*$")).at(0, default: none) != none
  } else if type(v) == content {
    if v.at("text", default: none) != none {
      return empty(v.text)
    }
    for child in v.at("children", default: ()) {
      if not empty(child) {
        return false
      }
    }
    return true
  }

}

// Subfloats
// This is a technique that we adapted from https://github.com/tingerrr/subpar/
#let quartosubfloatcounter = counter("quartosubfloatcounter")

#let quarto_super(
  kind: str,
  caption: none,
  label: none,
  supplement: str,
  position: none,
  subcapnumbering: "(a)",
  body,
) = {
  context {
    let figcounter = counter(figure.where(kind: kind))
    let n-super = figcounter.get().first() + 1
    set figure.caption(position: position)
    [#figure(
      kind: kind,
      supplement: supplement,
      caption: caption,
      {
        show figure.where(kind: kind): set figure(numbering: _ => {
          let subfloat-idx = quartosubfloatcounter.get().first() + 1
          subfloat-numbering(n-super, subfloat-idx)
        })
        show figure.where(kind: kind): set figure.caption(position: position)
        show figure.where(kind: kind): set figure(outlined: false)

        show figure: it => {
          let num = numbering(subcapnumbering, n-super, quartosubfloatcounter.get().first() + 1)
          show figure.caption: it => block({
            num.slice(2) // I don't understand why the numbering contains output that it really shouldn't, but this fixes it shrug?
            [ ]
            it.body
          })

          quartosubfloatcounter.step()
          it
          counter(figure.where(kind: it.kind)).update(n => n - 1)
        }

        quartosubfloatcounter.update(0)
        body
      }
    )#label]
  }
}

// callout rendering
// this is a figure show rule because callouts are crossreferenceable
#show figure: it => {
  if type(it.kind) != str {
    return it
  }
  let kind_match = it.kind.matches(regex("^quarto-callout-(.*)")).at(0, default: none)
  if kind_match == none {
    return it
  }
  let kind = kind_match.captures.at(0, default: "other")
  kind = upper(kind.first()) + kind.slice(1)
  // now we pull apart the callout and reassemble it with the crossref name and counter

  // when we cleanup pandoc's emitted code to avoid spaces this will have to change
  let old_callout = it.body.children.at(1).body.children.at(1)
  let old_title_block = old_callout.body.children.at(0)
  let children = old_title_block.body.body.children
  let old_title = if children.len() == 1 {
    children.at(0)  // no icon: title at index 0
  } else {
    children.at(1)  // with icon: title at index 1
  }

  // TODO use custom separator if available
  // Use the figure's counter display which handles chapter-based numbering
  // (when numbering is a function that includes the heading counter)
  let callout_num = it.counter.display(it.numbering)
  let new_title = if empty(old_title) {
    [#kind #callout_num]
  } else {
    [#kind #callout_num: #old_title]
  }

  let new_title_block = block_with_new_content(
    old_title_block,
    block_with_new_content(
      old_title_block.body,
      if children.len() == 1 {
        new_title  // no icon: just the title
      } else {
        children.at(0) + new_title  // with icon: preserve icon block + new title
      }))

  align(left, block_with_new_content(old_callout,
    block(below: 0pt, new_title_block) +
    old_callout.body.children.at(1)))
}

// 2023-10-09: #fa-icon("fa-info") is not working, so we'll eval "#fa-info()" instead
#let callout(body: [], title: "Callout", background_color: rgb("#dddddd"), icon: none, icon_color: black, body_background_color: white) = {
  block(
    breakable: false, 
    fill: background_color, 
    stroke: (paint: icon_color, thickness: 0.5pt, cap: "round"), 
    width: 100%, 
    radius: 2pt,
    block(
      inset: 1pt,
      width: 100%, 
      below: 0pt, 
      block(
        fill: background_color,
        width: 100%,
        inset: 8pt)[#if icon != none [#text(icon_color, weight: 900)[#icon] ]#title]) +
      if(body != []){
        block(
          inset: 1pt, 
          width: 100%, 
          block(fill: body_background_color, width: 100%, inset: 8pt, body))
      }
    )
}

// Margin layout support using marginalia package
#import "@preview/marginalia:0.3.1" as marginalia: note, notefigure, wideblock

// Render footnote as margin note using standard footnote counter
// Used via show rule: #show footnote: it => column-sidenote(it.body)
// The footnote element already steps the counter, so we just display it
#let column-sidenote(body) = {
  context {
    let num = counter(footnote).display("1")
    // Superscript mark in text
    super(num)
    // Content in margin with matching number
    note(
      alignment: "baseline",
      shift: auto,
      counter: none,  // We display our own number from footnote counter
    )[
      #super(num) #body
    ]
  }
}

// Note: Margin citations are now emitted directly from Lua as #note() calls
// with #cite(form: "full") + locator text, preserving citation locators.

// Utility: compute padding for each side based on side parameter
#let side-pad(side, left-amount, right-amount) = {
  let l = if side == "both" or side == "left" or side == "inner" { left-amount } else { 0pt }
  let r = if side == "both" or side == "right" or side == "outer" { right-amount } else { 0pt }
  (left: l, right: r)
}

// body-outset: extends ~15% into margin area
#let column-body-outset(side: "both", body) = context {
  let r = marginalia.get-right()
  let out = 0.15 * (r.sep + r.width)
  pad(..side-pad(side, -out, -out), body)
}

// page-inset: wideblock minus small inset from page boundary
#let column-page-inset(side: "both", body) = context {
  let l = marginalia.get-left()
  let r = marginalia.get-right()
  // Inset is a small fraction of the extension area (wideblock stops at far)
  let left-inset = 0.15 * l.sep
  let right-inset = 0.15 * (r.sep + r.width)
  wideblock(side: side)[#pad(..side-pad(side, left-inset, right-inset), body)]
}

// screen-inset: full width minus `far` distance from edges
#let column-screen-inset(side: "both", body) = context {
  let l = marginalia.get-left()
  let r = marginalia.get-right()
  wideblock(side: side)[#pad(..side-pad(side, l.far, r.far), body)]
}

// screen-inset-shaded: screen-inset with gray background
#let column-screen-inset-shaded(body) = context {
  let l = marginalia.get-left()
  wideblock(side: "both")[
    #block(fill: luma(245), width: 100%, inset: (x: l.far, y: 1em), body)
  ]
}



#let article(
  title: none,
  subtitle: none,
  authors: none,
  keywords: (),
  date: none,
  abstract-title: none,
  abstract: none,
  thanks: none,
  cols: 1,
  lang: "en",
  region: "US",
  font: none,
  fontsize: 11pt,
  title-size: 1.5em,
  subtitle-size: 1.25em,
  heading-family: none,
  heading-weight: "bold",
  heading-style: "normal",
  heading-color: black,
  heading-line-height: 0.65em,
  mathfont: none,
  codefont: none,
  linestretch: 1,
  sectionnumbering: none,
  linkcolor: none,
  citecolor: none,
  filecolor: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  toc_indent: 1.5em,
  lof: false,
  lof-title: none,
  lot: false,
  lot-title: none,
  doc,
) = {
  // Set document metadata for PDF accessibility
  set document(title: title, keywords: keywords)
  set document(
    author: authors.map(author => content-to-string(author.name)).join(", ", last: " & "),
  ) if authors != none and authors != ()
  set par(
    justify: true,
    leading: linestretch * 0.65em
  )
  set text(lang: lang,
           region: region,
           size: fontsize)
  set text(font: font) if font != none
  show math.equation: set text(font: mathfont) if mathfont != none
  show raw: set text(font: codefont) if codefont != none

  set heading(numbering: sectionnumbering)

  show link: set text(fill: rgb(content-to-string(linkcolor))) if linkcolor != none
  show ref: set text(fill: rgb(content-to-string(citecolor))) if citecolor != none
  show link: this => {
    if filecolor != none and type(this.dest) == label {
      text(this, fill: rgb(content-to-string(filecolor)))
    } else {
      text(this)
    }
   }

  let has-title-block = title != none or (authors != none and authors != ()) or date != none or abstract != none
  if has-title-block {
    place(
      top,
      float: true,
      scope: "parent",
      clearance: 4mm,
      block(below: 1em, width: 100%)[

        #if title != none {
          align(center, block(inset: 2em)[
            #set par(leading: heading-line-height) if heading-line-height != none
            #set text(font: heading-family) if heading-family != none
            #set text(weight: heading-weight)
            #set text(style: heading-style) if heading-style != "normal"
            #set text(fill: heading-color) if heading-color != black

            #text(size: title-size)[#title #if thanks != none {
              footnote(thanks, numbering: "*")
              counter(footnote).update(n => n - 1)
            }]
            #(if subtitle != none {
              parbreak()
              text(size: subtitle-size)[#subtitle]
            })
          ])
        }

        #if authors != none and authors != () {
          let count = authors.len()
          let ncols = calc.min(count, 3)
          grid(
            columns: (1fr,) * ncols,
            row-gutter: 1.5em,
            ..authors.map(author =>
                align(center)[
                  #author.name \
                  #author.affiliation \
                  #author.email
                ]
            )
          )
        }

        #if date != none {
          align(center)[#block(inset: 1em)[
            #date
          ]]
        }

        #if abstract != none {
          block(inset: 2em)[
          #text(weight: "semibold")[#abstract-title] #h(1em) #abstract
          ]
        }
      ]
    )
  }

  if toc {
    let title = if toc_title == none {
      auto
    } else {
      toc_title
    }
    block(above: 0em, below: 2em)[
    #outline(
      title: title,
      depth: toc_depth,
      indent: toc_indent
    );
    ]
  }

  if lof {
    block(above: 0em, below: 2em)[
    #outline(title: lof-title, target: figure.where(kind: "quarto-float-fig"));
    ]
  }

  if lot {
    block(above: 0em, below: 2em)[
    #outline(title: lot-title, target: figure.where(kind: "quarto-float-tbl"));
    ]
  }

  doc
}

#set table(
  inset: 6pt,
  stroke: none
)
#let brand-color = (
  accent: rgb("#2f5d8a"),
  amber: rgb("#b7791f"),
  background: rgb("#faf9f5"),
  border: rgb("#e0ddd2"),
  border-strong: rgb("#cbc7b9"),
  code: rgb("#8a3b5c"),
  cyan: rgb("#1f7a99"),
  danger: rgb("#b83b3b"),
  dark: rgb("#121214"),
  foreground: rgb("#2b2b30"),
  green: rgb("#2e7d4f"),
  info: rgb("#1f7a99"),
  ink: rgb("#2b2b30"),
  ink-dim: rgb("#6b6b74"),
  ink-strong: rgb("#121214"),
  light: rgb("#faf9f5"),
  link: rgb("#2f5d8a"),
  primary: rgb("#2f5d8a"),
  red: rgb("#b83b3b"),
  secondary: rgb("#6b6b74"),
  slide-bg: rgb("#1a1e2e"),
  slide-heading: rgb("#eae6dc"),
  slide-ink: rgb("#d4cfc6"),
  slide-link: rgb("#5bdb6d"),
  success: rgb("#2e7d4f"),
  surface: rgb("#faf9f5"),
  surface-raised: rgb("#eae7dd"),
  surface-subtle: rgb("#f2f0e9"),
  tertiary: rgb("#eae7dd"),
  warning: rgb("#b7791f")
)
#let brand-color-background = (
  accent: color.mix((brand-color.accent, 15%), (brand-color.background, 85%)),
  amber: color.mix((brand-color.amber, 15%), (brand-color.background, 85%)),
  background: color.mix((brand-color.background, 15%), (brand-color.background, 85%)),
  border: color.mix((brand-color.border, 15%), (brand-color.background, 85%)),
  border-strong: color.mix((brand-color.border-strong, 15%), (brand-color.background, 85%)),
  code: color.mix((brand-color.code, 15%), (brand-color.background, 85%)),
  cyan: color.mix((brand-color.cyan, 15%), (brand-color.background, 85%)),
  danger: color.mix((brand-color.danger, 15%), (brand-color.background, 85%)),
  dark: color.mix((brand-color.dark, 15%), (brand-color.background, 85%)),
  foreground: color.mix((brand-color.foreground, 15%), (brand-color.background, 85%)),
  green: color.mix((brand-color.green, 15%), (brand-color.background, 85%)),
  info: color.mix((brand-color.info, 15%), (brand-color.background, 85%)),
  ink: color.mix((brand-color.ink, 15%), (brand-color.background, 85%)),
  ink-dim: color.mix((brand-color.ink-dim, 15%), (brand-color.background, 85%)),
  ink-strong: color.mix((brand-color.ink-strong, 15%), (brand-color.background, 85%)),
  light: color.mix((brand-color.light, 15%), (brand-color.background, 85%)),
  link: color.mix((brand-color.link, 15%), (brand-color.background, 85%)),
  primary: color.mix((brand-color.primary, 15%), (brand-color.background, 85%)),
  red: color.mix((brand-color.red, 15%), (brand-color.background, 85%)),
  secondary: color.mix((brand-color.secondary, 15%), (brand-color.background, 85%)),
  slide-bg: color.mix((brand-color.slide-bg, 15%), (brand-color.background, 85%)),
  slide-heading: color.mix((brand-color.slide-heading, 15%), (brand-color.background, 85%)),
  slide-ink: color.mix((brand-color.slide-ink, 15%), (brand-color.background, 85%)),
  slide-link: color.mix((brand-color.slide-link, 15%), (brand-color.background, 85%)),
  success: color.mix((brand-color.success, 15%), (brand-color.background, 85%)),
  surface: color.mix((brand-color.surface, 15%), (brand-color.background, 85%)),
  surface-raised: color.mix((brand-color.surface-raised, 15%), (brand-color.background, 85%)),
  surface-subtle: color.mix((brand-color.surface-subtle, 15%), (brand-color.background, 85%)),
  tertiary: color.mix((brand-color.tertiary, 15%), (brand-color.background, 85%)),
  warning: color.mix((brand-color.warning, 15%), (brand-color.background, 85%))
)
#set page(fill: brand-color.background)
#set text(fill: brand-color.foreground)
#set table.hline(stroke: (paint: brand-color.foreground))
#set line(stroke: (paint: brand-color.foreground))
#let brand-logo-images = (
  favicon: (
    path: "assets/favicon.png"
  ),
  mark: (
    path: "assets/mark.png"
  )
)
#let brand-logo = (
  medium: (
    path: "assets/mark.png"
  ),
  small: (
    path: "assets/favicon.png"
  )
)
#set text(weight: 400, )
#set par(leading: 0.85em)
#show heading: set text(font: ("IBM Plex Sans",), weight: 600, fill: rgb("#121214"), )
#show heading: set par(leading: 0.65em)
#show raw.where(block: false): set text(weight: 400, size: 0.875em, fill: rgb("#8a3b5c"), )
#show raw.where(block: false): content => highlight(fill: rgb("#eae7dd"), content)
#show raw.where(block: true): set text(weight: 400, size: 0.875em, fill: rgb("#2b2b30"), )
#show raw.where(block: true): set block(fill: rgb("#f2f0e9"))
#show raw.where(block: true): set par(leading: 0.9em)
#show link: set text(weight: 400, fill: rgb("#2f5d8a"), )
#show link: content => underline(content)

#set page(
  paper: "a4",
  // Margins handled by marginalia.setup below
  numbering: "1",
  columns: 1,
)
#set page(background: align(left+top, box(inset: 0.75in, image("/assets/favicon.png", width: 1.5in))))
// Configure marginalia page geometry (functions defined in definitions.typ)
#show: marginalia.setup.with(
  inner: (
    far: 0.634in,
    width: 0.792in,
    sep: 0.787in,
  ),
  outer: (
    far: 0.787in,
    width: 1.582in,
    sep: 0.316in,
  ),
  top: 1.25in,
  bottom: 1.25in,
  book: false,
  clearance: 12pt,
)

#show: doc => article(
  title: [Guillaume Gilles],
  subtitle: [Economist · Statistician · Data Scientist],
  date: [2026-12-01],
  lang: "en",
  font: ("IBM Plex Sans",),
  fontsize: 10pt,
  heading-family: ("IBM Plex Sans",),
  heading-weight: 600,
  heading-color: rgb("#121214"),
  heading-line-height: 0.65em,
  codefont: ("IBM Plex Mono",),
  toc_title: [Table of contents],
  toc_depth: 3,
  doc,
)

#block[
I am an economist, statistician and Adjunct professor at the intersection of #strong[economics, finance, mathematics and machine learning]. I apply #strong[econometrics and machine learning] to complex financial and economic systems. building robust, interpretable models and communicating them clearly.

#link("https://www.linkedin.com/in/guillaumegilles")[LinkedIn] #link("https://github.com/guillaumegilles")[GitHub] #link("https://ggilles.dev/")[ggilles.dev] #link("mailto:hello@ggilles.dev")[Email]

]
= Skills
<skills>
#wideblock(side: "both")[
#block[
#block[
== Economics, Finance & strategy
<economics-finance-strategy>
- Economic and financial analysis
- Monetary and financial economics
- Business model and risk analysis

]
#block[
== Data Science & Quantitative Modelling
<data-science-quantitative-modelling>
- Statistics, econometrics, and time-series analysis
- Machine learning and deep learning
- Predictive modeling and quantitative methods
- Data preparation and feature engineering
- Python programming and software testing

]
#block[
== Project leadership, Communication & Decision Support
<project-leadership-communication-decision-support>
- Analytical thinking, synthesis and strategic recommendations
- Reporting and data visualization
- Management of data and analytics projects
- Presentation, teaching and knowledge sharing
- Technology, economic and financial intelligence

]
]
]


= Professional experience
<professional-experience>
#block[
#block[
== Statistician and Economist
<statistician-and-economist>
==== Banque de France
<banque-de-france>
===== 2020-Present
<present>
- Lead collection and quality assurance of regional economic data for business-cycle analysis.
- Model statistical series and produce monthly economic reports for non-specialist audiences.

]
#block[
== Adjunct Professor
<adjunct-professor>
==== INSEEC, ESSCA and ECE
<inseec-essca-and-ece>
===== 2019-Present
<present-1>
- Teach financial analysis, mathematics and statistics, first-year to Master's level.
- Supervise ten final dissertations per year.

]
#block[
== Senior Financial Analyst
<senior-financial-analyst>
==== Banque de France
<banque-de-france-1>
===== 2011-2020
<section>
- Assessed the financial risk of major French companies from statutory and consolidated accounts.
- Applied IAS/IFRS frameworks and French standards to consolidated financial statements.

]
#block[
== Accountant
<accountant>
==== KPMG
<kpmg>
===== 2009
<section-1>
- Booked supplier invoices, handled client billing and tracked payments.
- Contributed to monthly and year-end closings.

]
]
= Selected research and projects
<selected-research-and-projects>
I design and publish independent projects to deepen my technical practice and create reproducible, usable tools.

#wideblock(side: "both")[
#block[
#block[
== Economic forecasting with machine learning
<economic-forecasting-with-machine-learning>
Comparison of econometric and machine-learning approaches for forecasting.

]
#block[
== Nonlinear economic dynamics
<nonlinear-economic-dynamics>
Modeling feedback, adaptation and nonlinear interactions in economic systems.

]
#block[
== Spec-Driven Development
<spec-driven-development>
A dedicated workflow for developing software from explicit, testable specifications

]
]
]


= Education and certifications
<education-and-certifications>
- #strong[Data Scientist Certification], ENSAE-ENSAI/CEPE 2023
- #strong[Master's in MIAGE], University of Bordeaux 2022
- #strong[Master's in Finance], IAE Bordeaux 2019
- #strong[Financial Analyst Certification], ESSEC 2016
- #strong[Bachelor in Management Sciences], IAE Amiens 2009
