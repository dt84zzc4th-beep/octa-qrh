#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-teal, accent-navy, accent-amber,
  set-section, qrh-banner, qrh-subhead, checklist, ruletable,
)

#let render-home-essentials(lang, cfg) = {
  set-section(code: "02", title: tr(lang, "Home & Wi-Fi Basics", "Domácnost a Wi-Fi"), index: 2, color: accent-teal)
  qrh-banner(
    "FAM-02",
    tr(lang, "Home Essentials & Shutoffs", "Základy domácnosti a uzávěry"),
    subtitle: tr(
      lang,
      "Simple everyday steps when internet, lights, or utilities need attention.",
      "Jednoduché kroky pro internet, chytré osvětlení, topení a hlavní uzávěry.",
    ),
    accent: accent-teal,
  )

  set text(size: 8.6pt)

  qrh-subhead(tr(lang, "If Wi-Fi or Internet Stops Working", "Pokud vypadne Wi-Fi nebo internet"), color: accent-teal)
  checklist(accent: accent-teal, font-size: 8.0pt, (
    [*#tr(lang, "Step 1 — Check mobile data:", "Krok 1 — ověřte mobil:")* #tr(lang, "Turn Wi-Fi off on your phone. If websites load on mobile data, the issue is only at home.", "Vypněte na mobilu Wi-Fi. Pokud internet na datech jede, problém je jen doma.")],
    [*#tr(lang, "Step 2 — Restart ONLY the ISP modem/router:", "Krok 2 — restartujte JEN modem/router:")* #tr(lang, "Switch its power button off (or unplug its power plug), count to 30 seconds, plug back in, and wait 5 minutes.", "Vypněte ho tlačítkem (nebo vytáhněte napájení), počkejte 30 sekund, zapněte a počkejte 5 minut.")],
    [*#tr(lang, "Step 3 — Reconnect:", "Krok 3 — připojte se:")* #tr(lang, "Main Wi-Fi:", "Hlavní Wi-Fi:") #raw(cfg.network.wifi_ssid) • #tr(lang, "Guest:", "Hosté:") #raw(cfg.network.guest_ssid)],
    [*#tr(lang, "Step 4 — Still offline?", "Krok 4 — stále nejde?")* #tr(lang, "Call your internet provider or text our Trusted Helper (" + cfg.meta.helper_name + ").", "Zavolejte poskytovateli internetu nebo napište pomocníkovi (" + cfg.meta.helper_name + ").")],
  ))

  qrh-subhead(tr(lang, "Smart Lights, Heating & Locks (Manual Override)", "Světla, topení a zámky (ruční ovládání)"), color: accent-navy)
  text(size: 8.1pt)[
    #tr(
      lang,
      "Every smart device has a manual fallback: hold physical light switches/dimmers normally, adjust the wall thermostat dial directly, and use the physical metal door key if smart locks lose batteries.",
      "Všechna chytrá zařízení mají ruční zálohu: používejte běžné vypínače na zdi, otočte přímo hlavicí nebo termostatem topení a u chytrého zámku použijte vždy klasický kovový klíč.",
    )
  ]

  qrh-subhead(tr(lang, "Home Emergency Shutoffs Map", "Mapa hlavních uzávěrů v domě"), color: accent-amber)
  ruletable(
    widths: (28%, 47%, 25%),
    row-height: 18pt,
    accent: accent-amber,
    font-size: 7.4pt,
    (
      tr(lang, "Utility", "Energie / médium"),
      tr(lang, "Exact Location", "Přesné místo"),
      tr(lang, "How to Turn Off", "Jak vypnout"),
    ),
    (
      (tr(lang, "Main Electricity", "Hlavní elektřina"), cfg.power.breaker_location, tr(lang, "Flip main switch DOWN", "Hlavní jistič DOLŮ")),
      (tr(lang, "Main Water Valve", "Hlavní uzávěr vody"), cfg.power.water_shutoff, tr(lang, "Turn lever 90° across pipe", "Páku o 90° kolmo")),
      (tr(lang, "Gas Shutoff", "Hlavní uzávěr plynu"), cfg.power.gas_shutoff, tr(lang, "Turn yellow valve 90°", "Žlutý ventil o 90°")),
      (tr(lang, "Heating / Boiler", "Topení / kotel"), "", tr(lang, "Power switch OFF", "Vypínač do polohy 0")),
      (tr(lang, "Server / Lab Power", "Napájení serverů"), "", tr(lang, "Ask Helper first!", "Nejprve pomocník!")),
    ),
  )

  v(3pt)
  text(size: 7.6pt, fill: rgb("#4B5563"), style: "italic")[
    #tr(
      lang,
      "Tip: Take a photo of each real shutoff valve and paste or write clear room notes on the blank rows above.",
      "Tip: Vyfoťte skutečné uzávěry a dopište na prázdné řádky přesné popisky, aby je našel i host nebo soused.",
    )
  ]
}
