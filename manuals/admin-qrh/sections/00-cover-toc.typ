#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-navy, accent-amber, accent-red, accent-teal,
  ink-primary, ink-muted, surface-tint, line-subtle,
  set-section, qrh-banner, callout, kv-grid,
)

#let _octa-emblem(accent) = {
  align(center)[
    #box(width: 44mm, height: 44mm)[
      #place(top + left, polygon(
        fill: accent,
        stroke: none,
        (13mm, 0mm), (31mm, 0mm),
        (44mm, 13mm), (44mm, 31mm),
        (31mm, 44mm), (13mm, 44mm),
        (0mm, 31mm), (0mm, 13mm),
      ))
      #place(top + left, polygon(
        fill: none,
        stroke: (paint: white.darken(10%), thickness: 1.1pt),
        (14.5mm, 3mm), (29.5mm, 3mm),
        (41mm, 14.5mm), (41mm, 29.5mm),
        (29.5mm, 41mm), (14.5mm, 41mm),
        (3mm, 29.5mm), (3mm, 14.5mm),
      ))
      #place(center + horizon)[
        #align(center)[
          #text(font: "IBM Plex Mono", size: 6.5pt, weight: "bold", fill: white.darken(15%), tracking: 1.6pt)[OCTA]
          #v(-2pt)
          #text(font: "IBM Plex Mono", size: 17pt, weight: "bold", fill: white, tracking: 1.2pt)[QRH]
          #v(-1pt)
          #line(length: 19mm, stroke: 0.9pt + accent-amber.lighten(35%))
          #v(1.5pt)
          #text(font: "IBM Plex Mono", size: 5.5pt, weight: "bold", fill: accent-amber.lighten(55%), tracking: 0.8pt)[FIELD MANUAL]
        ]
      ]
    ]
  ]
}

