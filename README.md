# octa-qrh

![octa-qrh — Octagonal Homelab Quick Reference Handbook](assets/social-preview.png)

[![CI](https://github.com/dt84zzc4th-beep/octa-qrh/actions/workflows/ci.yml/badge.svg)](https://github.com/dt84zzc4th-beep/octa-qrh/actions/workflows/ci.yml)
[![Code License: MIT](https://img.shields.io/badge/code-MIT-1E3A5F.svg)](LICENSE-CODE)
[![Content License: CC BY-SA 4.0](https://img.shields.io/badge/content%20%26%203D-CC%20BY--SA%204.0-0F766E.svg)](LICENSE-CONTENT)
[![Zero Secrets](https://img.shields.io/badge/OPSEC-zero%20secrets-B45309.svg)](SECURITY.md)

[Česká verze (README.cs.md)](README.cs.md)

**Octagonal sci-fi & aviation-inspired Quick Reference Handbook (QRH) for homelabs.**
A 100% hardware- and software-agnostic, zero-secret DIY system combining crisp Typst field manuals, a calm Family "Bus Factor = 1" Kit, 3D-printable OpenSCAD hardware, an assembly cookbook, and a verified USB-A recovery companion.

---

## Visual Showcase

> All previews below are generated 100% clean-room directly from this repository's Typst PDFs and pre-built STL meshes using synthetic RFC 5737 example data.

### Octagonal A5 Field Manuals (Admin QRH & Book 0)
![Octagonal A5 Field Manuals Preview](assets/preview-manuals.png)

### Break-Glass Envelope & Code Cards
![Break-Glass Envelope & Code Cards Preview](assets/preview-breakglass.png)

### 3D-Printable Hardware (Support-Free STL Meshes)
![3D-Printable Hardware Preview](assets/preview-3d-hardware.png)

## Why `octa-qrh`?

When power drops, DNS loops, or the primary administrator is unavailable, you do not want to dig through dead wikis or encrypted laptops. You want a physical, waterproof, octagonal A5 binder mounted next to the rack—with **zero passwords printed on it** and crystal-clear branching checklists inspired by aviation emergency handbooks.

## The 5 Pillars

1. **Admin Field Manual (`manuals/admin-qrh/`)** — Octagonal A5 technical QRH (`EN` + `CS`) driven by one TOML config (`config/homelab.example.toml`). Covers 7 universal crisis decision trees (`QRH-01` Power/UPS → `QRH-02` Network/Switch → `QRH-03` WAN/DNS → `QRH-04` Storage/RAID → `QRH-05` Backups 3-2-1-1-0 → `QRH-06` Cold-Start / State Zero → `QRH-07` Security Incident Isolation) plus pen-fillable worksheets (`QRH-08`).
2. **Book 0 / Card 0 — Family "Bus Factor = 1" & Break-Glass Kit (`manuals/family-kit/`)** — Calm, jargon-free octagonal A5 start guide (**Book 0**) for non-technical family members & trusted helpers, plus an **A4 duplex Break-Glass Envelope** with a dense interior anti-transillumination security raster and **handwritten Break-Glass Cards 1 & 2 with sealing guide**.
3. **3D-Printable Hardware (`hardware-3d/`)** — 6 parametric OpenSCAD models + pre-exported STL meshes (zero supports!): 45° corner cutting jig, smooth & armored spine plates, wall/rack holster, FIDO2 + USB-A binder caddy, and lamination alignment tray.
4. **DIY Assembly Cookbook (`cookbook/`)** — Complete EN + CS manufacturing manual: paper stocks, anti-curl lamination, corner trimming, ISO 838 punching, ring binding, PETG printing, and mandatory darkroom flashlight opacity testing.
5. **Zero-Secret USB-A Generator (`tools/generate_usb_a.py`)** — Stdlib Python CLI that builds a clean bilingual offline drive layout with deterministic `99_CHECKSUMS/SHA256SUMS.txt` and `--verify` integrity + accidental-secret scanning.

## Repository Structure

```text
octa-qrh/
├── config/                  # Synthetic RFC 5737 example TOML configs (EN & CS)
├── manuals/
│   ├── shared/              # Octagonal A5 Typst theme engine & data loader
│   ├── admin-qrh/           # Pillar 1: Admin Field Manual (QRH-00 .. QRH-08)
│   └── family-kit/          # Pillar 2: Family Guide, Break-Glass Envelope & Code Card
├── hardware-3d/
│   ├── lib/octa_params.scad # Shared exact A5 / ISO 838 millimeter constants
│   ├── scad/                # 6 parametric support-free OpenSCAD models
│   └── stl/                 # Pre-exported, unit-tested STL meshes
├── cookbook/                # Pillar 4: DIY Assembly Cookbook (EN & CS)
├── tools/
│   ├── opsec_guard.py       # Zero-dependency OPSEC & trademark scanner
│   └── generate_usb_a.py    # Pillar 5: Zero-secret USB-A template & verifier
├── tests/                   # Unit tests covering tooling & STL geometry
└── .github/workflows/       # CI (OPSEC + tests + Typst + OpenSCAD) & Release
```

## 60-Second Quickstart

Requirements: [Typst](https://typst.app/) (≥0.13), Python 3, and optionally [OpenSCAD](https://openscad.org/) + `make`.

```sh
# 1. Compile all 8 PDFs (EN + CS: Admin QRH, Book 0, Break-Glass Envelope & Cards 1/2)
make pdf

# 2. Generate & verify the zero-secret USB-A template demo
make usb-demo
python3 tools/generate_usb_a.py --output dist/usb-a-demo --verify

# 3. Rebuild STL meshes into dist/stl/ (use `make stl-update` to refresh tracked hardware-3d/stl/)
make stl

# 4. Run OPSEC guard, unit tests (incl. STL checks) & USB-A verification
make verify
```

### Customizing for Your Own Homelab (Offline Only)

Copy the example file to a gitignored local override and compile with your own details—**never commit `*.local.toml` or real credentials**:

```sh
cp config/homelab.example.toml config/homelab.local.toml
typst compile --root . --input lang=en --input config=/config/homelab.local.toml \
  manuals/admin-qrh/main.typ dist/pdf/my-admin-qrh.pdf
```

## Clean-Room & OPSEC Guarantees

- Only RFC 5737 documentation IPv4 ranges (`192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24`) and `.example`/`.invalid` domains appear anywhere in this repo.
- `tools/opsec_guard.py` runs in CI on every push and pull request, blocking RFC 1918/6598 IPs, private key headers, common token prefixes, non-documentation emails, and franchise trademarks.
- Original **octagonal sci-fi / aviation-inspired** design—not affiliated with any commercial film or TV franchise.

## Licensing

- **Code, Typst templates, scripts, tests & workflows:** [MIT License](LICENSE-CODE)
- **Prose manuals, cookbook guides & 3D hardware models:** [CC BY-SA 4.0](LICENSE-CONTENT)
- Full dual-license mapping: [LICENSE](LICENSE)

See [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md) before opening issues or pull requests.
