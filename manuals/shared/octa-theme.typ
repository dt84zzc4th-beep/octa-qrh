// Octagonal Sci-Fi / Aviation-Inspired Theme Engine for octa-qrh (MIT License)

#let A5_W = 148mm
#let A5_H = 210mm
#let CHAMFER = 20mm

// Print-safe high-contrast palette (legible in both color and B&W print)
#let ink-primary = rgb("#111827")
#let ink-muted   = rgb("#4B5563")
#let surface-tint = rgb("#F3F4F6")
#let surface-alt  = rgb("#E5E7EB")
#let accent-navy  = rgb("#1E3A5F")
#let accent-amber = rgb("#B45309")
#let accent-red   = rgb("#B91C1C")
#let accent-teal  = rgb("#0F766E")
#let line-subtle  = rgb("#CBD5E1")
#let guide-gray   = rgb("#9CA3AF")

// Use metadata markers (<qrh-sec>) instead of state() so headers & edge tabs
// NEVER lag by 1 page on section transitions!
#let set-section(code: "", title: "", index: 0, color: accent-navy) = [
  #metadata((code: code, title: title, index: index, color: color)) <qrh-sec>
]

#let _active-section() = {
  let pg = here().page()
  let all = query(selector(<qrh-sec>))
  let best = none
  for item in all {
    let ipg = item.location().page()
    if ipg <= pg {
      best = item.value
    }
  }
  best
}

#let _octa-cut-guides() = {
  let dash-stroke = (paint: guide-gray, thickness: 0.45pt, dash: (2.5mm, 1.8mm))
  // Top-left 45-degree chamfer cut line
  place(top + left, line(start: (0mm, CHAMFER), end: (CHAMFER, 0mm), stroke: dash-stroke))
  // Top-right 45-degree chamfer cut line
  place(top + left, line(start: (A5_W - CHAMFER, 0mm), end: (A5_W, CHAMFER), stroke: dash-stroke))
  // Bottom-right 45-degree chamfer cut line
  place(top + left, line(start: (A5_W, A5_H - CHAMFER), end: (A5_W - CHAMFER, A5_H), stroke: dash-stroke))
  // Bottom-left 45-degree chamfer cut line
  place(top + left, line(start: (CHAMFER, A5_H), end: (0mm, A5_H - CHAMFER), stroke: dash-stroke))

  // Subtle corner crop ticks outside the cut area
  let tick-stroke = (paint: ink-muted, thickness: 0.4pt)
  for pair in (
    ((CHAMFER, 0mm), (CHAMFER, 2.5mm)),
    ((0mm, CHAMFER), (2.5mm, CHAMFER)),
    ((A5_W - CHAMFER, 0mm), (A5_W - CHAMFER, 2.5mm)),
    ((A5_W, CHAMFER), (A5_W - 2.5mm, CHAMFER)),
    ((CHAMFER, A5_H), (CHAMFER, A5_H - 2.5mm)),
    ((0mm, A5_H - CHAMFER), (2.5mm, A5_H - CHAMFER)),
    ((A5_W - CHAMFER, A5_H), (A5_W - CHAMFER, A5_H - 2.5mm)),
    ((A5_W, A5_H - CHAMFER), (A5_W - 2.5mm, A5_H - CHAMFER)),
  ) {
    place(top + left, line(start: pair.at(0), end: pair.at(1), stroke: tick-stroke))
  }
}

#let _octa-inner-frame(accent) = {
  // Inner octagonal technical border inset 3.5mm from the physical cut edge
  let m = 3.5mm
  let c = CHAMFER + 1.5mm
  place(
    top + left,
    polygon(
      fill: none,
      stroke: (paint: accent.lighten(45%), thickness: 0.75pt),
      (c, m),
      (A5_W - c, m),
      (A5_W - m, c),
      (A5_W - m, A5_H - c),
      (A5_W - c, A5_H - m),
      (c, A5_H - m),
      (m, A5_H - c),
      (m, c),
    ),
  )
}

