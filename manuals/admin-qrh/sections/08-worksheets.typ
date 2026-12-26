#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-navy, accent-teal, ink-muted,
  set-section, qrh-banner, qrh-subhead, ruletable,
)

#let render-worksheets(lang, cfg) = {
  set-section(code: "08", title: tr(lang, "Field Reference Worksheets", "Zapisovací referenční listy"), index: 8, color: ink-muted)
  qrh-banner(
    "QRH-08",
    tr(lang, "Blank Field Worksheets (Page 1/2)", "Zapisovací listy — mapa a IP (1/2)"),
    subtitle: tr(
      lang,
      "Fill in offline by pencil/archival pen. Example rows use RFC 5737 test ranges only — NO passwords.",
      "Vyplňte ručně tužkou či archivním perem. Ukázkové řádky používají jen RFC 5737 — ŽÁDNÁ hesla.",
    ),
    accent: accent-navy,
  )

  qrh-subhead(tr(lang, "A. Power, Breaker & UPS Outlet Map", "A. Mapa jističů, zásuvek a UPS"), color: accent-navy)
  ruletable(
    widths: (18%, 27%, 20%, 17%, 18%),
    row-height: 14pt,
    (
      tr(lang, "Outlet #", "Zásuvka"),
      tr(lang, "Connected Device", "Zařízení"),
      tr(lang, "Breaker / Circuit", "Jistič / okruh"),
      tr(lang, "UPS Bank", "Banka UPS"),
      tr(lang, "Priority", "Priorita"),
    ),
    (
      ("UPS-1", tr(lang, "Example: Router / ONT", "Příklad: Router / ONT"), "B16 — Lab", tr(lang, "Battery", "Baterie"), "P1 (Last off)"),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
    ),
  )

  v(4pt)
  qrh-subhead(tr(lang, "B. Core IP / VLAN / Host Inventory", "B. Inventář základních IP / VLAN"), color: accent-navy)
  ruletable(
    widths: (22%, 23%, 15%, 19%, 21%),
    row-height: 14pt,
    (
      tr(lang, "Role / Host", "Role / host"),
      tr(lang, "IPv4 (RFC 5737 ex.)", "IPv4 (příklad)"),
      "VLAN",
      tr(lang, "Mgmt Port", "Port správy"),
      tr(lang, "Physical Label", "Fyzický štítek"),
    ),
    (
      (tr(lang, "Gateway (ex.)", "Brána (příklad)"), cfg.network.wan_gateway, "1 (Mgmt)", "ETH-0", "NET-01"),
      (tr(lang, "Switch (ex.)", "Switch (příklad)"), cfg.network.core_switch, "1 (Mgmt)", "SFP-1", "SW-01"),
      (tr(lang, "Hypervisor (ex.)", "Hypervisor (přík.)"), cfg.network.hypervisor, "10", "ETH-1", "SRV-01"),
      (tr(lang, "NAS (ex.)", "NAS (příklad)"), cfg.network.nas, "20", "ETH-2", "NAS-01"),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
    ),
  )

  pagebreak()
  set-section(code: "08", title: tr(lang, "Field Reference Worksheets", "Zapisovací referenční listy"), index: 8, color: ink-muted)
  qrh-banner(
    "QRH-08",
    tr(lang, "Boot Timers & Restore Drills (2/2)", "Časy startu a log cvičení (2/2)"),
    subtitle: tr(
      lang,
      "Record real measured wait times and quarterly backup verification outcomes.",
      "Zapisujte skutečně naměřené časy bootu a výsledky čtvrtletních testů obnovy.",
    ),
    accent: accent-teal,
  )

  qrh-subhead(tr(lang, "C. Boot Sequence & Measured Wait Timers", "C. Pořadí startu a naměřené časy"), color: accent-teal)
  ruletable(
    widths: (12%, 28%, 20%, 40%),
    row-height: 15pt,
    accent: accent-teal,
    (
      tr(lang, "Order", "Pořadí"),
      tr(lang, "Host / Service", "Stroj / služba"),
      tr(lang, "Wait Time", "Čekání"),
      tr(lang, "OK Indicator / Check", "Jak poznat OK stav"),
    ),
    (
      ("01", tr(lang, "Example: Core Router", "Příklad: Hlavní router"), "2 min", tr(lang, "WAN LED solid + ping OK", "WAN LED svítí + ping OK")),
      ("02", "", "", ""),
      ("03", "", "", ""),
      ("04", "", "", ""),
      ("05", "", "", ""),
      ("06", "", "", ""),
    ),
  )

  v(5pt)
  qrh-subhead(tr(lang, "D. Quarterly Restore Drill Log", "D. Deník čtvrtletních testů obnovy"), color: accent-navy)
  ruletable(
    widths: (18%, 24%, 18%, 16%, 24%),
    row-height: 15pt,
    (
      tr(lang, "Date", "Datum"),
      tr(lang, "Source (Offsite/USB)", "Zdroj zálohy"),
      tr(lang, "Item Tested", "Testováno"),
      tr(lang, "Result", "Výsledek"),
      tr(lang, "Initials / Note", "Iniciály / pozn."),
    ),
    (
      ("YYYY-MM-DD", tr(lang, "Ex.: Offsite bucket", "Př.: Offsite"), "1 PDF + DB", "PASS / FAIL", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
      ("", "", "", "", ""),
    ),
  )
}
