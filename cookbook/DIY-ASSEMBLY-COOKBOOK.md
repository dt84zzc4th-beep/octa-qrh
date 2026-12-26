# DIY Assembly Cookbook (`octa-qrh` — Pillar 4)

[Česká verze](DIY-ASSEMBLY-COOKBOOK.cs.md)

This guide turns the digital files in `octa-qrh` into a physical, rugged, rack-ready octagonal quick-reference binder, a sealed Family Break-Glass Kit, and a verified zero-secret USB-A recovery companion.

---

## 1. Complete Bill of Materials (BOM) & Tools

| Item | Recommended Spec | Purpose |
| :--- | :--- | :--- |
| Paper (Manuals) | A5 (148 × 210 mm), 100–120 gsm bright white matte | Admin QRH & Family Guide (low show-through) |
| Paper (Envelope) | A4 (210 × 297 mm), 120–160 gsm matte | Break-Glass duplex envelope |
| Paper (Code Card) | A4, 160–200 gsm cardstock | Cut-out Break-Glass Cards 1 & 2 |
| Liner scrap | Thick black cardstock (≥200 gsm) or kitchen foil | Extra opacity inside Break-Glass envelope |
| Laminating pouches | A5 (154 × 216 mm), 80–125 micron **matte** | Anti-glare, moisture-resistant field pages |
| Binder rings | 2× metal hinged rings (25–35 mm ID) or Chicago screws | ISO 838 (80 mm pitch) binding |
| Archival pen | Waterproof pigment liner (e.g. Micron 01/03) | Handwritten code cards (never fades/smears) |
| Tamper seal | Clear packing tape or void/destructible sticker | Envelope flap seam seal |
| Recovery USB-A | Brand-name 16–64 GB FAT32/exFAT USB-A drive | Zero-secret companion files & PDFs |
| 3D filament | PETG (recommended near warm racks) or PLA+ | All 6 `hardware-3d/` parts |
| Tools | Self-healing cutting mat, sharp craft knife, metal ruler, ISO 838 hole punch, laminator, bright LED flashlight | Cutting, punching, laminating & testing |

> **Zero-Secret Rule:** Never print real passwords, private keys, or recovery codes on office printers (many cache jobs). Print blank cards and fill strictly **by hand offline**.

---

## 2. Print Calibration & Duplex Setup

1. Print **always at `100%` / "Actual Size"** (never "Fit to Page" or "Shrink to Printable Area").
2. Measure one corner chamfer leg on a test sheet: it must read exactly **`20.0 mm`**.
3. **Duplex flip setting:**
   - A5 Admin QRH & Family Guide → **Flip on long edge**.
   - A4 Break-Glass Envelope → **Flip on long edge** (the horizontal symmetry keeps the anti-transillumination raster centered behind both pocket faces).
4. **Laser vs. Inkjet:** Color laser yields crisp waterproof lines right out of the tray. If using inkjet, prefer **pigment ink** and let pages dry 30 minutes before laminating.

---

## 3. Pre-Cut Corners, Anti-Curl Lamination & Final Trim

> **Critical Order for Waterproof Seal:** Always **pre-cut the paper corners at `20.0 mm` BEFORE laminating**, then laminate, and finally trim the outer pouch at **`23.0 mm`**. Cutting an uncut rectangular laminated sheet at `23.0 mm` slices straight through the paper corner and ruins the moisture seal!

### Step A — Pre-Cut Paper Corners (`20.0 mm`)
1. Fit a **fresh blade** into your craft knife (dull blades tear paper and snag pouch film).
2. Lay one unlaminated A5 corner flat on a self-healing mat. Flip **`01_corner_cut_jig`** (`lamination_offset = 0.0`, exact `20.0 mm` leg) upside-down over the corner so its outer 2.2 mm lip hugs both edges snugly.
3. Press down on the solid flat grip block and guide two light knife passes along the 8 mm diagonal fence. Repeat for all 4 corners.

### Step B — Anti-Curl Lamination Protocol
1. **Pre-heat completely:** Wait 5 minutes past the laminator's "Ready" LED so rollers stabilize.
2. **Center with `06_lamination_template`:** Drop the A5 pouch into the outer recess and center the pre-cut sheet inside the inner guide so every edge keeps a uniform **~3 mm clear seal border**.
3. **Feed sealed edge first:** Always insert the factory-sealed closed edge straight into the rollers—never sideways, never open-end first.
4. **Second pass (optional):** For 125-micron pouches or heavy 120 gsm stock, run a second pass to eliminate milky silvering around dense black ink.
5. **Hot flat-press cooling (critical!):** The instant each sheet exits the laminator, place it flat under a heavy book or tempered glass plate for **3–5 minutes** until room temperature. Never flex or stack warm pouches vertically.

