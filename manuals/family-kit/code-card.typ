// octa-qrh Emergency Code Card & Sealing Guide (A4 Portrait, 1 Page)
// Print blank, fill strictly by hand with archival pen — NEVER type real secrets into Typst!
// MIT License (layout code) / CC BY-SA 4.0 (instructions)

#import "../shared/data-loader.typ": get-lang, load-config, tr
#import "../shared/octa-theme.typ": (
  ink-primary, ink-muted, accent-navy, accent-red, accent-teal, accent-amber, surface-tint, line-subtle,
)

#let lang = get-lang()
#let cfg = load-config(lang)

#set document(title: tr(lang, "octa-qrh — Code Card & Sealing Guide", "octa-qrh — Kartička kódů a návod k zapečetění"))
#set text(font: "IBM Plex Sans", size: 7.8pt, fill: ink-primary)

#set page(
  paper: "a4",
  margin: (x: 14mm, top: 12mm, bottom: 12mm),
)

#let _char-boxes(groups: 4, per-group: 4) = {
  box[
    #for g in range(0, groups) {
      for c in range(0, per-group) {
        box(
          width: 4.1mm,
          height: 5.6mm,
          stroke: 0.55pt + ink-muted,
          fill: white,
          radius: 0.4pt,
        )
        h(0.45mm)
      }
      if g < groups - 1 {
        h(0.8mm)
        text(font: "IBM Plex Mono", size: 8pt, fill: ink-muted)[–]
        h(1.1mm)
      }
    }
  ]
}

#let _code-card(title, badge, accent, fields) = {
  rect(
    width: 100%,
    height: 120mm,
    fill: white,
    stroke: (paint: ink-primary, thickness: 0.8pt, dash: (2.5mm, 1.8mm)),
    radius: 2pt,
    inset: 0pt,
  )[
    #rect(width: 100%, fill: accent, inset: (x: 6pt, y: 4.5pt))[
      #grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(font: "IBM Plex Mono", size: 7.6pt, weight: "bold", fill: white, tracking: 0.5pt)[#title],
        box(fill: white, inset: (x: 3.5pt, y: 1.2pt), radius: 1pt)[
          #text(font: "IBM Plex Mono", size: 5.5pt, weight: "bold", fill: accent)[#badge]
        ],
      )
    ]
    #pad(x: 6.5pt, top: 4.5pt, bottom: 4pt)[
      #box(height: 101mm)[
        #for item in fields {
          text(font: "IBM Plex Mono", size: 5.5pt, weight: "bold", fill: accent)[#upper(item.label)]
          v(1.2pt)
          if item.kind == "chars" {
            _char-boxes(groups: item.groups, per-group: item.per)
          } else {
            rect(width: 100%, height: item.h, fill: surface-tint.lighten(55%), stroke: 0.45pt + line-subtle, radius: 0.8pt)
          }
          v(2.8pt)
        }
        #v(1fr)
        #line(length: 100%, stroke: 0.4pt + line-subtle)
        #v(2pt)
        #text(font: "IBM Plex Mono", size: 4.9pt, fill: ink-muted)[
          #tr(lang, "HANDWRITTEN ONLY  •  CUT ON DASHED LINE  •  INTO ENVELOPE", "VYPLŇTE RUČNĚ  •  STŘÍHEJTE PODÉL ČÁRY  •  DO OBÁLKY")
        ]
      ]
    ]
  ]
}

// Header Warning Banner
#rect(width: 100%, fill: rgb("#FEF2F2"), stroke: 1.2pt + accent-red, radius: 2pt, inset: (x: 8pt, y: 6pt))[
  #align(center)[
    #text(font: "IBM Plex Mono", size: 9.0pt, weight: "bold", fill: accent-red, tracking: 0.6pt)[
      #tr(
        lang,
        "WRITE BY HAND IN ARCHIVAL PEN — NEVER TYPE OR PRINT REAL PASSWORDS",
        "VYPLŇUJTE RUČNĚ ARCHIVNÍM PEREM — NIKDY NETISKNĚTE SKUTEČNÁ HESLA",
      )
    ]
    #v(1.5pt)
    #text(size: 7.0pt, fill: ink-primary)[
      #tr(
        lang,
        "Use a waterproof pigment pen (e.g. Micron 01/03). Avoid pencil (smears) and cheap gel ink (fades or bleeds).",
        "Použijte voděodolné archivní pero (např. Micron 01/03). Vyhněte se tužce (maže se) a levným gelovkám (blednou).",
      )
    ]
  ]
]

#v(5mm)

