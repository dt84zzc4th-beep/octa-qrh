// octa-qrh Family "Bus Factor = 1" Kit (MIT for template, CC BY-SA 4.0 for prose)
#import "../shared/data-loader.typ": get-lang, load-config, tr
#import "../shared/octa-theme.typ": octa-page-setup, accent-teal

#import "sections/00-cover.typ": render-family-cover
#import "sections/01-first-72h.typ": render-first-72h
#import "sections/02-home-essentials.typ": render-home-essentials
#import "sections/03-digital-estate.typ": render-digital-estate
#import "sections/04-trusted-helper.typ": render-trusted-helper

#let lang = get-lang()
#let cfg = load-config(lang)

#show: octa-page-setup.with(
  doc-title: tr(lang, "octa-qrh — Book 0 / Family Guide", "octa-qrh — Kniha 0 / Rodinný průvodce"),
  doc-code: "OCTA-QRH // BOOK 0",
  site-alias: cfg.meta.site_alias,
  zero-secret-label: tr(lang, "NO PASSWORDS INSIDE", "BEZ HESEL UVNITŘ"),
  page-word: tr(lang, "Page", "Str."),
  lang: lang,
  accent: accent-teal,
  show-punch-guides: true,
)

#render-family-cover(lang, cfg)
#pagebreak()
#render-first-72h(lang, cfg)
#pagebreak()
#render-home-essentials(lang, cfg)
#pagebreak()
#render-digital-estate(lang, cfg)
#pagebreak()
#render-trusted-helper(lang, cfg)