#let _punch-guides(is-odd) = {
  // 2-ring ISO 838 (80mm pitch) registration circles on the binding edge
  let r = 2.75mm // 5.5mm diameter hole guide
  let cx = if is-odd { 10.5mm } else { A5_W - 10.5mm }
  for cy in (65mm, 145mm) {
    place(
      top + left,
      dx: cx - r,
      dy: cy - r,
      circle(radius: r, fill: none, stroke: (paint: guide-gray, thickness: 0.4pt, dash: (1mm, 1mm))),
    )
    place(top + left, line(start: (cx - 1.5mm, cy), end: (cx + 1.5mm, cy), stroke: (paint: guide-gray, thickness: 0.3pt)))
    place(top + left, line(start: (cx, cy - 1.5mm), end: (cx, cy + 1.5mm), stroke: (paint: guide-gray, thickness: 0.3pt)))
  }
}

#let _edge-tab(is-odd, tab) = {
  if tab != none {
    let tab-h = 15.5mm
    let tab-w = 6.0mm
    let top-start = 26mm + tab.index * 16.5mm
    let tx = if is-odd { A5_W - tab-w - 3.6mm } else { 3.6mm }
    place(
      top + left,
      dx: tx,
      dy: top-start,
      rect(
        width: tab-w,
        height: tab-h,
        fill: tab.color,
        radius: 0.8mm,
        inset: 0pt,
        align(center + horizon)[
          #rotate(if is-odd { -90deg } else { 90deg }, reflow: false)[
            #text(
              font: "IBM Plex Mono",
              size: 5.5pt,
              weight: "bold",
              fill: white,
              tracking: 0.4pt,
            )[#tab.code]
          ]
        ],
      ),
    )
  }
}

#let _page-chrome-header(doc-code, sec-title, accent, is-odd) = {
  // Position strictly within the flat top inner edge (x = 25mm .. 123mm)
  place(top + left, dx: 25mm, dy: 7.2mm)[
    #box(width: 98mm)[
      #grid(
        columns: (auto, 1fr),
        align: (left + bottom, right + bottom),
        text(font: "IBM Plex Mono", size: 6.1pt, weight: "bold", fill: accent, tracking: 0.45pt)[#doc-code],
        text(size: 6.0pt, fill: ink-muted, weight: "medium")[#sec-title],
      )
      #v(1.6pt)
      #line(length: 100%, stroke: (paint: line-subtle, thickness: 0.5pt))
    ]
  ]
}

#let _page-chrome-footer(site-alias, zero-secret-label, page-word, pg, total) = {
  // Position strictly within the flat bottom inner edge (x = 25mm .. 123mm)
  place(top + left, dx: 25mm, dy: A5_H - 11.2mm)[
    #box(width: 98mm)[
      #line(length: 100%, stroke: (paint: line-subtle, thickness: 0.5pt))
      #v(1.8pt)
      #grid(
        columns: (1fr, auto, 1fr),
        align: (left + top, center + top, right + top),
        text(font: "IBM Plex Mono", size: 5.4pt, fill: ink-muted)[#site-alias],
        text(font: "IBM Plex Mono", size: 5.3pt, weight: "bold", fill: accent-amber)[#zero-secret-label],
        text(font: "IBM Plex Mono", size: 5.4pt, fill: ink-primary, weight: "bold")[#page-word #pg / #total],
      )
    ]
  ]
}

