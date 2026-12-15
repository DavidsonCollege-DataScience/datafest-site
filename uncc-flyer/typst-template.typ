// Queen City DataFest: one-page recruitment flyer for UNC Charlotte students.
//
// The palette, typefaces, and small helpers below are copied from
// ../sponsor-packet/typst-template.typ so the two documents match. (Typst
// can't import across project roots, so they can't be shared directly.)
// If the brand values change there, change them here too.

// ---- Brand palette --------------------------------------------------------
#let dc-red = rgb("#D42121")
#let dc-black = rgb("#0F1012")
#let dc-sandstone = rgb("#E9DED3")
#let dc-taupe = rgb("#9F8B76")
#let dc-lake = rgb("#294878")
#let dc-gray1 = rgb("#F9F5F2")
#let dc-gray3 = rgb("#D4CFCE")
#let dc-gray6 = rgb("#B0ABAB")
#let dc-gray10 = rgb("#6A6869")
#let dc-gray-dark = rgb("#4A484A") // PMS 7540 C

// ---- Brand typefaces ------------------------------------------------------
#let serif = "Libre Caslon Text"
#let sans = "Inter"
#let display = "Archivo"

// ---- Draft marker ---------------------------------------------------------
// Wrap any unconfirmed detail in #tbd[...]. Set `show-tbd` to false for print.
#let show-tbd = true
#let tbd(body) = if show-tbd {
  highlight(fill: rgb("#FFE58A"), extent: 1.5pt, text(fill: dc-black, body))
} else { body }

// ---- Small typographic helpers --------------------------------------------
#let eyebrow(body, color: dc-red, size: 8.5pt) = text(
  font: display, weight: 800, stretch: 125%, size: size,
  tracking: 0.12em, fill: color, upper(body),
)

#let lede(body) = block(below: 10pt,
  text(font: serif, size: 11.5pt, fill: dc-black, body))

#let dot(color: dc-red) = box(
  baseline: -0.15em, circle(radius: 3.2pt, fill: color, stroke: none),
)

// Section heading: short red rule over a serif title
#let section(body) = block(above: 0pt, below: 9pt)[
  #line(length: 28pt, stroke: 2.5pt + dc-red)
  #v(1pt)
  #text(font: serif, weight: 700, size: 15pt, body)
]

// Big number + caption tile
#let stat(number, label) = block(
  width: 100%, height: 0.46in, inset: (x: 9pt, y: 5pt), fill: dc-gray1,
  stroke: (top: 3pt + dc-red),
)[
  #align(horizon, grid(columns: (auto, 1fr), column-gutter: 7pt, align: horizon,
    text(font: serif, weight: 700, size: 20pt, fill: dc-black, number),
    text(size: 7.8pt, fill: dc-gray-dark, par(leading: 0.45em, label))))
]

// Numbered reason block
#let reason(num, title, body) = grid(
  columns: (24pt, 1fr), column-gutter: 9pt,
  block(width: 24pt, height: 24pt, fill: dc-red, radius: 2pt,
    align(center + horizon, text(font: display, weight: 800, stretch: 125%,
      size: 9.5pt, fill: white, num))),
  stack(spacing: 3pt,
    text(font: serif, weight: 700, size: 11.5pt, bottom-edge: "descender", title),
    text(size: 8.8pt, fill: dc-gray-dark, body)),
)

// One day of the weekend timeline (compact, stacked)
#let day(label, title, body) = grid(
  columns: (62pt, 1fr), column-gutter: 6pt,
  eyebrow(label, size: 7.5pt),
  stack(spacing: 2.5pt,
    text(weight: 700, size: 9.5pt, bottom-edge: "descender", title),
    text(size: 8.8pt, fill: dc-gray-dark, body)),
)

// Bulleted list with brand dots
#let dotlist(..items) = {
  set par(leading: 0.5em)
  for it in items.pos() [
    #grid(columns: (10pt, 1fr), column-gutter: 3pt, dot(), it)
    #v(-4pt)
  ]
}

// ---- Document template ----------------------------------------------------
#let flyer(
  title: none,
  subtitle: none,
  kicker: none,
  event-dates: none,
  hero-image: none,
  hero-alt: none,
  doc,
) = {
  set document(title: title, author: "Davidson College Department of Data Science")
  set text(font: sans, size: 9.5pt, fill: dc-black, lang: "en")
  set par(leading: 0.58em, justify: false, spacing: 0.8em)
  show link: set text(fill: dc-lake)
  set page(paper: "us-letter", margin: 0pt)

  // ---- Hero photo + red rule (full bleed) ----
  if hero-image != none {
    block(width: 100%, height: 2.0in, clip: true, below: 0pt,
      image(hero-image, width: 100%, height: 100%, fit: "cover", alt: hero-alt))
  }
  block(width: 100%, height: 7pt, fill: dc-red, above: 0pt, below: 0pt)

  // ---- Everything else sits inside regular margins ----
  pad(x: 0.6in, top: 0.2in, bottom: 0.35in, block(height: 11in - 2.0in - 7pt - 0.55in)[
    #stack(
      if kicker != none { eyebrow(kicker) },
      v(9pt),
      text(font: serif, weight: 700, size: 30pt, fill: dc-black,
        bottom-edge: "descender", title),
      v(4pt),
      if subtitle != none {
        text(font: serif, size: 13pt, fill: dc-gray-dark, bottom-edge: "descender", subtitle)
      },
      v(5pt),
      if event-dates != none {
        text(font: display, weight: 700, size: 10.5pt, fill: dc-black, event-dates)
      },
    )
    #v(9pt)
    #doc
  ])
}
