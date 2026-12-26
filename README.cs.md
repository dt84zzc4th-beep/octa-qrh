# octa-qrh

![octa-qrh — Oktagonální rychlá příručka pro homelab](assets/social-preview.png)

[![CI](https://github.com/dt84zzc4th-beep/octa-qrh/actions/workflows/ci.yml/badge.svg)](https://github.com/dt84zzc4th-beep/octa-qrh/actions/workflows/ci.yml)
[![Licence kódu: MIT](https://img.shields.io/badge/k%C3%B3d-MIT-1E3A5F.svg)](LICENSE-CODE)
[![Licence obsahu: CC BY-SA 4.0](https://img.shields.io/badge/obsah%20%26%203D-CC%20BY--SA%204.0-0F766E.svg)](LICENSE-CONTENT)
[![Nula tajemství](https://img.shields.io/badge/OPSEC-nula%20tajemstv%C3%AD-B45309.svg)](SECURITY.md)

[English version (README.md)](README.md)

**Oktagonální sci-fi / letecky inspirovaná rychlá příručka (QRH) pro homelab.**
100% hardwarově i softwarově agnostický open-source systém bez jediného tajemství — spojuje profesionální Typst manuály, klidný rodinný balíček „Bus Factor = 1“, 3D tisknutelný hardware (OpenSCAD + STL), DIY kuchařku výroby a ověřený generátor obnovovacího USB-A disku.

---

## Vizuální náhledy

> Všechny náhledy níže vznikly 100 % clean-room přímo z Typst PDF a hotových STL modelů tohoto repozitáře nad syntetickými ukázkami dle RFC 5737.

### Oktagonální A5 příručky (Admin QRH a Kniha 0)
![Náhled oktagonálních A5 příruček](assets/preview-manuals.png)

### Obálka Break-Glass a karty 1/2
![Náhled obálky Break-Glass a karet 1/2](assets/preview-breakglass.png)

### 3D tisknutelný hardware (bez podpěr)
![Náhled 3D tisknutelného hardwaru](assets/preview-3d-hardware.png)

## 5 pilířů projektu

1. **Admin Field Manual (`manuals/admin-qrh/`)** — Oktagonální A5 technická příručka v Typstu (`EN` + `CS`) řízená jediným konfiguračním souborem (`config/homelab.example.cs.toml`). Obsahuje 7 univerzálních krizových rozhodovacích stromů (`QRH-01` Napájení/UPS → `QRH-02` Síť/Switch → `QRH-03` WAN/DNS → `QRH-04` Úložiště/RAID → `QRH-05` Zálohy 3-2-1-1-0 → `QRH-06` Studený start ze Stavu 0 → `QRH-07` Izolace bezpečnostního incidentu) a 2 zapisovací listy (`QRH-08`).
2. **Kniha 0 / Karta 0 — Rodinný balíček „Bus Factor = 1“ & Break-Glass (`manuals/family-kit/`)** — Klidný oktagonální A5 startovací průvodce (**Kniha 0**) bez žargonu pro rodinu a důvěryhodného pomocníka, **oboustranná A4 obálka Break-Glass** s hustým vnitřním anti-prosvítacím rastrem a **ručně vyplňované Break-Glass karty 1 a 2 s návodem na zapečetění**.
3. **3D tisknutelný hardware (`hardware-3d/`)** — 6 parametrických modelů v OpenSCAD + hotové `.stl` (vše bez podpěr!): ořezový jig 45°, hladká a pancéřovaná hřbetová výztuha, nástěnný/rackový držák, vnitřní destička pro USB-A + FIDO2 klíč a laminovací šablona.
4. **DIY kuchařka výroby (`cookbook/`)** — Kompletní návod v češtině i angličtině: výběr papíru, laminace proti kroucení, řezání rohů, děrování ISO 838, kroužková vazba, 3D tisk z PETG a povinný test obálky baterkou ve tmě.
5. **Generátor USB-A bez tajemství (`tools/generate_usb_a.py`)** — Skript v čistém Pythonu 3 vytváří přehlednou offline strukturu + `99_CHECKSUMS/SHA256SUMS.txt` a přes `--verify` kontroluje integritu i případná omylem vložená tajemství.

## Rychlý start (60 sekund)

Požadavky: [Typst](https://typst.app/) (≥0.13), Python 3 a volitelně [OpenSCAD](https://openscad.org/) + `make`.

```sh
# 1. Zkompilovat všech 8 PDF (EN + CS: Admin QRH, Kniha 0, Break-Glass obálka a karty 1/2)
make pdf

# 2. Vygenerovat a ověřit ukázkovou strukturu USB-A bez tajemství
make usb-demo
python3 tools/generate_usb_a.py --output dist/usb-a-demo --verify

# 3. Přegenerovat STL modely do dist/stl/ (`make stl-update` aktualizuje hardware-3d/stl/)
make stl

# 4. Spustit OPSEC kontrolu, unit testy (včetně STL) i kontrolu USB-A
make verify
```

### Vlastní konfigurace pro domácí lab (výhradně offline)

Zkopírujte ukázkový soubor do lokální verze (ignorované v `.gitignore`) a **nikdy necommitujte `*.local.toml` ani skutečná hesla**:

```sh
cp config/homelab.example.cs.toml config/homelab.local.toml
typst compile --root . --input lang=cs --input config=/config/homelab.local.toml \
  manuals/admin-qrh/main.typ dist/pdf/moje-admin-qrh.pdf
```

## Bezpečnost, soukromí a licence

- Repozitář obsahuje výhradně RFC 5737 testovací rozsahy (`192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24`) a domény `.example`/`.invalid`.
- Skript `tools/opsec_guard.py` běží automaticky v CI na každém pushi i PR a hlídá privátní IP, klíče, tokeny, reálné e-maily i ochranné známky.
- **Licence kódu, Typst šablon, skriptů a CI:** [MIT](LICENSE-CODE)
- **Licence textů, kuchařky a 3D modelů:** [CC BY-SA 4.0](LICENSE-CONTENT)
- Přehled duálního licencování: [LICENSE](LICENSE)

Další podrobnosti: [CONTRIBUTING.md](CONTRIBUTING.md) a [SECURITY.md](SECURITY.md).
