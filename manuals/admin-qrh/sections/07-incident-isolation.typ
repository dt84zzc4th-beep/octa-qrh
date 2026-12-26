#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-red, accent-amber, accent-teal, accent-navy,
  set-section, qrh-banner, qrh-subhead, callout, decision-box, checklist,
)

#let render-incident-isolation(lang, cfg) = {
  set-section(code: "07", title: tr(lang, "Security Incident Isolation", "Izolace bezpečnostního incidentu"), index: 7, color: accent-red)
  qrh-banner(
    "QRH-07",
    tr(lang, "Security Incident & Network Isolation", "Bezpečnostní incident a izolace sítě"),
    subtitle: tr(
      lang,
      "Containment first. Preserve evidence. Never negotiate, never rush secrets into a tainted host.",
      "Nejprve izolujte. Zachovejte důkazy. Nikdy nezadávejte nová hesla na podezřelém stroji.",
    ),
    accent: accent-red,
  )

  callout(kind: "stop", title: tr(lang, "Active Compromise Protocol", "Protokol při aktivním průniku"))[
    #tr(
      lang,
      "Assume any breached host can read every credential typed into it and reach your LAN backups. Switch immediately to a known-clean device (fresh laptop/phone on cellular) for recovery checks and password resets.",
      "Předpokládejte, že napadený stroj vidí každé zadané heslo a může dosáhnout na zálohy v LAN. Pro kontrolu a reset hesel okamžitě přejděte na čisté zařízení (např. mobil přes LTE/5G).",
    )
  ]

  qrh-subhead(tr(lang, "Phase 1 — Immediate Containment Decision", "Fáze 1 — okamžité zastavení šíření"), color: accent-red)

  decision-box(
    "7A",
    tr(lang, "Do you suspect active ransomware, unknown remote access, or C2?", "Máte podezření na ransomware, cizí přístup nebo aktivní útok?"),
    tr(lang, "YES → AIR-GAP NOW", "ANO → OKAMŽITĚ ODPOJIT"),
    tr(lang, "Unplug WAN uplink OR disconnect affected host Ethernet/Wi-Fi. Keep power ON for triage/logs; cut power immediately only if active encryption/wiping is underway.", "Odpojte WAN nebo síťový kabel dotčeného stroje. Ponechte napájení zapnuté pro záznam/logy; vypněte jej okamžitě pouze při probíhajícím šifrování či mazání dat."),
    tr(lang, "NO → KEY/TOKEN LEAK", "NE → ÚNIK KLÍČE / TOKENU"),
    tr(lang, "Proceed to Phase 4 immediately: revoke & rotate leaked keys/tokens from a clean device.", "Přejděte rovnou na fázi 4: okamžitě zrušte a obměňte uniklé klíče z čistého zařízení."),
    accent: accent-red,
  )

  decision-box(
    "7B",
    tr(lang, "Could offline / offsite backups have been mounted writable?", "Mohly být offline / offsite zálohy připojené pro zápis?"),
    tr(lang, "YES → ISOLATE BACKUPS", "ANO → IZOLOVAT ZÁLOHY"),
    tr(lang, "Do NOT plug in offline drives yet! Freeze cloud bucket/immutable snapshots from a clean phone.", "Nepřipojujte offline disky! Z čistého telefonu zamkněte cloud bucket a immutable snapshoty."),
    tr(lang, "NO → VERIFY CLEAN", "NE → OVĚŘIT ČISTOTU"),
    tr(lang, "Keep air-gapped copy disconnected until wipe/rebuild completes; inspect snapshot timestamps.", "Nechte offline kopii odpojenou až do čisté reinstalace; ověřte časové razítko snapshotů."),
    accent: accent-amber,
  )

  qrh-subhead(tr(lang, "Phases 2–4 — Preserve, Rebuild, Rotate", "Fáze 2–4 — důkazy, čistá obnova, rotace"), color: accent-navy)
  checklist(accent: accent-navy, (
    [*#tr(lang, "Preserve Evidence (Read-Only):", "Zachovejte důkazy (read-only):")* #tr(lang, "Photograph screen alerts, record exact UTC time, save firewall/auth logs before wiping.", "Vyfoťte obrazovku, zapište přesný čas, uložte firewall a auth logy před smazáním.")],
    [*#tr(lang, "Wipe & Rebuild (Do Not 'Clean'):", "Smažte a nainstalujte znovu:")* #tr(lang, "Never trust an antivirus scan to fully disinfect a compromised root host—rebuild from clean ISO (QRH-06).", "U napadeného systému s root právy nespoléhejte na antivir — postavte ho znovu z čistého ISO (QRH-06).")],
    [*#tr(lang, "Rotate ALL Exposed Secrets:", "Obměňte VŠECHNA tajemství:")* #tr(lang, "From a clean device: rotate SSH keys, API tokens, router/Wi-Fi passwords, VPN keys, and MFA recovery codes.", "Z čistého zařízení: obměňte SSH klíče, API tokeny, hesla routeru/Wi-Fi, VPN klíče a MFA kódy.")],
    [*#tr(lang, "Verify Accounts & Billing:", "Zkontrolujte účty:")* #tr(lang, "Audit email forwarding rules, domain registrar, DNS records, and cloud billing anomalies.", "Zkontrolujte přeposílání e-mailů, registrátora domény, DNS záznamy a neočekávané náklady.")],
    [*#tr(lang, "Post-Incident Lesson:", "Poučení po incidentu:")* #tr(lang, "Write a 5-line root-cause note and tighten the single gap that enabled entry before re-exposing.", "Sepište 5 řádků o příčině a opravte slabé místo dříve, než službu znovu zpřístupníte.")],
  ))

  callout(kind: "ok", title: tr(lang, "Reconnection Gate", "Brána pro znovupřipojení"))[
    #tr(
      lang,
      "Re-enable WAN only after rebuild completes, all credentials are rotated, immutable backup verified, and firewall default-deny rules confirmed.",
      "WAN znovu zapněte až po čisté reinstalaci, obměně všech hesel/klíčů, ověření neměnné zálohy a kontrole výchozího blokování na firewallu.",
    )
  ]
}
