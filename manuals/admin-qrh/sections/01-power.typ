#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-red, accent-amber, accent-teal, accent-navy,
  set-section, qrh-banner, qrh-subhead, callout, decision-box, checklist,
)

#let render-power(lang, cfg) = {
  set-section(code: "01", title: tr(lang, "Power & UPS Triage", "Napájení a UPS"), index: 1, color: accent-red)
  qrh-banner(
    "QRH-01",
    tr(lang, "Power & UPS Failure", "Výpadek napájení a UPS"),
    subtitle: tr(
      lang,
      "Breaker location: " + cfg.power.breaker_location + "  •  UPS: " + cfg.power.ups_model,
      "Rozvaděč: " + cfg.power.breaker_location + "  •  UPS: " + cfg.power.ups_model,
    ),
    accent: accent-red,
  )

  callout(kind: "stop", title: tr(lang, "Physical Life-Safety First", "Bezpečnost osob na prvním místě"))[
    #tr(
      lang,
      "If you smell burning insulation, see sparks, hear arcing, or detect standing water near cables: DO NOT touch the rack. Cut the main room breaker only if dry and safe, then exit and call emergency services.",
      "Pokud cítíte zápach spálené izolace, vidíte jiskření, slyšíte praskání nebo je u kabelů voda: NEDOTÝKEJTE se racku. Shoďte hlavní jistič jen v suchu a bezpečí, poté opusťte prostor a volejte hasiče.",
    )
  ]

  qrh-subhead(tr(lang, "Decision Tree", "Rozhodovací strom"), color: accent-red)

  decision-box(
    "1A",
    tr(lang, "Is building mains power working elsewhere (lights / outlets)?", "Funguje v domě elektřina jinde (světla / zásuvky)?"),
    tr(lang, "YES → LOCAL CIRCUIT", "ANO → LOKÁLNÍ OKRUH"),
    tr(lang, "Check lab breaker & RCD/GFCI. Unplug suspect PSU before resetting once.", "Zkontrolujte jistič a chránič. Před jedním nahozením odpojte podezřelý zdroj."),
    tr(lang, "NO → GRID OUTAGE", "NE → VÝPADEK SÍTĚ"),
    tr(lang, "Verify utility outage map. Proceed immediately to Step 1B (runtime budget).", "Ověřte mapu výpadků distributora. Přejděte ihned na krok 1B (záloha UPS)."),
    accent: accent-red,
  )

  decision-box(
    "1B",
    tr(lang, "Is the UPS on battery with runtime > 10 minutes?", "Běží UPS na baterii a zbývá > 10 minut výdrže?"),
    tr(lang, "YES → SHED LOAD", "ANO → ODLEHČIT ZÁTĚŽ"),
    tr(lang, "Shut down non-critical compute first. Keep router, switch & NAS alive for clean shutdown.", "Nejprve vypněte nekritické stroje. Router, switch a NAS držte pro čisté vypnutí."),
    tr(lang, "NO → SHUTDOWN NOW", "NE → VYPNOUT IHNED"),
    tr(lang, "Trigger graceful shutdown immediately (target floor: " + cfg.power.shutdown_pct + "). Do not wait for 0%.", "Spusťte okamžitě čisté vypnutí (limit: " + cfg.power.shutdown_pct + "). Nečekejte na 0 %."),
    accent: accent-amber,
  )

  decision-box(
    "1C",
    tr(lang, "Did the breaker trip a second time right after reset?", "Vypadl jistič znovu ihned po nahození?"),
    tr(lang, "YES → FAULT ISOLATION", "ANO → IZOLACE ZÁVADY"),
    tr(lang, "STOP resetting. Unplug all PDUs, reset breaker, reconnect one device at a time.", "STOP nahazování. Odpojte vše z lišt, nahoďte jistič a zapojujte zařízení po jednom."),
    tr(lang, "NO → MONITOR", "NE → SLEDOVAT"),
    tr(lang, "Proceed to Restoration Checklist below. Watch thermals & PSU fans for 15 min.", "Přejděte na kontrolní seznam obnovy. Sledujte teploty a ventilátory 15 min."),
    accent: accent-navy,
  )

  qrh-subhead(tr(lang, "Safe Restoration Checklist", "Kontrolní seznam bezpečného obnovení"), color: accent-navy)
  checklist(accent: accent-navy, (
    [*#tr(lang, "Soak Wait (2–5 min):", "Čekací pauza (2–5 min):")* #tr(lang, "Let utility voltage stabilize after a blackout before powering servers.", "Po obnovení sítě počkejte 2–5 min na ustálení napětí před startem serverů.")],
    [*#tr(lang, "Check UPS Status:", "Kontrola UPS:")* #tr(lang, "Confirm line power indicator ON, zero overload warning, battery charging.", "Ověřte režim ze sítě, žádné přetížení a zahájené nabíjení baterie.")],
    [*#tr(lang, "Inspect Disks & Cooling:", "Kontrola disků a chlazení:")* #tr(lang, "Verify room vents are clear and no condensation is present on cold chassis.", "Zkontrolujte průchodnost ventilace a že na chladném šasi nekondenzuje vlhkost.")],
    [*#tr(lang, "Ordered Power-On:", "Pořadí zapnutí:")* #tr(lang, "Bring up Power → Modem/Router → Switch → Dedicated DNS/NTP → Storage → Hypervisors (see QRH-06).", "Zapínejte v pořadí Napájení → Modem/Router → Switch → Vyhrazené DNS/NTP → Úložiště → Hypervisory (QRH-06).")],
    [*#tr(lang, "Log Event:", "Zápis do deníku:")* #tr(lang, "Record outage duration, lowest battery %, and any host that failed auto-boot.", "Zapište délku výpadku, nejnižší % baterie a případné stroje, které nenaběhly.")],
  ))

  callout(kind: "ok", title: tr(lang, "Exit Gate → Ready for QRH-02", "Výstupní brána → přechod na QRH-02"))[
    #tr(
      lang,
      "Stable mains power confirmed, UPS battery charging, no alarms or heat smells, core rack LEDs solid green.",
      "Napájení ze sítě je stabilní, UPS dobíjí, žádné alarmy ani zápach, základní LED na racku svítí.",
    )
  ]

  v(2pt)
  text(size: 6.6pt, fill: accent-amber, weight: "bold")[
    #tr(lang, "TYPICAL RUNTIME: ", "TYPICKÁ VÝDRŽ: ")
  ]
  text(font: "IBM Plex Mono", size: 6.5pt)[#cfg.power.ups_runtime_min]
  h(8pt)
  text(size: 6.6pt, fill: accent-amber, weight: "bold")[
    #tr(lang, "AUTO-SHUTDOWN AT: ", "AUTO-VYPNUTÍ PŘI: ")
  ]
  text(font: "IBM Plex Mono", size: 6.5pt)[#cfg.power.shutdown_pct]
}
