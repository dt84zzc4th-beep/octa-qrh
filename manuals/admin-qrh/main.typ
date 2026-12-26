// octa-qrh Admin Field Manual (MIT License for template, CC BY-SA 4.0 for prose)
#import "../shared/data-loader.typ": get-lang, load-config, tr
#import "../shared/octa-theme.typ": octa-page-setup, accent-navy

#import "sections/00-cover-toc.typ": render-cover-toc
#import "sections/01-power.typ": render-power
#import "sections/02-network.typ": render-network
#import "sections/03-wan-dns.typ": render-wan-dns
#import "sections/04-storage.typ": render-storage
#import "sections/05-backups-321.typ": render-backups-321
#import "sections/06-state-zero.typ": render-state-zero
#import "sections/07-incident-isolation.typ": render-incident-isolation
#import "sections/08-worksheets.typ": render-worksheets

#let lang = get-lang()
#let cfg = load-config(lang)

#show: octa-page-setup.with(
  doc-title: tr(lang, "octa-qrh — Admin Field Manual", "octa-qrh — Správcovská polní příručka"),
  doc-code: "OCTA-QRH // ADMIN",
  site-alias: cfg.meta.site_alias,
  zero-secret-label: tr(lang, "ZERO SECRETS", "NULA TAJEMSTVÍ"),
  page-word: tr(lang, "Page", "Str."),
  lang: lang,
  accent: accent-navy,
  show-punch-guides: true,
)

#render-cover-toc(lang, cfg)
#pagebreak()
#render-power(lang, cfg)
#pagebreak()
#render-network(lang, cfg)
#pagebreak()
#render-wan-dns(lang, cfg)
#pagebreak()
#render-storage(lang, cfg)
#pagebreak()
#render-backups-321(lang, cfg)
#pagebreak()
#render-state-zero(lang, cfg)
#pagebreak()
#render-incident-isolation(lang, cfg)
#pagebreak()
#render-worksheets(lang, cfg)
