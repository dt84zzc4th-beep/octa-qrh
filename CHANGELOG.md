# Changelog

All notable changes to `octa-qrh` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] — Initial Public Release Candidate

Complete clean-room, hardware- and software-agnostic release across all 5 pillars (EN primary + full CS localization).

### Added
- **Pillar 1 — Admin Field Manual (`manuals/admin-qrh/`, EN + CS):**
  - Octagonal A5 Typst theme engine (`20 mm` 45° chamfer cut lines, ISO 838 80 mm punch guides, same-page `<qrh-sec>` dynamic edge tabs)
  - Synthetic RFC 5737 configuration files (`config/homelab.example.toml`, `config/homelab.example.cs.toml`)
  - Cover, Emergency Triage Router (`QRH-00`), 7 universal crisis decision trees (`QRH-01` Power/UPS through `QRH-07` Security Incident Isolation), and 2 pen-fillable reference worksheets (`QRH-08`)
- **Pillar 2 — Book 0 / Card 0 ("Bus Factor = 1") & Break-Glass Kit (`manuals/family-kit/`, EN + CS):**
  - Calm, plain-language 5-page octagonal A5 start guide (**Book 0**) for family & trusted helper
  - A4 duplex Break-Glass Envelope with dense interior anti-transillumination crosshatch & micro-glyph vector security raster
  - A4 Break-Glass Code Card (Cards 1 & 2 with character disambiguation legend) + 5-step tamper-evident sealing & flashlight opacity test guide
- **Pillar 3 — 3D-Printable Hardware (`hardware-3d/`):**
  - Shared exact dimension library (`lib/octa_params.scad`)
  - 6 support-free parametric OpenSCAD models + pre-exported STL meshes (`01_corner_cut_jig`, `02_spine_plate_smooth`, `03_spine_plate_armored`, `04_wall_mount_holster`, `05_security_key_caddy`, `06_lamination_template`)
  - Bilingual print & hardware BOM guides (`README.md`, `README.cs.md`)
- **Pillar 4 — DIY Assembly Cookbook (`cookbook/`):**
  - Bilingual end-to-end build guides (`DIY-ASSEMBLY-COOKBOOK.md`, `DIY-ASSEMBLY-COOKBOOK.cs.md`) covering BOM, print calibration, anti-curl lamination, corner cutting, hole punching, PETG printing, envelope flashlight testing, and USB-A preparation
- **Pillar 5 — Zero-Secret USB-A Generator & Tooling (`tools/`, `tests/`, `.github/`):**
  - `tools/generate_usb_a.py` with deterministic `99_CHECKSUMS/SHA256SUMS.txt` and `--verify` secret/tamper checks
  - `tools/opsec_guard.py` zero-dependency scanner for private IPs, keys, tokens, real emails, and trademarks
  - Automated unit test suite covering OPSEC guard, USB-A generator, and STL mesh integrity/dimensions
  - Dual licensing (`MIT` + `CC BY-SA 4.0`), community templates, GitHub Actions CI & tag-triggered Release workflow
  - Flagship bilingual READMEs (`README.md`, `README.cs.md`)
