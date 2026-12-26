# 3D-Printable Hardware (`octa-qrh` — Pillar 3)

[Česká verze](README.cs.md)

All 6 parametric parts are designed in OpenSCAD (`hardware-3d/scad/`), share exact A5 octagonal dimensions via [`lib/octa_params.scad`](lib/octa_params.scad), and print **flat with ZERO supports required**.

## Parts Overview

| File | Purpose | Key Dimensions | Notes |
| :--- | :--- | :--- | :--- |
| `01_corner_cut_jig.scad` | Top-mounted 45° corner cutting guide | 72 × 72 × 10.2 mm | Pre-cut paper at `0.0`, trim pouch at `3.0` |
| `02_spine_plate_smooth.scad` | Low-profile ISO 838 (80 mm) spine stiffener | 22 × 168 × 3.2 mm | Optional `enable_6ring = true` |
| `03_spine_plate_armored.scad` | Ribbed tactical spine stiffener + 12 mm label bay | 24 × 168 × 5.2 mm | Reinforced ring bosses |
| `04_wall_mount_holster.scad` | Rack-side / wall drop-in binder holster | 165.2 × 41.2 × 110 mm | 4× M4 countersunk + 4× zip-tie slots |
| `05_security_key_caddy.scad` | Clip-in binder insert for USB-A + FIDO2 key | 108 × 168 × 6.4 mm | Fits YubiKey 5 / Nitrokey / SoloKey + USB-A |
| `06_lamination_template.scad` | Pouch centering & ISO 838 marking tray | 162 × 224 × 3.8 mm | Ensures uniform 3 mm lamination seal border |

## Recommended Print Settings

- **Material:** **PETG** (strongly recommended near warm server racks/exhausts) or ABS/ASA. PLA+ works for desktop/hallway use away from heat.
- **Nozzle:** 0.4 mm
- **Layer height:** 0.20 mm
- **Walls / Perimeters:** 3–4 (use 4 walls for `04_wall_mount_holster` and `01_corner_cut_jig`)
- **Infill:** 20–25 % Gyroid or Cubic
- **Supports:** **None required** (all models print self-supporting)
- **Color idea:** Matte slate gray / charcoal for spine plates & holster; signal amber or red for `01_corner_cut_jig` so it is never lost on the workbench.

## Hardware BOM (Fasteners & Accessories)

- 2× metal hinged binder rings (25–35 mm ID) **or** Chicago/binding screws (post length matched to page count)
- 4× M4 countersunk wood/wall screws + anchors (for `04_wall_mount_holster`) or heavy-duty zip ties for rack rails
- Optional: 2× small silicone bands / hook-and-loop straps for extra retention on `05_security_key_caddy`
- Optional: 12 mm thermal label tape (matte black on white or amber)

## Rebuilding STLs Locally

```sh
make stl
```

All pre-exported meshes in [`stl/`](stl/) are verified by unit tests (`tests/test_tools.py`) for non-empty valid geometry and realistic millimeter bounding boxes.

**License:** CC BY-SA 4.0 ([`../LICENSE-CONTENT`](../LICENSE-CONTENT)).
