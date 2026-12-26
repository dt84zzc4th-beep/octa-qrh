#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-teal, accent-navy, accent-amber, ink-primary, ink-muted, surface-tint, line-subtle,
  set-section, kv-grid,
)

#let render-family-cover(lang, cfg) = {
  set-section(code: "00", title: tr(lang, "Book 0 — Family Emergency Guide", "Kniha 0 — Rodinný průvodce"), index: 0, color: accent-teal)

  v(9mm)
  align(center)[
    #box(width: 38mm, height: 38mm)[
      #place(top + left, polygon(
        fill: accent-teal,
        (11mm, 0mm), (27mm, 0mm),
        (38mm, 11mm), (38mm, 27mm),
        (27mm, 38mm), (11mm, 38mm),
        (0mm, 27mm), (0mm, 11mm),
      ))
      #place(top + left, polygon(
        fill: none,
        stroke: (paint: white.darken(10%), thickness: 1pt),
        (12.5mm, 2.8mm), (25.5mm, 2.8mm),
        (35.2mm, 12.5mm), (35.2mm, 25.5mm),
        (25.5mm, 35.2mm), (12.5mm, 35.2mm),
        (2.8mm, 25.5mm), (2.8mm, 12.5mm),
      ))
      #place(center + horizon)[
        #align(center)[
          #text(font: "IBM Plex Mono", size: 6.2pt, weight: "bold", fill: white.darken(10%), tracking: 1.3pt)[#tr(lang, "BOOK 0", "KNIHA 0")]
          #v(-1.5pt)
          #text(font: "IBM Plex Mono", size: 15pt, weight: "bold", fill: white, tracking: 1pt)[START]
          #v(-1pt)
          #line(length: 17mm, stroke: 0.8pt + white.darken(15%))
          #v(1.2pt)
          #text(font: "IBM Plex Mono", size: 5.0pt, weight: "bold", fill: white.darken(8%), tracking: 0.6pt)[BUS FACTOR = 1]
        ]
      ]
    ]
  ]

  v(5mm)
  align(center)[
    #text(size: 15.5pt, weight: "bold", fill: ink-primary)[
      #tr(lang, "IF SOMETHING HAPPENS", "POKUD SE NĚCO STANE")
      \ #tr(lang, "READ THIS FIRST", "ČTĚTE TOTO JAKO PRVNÍ")
    ]
    #v(3pt)
    #text(size: 9.0pt, fill: ink-muted)[
      #tr(
        lang,
        "A calm, plain-language guide to our home, Wi-Fi & digital accounts",
        "Klidný průvodce bez technického žargonu pro domácnost, Wi-Fi a účty",
      )
    ]
  ]

  v(6mm)
  rect(
    width: 100%,
    fill: rgb("#F0FDFA"),
    stroke: 0.8pt + accent-teal,
    radius: 2pt,
    inset: (x: 8pt, y: 6pt),
  )[
    #text(size: 8.6pt, fill: ink-primary)[
      #tr(
        lang,
        "You do not need to understand servers to keep the house running. Nothing breaks if you leave the equipment alone for a few days. Take a breath and start with the contacts below.",
        "Nemusíte rozumět serverům, aby domácnost fungovala. Nic se nerozbije, když zařízení necháte několik dní v klidu běžet. Zhluboka se nadechněte a začněte kontakty níže.",
      )
    ]
  ]

  v(6mm)
  text(font: "IBM Plex Mono", size: 6.5pt, weight: "bold", fill: accent-teal, tracking: 0.6pt)[
    #tr(lang, "WHO TO CALL FIRST", "KOMU ZAVOLAT JAKO PRVNÍMU")
  ]
  v(2pt)
  kv-grid(
    accent: accent-teal,
    (
      (tr(lang, "FAMILY CONTACT", "RODINNÝ KONTAKT"), cfg.meta.family_contact + "  •  " + cfg.meta.family_phone),
      (tr(lang, "TRUSTED HELPER", "DŮVĚRYHODNÝ KAMARÁD"), cfg.meta.helper_name + "  •  " + cfg.meta.helper_phone),
      (tr(lang, "HELPER EMAIL", "E-MAIL POMOCI"), cfg.meta.helper_contact),
      (tr(lang, "SEALED ENVELOPE", "OBÁLKA BREAK-GLASS"), cfg.recovery.break_glass_location),
      (tr(lang, "ADMIN BINDER", "TECHNICKÝ POŘADAČ"), cfg.recovery.admin_binder_location),
      (tr(lang, "UPDATED", "AKTUALIZOVÁNO"), cfg.meta.updated_date),
    ),
  )

  v(1fr)
  align(center)[
    #text(font: "IBM Plex Mono", size: 5.8pt, fill: accent-amber, weight: "bold")[
      #tr(
        lang,
        "NO PASSWORDS ARE PRINTED HERE — THEY LIVE ONLY IN THE SEALED ENVELOPE / VAULT",
        "V TÉTO PŘÍRUČCE NEJSOU ŽÁDNÁ HESLA — JSOU JEN V ZAPEČETĚNÉ OBÁLCE / TREZORU",
      )
    ]
  ]
}
