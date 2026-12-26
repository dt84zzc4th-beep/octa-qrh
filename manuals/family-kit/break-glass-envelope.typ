// octa-qrh Break-Glass Anti-Transillumination Envelope (A4 Duplex, 2 Pages)
// Print at 100% scale ("Actual Size"), duplex "Flip on long edge".
// MIT License (layout code) / CC BY-SA 4.0 (instructions)

#import "../shared/data-loader.typ": get-lang, load-config, tr
#import "../shared/octa-theme.typ": (
  ink-primary, ink-muted, accent-red, accent-amber, accent-navy, surface-tint, line-subtle,
)

#let lang = get-lang()
#let cfg = load-config(lang)

#set document(title: tr(lang, "octa-qrh — Break-Glass Envelope", "octa-qrh — Obálka Break-Glass"))
#set text(font: "IBM Plex Sans", size: 8pt, fill: ink-primary)

// Exact symmetric A4 geometry (210mm x 297mm) -> finished pocket ~154mm x 112mm (fits A6 card)
#let PW = 210mm
#let PH = 297mm
#let X0 = 28mm
#let X1 = 182mm // 154mm wide
#let Y_FLAP = 22mm
#let Y_MID1 = 62mm // top fold (flap 40mm)
#let Y_MID2 = 174mm // bottom fold (front panel 112mm)
#let Y_BOT = 280mm // back panel edge (106mm)
#let GLUE = 16mm

#let cut-stroke = (paint: ink-primary, thickness: 0.9pt)
#let fold-stroke = (paint: accent-navy, thickness: 0.7pt, dash: (3mm, 2mm))

#set page(
  width: PW,
  height: PH,
  margin: 0mm,
)

