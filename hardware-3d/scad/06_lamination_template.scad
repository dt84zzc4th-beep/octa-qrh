// octa-qrh 06 — Precision Lamination Alignment & Hole-Punch Jig
// License: CC BY-SA 4.0
// Zero supports required. Print flat on Z=0.
//
// Centers an A5 sheet (148 x 210 mm) symmetrically inside a standard A5
// laminating pouch (154 x 216 mm) so every edge keeps a uniform ~3 mm seal
// border to prevent moisture ingress and thermal curl.
// Also provides ISO 838 (80 mm pitch) punch marking bushings and 4x 20 mm
// corner-chamfer alignment notches.

include <../lib/octa_params.scad>

tray_w  = 162.0;
tray_h  = 224.0;
tray_t  = 3.8;

pouch_w = LAM_W + 1.0;  // 155mm drop-in pouch recess
pouch_h = LAM_H + 1.0;  // 217mm drop-in pouch recess
pouch_d = 1.6;

sheet_w = A5_W + 0.5;   // 148.5mm inner sheet reference frame
sheet_h = A5_H + 0.5;   // 210.5mm inner sheet reference frame
sheet_d = 0.8;          // Extra step below pouch seat

module lamination_template() {
    difference() {
        // Rigid flat registration tray
        chamfered_plate(tray_w, tray_h, tray_t, 5.0);

        // Outer laminating pouch recess (top surface)
        translate([-pouch_w / 2, -pouch_h / 2, tray_t - pouch_d])
            cube([pouch_w, pouch_h, pouch_d + EPS]);

        // Inner A5 sheet reference frame (stepped center depression)
        translate([-sheet_w / 2, -sheet_h / 2, tray_t - pouch_d - sheet_d])
            cube([sheet_w, sheet_h, sheet_d + EPS]);

        // Through-window in center to save filament & allow finger push-out
        linear_extrude(height = tray_t + 2 * EPS)
            translate([0, 0])
                chamfered_rect_2d(104.0, 156.0, 18.0);

        // Integrated ISO 838 2-ring hole-punch marking guides (left edge)
        punch_x = -A5_W / 2 + RING_INSET;
        for (sy = [-RING_PITCH_2 / 2, RING_PITCH_2 / 2]) {
            translate([punch_x, sy, -EPS])
                cylinder(d = RING_HOLE_D, h = tray_t + 2 * EPS);
        }

        // 4x corner-chamfer alignment notches marking exact 20mm legs
        for (sx = [-1, 1]) {
            for (sy = [-1, 1]) {
                // Horizontal tick at x = ±(A5_W/2 - CHAMFER_LEG)
                translate([sx * (A5_W / 2 - CHAMFER_LEG) - 0.8, sy * (tray_h / 2 - 2.5) - 2.8, tray_t - 2.0])
                    cube([1.6, 5.6, 2.0 + EPS]);
                // Vertical tick at y = ±(A5_H/2 - CHAMFER_LEG)
                translate([sx * (tray_w / 2 - 2.5) - 2.8, sy * (A5_H / 2 - CHAMFER_LEG) - 0.8, tray_t - 2.0])
                    cube([5.6, 1.6, 2.0 + EPS]);
            }
        }

        // Finger lift thumb notches along top & bottom outer rim
        for (sy = [-tray_h / 2 + 3.0, tray_h / 2 - 3.0]) {
            translate([0, sy, -EPS])
                cylinder(d = 22.0, h = tray_t + 2 * EPS);
        }
    }
}

lamination_template();
