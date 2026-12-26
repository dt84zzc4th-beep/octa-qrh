# 3D tisknutelný hardware (`octa-qrh` — Pilíř 3)

[English version](README.md)

Všech 6 parametrických dílů je navrženo v OpenSCAD (`hardware-3d/scad/`), sdílí přesné rozměry oktagonální A5 přes [`lib/octa_params.scad`](lib/octa_params.scad) a tiskne se **bez jediné podpěry**.

## Přehled dílů

| Soubor | Účel | Klíčové rozměry | Poznámka |
| :--- | :--- | :--- | :--- |
| `01_corner_cut_jig.scad` | Horní řezací šablona 45° rohů | 72 × 72 × 10,2 mm | Předřez papíru `0.0`, ořez fólie `3.0` |
| `02_spine_plate_smooth.scad` | Hladká hřbetová výztuha (ISO 838, 80 mm) | 22 × 168 × 3,2 mm | Volitelně `enable_6ring = true` |
| `03_spine_plate_armored.scad` | Pancéřovaná výztuha + pole pro 12 mm štítek | 24 × 168 × 5,2 mm | Zesílené nálitky kolem kroužků |
| `04_wall_mount_holster.scad` | Nástěnný / rackový držák pořadače | 165,2 × 41,2 × 110 mm | 4× M4 se zápustnou hlavou + 4× otvory na pásky |
| `05_security_key_caddy.scad` | Vnitřní destička pro USB-A + FIDO2 klíč | 108 × 168 × 6,4 mm | Pro YubiKey 5 / Nitrokey / SoloKey + USB-A |
| `06_lamination_template.scad` | Středicí šablona pro laminaci a značení děr | 162 × 224 × 3,8 mm | Zaručí rovnoměrný 3 mm okraj fólie |

## Doporučené nastavení tisku

- **Materiál:** **PETG** (silně doporučeno poblíž teplého racku) nebo ABS/ASA. PLA+ stačí mimo dosah tepla.
- **Tryska:** 0,4 mm
- **Výška vrstvy:** 0,20 mm
- **Perimetry (stěny):** 3–4 (4 stěny pro `04_wall_mount_holster` a `01_corner_cut_jig`)
- **Výplň (infill):** 20–25 % Gyroid nebo Cubic
- **Podpěry:** **Žádné** (všechny modely jsou samonosné)
- **Tip na barvy:** Matná tmavě šedá / černá pro výztuhy a držák; výrazná oranžová nebo červená pro ořezový jig `01_corner_cut_jig`, ať se na stole neztratí.

## Spojovací materiál (BOM)

- 2× kovové knihařské kroužky (vnitřní průměr 25–35 mm) **nebo** knihařské šrouby (Chicago screws)
- 4× šroub M4 se zápustnou hlavou + hmoždinky (pro `04_wall_mount_holster`) nebo silné stahovací pásky do racku
- Volitelně: 2× malá silikonová gumička / suchý zip k fixaci na `05_security_key_caddy`
- Volitelně: 12 mm páska do termotiskárny (štítkovač)

## Přegenerování STL lokálně

```sh
make stl
```

Všechny vyexportované soubory ve složce [`stl/`](stl/) kontrolují automatické testy (`tests/test_tools.py`) z hlediska neprázdné platné geometrie a reálných rozměrů v milimetrech.

**Licence:** CC BY-SA 4.0 ([`../LICENSE-CONTENT`](../LICENSE-CONTENT)).