// ==================== PAGE 1: EXTERIOR ====================
#box(width: PW, height: PH)[
  // Header print instruction (outside cut outline)
  #place(top + left, dx: 12mm, dy: 7mm)[
    #text(font: "IBM Plex Mono", size: 6.4pt, weight: "bold", fill: accent-navy)[
      #tr(
        lang,
        "PRINT AT 100% SCALE (ACTUAL SIZE)  •  DUPLEX: FLIP ON LONG EDGE  •  PAPER: 120–160 gsm MATTE",
        "TISK 100 % (SKUTEČNÁ VELIKOST)  •  OBOUSTRANNĚ: OTOČIT PO DELŠÍ HRANĚ  •  PAPÍR: 120–160 g/m² MATNÝ",
      )
    ]
    #h(10pt)
    #text(font: "IBM Plex Mono", size: 6.0pt, fill: ink-muted)[
      #tr(lang, "SOLID = CUT  |  DASHED = FOLD", "PLNÁ = ŘEZAT  |  ČÁRKOVANÁ = OHNOUT")
    ]
  ]

  // Outer cut silhouette (top flap + front panel + side glue flaps + back panel)
  #place(top + left, polygon(
    fill: none,
    stroke: cut-stroke,
    (X0 + 10mm, Y_FLAP),
    (X1 - 10mm, Y_FLAP),
    (X1, Y_MID1),
    (X1, Y_MID2),
    (X1 + GLUE, Y_MID2 + 5mm),
    (X1 + GLUE, Y_BOT - 5mm),
    (X1, Y_BOT),
    (X0, Y_BOT),
    (X0 - GLUE, Y_BOT - 5mm),
    (X0 - GLUE, Y_MID2 + 5mm),
    (X0, Y_MID2),
    (X0, Y_MID1),
  ))

  // Fold lines (dashed)
  #place(top + left, line(start: (X0, Y_MID1), end: (X1, Y_MID1), stroke: fold-stroke))
  #place(top + left, line(start: (X0, Y_MID2), end: (X1, Y_MID2), stroke: fold-stroke))
  #place(top + left, line(start: (X0, Y_MID2), end: (X0, Y_BOT), stroke: fold-stroke))
  #place(top + left, line(start: (X1, Y_MID2), end: (X1, Y_BOT), stroke: fold-stroke))

  // Subtle hatching tint on glue flaps
  #place(top + left, dx: X0 - GLUE + 1.5mm, dy: Y_MID2 + 7mm)[
    #rect(width: GLUE - 3mm, height: Y_BOT - Y_MID2 - 14mm, fill: surface-tint, stroke: (paint: line-subtle, thickness: 0.4pt, dash: (1.5mm, 1.5mm)))[
      #align(center + horizon)[
        #rotate(-90deg, reflow: true)[
          #text(font: "IBM Plex Mono", size: 6.2pt, weight: "bold", fill: ink-muted)[
            #tr(lang, "GLUE FLAP", "CHLOPEŇ PRO LEPENÍ")
          ]
        ]
      ]
    ]
  ]
  #place(top + left, dx: X1 + 1.5mm, dy: Y_MID2 + 7mm)[
    #rect(width: GLUE - 3mm, height: Y_BOT - Y_MID2 - 14mm, fill: surface-tint, stroke: (paint: line-subtle, thickness: 0.4pt, dash: (1.5mm, 1.5mm)))[
      #align(center + horizon)[
        #rotate(90deg, reflow: true)[
          #text(font: "IBM Plex Mono", size: 6.2pt, weight: "bold", fill: ink-muted)[
            #tr(lang, "GLUE FLAP", "CHLOPEŇ PRO LEPENÍ")
          ]
        ]
      ]
    ]
  ]

  // Top seal flap (inverted text so it reads upright when folded down onto the back!)
  #place(top + left, dx: X0 + 14mm, dy: Y_FLAP + 6mm)[
    #rotate(180deg, reflow: false)[
      #box(width: 126mm, height: 28mm)[
        #align(center + horizon)[
          #text(font: "IBM Plex Mono", size: 7.4pt, weight: "bold", fill: accent-red, tracking: 0.6pt)[
            #tr(lang, "TAMPER-EVIDENT SEAL FLAP", "BEZPEČNOSTNÍ PEČETÍCÍ CHLOPEŇ")
          ]
          #v(3pt)
          #line(length: 108mm, stroke: (paint: accent-red, thickness: 0.6pt, dash: (2mm, 1.5mm)))
          #v(2pt)
          #text(size: 6.6pt, fill: ink-muted)[
            #tr(
              lang,
              "Sign across the flap edge + cover signature with clear tape / wax seal after sealing",
              "Podepište se přes hranu chlopně a podpis přelepte průhlednou páskou / voskovou pečetí",
            )
          ]
          #v(4pt)
          #text(font: "IBM Plex Mono", size: 6.5pt, fill: ink-primary)[
            #tr(lang, "DATE: ____________   INITIALS: ________", "DATUM: ___________   INICIÁLY: ________")
          ]
        ]
      ]
    ]
  ]

  // Front Panel (upright when folded) — BOLD Break-Glass warning panel
  #place(top + left, dx: X0 + 8mm, dy: Y_MID1 + 8mm)[
    #box(width: 138mm, height: 96mm)[
      // Diagonal hazard corner bars
      #rect(width: 100%, height: 100%, fill: white, stroke: 1.5pt + accent-red, radius: 2pt, inset: 0pt)[
        #rect(width: 100%, height: 22mm, fill: accent-red, inset: (x: 8pt, y: 5pt))[
          #align(center + horizon)[
            #text(font: "IBM Plex Mono", size: 17pt, weight: "bold", fill: white, tracking: 1.4pt)[
              #tr(lang, "BREAK GLASS", "BREAK GLASS")
            ]
            #v(-1pt)
            #text(font: "IBM Plex Mono", size: 7.4pt, weight: "bold", fill: rgb("#FEE2E2"), tracking: 0.9pt)[
              #tr(lang, "EMERGENCY ACCESS ONLY — DO NOT OPEN LIGHTLY", "POUZE PRO STAV NOUZE — OTEVÍREJTE S ROZVAHOU")
            ]
          ]
        ]

        #pad(x: 9pt, y: 7pt)[
          #align(center)[
            #text(size: 8.2pt, weight: "bold", fill: ink-primary)[
              #tr(
                lang,
                "Contains handwritten offline recovery access card",
                "Obsahuje ručně vyplněnou nouzovou přístupovou kartičku",
              )
            ]
            #v(1.5pt)
            #text(size: 7.0pt, fill: ink-muted)[
              #tr(
                lang,
                "Open only if the primary administrator is unavailable or during total disaster recovery.",
                "Otevřete jen při dlouhodobé nedostupnosti správce nebo při totální havárii.",
              )
            ]
          ]

          #v(6pt)
          #grid(
            columns: (1fr, 1fr),
            column-gutter: 8pt,
            row-gutter: 7pt,
            [
              #text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: accent-red)[#tr(lang, "SITE ALIAS", "OZNAČENÍ SÍTĚ")]
              #v(1.5pt)
              #box(width: 100%, stroke: (bottom: 0.5pt + ink-muted), inset: (bottom: 2pt))[
                #text(font: "IBM Plex Mono", size: 6.8pt, fill: ink-muted)[#cfg.meta.site_alias]
              ]
            ],
            [
              #text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: accent-red)[#tr(lang, "SEALED DATE", "DATUM ZAPEČETĚNÍ")]
              #v(1.5pt)
              #box(width: 100%, stroke: (bottom: 0.5pt + ink-muted), inset: (bottom: 2pt))[#h(1pt)]
            ],
            [
              #text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: accent-red)[#tr(lang, "STORAGE LOCATION", "MÍSTO ULOŽENÍ")]
              #v(1.5pt)
              #box(width: 100%, stroke: (bottom: 0.5pt + ink-muted), inset: (bottom: 2pt))[#h(1pt)]
            ],
            [
              #text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: accent-red)[#tr(lang, "NEXT REVIEW (+12 MO)", "KONTROLA (+12 MĚS.)")]
              #v(1.5pt)
              #box(width: 100%, stroke: (bottom: 0.5pt + ink-muted), inset: (bottom: 2pt))[#h(1pt)]
            ],
          )

          #v(7pt)
          #rect(width: 100%, fill: rgb("#FFFBEB"), stroke: 0.6pt + accent-amber, radius: 1.5pt, inset: (x: 6pt, y: 4pt))[
            #align(center)[
              #text(font: "IBM Plex Mono", size: 6.2pt, weight: "bold", fill: accent-amber)[
                #tr(
                  lang,
                  "[ ] FLASHLIGHT OPACITY TEST PASSED   •   [ ] SEAL INTACT   •   [ ] ZERO PHOTOS TAKEN",
                  "[ ] TEST BATERKOU PROŠEL   •   [ ] PEČEŤ NEPORUŠENA   •   [ ] NEFOCENO",
                )
              ]
            ]
          ]

          #v(4pt)
          #align(center)[
            #text(size: 6.4pt, fill: ink-muted)[
              #tr(
                lang,
                "Read Family Guide (FAM-03) before opening. Trusted Helper: ",
                "Před otevřením přečtěte Rodinného průvodce (FAM-03). Pomocník: ",
              )
              #text(weight: "bold", fill: ink-primary)[#cfg.meta.helper_name (#cfg.meta.helper_phone)]
            ]
          ]
        ]
      ]
    ]
  ]

  // Back Panel (lower rectangle — inverted text becomes upright after fold? Actually fold brings back UP so bottom edge goes up -> rotated 180deg!)
  #place(top + left, dx: X0 + 14mm, dy: Y_MID2 + 12mm)[
    #rotate(180deg, reflow: false)[
      #box(width: 126mm, height: 82mm)[
        #align(center + horizon)[
          #rect(width: 100%, height: 100%, fill: surface-tint.lighten(40%), stroke: 0.5pt + line-subtle, radius: 2pt, inset: 10pt)[
            #align(center + horizon)[
              #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: accent-navy, tracking: 0.8pt)[
                #tr(lang, "OCTA-QRH // BREAK-GLASS BACK PANEL", "OCTA-QRH // ZADNÍ STRANA OBÁLKY")
              ]
              #v(6pt)
              #text(size: 7.2pt, fill: ink-primary)[
                #tr(
                  lang,
                  "1. Fold both side glue flaps inward along dashed lines.",
                  "1. Ohněte obě boční lepicí chlopně dovnitř podél čárkovaných čar.",
                )
                \ #tr(
                  lang,
                  "2. Apply glue stick / double-sided tape to the side flaps.",
                  "2. Naneste lepidlo nebo oboustrannou pásku na boční chlopně.",
                )
                \ #tr(
                  lang,
                  "3. Fold this back panel UP onto the flaps and press firmly for 30s.",
                  "3. Přehněte tuto zadní stranu NAHORU na chlopně a 30 s přitlačte.",
                )
                \ #tr(
                  lang,
                  "4. Insert folded code card (+ optional black paper sleeve) & seal top flap.",
                  "4. Vložte složenou kartičku kódů (+ volitelně černý papír) a zapečeťte.",
                )
              ]
              #v(8pt)
              #text(font: "IBM Plex Mono", size: 6.3pt, weight: "bold", fill: accent-red)[
                #tr(
                  lang,
                  "IF SEAL IS BROKEN OR TAPE LOOKS LIFTED: ASSUME COMPROMISE & ROTATE SECRETS",
                  "JE-LI PEČEŤ PORUŠENA NEBO ODLEPENA: PŘEDPOKLÁDEJTE ÚNIK A OBMĚŇTE KÓDY",
                )
              ]
            ]
          ]
        ]
      ]
    ]
  ]

  // Bottom registration mark
  #place(top + left, dx: 12mm, dy: PH - 10mm)[
    #text(font: "IBM Plex Mono", size: 5.8pt, fill: ink-muted)[
      #tr(lang, "octa-qrh  •  A4 Duplex Envelope Template  •  Side 1/2 (Exterior)", "octa-qrh  •  Šablona obálky A4 oboustranně  •  Strana 1/2 (Vnější)")
    ]
  ]
]

