#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-navy, accent-teal, accent-amber,
  set-section, qrh-banner, qrh-subhead, callout, checklist, kv-grid,
)

#let render-trusted-helper(lang, cfg) = {
  set-section(code: "04", title: tr(lang, "Trusted Helper Brief", "Stručně pro pomocníka"), index: 4, color: accent-navy)
  qrh-banner(
    "FAM-04",
    tr(lang, "For the Trusted Tech Helper", "Pro důvěryhodného technického pomocníka"),
    subtitle: tr(
      lang,
      "Thank you for stepping in. Everything you need to help the family safely is on this page.",
      "Děkujeme, že pomáháte. Vše podstatné pro bezpečnou pomoc rodině najdete na této stránce.",
    ),
    accent: accent-navy,
  )

  kv-grid(
    accent: accent-navy,
    (
      (tr(lang, "ADMIN QRH BINDER", "POŘADAČ ADMIN QRH"), cfg.recovery.admin_binder_location),
      (tr(lang, "USB-A (NO SECRETS)", "USB-A (BEZ TAJEMSTVÍ)"), cfg.recovery.usb_a_location),
      (tr(lang, "OFFLINE BACKUP", "OFFLINE ZÁLOHA"), cfg.storage.offline_drive_location),
      (tr(lang, "GATEWAY / DOMAIN", "BRÁNA / DOMÉNA"), cfg.network.wan_gateway + "  •  " + cfg.network.domain),
    ),
  )

  qrh-subhead(tr(lang, "Priority A — Keep the Family Safe & Connected", "Priorita A — udržet rodinu v bezpečí a online"), color: accent-teal)
  checklist(accent: accent-teal, font-size: 7.9pt, (
    [*#tr(lang, "Simple beats clever:", "Jednoduchost nade vše:")* #tr(lang, "If local DNS/ad-blocking causes trouble, point router DHCP to a reliable standard resolver so home internet just works.", "Pokud zlobí lokální DNS/blokování reklam, přepněte DHCP na běžný spolehlivý resolver, ať internet prostě funguje.")],
    [*#tr(lang, "Check backups BEFORE making changes:", "Nejprve ověřte zálohy:")* #tr(lang, "Read QRH-04 and QRH-05 inside the Admin Binder before touching storage arrays.", "Před jakýmkoli zásahem do úložiště si přečtěte QRH-04 a QRH-05 ve správcovském pořadači.")],
    [*#tr(lang, "Respect privacy:", "Respektujte soukromí:")* #tr(lang, "Let a family member type vault passwords themselves whenever possible; work side-by-side.", "Hesla do trezoru nechávejte vždy, když to jde, zadávat přímo člena rodiny.")],
  ))

  qrh-subhead(tr(lang, "Priority B — Safe Graceful Decommission (If Requested)", "Priorita B — bezpečné vypnutí serverů (na přání)"), color: accent-amber)
  checklist(accent: accent-amber, font-size: 7.9pt, (
    [*#tr(lang, "Export irreplaceable files first:", "Nejprve vyexportujte cenná data:")* #tr(lang, "Copy family photos, tax/legal PDFs, and personal documents onto two plain exFAT/NTFS external drives labeled clearly.", "Zkopírujte rodinné fotky a dokumenty na dva běžné externí disky (exFAT/NTFS) s čitelným popisem.")],
    [*#tr(lang, "Verify exported copies:", "Ověřte čitelnost kopií:")* #tr(lang, "Unplug and open random folders on a separate standard laptop to confirm zero encryption locks.", "Otevřete disky na jiném běžném notebooku a ověřte, že data jdou otevřít bez šifrování.")],
    [*#tr(lang, "Graceful shutdown order:", "Pořadí čistého vypnutí:")* #tr(lang, "Shut down VMs/containers → NAS/storage → hypervisors. Leave the ISP modem/router & Wi-Fi ON.", "Vypněte VM/kontejnery → NAS/úložiště → hypervisory. Modem/router a Wi-Fi nechte ZAPNUTÉ.")],
    [*#tr(lang, "Keep accounts tidy:", "Snižte náklady:")* #tr(lang, "Review domain renewals & cloud backup subscriptions only after verifying family copies are complete.", "Registrace domén a cloudové zálohy rušte až po úplném ověření rodinných kopií.")],
  ))

  callout(kind: "ok", title: tr(lang, "Thank You Note", "Poděkování"))[
    #tr(
      lang,
      "Document anything you change on a dated sheet inside the Admin Binder so the family always has a clear record.",
      "Každou provedenou změnu krátce poznamenejte s datem do pořadače, aby rodina měla vždy jasný přehled.",
    )
  ]
}
