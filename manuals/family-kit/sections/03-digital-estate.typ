#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-teal, accent-navy, accent-amber,
  set-section, qrh-banner, qrh-subhead, callout, checklist, ruletable,
)

#let render-digital-estate(lang, cfg) = {
  set-section(code: "03", title: tr(lang, "Accounts & Digital Files", "Účty a rodinná data"), index: 3, color: accent-navy)
  qrh-banner(
    "FAM-03",
    tr(lang, "Opening the Vault & Finding Files", "Otevření trezoru a důležitých dokumentů"),
    subtitle: tr(
      lang,
      "Step-by-step instructions to safely access accounts, photos, and legal paperwork.",
      "Krok za krokem k bezpečnému přístupu k účtům, fotkám a smlouvám.",
    ),
    accent: accent-navy,
  )

  set text(size: 8.4pt)

  qrh-subhead(tr(lang, "When to Open the Break-Glass Envelope", "Kdy otevřít obálku Break-Glass"), color: accent-navy)
  checklist(accent: accent-navy, font-size: 8.0pt, (
    [*#tr(lang, "Only for a real emergency:", "Jen ve skutečné nouzi:")* #tr(lang, "If " + cfg.meta.admin_name + " is unreachable for a long period and you need access to banking, insurance, or family files.", "Pokud je " + cfg.meta.admin_name + " dlouhodobě nedostupný a potřebujete přístup k bance, pojištění nebo fotkám.")],
    [*#tr(lang, "Open with a witness if possible:", "Otevírejte ideálně ve dvou:")* #tr(lang, "Have a trusted family member or " + cfg.meta.helper_name + " next to you to avoid typos and lockouts.", "Ideálně spolu s rodinou nebo pomocníkem (" + cfg.meta.helper_name + "), ať předejdete překlepům.")],
    [*#tr(lang, "Read the handwritten code card carefully:", "Čtěte kartičku pečlivě:")* #tr(lang, "Check the character legend: slashed zero (0) vs. letter O, number 1 vs. capital I.", "Využijte legendu znaků: přeškrtnutá nula (0) vs. písmeno O, jednička 1 vs. velké I.")],
    [*#tr(lang, "Open the password vault (" + cfg.recovery.vault_app + "):", "Otevřete trezor hesel (" + cfg.recovery.vault_app + "):")* #tr(lang, "Inside you will find every login for email, banking, utilities, cloud backups, and home services.", "Uvnitř najdete všechny přístupy k e-mailům, bankám, energiím, cloudu i domácnosti.")],
  ))

  callout(kind: "warn", title: tr(lang, "Avoid Account Lockouts", "Jak se vyhnout zablokování účtů"))[
    #tr(
      lang,
      "If a password fails twice, STOP trying. Double-check Caps Lock, keyboard layout (EN vs. CZ!), and character legend before trying a third time.",
      "Pokud heslo dvakrát neprojde, ZASTAVTE se. Před třetím pokusem zkontrolujte Caps Lock, rozložení klávesnice (CZ vs. EN!) a legendu znaků na kartičce.",
    )
  ]

  qrh-subhead(tr(lang, "Important Accounts & Documents Index (Write In)", "Přehled důležitých účtů a smluv (doplnit)"), color: accent-teal)
  ruletable(
    widths: (30%, 38%, 32%),
    row-height: 17pt,
    accent: accent-teal,
    font-size: 7.2pt,
    (
      tr(lang, "Category", "Kategorie"),
      tr(lang, "Provider / Where to Look", "Kde hledat / poskytovatel"),
      tr(lang, "Vault Entry Name", "Název záznamu v trezoru"),
    ),
    (
      (tr(lang, "Primary Email", "Hlavní e-mail"), "", ""),
      (tr(lang, "Family Photos", "Rodinné fotografie"), "", ""),
      (tr(lang, "Banking / Bills", "Banky a účty"), "", ""),
      (tr(lang, "Insurance & Legal", "Pojištění a smlouvy"), "", ""),
      (tr(lang, "Phone / Internet", "Mobil a internet"), "", ""),
      (tr(lang, "Taxes & IDs", "Daně a doklady"), "", ""),
    ),
  )

  v(3pt)
  text(size: 7.5pt, fill: rgb("#4B5563"))[
    #tr(
      lang,
      "Note: Never write actual passwords in the table above. Only write the friendly name of the entry inside your password manager.",
      "Poznámka: Do tabulky nikdy nepište skutečná hesla — jen název položky, kterou vyhledáte ve správci hesel.",
    )
  ]
}