## 4. Final Pouch Corner Trim (`23.0 mm` Sealed Border)

1. Re-export and print a second **`01_corner_cut_jig`** with `lamination_offset = 3.0` (`23.0 mm` leg).
2. Flip the jig over the laminated pouch corner and trim the excess plastic triangle with two light passes. This leaves a uniform **~2.1 mm bonded waterproof laminate seal** outside the paper along the 45° diagonal!
3. Optional: Lightly kiss the cut laminate tips with 400-grit sandpaper for smooth handling in the dark.

---

## 5. Hole Punching & Spine Binding

1. Align the printed dashed registration circles (`y = 65 mm` and `145 mm`, **80 mm ISO 838 pitch**) against your hole punch center notch — or mark them through the bushings on **`06_lamination_template`**.
2. Punch cleanly through laminated sheets one or two at a time (clearing punch confetti frequently).
3. Sandwich the page stack between:
   - Front/back **`02_spine_plate_smooth`** (slim profile) **OR**
   - **`03_spine_plate_armored`** (rugged tactical stiffness + 12 mm thermal label bay for site alias / revision date).
4. Thread 2× metal hinged binder rings (25–35 mm ID) or Chicago screws. Confirm pages flip smoothly past the chamfered ring holes without snagging.

---

## 6. 3D Hardware & Rack Mounting

See [`../hardware-3d/README.md`](../hardware-3d/README.md) for full slicer profiles.

1. Use **PETG** near warm server racks or networking closets (PLA softens around 55 °C near exhaust fans).
2. Mount **`04_wall_mount_holster`** vertically using 4× countersunk M4 screws into wall anchors **or** heavy-duty zip ties through the 4 side strap slots directly onto a rack upright.
3. Clip **`05_security_key_caddy`** onto the binder rings to carry your **Zero-Secret USB-A** drive and optional FIDO2 backup key. Secure both bays with a small silicone band if mounted in a vehicle or go-bag.
   - **Security note:** Never store your *only* FIDO2 key in the same room as your live password vault—keep a spare off-site or in a fireproof safe.

---

## 7. Break-Glass Envelope Sealing & Mandatory Flashlight Test

1. Print `octa-qrh-envelope-{en,cs}.pdf` duplex (flip on long edge) and `octa-qrh-codecard-{en,cs}.pdf` single-sided.
2. Cut along **solid** outer lines and sharply pre-score **dashed** fold lines with a ruler and dull butter knife / bone folder.
3. Fill Break-Glass Cards 1 & 2 **by hand** in archival pigment ink away from webcams/phones. Double-check every character against the disambiguation legend (`Ø / O / 1 / I / ℓ / Ƶ / 2`) and test your actual vault password before sealing.
4. Fold cards **text inward** (optionally slip inside a folded scrap of black ≥200 gsm cardstock or matte aluminum foil).
5. **Mandatory Darkroom Flashlight Opacity Test:**
   - Turn off the room lights.
   - Insert the folded card into the unglued envelope.
   - Press your brightest phone LED directly against **both** front and back faces.
   - **PASS:** Zero silhouettes, lines, or letter shapes visible.
   - **FAIL:** Add a black cardstock liner sheet and re-test until completely opaque.
6. Glue both side flaps firmly (press 30 s), seal the top flap, **sign and date directly across the flap seam**, and cover the signature with clear packing tape or a tamper-evident sticker.
7. Store in a fire-resistant safe/lockbox. Check seal integrity once every 12 months.

---

## 8. Preparing the Zero-Secret USB-A Drive

1. Format a clean USB-A flash drive as **exFAT** or **FAT32** with label `OCTA-QRH-USB-A`.
2. Generate the structure directly onto the mounted drive:
   ```sh
   python3 tools/generate_usb_a.py --output /path/to/usb --lang both --label OCTA-QRH-USB-A
   ```
3. Copy your compiled PDFs into `01_MANUALS_PDF/` and public keys (`*.pub` ONLY) into `03_PUBLIC_KEYS_ONLY/`. Then refresh `99_CHECKSUMS/SHA256SUMS.txt` from the `octa-qrh` repo:
   ```sh
   python3 tools/generate_usb_a.py --output /path/to/usb --refresh
   ```
4. Run the built-in secret & integrity check before clipping the drive into `05_security_key_caddy`:
   ```sh
   python3 tools/generate_usb_a.py --output /path/to/usb --verify
   ```

---

**License:** CC BY-SA 4.0 ([`../LICENSE-CONTENT`](../LICENSE-CONTENT)).
