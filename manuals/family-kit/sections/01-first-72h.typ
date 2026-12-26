#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-teal, accent-navy, accent-amber, accent-red,
  set-section, qrh-banner, qrh-subhead, callout, checklist,
)

#let render-first-72h(lang, cfg) = {
  set-section(code: "01", title: tr(lang, "First 72 Hours", "Prvních 72 hodin"), index: 1, color: accent-teal)
  qrh-banner(
    "FAM-01",
    tr(lang, "Don't Panic — First 72 Hours", "Bez paniky — prvních 72 hodin"),
    subtitle: tr(
      lang,
      "What keeps working, what NOT to unplug, and where the important things live.",
      "Co funguje samo, co NEODPOJOVAT a kde najdete nejdůležitější věci.",
    ),
    accent: accent-teal,
  )

  set text(size: 8.8pt)
  set par(leading: 0.6em)

  qrh-subhead(tr(lang, "1. Home Essentials Keep Working", "1. Základní věci doma fungují dál"), color: accent-teal)
  text[
    #tr(
      lang,
      "Electricity, heating, water, regular wall switches, and basic internet are designed to keep operating without anyone touching the homelab cabinet. There is no urgent technical deadline today.",
      "Elektřina, topení, voda, běžné vypínače i internet jsou nastavené tak, aby fungovaly i bez zásahu do skříně se servery. Dnes není potřeba nic technického spěchat ani opravovat.",
    )
  ]

  qrh-subhead(tr(lang, "2. Please DO NOT Do These Things", "2. Toto prosím NEDĚLEJTE"), color: accent-red)
  checklist(accent: accent-red, font-size: 8.2pt, (
    [*#tr(lang, "Do not unplug blinking boxes:", "Nevytahujte blikající krabičky:")* #tr(lang, "Sudden power loss can corrupt stored family photos.", "Náhlé vytažení ze zásuvky může poškodit uložené rodinné fotky.")],
    [*#tr(lang, "Do not press tiny 'Reset' pinholes:", "Nemačkejte malá tlačítka 'Reset':")* #tr(lang, "That erases settings and makes recovery much harder.", "Vymažou nastavení a výrazně zkomplikují opravu.")],
    [*#tr(lang, "Do not throw away unmarked USB sticks or keys:", "Nevyhazujte neoznačené flashky ani klíče:")* #tr(lang, "Even a small black security key may unlock important family accounts.", "I malý černý klíč může odemykat důležité rodinné účty.")],
    [*#tr(lang, "Do not share photos of the sealed envelope:", "Neposílejte fotky obsahu obálky:")* #tr(lang, "Never send passwords or code cards over chat apps or email.", "Nikdy neposílejte hesla ani kartičku kódů e-mailem nebo v chatu.")],
  ))

  qrh-subhead(tr(lang, "3. Where Everything Important Lives", "3. Kde jsou uložené důležité věci"), color: accent-navy)
  checklist(accent: accent-teal, font-size: 8.2pt, (
    [*#tr(lang, "Red Break-Glass Envelope:", "Červená obálka Break-Glass:")* #cfg.recovery.break_glass_location],
    [*#tr(lang, "Technical Admin Binder:", "Technický pořadač (pro pomocníka):")* #cfg.recovery.admin_binder_location],
    [*#tr(lang, "USB-A Recovery Drive (no secrets):", "USB-A disk (bez hesel):")* #cfg.recovery.usb_a_location],
    [*#tr(lang, "Offline Backup Hard Drive:", "Offline zálohovací disk:")* #cfg.storage.offline_drive_location],
    [*#tr(lang, "Security Key (FIDO2):", "Bezpečnostní klíč (FIDO2):")* #cfg.recovery.fido2_key_location],
  ))

  callout(kind: "warn", title: tr(lang, "Beware of Urgent Scams", "Pozor na podvodné telefonáty"))[
    #tr(
      lang,
      "Banks, telecom providers, and tech companies will NEVER call asking you to read codes from this envelope or install remote-control software on your phone or laptop.",
      "Banky, operátoři ani servisní firmy NIKDY nebudou chtít diktovat kódy z obálky ani instalovat program pro vzdálený přístup do telefonu nebo počítače.",
    )
  ]
}