// Top Half: 2x Cut-Out Cards (Card A: Vault & Core Keys, Card B: FIDO2 & Recovery Codes)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 7mm,
  _code-card(
    tr(lang, "BREAK-GLASS 1 — VAULT", "BREAK-GLASS 1 — TREZOR"),
    tr(lang, "SIDE 1", "STRANA 1"),
    accent-navy,
    (
      (kind: "line", label: tr(lang, "Password Vault / File Name", "Správce hesel / název databáze"), h: 7.5mm),
      (kind: "chars", label: tr(lang, "Master Passphrase / Key (Part 1)", "Hlavní heslo / klíč (část 1)"), groups: 3, per: 4),
      (kind: "chars", label: tr(lang, "Master Passphrase / Key (Part 2)", "Hlavní heslo / klíč (část 2)"), groups: 3, per: 4),
      (kind: "line", label: tr(lang, "Primary Email Account + 2FA Note", "Hlavní e-mail + poznámka k 2FA"), h: 8.5mm),
      (kind: "line", label: tr(lang, "Device Unlock PIN / Hint", "PIN k počítači / telefonu"), h: 7.5mm),
      (kind: "line", label: tr(lang, "Offline Backup Repo Key Location", "Klíč k šifrované záloze / místo"), h: 10mm),
    ),
  ),
  _code-card(
    tr(lang, "BREAK-GLASS 2 — FIDO2", "BREAK-GLASS 2 — FIDO2"),
    tr(lang, "SIDE 2", "STRANA 2"),
    accent-teal,
    (
      (kind: "line", label: tr(lang, "Security Key Label & Storage Spot", "Štítek HW klíče a místo uložení"), h: 7.5mm),
      (kind: "chars", label: tr(lang, "FIDO2 PIN / Backup Key PIN", "PIN HW klíče / záložního klíče"), groups: 2, per: 4),
      (kind: "chars", label: tr(lang, "Emergency Code #1", "Záložní kód č. 1"), groups: 3, per: 4),
      (kind: "chars", label: tr(lang, "Emergency Code #2", "Záložní kód č. 2"), groups: 3, per: 4),
      (kind: "line", label: tr(lang, "Cloud / Registrar Recovery Note", "Obnova cloudu / registrátora"), h: 8.5mm),
      (kind: "line", label: tr(lang, "Updated Date  •  Verified By", "Datum zápisu  •  Ověřil"), h: 8.5mm),
    ),
  ),
)

#v(4.5mm)

// Character Disambiguation Legend
#rect(width: 100%, fill: surface-tint, stroke: 0.6pt + accent-navy, radius: 2pt, inset: (x: 8pt, y: 5pt))[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 8pt,
    align: (left + horizon, left + horizon),
    box(fill: accent-navy, inset: (x: 5pt, y: 2.5pt), radius: 1pt)[
      #text(font: "IBM Plex Mono", size: 6.2pt, weight: "bold", fill: white)[
        #tr(lang, "CHARACTER LEGEND", "LEGENDA ZNAKŮ")
      ]
    ],
    text(font: "IBM Plex Mono", size: 7.4pt, fill: ink-primary)[
      `Ø` = #tr(lang, "zero (0)", "nula (0)")  #h(9pt)
      `O` = #tr(lang, "capital O", "velké O")  #h(9pt)
      `1` = #tr(lang, "digit one", "číslice 1")  #h(9pt)
      `I` = #tr(lang, "capital I", "velké I")  #h(9pt)
      `ℓ` = #tr(lang, "lowercase L", "malé l")  #h(9pt)
      `Ƶ` = #tr(lang, "capital Z", "velké Z")  #h(9pt)
      `2` = #tr(lang, "digit two", "číslice 2")
    ],
  )
]

#v(5mm)

