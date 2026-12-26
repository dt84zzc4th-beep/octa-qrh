#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-teal, accent-amber, accent-navy, surface-tint, line-subtle,
  set-section, qrh-banner, qrh-subhead, callout, checklist,
)

#let render-backups-321(lang, cfg) = {
  set-section(code: "05", title: tr(lang, "3-2-1-1-0 Backups & Restore", "Zálohy 3-2-1-1-0 a obnova"), index: 5, color: accent-teal)
  qrh-banner(
    "QRH-05",
    tr(lang, "3-2-1-1-0 Backups & Restore Priority", "Zálohy 3-2-1-1-0 a priorita obnovy"),
    subtitle: tr(
      lang,
      "Local: " + cfg.storage.local_backup + "  •  Offline: " + cfg.storage.offline_drive_location,
      "Lokální: " + cfg.storage.local_backup + "  •  Offline: " + cfg.storage.offline_drive_location,
    ),
    accent: accent-teal,
  )

  qrh-subhead(tr(lang, "The 3-2-1-1-0 Rule At a Glance", "Pravidlo 3-2-1-1-0 v kostce"), color: accent-teal)
  grid(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr),
    column-gutter: 3pt,
    ..(
      ("3", tr(lang, "Copies", "Kopie")),
      ("2", tr(lang, "Media", "Média")),
      ("1", tr(lang, "Offsite", "Mimo dům")),
      ("1", tr(lang, "Air-Gap", "Offline")),
      ("0", tr(lang, "Errors", "Chyb")),
    ).map(x => rect(
      width: 100%,
      fill: surface-tint,
      stroke: 0.5pt + accent-teal.lighten(40%),
      radius: 1.5pt,
      inset: (x: 2pt, y: 4pt),
      align(center)[
        #text(font: "IBM Plex Mono", size: 11pt, weight: "bold", fill: accent-teal)[#x.at(0)]
        \ #text(size: 5.9pt, fill: rgb("#374151"), weight: "medium")[#x.at(1)]
      ],
    )),
  )

  v(2.5pt)
  qrh-subhead(tr(lang, "Restore Priority Tiers (Restore Top-Down)", "Priority obnovy (postupujte shora dolů)"), color: accent-navy)
  table(
    columns: (14%, 32%, 34%, 20%),
    inset: (x: 4pt, y: 3.8pt),
    stroke: 0.45pt + line-subtle,
    fill: (x, y) => if y == 0 { accent-navy } else if calc.even(y) { surface-tint } else { white },
    table.header(
      text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: white)[#tr(lang, "TIER", "ÚROVEŇ")],
      text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: white)[#tr(lang, "CATEGORY", "KATEGORIE")],
      text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: white)[#tr(lang, "EXAMPLES", "PŘÍKLADY")],
      text(font: "IBM Plex Mono", size: 5.8pt, weight: "bold", fill: white)[#tr(lang, "TARGET RTO", "CÍL RTO")],
    ),
    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-teal)[T1]],
    [#text(weight: "bold")[#tr(lang, "Identity & Access", "Identita a přístupy")]],
    [#tr(lang, "Password vault, SSH/age keys, DNS/DHCP configs", "Trezor hesel, klíče, DNS/DHCP konfigurace")],
    [#tr(lang, "< 1 hour", "< 1 hod.")],

    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-teal)[T2]],
    [#text(weight: "bold")[#tr(lang, "Irreplaceable Data", "Nenahraditelná data")]],
    [#tr(lang, "Family photos, legal/tax PDFs, core DBs", "Rodinné fotky, smlouvy, účetní PDF, hlavní DB")],
    [#tr(lang, "< 4 hours", "< 4 hod.")],

    [#text(font: "IBM Plex Mono", weight: "bold", fill: accent-navy)[T3]],
    [#text(weight: "bold")[#tr(lang, "Core Services", "Klíčové služby")]],
    [#tr(lang, "Reverse proxy, backup host, smart home core", "Reverse proxy, zálohování, jádro domácnosti")],
    [#tr(lang, "< 24 hours", "< 24 hod.")],

    [#text(font: "IBM Plex Mono", weight: "bold", fill: rgb("#4B5563"))[T4]],
    [#text(weight: "bold")[#tr(lang, "Recreable / Media", "Znovu stažitelné")]],
    [#tr(lang, "Test VMs, caches, media libraries, lab sandboxes", "Testovací VM, cache, média, experimenty")],
    [#tr(lang, "Best effort", "Dle času")],
  )

  qrh-subhead(tr(lang, "Pre-Overwrite Restore Checklist", "Kontrolní seznam před přepsáním dat"), color: accent-teal)
  checklist(accent: accent-teal, (
    [*#tr(lang, "Choose Clean Snapshot:", "Vyberte čistý snapshot:")* #tr(lang, "Confirm snapshot timestamp predates accidental deletion, corruption, or security incident.", "Ověřte, že čas snapshotu je před smazáním, poškozením či bezpečnostním incidentem.")],
    [*#tr(lang, "Never Restore Over Only Copy:", "Nepřepisujte jedinou kopii:")* #tr(lang, "Restore into a temporary folder/dataset first when space permits.", "Je-li dost místa, obnovujte nejprve do dočasné složky nebo datasetu.")],
    [*#tr(lang, "Verify Decryption Key Offline:", "Ověřte dešifrovací klíč:")* #tr(lang, "Retrieve backup repository password/age key from Break-Glass or encrypted vault.", "Vyzvedněte heslo repozitáře z trezoru nebo obálky Break-Glass.")],
    [*#tr(lang, "Test File Integrity:", "Ověřte integritu souborů:")* #tr(lang, "Spot-check SHA-256 checksums, open 3 random photos/PDFs, verify DB consistency.", "Namátkově ověřte SHA-256, otevřete 3 náhodné fotky/PDF a zkontrolujte DB.")],
    [*#tr(lang, "Update Offsite Copy:", "Obnovte offsite kopii:")* #tr(lang, "Once production is verified clean, re-enable scheduled backup & prune policies.", "Po ověření čistého provozu znovu aktivujte pravidelné zálohování.")],
  ))

  callout(kind: "warn", title: tr(lang, "Untested Backups Are Wishes", "Neověřená záloha je jen přání"))[
    #tr(
      lang,
      "Perform a quick restore drill once every quarter (log it in QRH-08): restore one random file and one database dump from offsite storage to a scratch directory.",
      "Jednou za čtvrtletí proveďte krátký test obnovy (zapište do QRH-08): obnovte jeden náhodný soubor a jednu databázi z offsite úložiště do testovací složky.",
    )
  ]
}
