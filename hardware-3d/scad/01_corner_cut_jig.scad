// octa-qrh 01 — 45-Degree Octagonal Corner Cutting Jig (Top-Mounted Press-Down)
// License: CC BY-SA 4.0
// Zero supports required. Print flat on Z=0.
//
// Usage:
//   1. Lay your A5 sheet (or pre-laminated pouch) flat on a self-healing mat.
//   2. Flip this jig UPSIDE-DOWN onto the corner so the 2.2mm outer registration
//      lips hug BOTH straight edges snugly against the mat.
//   3. Press down firmly on the solid flat grip body; guide a fresh craft knife
//      along the open 8mm-tall 45° diagonal fence.
//
// Parameters:
//   lamination_offset = 0.0 -> 20.0 mm chamfer (pre-cut paper BEFORE laminating)
//   lamination_offset = 3.0 -> 23.0 mm chamfer (trim pouch AFTER laminating)

include <../lib/octa_params.scad>

// User-tunable parameters
chamfer_leg       = CHAMFER_LEG; // 20.0 mm standard A5 chamfer leg
lamination_offset = 0.0;         // 0.0 for paper pre-cut; 3.0 for laminated pouch trim
wall_t            = 5.5;         // Outer registration fence thickness
body_t            = 8.0;         // Solid blade-guide / finger-stop thickness
lip_h             = 2.2;         // Downward paper-edge hugging lip height
plate_size        = 72.0;        // Overall L-jig footprint

cut_leg   = chamfer_leg + lamination_offset;
// Paper corner seats at (wall_t, wall_t). Cut line connects:
//   P1 = (wall_t + cut_leg, wall_t)
//   P2 = (wall_t, wall_t + cut_leg)
// Line equation: x + y = 2*wall_t + cut_leg
cut_sum   = 2 * wall_t + cut_leg;
cut_end   = cut_sum - wall_t;    // = wall_t + cut_leg (25.5mm at offset 0.0)

module corner_cut_jig() {
    difference() {
        union() {
            // Single connected solid L-block strictly on safe side of 45° cut line.
            // Straight diagonal cut edge runs exactly from P1=(cut_end, wall_t) to P2=(wall_t, cut_end).
            linear_extrude(height = body_t)
                polygon(points = [
                    [cut_end, 0],
                    [plate_size, 0],
                    [plate_size, wall_t + 16],
                    [wall_t + 16, plate_size],
                    [0, plate_size],
                    [0, cut_end],
                    [wall_t, cut_end],
                    [cut_end, wall_t]
                ]);

            // Raised outer L-registration lips (46.5mm straight fence on each axis!)
            translate([cut_end, 0, body_t - EPS])
                cube([plate_size - cut_end, wall_t, lip_h + EPS]);
            translate([0, cut_end, body_t - EPS])
                cube([wall_t, plate_size - cut_end, lip_h + EPS]);
        }

        // Safe far-corner hanging eyelet (>35mm away from blade guide edge)
        translate([plate_size - 12, 12, -EPS])
            cylinder(d = 5.5, h = body_t + lip_h + 2 * EPS);
    }
}

corner_cut_jig();