// Bottom Half: Tamper-Evident Sealing & Flashlight Opacity Test Guide
#rect(width: 100%, fill: white, stroke: 0.8pt + accent-amber, radius: 2pt, inset: 0pt)[
  #rect(width: 100%, fill: accent-amber, inset: (x: 8pt, y: 4.5pt))[
    #text(font: "IBM Plex Mono", size: 8.0pt, weight: "bold", fill: white, tracking: 0.6pt)[
      #tr(
        lang,
        "TAMPER-EVIDENT SEALING & FLASHLIGHT OPACITY TEST GUIDE",
        "NÁVOD NA ZAPEČETĚNÍ OBÁLKY A TEST PROSVÍCENÍ BATERKOU",
      )
    ]
  ]
  #pad(x: 9pt, y: 7pt)[
    #set par(leading: 0.55em, spacing: 0.45em)
    #let steps = (
      (
        "1",
        tr(lang, "Fill Offline & Verify Twice", "Vyplňte offline a 2× ověřte"),
        tr(
          lang,
          "Cut out Cards 1 & 2 along dashed lines. Write clearly using archival ink away from cameras/webcams. Verify every character against your actual vault before sealing.",
          "Vystřihněte karty 1 a 2 podél čárkovaných čar. Pište zřetelně archivním perem mimo dosah kamer. Každý znak před zapečetěním otestujte na reálném trezoru.",
        ),
      ),
      (
        "2",
        tr(lang, "Fold Inward (Text Facing Inside)", "Přehněte textem dovnitř"),
        tr(
          lang,
          "Fold each card in half so written characters face each other. For maximum security, slip the folded cards inside a scrap piece of thick black cardstock or aluminum foil wrapper.",
          "Každou kartičku přeložte napůl písmem dovnitř. Pro nejvyšší odolnost ji navíc vložte do přeloženého černého kartonu nebo kusu alobalu.",
        ),
      ),
      (
        "3",
        tr(lang, "Mandatory Flashlight Test", "Povinný test baterkou"),
        tr(
          lang,
          "Darken the room. Insert the cards into the Break-Glass Envelope (do NOT glue yet). Press your brightest phone LED directly against BOTH front and back faces. If ANY stroke or outline is visible, add a black paper liner and repeat until completely opaque.",
          "Zhasněte v místnosti. Vložte kartičky do obálky Break-Glass (zatím nelepte). Přiložte nejsilnější LED svítilnu telefonu těsně z OBOU stran obálky. Je-li vidět jakýkoli obrys písmen, přidejte černý papír a test opakujte do naprosté neprůhlednosti.",
        ),
      ),
      (
        "4",
        tr(lang, "Glue, Sign Across Seam & Tape", "Zalepte, podepište přes hranu a přelepte"),
        tr(
          lang,
          "Glue the side flaps firmly, then seal the top flap. Write your signature and date directly across the flap seam in fine marker, then cover the signature with clear packing tape or a tamper-evident hologram sticker so lifting tears the paper.",
          "Pevně zalepte boční chlopně i horní chlopeň. Přes spoj chlopně se podepište lihovým fixem s datem a podpis ihned přelepte průhlednou lepicí páskou nebo destrukční pečetí, aby jakékoli odlepení potrhalo papír.",
        ),
      ),
      (
        "5",
        tr(lang, "Store & Check Annually", "Uložte a 1× ročně zkontrolujte"),
        tr(
          lang,
          "Place inside a fire-resistant safe/envelope away from moisture and direct sunlight. Record only the storage location (not codes!) in your Family Guide. Inspect the seal integrity once every 12 months—if disturbed, rotate all credentials immediately.",
          "Uložte do ohnivzdorného trezoru mimo vlhkost a přímé slunce. Do Rodinného průvodce zapište pouze místo uložení (ne kódy!). Jednou za 12 měsíců zkontrolujte neporušenost pečeti — při podezření ihned obměňte všechna hesla.",
        ),
      ),
    )

    #for s in steps {
      grid(
        columns: (16pt, 1fr),
        column-gutter: 5pt,
        align: (center + top, left + top),
        rect(width: 14pt, height: 14pt, fill: accent-navy, radius: 1.5pt, align(center + horizon)[
          #text(font: "IBM Plex Mono", size: 7.5pt, weight: "bold", fill: white)[#s.at(0)]
        ]),
        [
          #text(size: 7.6pt, weight: "bold", fill: ink-primary)[#s.at(1): ]
          #text(size: 7.2pt, fill: ink-primary)[#s.at(2)]
        ],
      )
      v(4.2pt)
    }

    #v(2pt)
    #rect(width: 100%, fill: surface-tint, stroke: 0.5pt + line-subtle, radius: 1.5pt, inset: (x: 6pt, y: 4pt))[
      #align(center)[
        #text(font: "IBM Plex Mono", size: 6.2pt, weight: "bold", fill: accent-navy)[
          #tr(
            lang,
            "SITE: " + cfg.meta.site_alias + "  •  OPSEC REMINDER: NEVER TAKE PHOTOS OF COMPLETED CARDS",
            "SÍŤ: " + cfg.meta.site_alias + "  •  OPSEC: VYPLNĚNÉ KARTIČKY NIKDY NEFOŤTE",
          )
        ]
      ]
    ]
  ]
]

#v(1fr)
#align(center)[
  #text(font: "IBM Plex Mono", size: 5.7pt, fill: ink-muted)[
    #tr(
      lang,
      "octa-qrh  •  Family Bus-Factor Kit  •  Code: MIT  •  Content: CC BY-SA 4.0  •  Zero real secrets included",
      "octa-qrh  •  Rodinný balíček Bus-Factor  •  Kód: MIT  •  Obsah: CC BY-SA 4.0  •  Bez skutečných tajemství",
    )
  ]
]