#let octa-page-setup(
  doc-title: "OCTA-QRH",
  doc-code: "QRH",
  site-alias: "HOME-LAB",
  zero-secret-label: "ZERO SECRETS",
  page-word: "Page",
  lang: "en",
  accent: accent-navy,
  show-punch-guides: true,
  body,
) = {
  set document(title: doc-title)
  set text(
    font: "IBM Plex Sans",
    size: 8.2pt,
    fill: ink-primary,
    lang: lang,
  )
  set par(leading: 0.56em, spacing: 0.65em)

  set page(
    width: A5_W,
    height: A5_H,
    margin: (inside: 18.5mm, outside: 12.5mm, top: 16.5mm, bottom: 15.5mm),
    background: context {
      let pg = here().page()
      let is-odd = calc.odd(pg)
      let total = counter(page).final().first()
      let sec = _active-section()
      _octa-cut-guides()
      _octa-inner-frame(accent)
      if show-punch-guides {
        _punch-guides(is-odd)
      }
      if pg > 1 {
        _edge-tab(is-odd, sec)
        let sec-title = if sec != none { sec.title } else { "" }
        _page-chrome-header(doc-code, sec-title, accent, is-odd)
        _page-chrome-footer(site-alias, zero-secret-label, page-word, pg, total)
      }
    },
    header: none,
    footer: none,
  )

  body
}

// Aviation-style section banner
#let qrh-banner(code, title, subtitle: none, accent: accent-navy) = {
  block(
    width: 100%,
    breakable: false,
    above: 0pt,
    below: 6pt,
    inset: (x: 0pt, y: 0pt),
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 0pt,
      rect(
        fill: accent,
        inset: (x: 6.5pt, y: 5.5pt),
        radius: (top-left: 1.5pt, bottom-left: 1.5pt),
        align(center + horizon)[
          #text(font: "IBM Plex Mono", size: 8.5pt, weight: "bold", fill: white, tracking: 0.5pt)[#code]
        ],
      ),
      rect(
        width: 100%,
        fill: surface-tint,
        stroke: (paint: accent, thickness: 0.75pt),
        inset: (x: 7pt, y: 4.5pt),
        radius: (top-right: 1.5pt, bottom-right: 1.5pt),
        [
          #text(size: 9.8pt, weight: "bold", fill: ink-primary, tracking: 0.2pt)[#upper(title)]
          #if subtitle != none [
            \ #text(size: 6.9pt, fill: ink-muted)[#subtitle]
          ]
        ],
      ),
    )
  ]
}

// Subheading rule with comfortable spacing above & below
#let qrh-subhead(label, color: accent-navy) = {
  v(6pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 5pt,
    align: (left + horizon, left + horizon),
    text(font: "IBM Plex Mono", size: 7.0pt, weight: "bold", fill: color, tracking: 0.4pt)[#upper(label)],
    line(length: 100%, stroke: (paint: color.lighten(55%), thickness: 0.6pt)),
  )
  v(3pt)
}

// High-contrast callout box (B&W safe via explicit localized badge text)
#let callout(kind: "info", title: none, lang: auto, body) = context {
  let effective-lang = if lang == auto { text.lang } else { lang }
  let is-cs = effective-lang == "cs"
  let palette = if kind == "stop" {
    (bg: rgb("#FEF2F2"), fg: accent-red, tag: "STOP")
  } else if kind == "warn" {
    (bg: rgb("#FFFBEB"), fg: accent-amber, tag: if is-cs { "POZOR" } else { "CAUTION" })
  } else if kind == "ok" {
    (bg: rgb("#F0FDFA"), fg: accent-teal, tag: if is-cs { "OVĚŘIT" } else { "VERIFY" })
  } else {
    (bg: rgb("#F1F5F9"), fg: accent-navy, tag: if is-cs { "POZN." } else { "NOTE" })
  }
  block(
    width: 100%,
    breakable: false,
    above: 4.5pt,
    below: 4.5pt,
    fill: palette.bg,
    stroke: (left: 2.8pt + palette.fg, rest: 0.45pt + palette.fg.lighten(55%)),
    inset: (x: 6pt, y: 4.5pt),
    radius: (right: 1.5pt),
  )[
    #box(
      fill: palette.fg,
      inset: (x: 3.5pt, y: 1.2pt),
      radius: 1pt,
      baseline: 0.5pt,
    )[#text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: white)[#palette.tag]]
    #if title != none [
      #h(3.5pt)
      #text(size: 7.6pt, weight: "bold", fill: palette.fg)[#title]
    ]
    #v(1.8pt)
    #text(size: 7.4pt, fill: ink-primary)[#body]
  ]
}

