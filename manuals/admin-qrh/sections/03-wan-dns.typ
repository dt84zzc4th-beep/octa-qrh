#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-navy, accent-amber, accent-teal,
  set-section, qrh-banner, qrh-subhead, callout, decision-box, checklist,
)

#let render-wan-dns(lang, cfg) = {
  set-section(code: "03", title: tr(lang, "WAN, Router & DNS", "WAN, router a DNS"), index: 3, color: accent-navy)
  qrh-banner(
    "QRH-03",
    tr(lang, "WAN, Router & DNS Outage", "Výpadek WAN, routeru a DNS"),
    subtitle: tr(
      lang,
      "Primary DNS: " + cfg.network.dns_primary + "  •  Secondary: " + cfg.network.dns_secondary + "  •  Domain: " + cfg.network.domain,
      "Primární DNS: " + cfg.network.dns_primary + "  •  Sekundární: " + cfg.network.dns_secondary + "  •  Doména: " + cfg.network.domain,
    ),
    accent: accent-navy,
  )

  callout(kind: "info", title: tr(lang, "Fastest Rule in Homelab Troubleshooting", "Nejrychlejší diagnostické pravidlo"))[
    #tr(
      lang,
      "Always test a numeric IP BEFORE a domain name. If numbers work and names fail, the ISP is fine—the fault is strictly local DNS, clock skew (DNSSEC), or firewall port 53.",
      "Vždy nejprve testujte číselnou IP adresu, teprve pak doménu. Pokud čísla jdou a jména ne, linka ISP je v pořádku — závada je v lokálním DNS, rozhozeném čase (DNSSEC) nebo portu 53.",
    )
  ]

  qrh-subhead(tr(lang, "Split-Test Decision Tree", "Rozhodovací strom — IP vs. doména"), color: accent-navy)

  decision-box(
    "3A",
    tr(lang, "Does ping to an external numeric IP succeed from a LAN client?", "Projde ping na externí číselnou IP adresu z LAN?"),
    tr(lang, "YES → DNS ISSUE", "ANO → ZÁVADA DNS"),
    tr(lang, "ISP uplink is UP. Jump straight to Step 3C (local DNS / DNSSEC / clock check).", "Linka ISP žije. Pokračujte přímo na krok 3C (lokální DNS / DNSSEC / čas)."),
    tr(lang, "NO → WAN / ROUTER", "NE → WAN / ROUTER"),
    tr(lang, "Check WAN lease on router. Go to Step 3B to isolate modem/ONT vs. router.", "Ověřte WAN IP/lease na routeru. V kroku 3B oddělte modem/ONT od routeru."),
    accent: accent-navy,
  )

  decision-box(
    "3B",
    tr(lang, "Are ISP modem / ONT optical or cable LEDs normal?", "Svítí LED na modemu / ONT od poskytovatele normálně?"),
    tr(lang, "YES → ROUTER / ISP", "ANO → ROUTER / ISP"),
    tr(lang, "Reboot router once (wait 3 min). Check PPPoE/DHCP WAN status, NAT & ISP outage notice.", "Jednou restartujte router (počkejte 3 min). Ověřte PPPoE/DHCP, NAT a výpadky ISP."),
    tr(lang, "NO → ISP LINE DOWN", "NE → VÝPADEK ISP"),
    tr(lang, "Power-cycle ONT/modem (off 30s). Red LOS/blinking optical LED = physical ISP fault; call ISP.", "Vypněte ONT/modem na 30 s. Červená LOS LED = fyzická porucha trasy; volejte ISP."),
    accent: accent-amber,
  )

  decision-box(
    "3C",
    tr(lang, "Does direct query to primary DNS (" + cfg.network.dns_primary + ") fail?", "Selže přímý dotaz na primární DNS (" + cfg.network.dns_primary + ")?"),
    tr(lang, "YES → BYPASS / FIX", "ANO → OBNOVA / BYPASS"),
    tr(lang, "Check DNS host/container & system clock (NTP). Switch DHCP temporarily to secondary DNS.", "Ověřte DNS službu a systémový čas (NTP). Dočasně přepněte DHCP na záložní DNS."),
    tr(lang, "NO → CLIENT / CACHE", "NE → KLIENT / CACHE"),
    tr(lang, "Flush client DNS cache, check browser DoH override, verify split-DNS / firewall rules.", "Vyčistěte DNS cache klienta, ověřte DoH v prohlížeči a pravidla split-DNS."),
    accent: accent-navy,
  )

  qrh-subhead(tr(lang, "Temporary Family-Safe DNS Bypass Checklist", "Dočasné nouzové přepnutí DNS pro domácnost"), color: accent-navy)
  checklist(accent: accent-navy, (
    [*#tr(lang, "Check System Time:", "Ověřte systémový čas:")* #tr(lang, "A clock off by >5 minutes breaks DNSSEC & TLS certificates simultaneously.", "Čas posunutý o >5 minut rozbije současně DNSSEC i TLS certifikáty.")],
    [*#tr(lang, "Keep Family Online:", "Udržte domácnost online:")* #tr(lang, "If local ad-blocking DNS is down, point router DHCP temporarily to secondary/public resolver.", "Pokud spadlo lokální DNS, přepněte DHCP dočasně na záložní nebo veřejný resolver.")],
    [*#tr(lang, "Document Bypass:", "Zapište dočasnou změnu:")* #tr(lang, "Never leave emergency bypass permanent—revert once local DNS passes 24h stability.", "Nenechávejte obejití trvale — vraťte původní DNS, jakmile je lokální služba 24 h stabilní.")],
    [*#tr(lang, "Verify Both Scopes:", "Ověřte oba režimy:")* #tr(lang, "Test one internal record (*." + cfg.network.domain + ") and one external domain.", "Otestujte jeden interní záznam (*." + cfg.network.domain + ") a jednu externí doménu.")],
  ))

  callout(kind: "ok", title: tr(lang, "Exit Gate → Ready for QRH-04 / Services", "Výstupní brána → QRH-04 / služby"))[
    #tr(
      lang,
      "Both numeric IP reachability AND DNS resolution succeed on LAN and Wi-Fi; router reports healthy WAN lease and accurate NTP time.",
      "Projde ping na IP i překlad domén přes LAN i Wi-Fi; router má platnou WAN IP a přesný čas NTP.",
    )
  ]
}
