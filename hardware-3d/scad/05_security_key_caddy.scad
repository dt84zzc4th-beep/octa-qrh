// octa-qrh 05 — Security Key & Zero-Secret USB-A Binder Caddy
// License: CC BY-SA 4.0
// Zero supports required. Print flat on Z=0.
//
// Clip-in octagonal organizer page carrying:
//   - Bay A: Universal USB-A recovery flash drive (21 x 62 mm)
//   - Bay B: FIDO2 / YubiKey security key (19.5 x 48 mm)
//   - Bay C: Recessed 12mm thermal label bay ("USB-A ZERO SECRETS")
// Fits standard ISO 838 2-ring (80mm pitch) binders.

include <../lib/octa_params.scad>

plate_w = 108.0;
plate_h = 168.0;
plate_t = 5.4;
corner_c = 12.0;

// Pocket dimensions (relative to plate centered at 0,0)
usb_w = 21.0; usb_l = 62.0; usb_depth = 4.0;
usb_x = -8.0; usb_y = 22.0;

fido_w = 19.5; fido_l = 48.0; fido_depth = 3.8;
fido_x = 24.0; fido_y = 22.0;

label_w = 12.6; label_l = 56.0; label_depth = 1.0;
label_x = 8.0; label_y = -48.0;

module security_key_caddy() {
    difference() {
        union() {
            // Main octagonal binder insert plate
            chamfered_plate(plate_w, plate_h, plate_t, corner_c);

            // Subtle raised divider frame around storage bays
            translate([8.0, 22.0, plate_t - EPS])
                linear_extrude(height = 1.0 + EPS)
                    chamfered_rect_2d(68.0, 74.0, 5.0);
        }

        // ISO 838 2-ring binder holes along LEFT binding edge
        ring_x = -plate_w / 2 + RING_INSET;
        for (sy = [-RING_PITCH_2 / 2, RING_PITCH_2 / 2]) {
            translate([ring_x, sy, -EPS])
                cylinder(d = RING_HOLE_D, h = plate_t + 2.0);
            translate([ring_x, sy, plate_t - 0.8])
                cylinder(d1 = RING_HOLE_D, d2 = RING_HOLE_D + 1.8, h = 0.8 + EPS);
        }

        // Bay A: Universal USB-A flash drive recessed pocket (exact usb_depth = 4.0mm below top z=6.4)
        translate([usb_x - usb_w/2, usb_y - usb_l/2, plate_t + 1.0 - usb_depth])
            cube([usb_w, usb_l, usb_depth + 1.0]);
        // USB-A thumb push-out hole through bottom floor
        translate([usb_x, usb_y, -EPS])
            cylinder(d = 14.0, h = plate_t + 2.0);
        // Twin vertical retention strap / rubber-band slots flanking USB-A bay (3.2mm W x 16mm H)
        for (ox = [-usb_w/2 - 4.0, usb_w/2 + 4.0]) {
            translate([usb_x + ox, usb_y, -EPS])
                linear_extrude(height = plate_t + 2.0)
                    rotate([0, 0, 90])
                        slot_2d(16.0, 3.2);
        }

        // Bay B: FIDO2 / Hardware Security Key pocket (exact fido_depth = 3.8mm below top z=6.4)
        translate([fido_x - fido_w/2, fido_y - fido_l/2, plate_t + 1.0 - fido_depth])
            cube([fido_w, fido_l, fido_depth + 1.0]);
        // Keyring loop clearance notch at top of Bay B
        translate([fido_x, fido_y + fido_l/2 + 1.0, plate_t + 1.0 - fido_depth])
            cylinder(d = 10.0, h = fido_depth + 1.0);
        // FIDO2 thumb push-out hole through bottom floor
        translate([fido_x, fido_y, -EPS])
            cylinder(d = 13.0, h = plate_t + 2.0);
        // Single vertical retention strap slot on outer side of FIDO2 bay (3.2mm W x 16mm H)
        translate([fido_x + fido_w/2 + 4.0, fido_y, -EPS])
            linear_extrude(height = plate_t + 2.0)
                rotate([0, 0, 90])
                    slot_2d(16.0, 3.2);

        // Bay C: Recessed 12mm thermal label strip (oriented horizontally)
        translate([label_x - label_l/2, label_y - label_w/2, plate_t - label_depth])
            cube([label_l, label_w, label_depth + EPS]);

        // Decorative aviation weight-relief slot below bays
        translate([8.0, -24.0, -EPS])
            linear_extrude(height = plate_t + 2.0)
                slot_2d(46.0, 7.0);
    }
}

security_key_caddy();
