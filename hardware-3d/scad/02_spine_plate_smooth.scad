// octa-qrh 02 — Smooth Spine Reinforcing Bar
// License: CC BY-SA 4.0
// Zero supports required. Print flat on Z=0.
//
// Low-profile spine stiffener matching the 170mm flat binding edge of
// octagonal A5 pages with ISO 838 2-ring (80mm pitch) holes.

include <../lib/octa_params.scad>

bar_len      = 168.0; // Fits inside 170mm flat chamfered spine
bar_w        = 22.0;  // Compact width along binding margin
bar_t        = 3.2;   // Rigid yet pocket-friendly thickness
end_chamfer  = 4.0;
enable_6ring = false; // Set true to punch standard A5 6-ring pattern as well

module spine_plate_smooth() {
    difference() {
        // Main low-profile chamfered bar
        chamfered_plate(bar_w, bar_len, bar_t, end_chamfer);

        // Ring hole pattern (mutually exclusive to prevent hole overlap)
        if (enable_6ring) {
            // Standard A5 6-ring holes (19mm / 19mm / 70mm / 19mm / 19mm)
            for (sy = [-73, -54, -35, 35, 54, 73]) {
                translate([0, sy, -EPS])
                    cylinder(d = RING_HOLE_D, h = bar_t + 2 * EPS);
                translate([0, sy, bar_t - 0.8])
                    cylinder(d1 = RING_HOLE_D, d2 = RING_HOLE_D + 1.8, h = 0.8 + EPS);
                translate([0, sy, -EPS])
                    cylinder(d1 = RING_HOLE_D + 1.8, d2 = RING_HOLE_D, h = 0.8 + EPS);
            }
        } else {
            // Primary ISO 838 2-ring binder holes (80mm pitch)
            for (sy = [-RING_PITCH_2 / 2, RING_PITCH_2 / 2]) {
                translate([0, sy, -EPS])
                    cylinder(d = RING_HOLE_D, h = bar_t + 2 * EPS);
                // Smooth top & bottom entry chamfers so rings glide cleanly
                translate([0, sy, bar_t - 0.8])
                    cylinder(d1 = RING_HOLE_D, d2 = RING_HOLE_D + 1.8, h = 0.8 + EPS);
                translate([0, sy, -EPS])
                    cylinder(d1 = RING_HOLE_D + 1.8, d2 = RING_HOLE_D, h = 0.8 + EPS);
            }

            // Top lanyard / inspection-tag eyelet (2-ring mode only; 6-ring uses ±73mm)
            translate([0, bar_len / 2 - 9.0, -EPS])
                cylinder(d = 4.5, h = bar_t + 2 * EPS);
        }

        // Bottom alignment indicator notch (visual up/down cue)
        translate([0, -bar_len / 2 + 8.0, -EPS])
            linear_extrude(height = bar_t + 2 * EPS)
                slot_2d(8.0, 3.0);
    }
}

spine_plate_smooth();