// Branching decision card for crisis trees
#let decision-box(step-id, question, yes-label, yes-action, no-label, no-action, accent: accent-navy) = {
  block(
    width: 100%,
    breakable: false,
    above: 3.5pt,
    below: 3.5pt,
    stroke: (paint: accent.lighten(30%), thickness: 0.65pt),
    radius: 1.5pt,
    clip: true,
  )[
    #rect(
      width: 100%,
      fill: accent.lighten(88%),
      inset: (x: 5.5pt, y: 3.5pt),
      stroke: (bottom: 0.5pt + accent.lighten(45%)),
    )[
      #box(
        fill: accent,
        inset: (x: 3pt, y: 1pt),
        radius: 1pt,
        baseline: 0.5pt,
      )[#text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: white)[#step-id]]
      #h(4pt)
      #text(size: 7.5pt, weight: "bold", fill: ink-primary)[#question]
    ]
    #grid(
      columns: (1fr, 1fr),
      inset: (x: 5.5pt, y: 3.5pt),
      stroke: (x, y) => if x == 0 { (right: 0.45pt + line-subtle) } else { none },
      [
        #text(font: "IBM Plex Mono", size: 6.0pt, weight: "bold", fill: accent-teal)[#yes-label]
        \ #text(size: 6.9pt, fill: ink-primary)[#yes-action]
      ],
      [
        #text(font: "IBM Plex Mono", size: 6.0pt, weight: "bold", fill: accent-amber)[#no-label]
        \ #text(size: 6.9pt, fill: ink-primary)[#no-action]
      ],
    )
  ]
}

// Square checkbox checklist
#let checklist(items, accent: accent-navy, font-size: 7.4pt) = {
  set par(leading: 0.48em, spacing: 0.35em)
  for item in items {
    block(above: 0pt, below: 3.0pt, breakable: false)[
      #grid(
        columns: (9.5pt, 1fr),
        column-gutter: 3.5pt,
        align: (left + top, left + top),
        move(dy: 1.0pt, rect(width: 6.8pt, height: 6.8pt, stroke: 0.75pt + accent, fill: white, radius: 0.7pt)),
        text(size: font-size, fill: ink-primary)[#item],
      )
    ]
  }
}

// Compact metadata grid
#let kv-grid(pairs, accent: accent-navy) = {
  block(
    width: 100%,
    breakable: false,
    stroke: 0.5pt + line-subtle,
    radius: 1.5pt,
    clip: true,
    above: 2.5pt,
    below: 3.5pt,
  )[
    #table(
      columns: (36%, 64%),
      inset: (x: 5pt, y: 3.2pt),
      stroke: 0.4pt + line-subtle,
      fill: (x, y) => if x == 0 { surface-tint } else { white },
      ..pairs.map(p => (
        text(font: "IBM Plex Mono", size: 6.4pt, weight: "bold", fill: accent)[#p.at(0)],
        text(size: 7.1pt, fill: ink-primary)[#p.at(1)],
      )).flatten(),
    )
  ]
}

// Pen-fillable ruled worksheet table
#let ruletable(headers, rows, widths: auto, row-height: 15pt, accent: accent-navy, font-size: 6.7pt) = {
  let col-spec = if widths == auto { headers.map(_ => 1fr) } else { widths }
  table(
    columns: col-spec,
    rows: (auto, ..rows.map(_ => row-height)),
    inset: (x: 4pt, y: 3pt),
    stroke: 0.45pt + line-subtle,
    align: (x, y) => if y == 0 { left + horizon } else { left + horizon },
    fill: (x, y) => if y == 0 { accent } else if calc.even(y) { surface-tint.lighten(35%) } else { white },
    table.header(..headers.map(h => text(font: "IBM Plex Mono", size: 6.0pt, weight: "bold", fill: white)[#upper(h)])),
    ..rows.flatten().map(cell => text(size: font-size, fill: ink-primary)[#cell]),
  )
}
