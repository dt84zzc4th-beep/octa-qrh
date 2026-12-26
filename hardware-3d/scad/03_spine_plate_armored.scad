// octa-qrh 03 — Armored / Ribbed Spine Reinforcing Plate
// License: CC BY-SA 4.0
// Zero supports required. Print flat on Z=0.
//
// Rugged octagonal sci-fi/aviation-inspired spine stiffener featuring 3
// longitudinal stiffening ribs, reinforced ring bosses, and a recessed 12mm
// thermal-tape label bay centered between the two ISO 838 rings.

include <../lib/octa_params.scad>

bar_len     = 168.0;
bar_w       = 24.0;
base_t      = 3.2;
rib_h       = 2.0;    // Total height = 5.2mm
end_chamfer = 5.0;
label_w     = 12.6;   // Fits standard 12mm thermal label tape
label_l     = 58.0;
label_depth = 1.0;

module spine_plate_armored() {
    difference() {
        union() {
            // Base plate
            chamfered_plate(bar_w, bar_len, base_t, end_chamfer);

            // Outer longitudinal stiffening ribs
            for (rx = [-bar_w/2 + 2.6, bar_w/2 - 2.6]) {
                translate([rx, 0, base_t - EPS])
                    linear_extrude(height = rib_h + EPS)
                        chamfered_rect_2d(3.2, bar_len - 16, 1.5);
            }

            // Center stiffening spine (broken around label bay & ring bosses)
            translate([0, 0, base_t - EPS])
                linear_extrude(height = rib_h + EPS)
                    chamfered_rect_2d(15.6, 62.0, 2.0);

            // End armor caps (clear of top lanyard eyelet at y=75.5)
            for (sy = [-61, 61]) {
                translate([0, sy, base_t - EPS])
                    linear_extrude(height = rib_h + EPS)
                        chamfered_rect_2d(15.0, 18.0, 3.0);
            }

            // Reinforced cylindrical ring bosses (80mm pitch)
            for (sy = [-RING_PITCH_2 / 2, RING_PITCH_2 / 2]) {
                translate([0, sy, base_t - EPS])
                    cylinder(d = 13.6, h = rib_h + EPS);
            }
        }

        // ISO 838 ring holes through full boss height with chamfers
        for (sy = [-RING_PITCH_2 / 2, RING_PITCH_2 / 2]) {
            translate([0, sy, -EPS])
                cylinder(d = RING_HOLE_D, h = base_t + rib_h + 2 * EPS);
            translate([0, sy, base_t + rib_h - 0.8])
                cylinder(d1 = RING_HOLE_D, d2 = RING_HOLE_D + 1.8, h = 0.8 + EPS);
            translate([0, sy, -EPS])
                cylinder(d1 = RING_HOLE_D + 1.8, d2 = RING_HOLE_D, h = 0.8 + EPS);
        }

        // Recessed 12mm thermal label bay centered between ring holes
        translate([-label_w / 2, -label_l / 2, base_t + rib_h - label_depth])
            cube([label_w, label_l, label_depth + EPS]);

        // Decorative aviation traction grooves on end armor caps
        for (sy = [-64, -58, 58, 64]) {
            translate([-5.5, sy - 0.9, base_t + rib_h - 0.7])
                cube([11.0, 1.8, 0.7 + EPS]);
        }

        // Top lanyard hole cleanly inside flat base bay (clear of armor cap)
        translate([0, bar_len / 2 - 8.5, -EPS])
            cylinder(d = 4.5, h = base_t + rib_h + 2 * EPS);
    }
}

spine_plate_armored();
