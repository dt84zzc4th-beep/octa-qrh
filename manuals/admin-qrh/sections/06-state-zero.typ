#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-navy, accent-teal, accent-amber, surface-tint, line-subtle,
  set-section, qrh-banner, qrh-subhead, callout, checklist,
)

#let render-state-zero(lang, cfg) = {
  set-section(code: "06", title: tr(lang, "Cold-Start / State Zero", "Obnova ze Stavu 0"), index: 6, color: accent-navy)
  qrh-banner(
    "QRH-06",
    tr(lang, "Cold-Start / State Zero Recovery", "Studený start — obnova ze Stavu 0"),
    subtitle: tr(
      lang,
      "Use after total outage, dead boot drive, or bare-metal rebuild from Zero-Secret USB-A.",
      "Použijte po totálním výpadku, smrti boot disku nebo čisté instalaci pomocí USB-A.",
    ),
    accent: accent-navy,
  )

  qrh-subhead(tr(lang, "7-Stage Deterministic Boot Order", "7 fází pořadí startu (nepřeskakujte)"), color: accent-navy)
  table(
    columns: (11%, 26%, 45%, 18%),
    inset: (x: 4pt, y: 3.4pt),
    stroke: 0.45pt + line-subtle,
    fill: (x, y) => if y == 0 { accent-navy } else if calc.even(y) { surface-tint } else { white },
    table.header(
      text(font: "IBM Plex Mono", size: 5.7pt, weight: "bold", fill: white)[#tr(lang, "STAGE", "FÁZE")],
      text(font: "IBM Plex Mono", size: 5.7pt, weight: "bold", fill: white)[#tr(lang, "LAYER", "VRSTVA")],
      text(font: "IBM Plex Mono", size: 5.7pt, weight: "bold", fill: white)[#tr(lang, "WAIT / VERIFY CONDITION", "PODMÍNKA PŘED DALŠÍM KROKEM")],
      text(font: "IBM Plex Mono", size: 5.7pt, weight: "bold", fill: white)[#tr(lang, "EST. WAIT", "ČEKÁNÍ")],
    ),
    [#text(font: "IBM Plex Mono", weight: "bold")[S1]],
    [#text(weight: "bold")[#tr(lang, "Power & UPS", "Napájení a UPS")]],
    [#tr(lang, "Mains stable, UPS line-power green, fans normal", "Stabilní síť, UPS v normálu, bez alarmu")],
    [2–5 min],

    [#text(font: "IBM Plex Mono", weight: "bold")[S2]],
    [#text(weight: "bold")[#tr(lang, "Modem / Router", "Modem / Router")]],
    [#tr(lang, "WAN lease active, gateway " + cfg.network.wan_gateway + " pings", "WAN aktivní, ping na " + cfg.network.wan_gateway + " jde")],
    [2–3 min],

    [#text(font: "IBM Plex Mono", weight: "bold")[S3]],
    [#text(weight: "bold")[#tr(lang, "Core Switch / AP", "Switch / AP")]],
    [#tr(lang, "Switch " + cfg.network.core_switch + " reachable, VLAN trunks UP", "Switch " + cfg.network.core_switch + " dostupný, VLAN běží")],
    [1–2 min],

    [#text(font: "IBM Plex Mono", weight: "bold")[S4]],
    [#text(weight: "bold")[#tr(lang, "DNS & NTP (dedicated)", "DNS a NTP (vyhrazené)")]],
    [#tr(lang, "Router/dedicated DNS resolves & clock accurate within 5s (VM DNS starts in S6)", "Router/vyhrazené DNS překládá, čas sedí do 5 s (DNS ve VM startuje v S6)")],
    [1 min],

    [#text(font: "IBM Plex Mono", weight: "bold")[S5]],
    [#text(weight: "bold")[#tr(lang, "Storage / NAS", "Úložiště / NAS")]],
    [#tr(lang, "Pool " + cfg.storage.pool_name + " online, shares mounted, zero I/O errs", "Pool " + cfg.storage.pool_name + " online, sdílení připojena")],
    [2–4 min],

    [#text(font: "IBM Plex Mono", weight: "bold")[S6]],
    [#text(weight: "bold")[#tr(lang, "Hypervisor & Backup", "Hypervisor a zálohy")]],
    [#tr(lang, "Host " + cfg.network.hypervisor + " & backup " + cfg.network.backup_host + " healthy", "Host " + cfg.network.hypervisor + " a záloha " + cfg.network.backup_host + " OK")],
    [2–3 min],

    [#text(font: "IBM Plex Mono", weight: "bold")[S7]],
    [#text(weight: "bold")[#tr(lang, "Apps & Monitoring", "Aplikace a dohled")]],
    [#tr(lang, "TLS certs valid, external access & alerts active", "Platné TLS, vzdálený přístup a alerty OK")],
    [3–5 min],
  )

  qrh-subhead(tr(lang, "Bare-Metal Rebuild Checklist (Zero-Secret USB-A)", "Obnova na čistém HW (pomocí USB-A)"), color: accent-navy)
  checklist(accent: accent-navy, (
    [*#tr(lang, "Verify USB-A Integrity First:", "Nejprve ověřte integritu USB-A:")* #tr(lang, "Run `sha256sum -c 99_CHECKSUMS/SHA256SUMS.txt` on a trusted laptop before use.", "Před použitím spusťte `sha256sum -c 99_CHECKSUMS/SHA256SUMS.txt` na důvěryhodném PC.")],
    [*#tr(lang, "Unlock Offline Secrets:", "Otevřete offline tajemství:")* #tr(lang, "Gather FIDO2 key (" + cfg.recovery.fido2_key_location + ") + offline vault (" + cfg.recovery.vault_app + ").", "Připravte FIDO2 klíč (" + cfg.recovery.fido2_key_location + ") a offline trezor (" + cfg.recovery.vault_app + ").")],
    [*#tr(lang, "Rebuild Boot Host Offline:", "Nainstalujte čistý OS:")* #tr(lang, "Flash verified OS ISO, apply minimum management IP/VLAN, change default passwords immediately.", "Nahrajte ověřené ISO, nastavte základní mgmt IP/VLAN a ihned změňte výchozí hesla.")],
    [*#tr(lang, "Re-Import Storage Read-Only First:", "Úložiště nejprve read-only:")* #tr(lang, "Never initialize old data disks during OS setup—disconnect data drives while installing OS if unsure.", "Při instalaci OS nikdy neformátujte datové disky — v nejistotě je fyzicky odpojte.")],
    [*#tr(lang, "Restore T1 → T4 (QRH-05):", "Obnovte T1 → T4 (QRH-05):")* #tr(lang, "Pull encrypted configs & data backups in strict tier order, verifying checksums each step.", "Obnovujte konfigurace a data přesně podle úrovní T1 → T4 s kontrolou integrity.")],
  ))

  callout(kind: "ok", title: tr(lang, "Final Cold-Start Verification", "Finální kontrola po studeném startu"))[
    #tr(
      lang,
      "All 7 stages green, UPS battery charging, backup jobs scheduled, and family Wi-Fi / essentials confirmed working.",
      "Všech 7 fází v normálu, UPS dobíjí, zálohování opět běží a domácí Wi-Fi i základní služby fungují.",
    )
  ]
}
