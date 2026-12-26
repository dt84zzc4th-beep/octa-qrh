// octa-qrh 04 — Wall / Rack-Side Binder Holster
// License: CC BY-SA 4.0
// Zero supports required. Print upright with bottom resting on Z=0.
//
// Drop-in U-channel pocket sized for a laminated octagonal A5 QRH binder
// with armored spine plates. Includes octagonal cover window, bottom dust
// slots, 4x countersunk M4 wall-mount holes, and 4x rack-rail zip-tie slots.

include <../lib/octa_params.scad>

inner_w = 158.0;  // Fits 154mm laminated A5 + clearance
inner_d = 34.0;   // Fits thick laminated manual + spine plates + caddy
holster_h = 96.0; // Holds lower half securely while leaving quick grab top
wall_t  = 3.6;
floor_t = 4.0;

outer_w = inner_w + 2 * wall_t;
outer_d = inner_d + 2 * wall_t;

module wall_mount_holster() {
    difference() {
        union() {
            // Solid outer pocket shell
            translate([-outer_w / 2, 0, 0])
                cube([outer_w, outer_d, holster_h]);

            // Reinforced backplate mounting ears (bottom chamfered visually at top)
            translate([-outer_w / 2, 0, holster_h - EPS])
                linear_extrude(height = 14.0 + EPS)
                    polygon(points = [
                        [0, 0],
                        [outer_w, 0],
                        [outer_w, wall_t],
                        [0, wall_t]
                    ]);
        }

        // Main interior binder cavity (open top)
        translate([-inner_w / 2, wall_t, floor_t])
            cube([inner_w, inner_d, holster_h + 16.0]);

        // Front octagonal viewing window (45° top corners — self-supporting!)
        translate([0, outer_d - wall_t - EPS, floor_t + 50.0])
            rotate([-90, 0, 0])
                linear_extrude(height = wall_t + 2 * EPS)
                    polygon(points = [
                        [-52, -32],
                        [ 52, -32],
                        [ 66, -18],
                        [ 66,  42],
                        [-66,  42],
                        [-66, -18]
                    ]);

        // Side lightening / quick-grip chamfered slots (zero supports)
        for (sx = [-outer_w/2 - EPS, outer_w/2 - wall_t - EPS]) {
            translate([sx, wall_t + inner_d/2, floor_t + 46.0])
                rotate([0, 90, 0])
                    linear_extrude(height = wall_t + 2 * EPS)
                        chamfered_rect_2d(52.0, 16.0, 6.0);
        }

        // 3x bottom dust / drainage slots
        for (dx = [-45, 0, 45]) {
            translate([dx, wall_t + inner_d / 2, -EPS])
                linear_extrude(height = floor_t + 2 * EPS)
                    slot_2d(26.0, 7.0);
        }

        // 4x countersunk M4 wall-mount holes on backplate (wide cone faces inside pocket y=wall_t)
        for (hx = [-58, 58]) {
            for (hz = [24, 96]) {
                translate([hx, 0, hz])
                    rotate([-90, 0, 0])
                        countersunk_hole(d_shaft = 4.5, d_head = 8.8, h_total = wall_t + EPS, h_head = 2.2);
            }
        }

        // 4x vertical zip-tie / hook-and-loop strap slots on backplate edges (5mm W x 18mm H)
        for (sx = [-outer_w/2 + 11.0, outer_w/2 - 11.0]) {
            for (sz = [26, 70]) {
                translate([sx, -EPS, sz])
                    rotate([-90, 0, 0])
                        linear_extrude(height = wall_t + 2 * EPS)
                            rotate([0, 0, 90])
                                slot_2d(18.0, 5.0);
            }
        }
    }
}

wall_mount_holster();
