// Davidson DataFest sponsor packet: page design and layout helpers.
// Colors and fonts follow the Davidson College brand guide
// (https://marketing-toolbox.dcreate.domains/branding-assets/brand-guide/).
// Text colors are limited to combinations that meet WCAG AAA contrast;
// Davidson Red is used for large display type, rules, and fills only.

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
// Wrap any unconfirmed detail in #tbd[...] so it is easy to spot in review.
// Set `show-tbd` to false for the final print run.
#let show-tbd = true
#let tbd(body) = if show-tbd {
  highlight(fill: rgb("#FFE58A"), extent: 1.5pt, text(fill: dc-black, body))
} else { body }

// ---- Small typographic helpers --------------------------------------------
#let eyebrow(body, color: dc-red) = text(
  font: display, weight: 800, stretch: 125%, size: 8.5pt,
  tracking: 0.12em, fill: color, upper(body),
)

#let lede(body) = block(below: 14pt,
  text(font: serif, size: 13pt, fill: dc-black, body))

#let dot(color: dc-red) = box(
  baseline: -0.15em, circle(radius: 3.2pt, fill: color, stroke: none),
)

// Big number + caption tile
#let stat(number, label) = block(
  width: 100%, inset: (x: 12pt, y: 14pt), fill: dc-gray1,
  stroke: (top: 3pt + dc-red),
)[
  #text(font: serif, weight: 700, size: 26pt, fill: dc-black, number)
  #v(-4pt)
  #text(size: 8.5pt, fill: dc-gray-dark, label)
]

// One step of the weekend timeline
#let step(day, title, body) = block(width: 100%)[
  #eyebrow(day)
  #v(-2pt)
  #text(font: serif, weight: 700, size: 13pt, title)
  #v(-4pt)
  #text(size: 9.5pt, fill: dc-gray-dark, body)
]

// Numbered reason-to-sponsor block
#let reason(num, title, body) = grid(
  columns: (30pt, 1fr), column-gutter: 10pt,
  block(width: 30pt, height: 30pt, fill: dc-red, radius: 2pt,
    align(center + horizon, text(font: display, weight: 800, stretch: 125%,
      size: 11pt, fill: white, num))),
  [
    #text(font: serif, weight: 700, size: 13pt, title)
    #v(-4pt)
    #text(size: 9.5pt, fill: dc-gray-dark, body)
  ],
)

// Pull quote with attribution
#let pullquote(body, who, role) = block(
  width: 100%, inset: (left: 18pt, rest: 14pt), fill: dc-sandstone,
  stroke: (left: 4pt + dc-red),
)[
  #text(font: serif, style: "italic", size: 12.5pt, fill: dc-black, body)
  #v(2pt)
  #text(size: 9pt, weight: 600, fill: dc-black, who) #h(4pt)
  #text(size: 9pt, fill: dc-gray-dark, role)
]

// Sponsorship tier card
#let tier-card(name, price, tagline, items, accent: dc-taupe, featured: false) = block(
  width: 100%, height: 3.15in, fill: if featured { dc-black } else { white },
  stroke: if featured { none } else { 0.75pt + dc-gray3 },
  radius: 3pt, clip: true,
)[
  #let fg = if featured { white } else { dc-black }
  #let fg2 = if featured { dc-gray3 } else { dc-gray-dark }
  #block(width: 100%, height: 7pt, fill: accent, below: 0pt)
  #pad(x: 14pt, top: 12pt, bottom: 12pt)[
    #text(font: display, weight: 800, stretch: 125%, size: 10pt,
      tracking: 0.14em, fill: fg, upper(name))
    #if featured {
      place(top + right, box(fill: dc-red, inset: (x: 5pt, y: 3pt), radius: 2pt,
        text(font: display, weight: 800, stretch: 125%, size: 6.5pt,
          tracking: 0.1em, fill: white, "PREMIER")))
    }
    #v(2pt)
    #text(font: serif, weight: 700, size: 28pt, fill: fg, price)
    #v(-6pt)
    #text(size: 8.5pt, style: "italic", fill: fg2, tagline)
    #v(4pt)
    #line(length: 100%, stroke: 0.5pt + if featured { dc-gray10 } else { dc-gray3 })
    #v(2pt)
    #set text(size: 8.8pt, fill: fg)
    #set par(leading: 0.5em)
    #for it in items [
      #grid(columns: (10pt, 1fr), column-gutter: 4pt, row-gutter: 0pt,
        dot(color: if featured { dc-red } else { accent }), it)
      #v(-1pt)
    ]
  ]
]

// Cells for the benefits comparison table
#let yes = align(center, dot())
#let no = align(center, text(fill: dc-gray6, "—"))

// ---- Document template ----------------------------------------------------
#let packet(
  title: none,
  subtitle: none,
  event-dates: none,
  cover-image: none,
  doc,
) = {
  set document(title: title, author: "Davidson College Department of Data Science")
  set text(font: sans, size: 10pt, fill: dc-black, lang: "en")
  set par(leading: 0.62em, justify: false, spacing: 0.9em)

  show heading: set text(font: serif, weight: 700, fill: dc-black)
  show heading.where(level: 1): it => {
    v(2pt)
    block(below: 12pt)[
      #line(length: 36pt, stroke: 3pt + dc-red)
      #v(4pt)
      #text(size: 24pt, it.body)
    ]
  }
  show heading.where(level: 2): it => block(above: 16pt, below: 8pt,
    text(size: 14pt, it.body)) + v(2pt)
  show link: set text(fill: dc-lake)

  set table(stroke: none)

  // ---- Cover (full bleed, no footer) ----
  page(margin: 0pt, footer: none)[
    #if cover-image != none {
      block(width: 100%, height: 5.6in, clip: true, below: 0pt,
        image(cover-image, width: 100%, height: 100%, fit: "cover"))
    }
    #block(width: 100%, height: 8pt, fill: dc-red, above: 0pt, below: 0pt)
    #pad(x: 0.75in, top: 0.45in)[
      #eyebrow[Sponsorship Opportunities]
      #v(4pt)
      #text(font: serif, weight: 700, size: 40pt, fill: dc-black, title)
      #if subtitle != none {
        v(-10pt)
        text(font: serif, size: 15pt, fill: dc-gray-dark, subtitle)
      }
      #if event-dates != none {
        v(6pt)
        text(font: display, weight: 700, size: 11pt, fill: dc-black, event-dates)
      }
    ]
    #place(bottom + left, dx: 0.75in, dy: -0.6in,
      image("img/davidson-wordmark-lockup.png", height: 0.95in,
        alt: "Davidson College logo"))
    #place(bottom + right, dx: -0.75in, dy: -0.72in,
      image("img/datafest_davidson.png", height: 0.62in,
        alt: "ASA DataFest Davidson logo"))
  ]

  // ---- Interior pages ----
  set page(
    paper: "us-letter",
    margin: (x: 0.75in, top: 0.7in, bottom: 0.85in),
    footer: context {
      set text(size: 7.5pt, fill: dc-gray-dark)
      line(length: 100%, stroke: 0.5pt + dc-gray3)
      v(-4pt)
      text(font: display, weight: 800, stretch: 125%, tracking: 0.1em,
        upper[Davidson DataFest · Sponsorship])
      h(1fr)
      counter(page).display()
    },
  )
  counter(page).update(2)

  doc
}
