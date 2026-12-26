#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-navy, accent-amber, accent-teal,
  set-section, qrh-banner, qrh-subhead, callout, decision-box, checklist,
)

#let render-network(lang, cfg) = {
  set-section(code: "02", title: tr(lang, "Core Network & Switching", "Síť a switching"), index: 2, color: accent-navy)
  qrh-banner(
    "QRH-02",
    tr(lang, "Core Network & Switching", "Základní síť a switche"),
    subtitle: tr(
      lang,
      "Switch: " + cfg.network.core_switch + "  •  Gateway: " + cfg.network.wan_gateway + "  •  RFC 5737 examples",
      "Switch: " + cfg.network.core_switch + "  •  Brána: " + cfg.network.wan_gateway + "  •  RFC 5737 příklady",
    ),
    accent: accent-navy,
  )

  qrh-subhead(tr(lang, "Physical-First Decision Tree (L1 → L3)", "Rozhodovací strom od kabelu výše (L1 → L3)"), color: accent-navy)

  decision-box(
    "2A",
    tr(lang, "Are link/activity LEDs normal on core switch & router?", "Svítí link/activity LED normálně na switchi i routeru?"),
    tr(lang, "YES → TEST L2/L3", "ANO → TEST L2/L3"),
    tr(lang, "Plug laptop by Ethernet into a trusted port; verify DHCP/static IP & gateway ping.", "Připojte notebook kabelem do ověřeného portu; ověřte IP a ping na bránu."),
    tr(lang, "NO → CHECK L1", "NE → KONTROLA L1"),
    tr(lang, "Check power, reseat patch cables & SFP modules, swap with known-good spare cable.", "Ověřte napájení, docvakněte patch kabely a SFP, zkuste ověřený náhradní kabel."),
    accent: accent-navy,
  )

  decision-box(
    "2B",
    tr(lang, "Are ALL port LEDs flashing uniformly in sync (broadcast storm)?", "Blikají VŠECHNY LED na switchi současně (síťová smyčka)?"),
    tr(lang, "YES → BREAK LOOP", "ANO → PŘERUŠIT SMYČKU"),
    tr(lang, "Disconnect uplinks/secondary switches one by one until blinking calms. Identify looped patch.", "Odpojujte uplinky/switche po jednom, dokud blikání neustane. Najděte smyčku."),
    tr(lang, "NO → CONTINUE", "NE → POKRAČOVAT"),
    tr(lang, "Proceed to Step 2C to separate wired switching from Wi-Fi / VLAN rules.", "Přejděte na krok 2C pro oddělení kabelové sítě od Wi-Fi a VLAN pravidel."),
    accent: accent-amber,
  )

  decision-box(
    "2C",
    tr(lang, "Does wired ping to gateway (" + cfg.network.wan_gateway + ") succeed?", "Projde kabelový ping na bránu (" + cfg.network.wan_gateway + ")?"),
    tr(lang, "YES → JUMP TO QRH-03", "ANO → NA QRH-03"),
    tr(lang, "Core LAN is alive! If Wi-Fi fails, check AP/PoE. For internet/domain errors go to QRH-03.", "Základní LAN běží! Pokud nejde Wi-Fi, řešte AP/PoE. Internet/DNS řeší QRH-03."),
    tr(lang, "NO → OOB / VLAN", "NE → OOB / VLAN"),
    tr(lang, "Set laptop static IP on mgmt subnet (see QRH-08 worksheet). Check port VLAN tag & ARP.", "Nastavte statickou IP v mgmt síti (viz tabulka QRH-08). Ověřte VLAN a ARP."),
    accent: accent-navy,
  )

  qrh-subhead(tr(lang, "Quick Diagnostic Commands (Linux / macOS / Windows)", "Rychlé diagnostické příkazy (Linux / macOS / Windows)"), color: accent-navy)
  rect(
    width: 100%,
    fill: rgb("#F8FAFC"),
    stroke: 0.5pt + rgb("#CBD5E1"),
    radius: 1.5pt,
    inset: (x: 6pt, y: 4pt),
  )[
    #set text(font: "IBM Plex Mono", size: 6.3pt)
    `ip addr` / `ifconfig` / `ipconfig` #h(4pt) #text(fill: rgb("#4B5563"))[#tr(lang, "# local IP & gateway", "# místní IP a brána")] \
    #raw("ping -c 4 " + cfg.network.wan_gateway) #text(fill: rgb("#4B5563"))[ (#raw("ping -n 4") Win)] #h(4pt) #text(fill: rgb("#4B5563"))[#tr(lang, "# gateway test", "# test brány")] \
    `ip neigh` / `arp -a` #h(10pt) #text(fill: rgb("#4B5563"))[#tr(lang, "# confirm L2 MAC resolution", "# ověření L2 MAC adresy")] \
    #raw("ping -c 4 " + cfg.network.core_switch) #text(fill: rgb("#4B5563"))[ (#raw("ping -n 4") Win)] #h(4pt) #text(fill: rgb("#4B5563"))[#tr(lang, "# switch test", "# test switche")]
  ]

  qrh-subhead(tr(lang, "Management Lockout Recovery", "Obnova při ztrátě přístupu do správy"), color: accent-navy)
  checklist(accent: accent-navy, (
    [*#tr(lang, "Direct Console First:", "Nejprve sériová konzole:")* #tr(lang, "Use USB-serial console cable (typical 115200 8N1) or local HDMI/keyboard before any reset.", "Před jakýmkoli resetem použijte sériový kabel (obvykle 115200 8N1) nebo lokální klávesnici.")],
    [*#tr(lang, "Avoid Blind Factory Reset:", "Žádný slepý reset:")* #tr(lang, "Only factory-reset a switch/router if you have a verified offline config backup on USB-A/vault.", "Tovární reset dělejte jen tehdy, máte-li ověřenou offline zálohu konfigurace.")],
    [*#tr(lang, "Label Every Port Change:", "Označte každou změnu:")* #tr(lang, "Note temporarily bypassed VLANs or unplugged cables so you restore exact topology afterward.", "Zapište dočasně odpojené kabely i změněné VLAN pro čisté vrácení do normálu.")],
  ))

  callout(kind: "ok", title: tr(lang, "Exit Gate → Ready for QRH-03", "Výstupní brána → přechod na QRH-03"))[
    #tr(
      lang,
      "Stable wired link LEDs, zero packet loss to gateway (" + cfg.network.wan_gateway + ") and switch (" + cfg.network.core_switch + "), Wi-Fi APs powered.",
      "Stabilní link LED, nulová ztráta paketů na bránu (" + cfg.network.wan_gateway + ") a switch (" + cfg.network.core_switch + "), AP pod napětím.",
    )
  ]
}