#let render-cover-toc(lang, cfg) = {
  // Cover Page (Page 1 — no tab)
  set-section(code: "TOC", title: tr(lang, "Emergency Triage Index", "Rozcestník krizových postupů"), index: 0, color: accent-navy)

  v(7mm)
  align(center)[
    #text(font: "IBM Plex Mono", size: 6.6pt, weight: "bold", fill: accent-navy, tracking: 1.4pt)[
      #tr(lang, "OCTAGONAL SCI-FI / AVIATION-INSPIRED EDITION", "OKTAGONÁLNÍ LETECKÁ / SCI-FI EDICE")
    ]
  ]
  v(4mm)
  _octa-emblem(accent-navy)
  v(5mm)

  align(center)[
    #text(size: 16pt, weight: "bold", fill: ink-primary, tracking: 0.4pt)[
      #tr(lang, "HOMELAB QUICK", "RYCHLÁ PŘÍRUČKA")
      \ #tr(lang, "REFERENCE HANDBOOK", "PRO KRIZOVÉ STAVY")
    ]
    #v(2.5pt)
    #text(size: 8.4pt, fill: ink-muted)[
      #tr(
        lang,
        "Hardware & Software-Agnostic Crisis Recovery Field Manual",
        "Univerzální polní manuál obnovy — nezávislý na HW i SW",
      )
    ]
  ]

  v(5mm)
  align(center)[
    #rect(
      fill: rgb("#FFFBEB"),
      stroke: 1.1pt + accent-amber,
      radius: 2pt,
      inset: (x: 10pt, y: 5pt),
    )[
      #text(font: "IBM Plex Mono", size: 7.1pt, weight: "bold", fill: accent-amber, tracking: 0.5pt)[
        #tr(
          lang,
          "ZERO SECRETS PRINTED IN THIS BINDER",
          "V TOMTO POŘADAČI NEJSOU ŽÁDNÁ TAJEMSTVÍ",
        )
      ]
    ]
  ]

  v(6mm)
  kv-grid(
    accent: accent-navy,
    (
      (tr(lang, "SITE ALIAS", "OZNAČENÍ SÍTĚ"), cfg.meta.site_alias),
      (tr(lang, "EDITION / REV", "EDICE / REVIZE"), cfg.meta.edition_rev),
      (tr(lang, "LAST VERIFIED", "NAPOSLEDY OVĚŘENO"), cfg.meta.updated_date),
      (tr(lang, "PRIMARY ADMIN", "HLAVNÍ SPRÁVCE"), cfg.meta.admin_name + " (" + cfg.meta.admin_contact + ")"),
      (tr(lang, "BINDER LOCATION", "UMÍSTĚNÍ POŘADAČE"), cfg.recovery.admin_binder_location),
      (tr(lang, "USB-A COMPANION", "DOPLŇKOVÉ USB-A"), cfg.recovery.usb_a_location),
      (tr(lang, "BREAK-GLASS KIT", "OBÁLKA BREAK-GLASS"), cfg.recovery.break_glass_location),
    ),
  )

  v(1fr)
  align(center)[
    #line(length: 72%, stroke: 0.5pt + line-subtle)
    #v(2.5pt)
    #text(font: "IBM Plex Mono", size: 5.9pt, fill: ink-muted)[
      #tr(
        lang,
        "FORMAT: OCTAGONAL A5 (20mm 45° CHAMFER)  •  CODE: MIT  •  PROSE: CC BY-SA 4.0",
        "FORMÁT: OKTAGONÁLNÍ A5 (20mm ZKOSENÍ 45°)  •  KÓD: MIT  •  TEXT: CC BY-SA 4.0",
      )
    ]
    #v(1.5pt)
    #text(size: 6.2pt, fill: ink-muted)[
      #tr(
        lang,
        "Store real passwords, private keys & recovery codes offline in your encrypted vault or sealed envelope.",
        "Skutečná hesla, privátní klíče a záložní kódy uchovávejte výhradně offline v trezoru nebo zapečetěné obálce.",
      )
    ]
  ]

  // Page 2: Emergency Triage Router
  pagebreak()
  set-section(code: "TOC", title: tr(lang, "Emergency Triage Index", "Rozcestník krizových postupů"), index: 0, color: accent-navy)
  qrh-banner(
    "QRH-00",
    tr(lang, "Emergency Triage Router", "Krizový rozcestník — kam skočit"),
    subtitle: tr(
      lang,
      "Start at the lowest broken layer. Do not debug applications while power or DNS is down.",
      "Začněte vždy od nejnižší nefunkční vrstvy. Neladte aplikace, pokud nejde napájení nebo DNS.",
    ),
    accent: accent-navy,
  )

  table(
    columns: (28%, 50%, 22%),
    inset: (x: 4.5pt, y: 5pt),
    stroke: 0.45pt + line-subtle,
    fill: (x, y) => if y == 0 { accent-navy } else if calc.even(y) { surface-tint } else { white },
    table.header(
      text(font: "IBM Plex Mono", size: 6.0pt, weight: "bold", fill: white)[#tr(lang, "SYMPTOM LAYER", "PŘÍZNAK / VRSTVA")],
      text(font: "IBM Plex Mono", size: 6.0pt, weight: "bold", fill: white)[#tr(lang, "OBSERVED FAILURE", "CO VIDÍTE")],
      text(font: "IBM Plex Mono", size: 6.0pt, weight: "bold", fill: white)[#tr(lang, "JUMP TO", "OTEVŘÍT")],
    ),
    [#text(weight: "bold")[#tr(lang, "Power / UPS", "Napájení / UPS")]],
    [#tr(lang, "Dark rack, beeping UPS, tripped breaker, water/heat alert", "Tichý rack, pípající UPS, shozený jistič, voda nebo kouř")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-red)[QRH-01]],

    [#text(weight: "bold")[#tr(lang, "Core LAN / Switch", "LAN / Switch")]],
    [#tr(lang, "No link LEDs, dead Wi-Fi APs, broadcast storm, unreachable mgmt", "Nesvítí link LED, mrtvé AP, bouře paketů, nedostupná správa")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-navy)[QRH-02]],

    [#text(weight: "bold")[#tr(lang, "WAN / Router / DNS", "WAN / Router / DNS")]],
    [#tr(lang, "LAN works, numeric IP pings, domain names fail or no internet", "LAN běží, ping na IP jde, ale nefungují domény nebo internet")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-navy)[QRH-03]],

    [#text(weight: "bold")[#tr(lang, "Storage / Array", "Úložiště / Pole")]],
    [#tr(lang, "Degraded RAID/ZFS, I/O errors, read-only mount, disk >95% full", "Degradované RAID/ZFS, I/O chyby, read-only mount, plný disk")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-amber)[QRH-04]],

    [#text(weight: "bold")[#tr(lang, "Backups / Restore", "Zálohy / Obnova")]],
    [#tr(lang, "Corrupted dataset, accidental delete, failed backup verification", "Poškozená data, omylem smazáno, selhala kontrola zálohy")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-teal)[QRH-05]],

    [#text(weight: "bold")[#tr(lang, "Total Loss / State 0", "Totální pád / Stav 0")]],
    [#tr(lang, "All hosts down after outage, dead boot drive, bare-metal rebuild", "Vše vypnuto po výpadku, mrtvý boot disk, obnova na čistém HW")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-navy)[QRH-06]],

    [#text(weight: "bold")[#tr(lang, "Security Incident", "Bezpeč. incident")]],
    [#tr(lang, "Unknown logins, encrypted files, rogue traffic, leaked key/token", "Cizí přihlášení, šifrované soubory, podezřelý provoz, únik klíče")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-red)[QRH-07]],

    [#text(weight: "bold")[#tr(lang, "Blank Reference", "Zapisovací listy")]],
    [#tr(lang, "Outlet map, RFC 5737 IP plan, boot timers, quarterly drill log", "Mapa zásuvek, tabulka IP/VLAN, pořadí startu, log cvičení")],
    [#text(font: "IBM Plex Mono", weight: "bold", fill: ink-muted)[QRH-08]],
  )

  v(4pt)
  callout(kind: "warn", title: tr(lang, "How to Read This Handbook Under Stress", "Jak číst tuto příručku ve stresu"))[
    #tr(
      lang,
      "Follow boxes top-to-bottom. Complete every [STOP] gate before running commands. Never format, force-import, or factory-reset storage while panicked—take 60 seconds, write down exact symptoms, and preserve state first.",
      "Postupujte po rámečcích shora dolů. Před každým příkazem splňte bránu [STOP]. V panice nikdy neformátujte, neprovádějte force-import ani tovární reset úložiště — zastavte se na 60 sekund, zapište přesný příznak a zachovejte stav.",
    )
  ]

  grid(
    columns: (1fr, 1fr),
    column-gutter: 5pt,
    [
      #callout(kind: "stop", title: tr(lang, "Red = Hard Stop", "Červená = Stop"))[
        #tr(lang, "Life-safety, irreversible data loss, or active compromise gate.", "Ohrožení zdraví, nevratná ztráta dat nebo aktivní útok.")
      ]
    ],
    [
      #callout(kind: "ok", title: tr(lang, "Teal = Verify", "Tyrkysová = Ověřit"))[
        #tr(lang, "Confirmation test before moving up to the next recovery layer.", "Ověřovací test před přechodem na vyšší vrstvu.")
      ]
    ],
  )

  v(3pt)
  rect(
    width: 100%,
    fill: surface-tint,
    stroke: 0.5pt + line-subtle,
    radius: 1.5pt,
    inset: (x: 6pt, y: 4.5pt),
  )[
    #text(font: "IBM Plex Mono", size: 6.2pt, weight: "bold", fill: accent-navy)[
      #tr(lang, "COMPANION KIT CHECKLIST", "PŘÍSLUŠENSTVÍ K POŘADAČI")
    ]
    #v(2.5pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 6pt,
      row-gutter: 2.5pt,
      text(size: 6.7pt, fill: ink-primary)[#tr(lang, "1. Family 'Bus Factor = 1' Kit", "1. Rodinný průvodce Bus Factor = 1")],
      text(size: 6.7pt, fill: ink-primary)[#tr(lang, "2. Break-Glass Envelope (flashlight-tested)", "2. Obálka Break-Glass (test baterkou)")],
      text(size: 6.7pt, fill: ink-primary)[#tr(lang, "3. Zero-Secret USB-A (SHA256SUMS)", "3. USB-A bez tajemství (SHA256SUMS)")],
      text(size: 6.7pt, fill: ink-primary)[#tr(lang, "4. Hardware FIDO2 key (stored apart)", "4. HW klíč FIDO2 (uložen odděleně)")],
    )
  ]
}
