#import "../../shared/data-loader.typ": tr
#import "../../shared/octa-theme.typ": (
  accent-amber, accent-red, accent-teal, accent-navy,
  set-section, qrh-banner, qrh-subhead, callout, decision-box, checklist,
)

#let render-storage(lang, cfg) = {
  set-section(code: "04", title: tr(lang, "Storage & Filesystems", "Úložiště a filesystémy"), index: 4, color: accent-amber)
  qrh-banner(
    "QRH-04",
    tr(lang, "Storage, RAID & Filesystem Failure", "Závada úložiště, RAID a disků"),
    subtitle: tr(
      lang,
      "Pool: " + cfg.storage.pool_name + "  •  Layout: " + cfg.storage.raid_type,
      "Pool: " + cfg.storage.pool_name + "  •  Schéma: " + cfg.storage.raid_type,
    ),
    accent: accent-amber,
  )

  callout(kind: "stop", title: tr(lang, "Golden Rule — Protect the Bits First", "Zlaté pravidlo — nejprve chraňte data"))[
    #tr(
      lang,
      "NEVER run repair/fsck --yes, create a new pool, wipe labels, or force-import writable on a degraded array without verifying backups first. Panic commands turn recoverable faults into permanent data loss.",
      "NIKDY nespouštějte opravy/fsck --yes, nezakládejte nový pool, nemažte signatury ani nedělejte force-import pro zápis bez ověřených záloh. Zbrklý příkaz změní opravitelnou chybu ve trvalou ztrátu dat.",
    )
  ]

  qrh-subhead(tr(lang, "Decision Tree", "Rozhodovací strom"), color: accent-amber)

  decision-box(
    "4A",
    tr(lang, "Is the pool/array DEGRADED by ONE disk only?", "Je pole DEGRADOVANÉ pouze o JEDEN disk?"),
    tr(lang, "YES → SAFE REPLACE", "ANO → BEZPEČNÁ VÝMĚNA"),
    tr(lang, "Keep calm. Confirm backup freshness (QRH-05), verify failing disk serial, replace & resilver/rebuild.", "Zachovejte klid. Ověřte čerstvost záloh (QRH-05), sériové číslo disku, vyměňte a spusťte rebuild/resilver."),
    tr(lang, "NO → MULTIPLE DISKS", "NE → VÍCE DISKŮ"),
    tr(lang, "STOP writes immediately! Proceed to Step 4B — often HBA, cable, or PSU rail, not dead disks.", "STOP zápisu! Pokračujte na 4B — často jde o řadič (HBA), kabel nebo zdroj, ne o disky."),
    accent: accent-amber,
  )

  decision-box(
    "4B",
    tr(lang, "Did 2+ drives vanish together at the same timestamp?", "Zmizely 2+ disky současně ve stejném čase?"),
    tr(lang, "YES → HARDWARE PATH", "ANO → CESTA / ŘADIČ"),
    tr(lang, "Power down cleanly. Inspect SAS/SATA backplane, HBA seating, cooling & PSU power cables.", "Čistě vypněte. Zkontrolujte backplane, usazení HBA řadiče, chlazení a napájecí kabely."),
    tr(lang, "NO → SPACE / FS", "NE → MÍSTO / FS"),
    tr(lang, "Go to Step 4C to check full volume (>95%), read-only remount, or metadata corruption.", "Přejděte na krok 4C — plný disk (>95 %), read-only mount nebo chyba metadat."),
    accent: accent-red,
  )

  decision-box(
    "4C",
    tr(lang, "Is capacity usage > 95% or filesystem mounted read-only?", "Je zaplnění > 95 % nebo je filesystém read-only?"),
    tr(lang, "YES → FREE / INSPECT", "ANO → UVOLNIT / OVĚŘIT"),
    tr(lang, "Stop heavy writers/ingest. Remove old verified snapshots or temp logs to regain >15% free space.", "Zastavte zapisující služby. Uvolněte ověřené staré snapshoty či logy nad 15 % volného místa."),
    tr(lang, "NO → READ-ONLY DIAG", "NE → READ-ONLY DIAG"),
    tr(lang, "Check kernel logs (`dmesg`) and read-only SMART attributes before deciding recovery action.", "Zkontrolujte logy jádra (`dmesg`) a read-only SMART atributy před další akcí."),
    accent: accent-navy,
  )

  qrh-subhead(tr(lang, "Read-Only Verification Checklist", "Kontrolní seznam read-only kontroly"), color: accent-navy)
  checklist(accent: accent-navy, (
    [*#tr(lang, "Save Status Output:", "Uložte výpis stavu:")* #tr(lang, "Capture pool status, disk serials, and recent kernel I/O errors before rebooting.", "Před restartem uložte stav pole, sériová čísla disků a poslední I/O chyby jádra.")],
    [*#tr(lang, "Verify by Serial (Never Letter):", "Podle sériového čísla:")* #tr(lang, "Confirm exact bay & serial number—drive letters (/dev/sdX) can shift on every boot.", "Vždy ověřte pozici a sériové číslo — písmena disků se po restartu mohou změnit.")],
    [*#tr(lang, "Run Short SMART First:", "Nejprve krátký SMART:")* #tr(lang, "Inspect reallocated, pending, and offline uncorrectable sector counters.", "Zkontrolujte počty přemapovaných, pending a neopravitelných sektorů.")],
    [*#tr(lang, "Verify Fresh Backup:", "Ověřte čerstvou zálohu:")* #tr(lang, "Before starting a multi-hour resilver/rebuild, verify critical datasets exist offline/offsite.", "Před mnohahodinovým rebuildem/resilverem ověřte, že kritická data jsou v offline/offsite záloze.")],
  ))

  callout(kind: "ok", title: tr(lang, "Exit Gate → Ready for QRH-05", "Výstupní brána → QRH-05"))[
    #tr(
      lang,
      "Array healthy or actively resilvering/rebuilding with zero rising checksum/read errors; free space > 15%; SMART warning cleared or replacement queued.",
      "Pole je zdravé nebo čistě provádí rebuild/resilver bez nových checksum/read chyb; volné místo > 15 %; SMART bez nových kritických chyb.",
    )
  ]
}