#pagebreak()

// ==================== PAGE 2: INTERIOR ANTI-TRANSILLUMINATION RASTER ====================
// Heavy multi-layer geometric crosshatch + micro-glyph security pattern covering
// the entire pocket + overlap area so a bright LED flashlight cannot read enclosed ink.
#box(width: PW, height: PH)[
  // Solid security background field behind the entire envelope interior
  #let rx = 18mm
  #let ry = 18mm
  #let rw = 174mm
  #let rh = 266mm

  // Base dark slate security field
  #place(top + left, dx: rx, dy: ry, rect(width: rw, height: rh, fill: rgb("#1F2937"), stroke: none))

  // Layer 1: Dense alternating diagonal stripes (compiled fast via clipped box)
  #place(top + left, dx: rx, dy: ry, box(width: rw, height: rh, clip: true)[
    #for i in range(-18, 48) {
      let x = i * 5.2mm
      place(top + left, line(start: (x, 0mm), end: (x + 120mm, rh), stroke: (paint: rgb("#030712"), thickness: 1.55mm)))
      place(top + left, line(start: (x + 120mm, 0mm), end: (x, rh), stroke: (paint: rgb("#111827"), thickness: 1.25mm)))
    }
    // Layer 2: Horizontal micro-grid disrupting straight pen strokes
    #for j in range(0, 66) {
      let y = j * 4.1mm
      place(top + left, line(start: (0mm, y), end: (rw, y), stroke: (paint: if calc.even(j) { rgb("#000000") } else { rgb("#374151") }, thickness: 0.7mm)))
    }
    // Layer 3: Optical glyph noise (confuses silhouette reading under strong LED backlight)
    #let noise-line-a = "X8#M0Q@W9%B&K7Z$H5R4N2P6T3V*Y8#M0Q@W9%B&K7Z$H5R4N2P6"
    #let noise-line-b = "0W8M#Q9B%7K@X4H$R5Z&N2P6T3V*0W8M#Q9B%7K@X4H$R5Z&N2P6"
    #set text(font: "IBM Plex Mono", size: 7.4pt, weight: "bold", fill: rgb("#111827"))
    #set par(leading: 0.25em, spacing: 0.15em)
    #place(top + left, dx: 0mm, dy: 0mm, box(width: rw, height: rh)[
      #for k in range(0, 82) {
        if calc.odd(k) {
          [#text(fill: rgb("#030712"))[#noise-line-a] \ ]
        } else {
          [#text(fill: rgb("#374151"))[#noise-line-b] \ ]
        }
      }
    ])
  ])

  // Extra solid blackout core right behind the A6 code card pocket area
  #place(top + left, dx: X0 + 5mm, dy: Y_MID1 + 5mm)[
    #rect(width: 144mm, height: 102mm, fill: rgb("#0B0F19"), stroke: 0.8pt + rgb("#4B5563"))
  ]
  #place(top + left, dx: X0 + 5mm, dy: Y_MID2 + 5mm)[
    #rect(width: 144mm, height: 96mm, fill: rgb("#0B0F19"), stroke: 0.8pt + rgb("#4B5563"))
  ]

  // Subtle exterior alignment ticks on margins only
  #place(top + left, dx: 12mm, dy: 7mm)[
    #text(font: "IBM Plex Mono", size: 6.1pt, weight: "bold", fill: accent-navy)[
      #tr(
        lang,
        "SIDE 2/2 — INTERIOR ANTI-TRANSILLUMINATION SECURITY RASTER  (FLASHLIGHT TEST REQUIRED BEFORE SEALING)",
        "STRANA 2/2 — VNITŘNÍ ANTI-PROSVÍTACÍ BEZPEČNOSTNÍ RASTR  (PŘED ZAPEČETĚNÍM NUTNÝ TEST BATERKOU)",
      )
    ]
  ]

  // Duplex registration crosshairs in the four corners
  #for pt in ((10mm, 18mm), (PW - 10mm, 18mm), (10mm, PH - 18mm), (PW - 10mm, PH - 18mm)) {
    place(top + left, line(start: (pt.at(0) - 3mm, pt.at(1)), end: (pt.at(0) + 3mm, pt.at(1)), stroke: 0.6pt + ink-muted))
    place(top + left, line(start: (pt.at(0), pt.at(1) - 3mm), end: (pt.at(0), pt.at(1) + 3mm), stroke: 0.6pt + ink-muted))
  }

  #place(top + left, dx: 12mm, dy: PH - 10mm)[
    #text(font: "IBM Plex Mono", size: 5.8pt, fill: ink-muted)[
      #tr(
        lang,
        "octa-qrh  •  For maximum opacity: print with heavy toner/ink or insert card inside a black cardstock sleeve.",
        "octa-qrh  •  Pro maximální neprůhlednost: tiskněte na plné krytí nebo vložte kartičku do přeloženého černého papíru.",
      )
    ]
  ]
]
