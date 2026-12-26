// octa-qrh Shared Parametric Constants & Helpers
// License: CC BY-SA 4.0
// All dimensions in millimeters (mm), matched 1:1 with manuals/shared/octa-theme.typ.

// Core sheet & pouch geometry
A5_W         = 148.0;
A5_H         = 210.0;
LAM_W        = 154.0;   // Standard A5 laminating pouch width (3mm border/side)
LAM_H        = 216.0;   // Standard A5 laminating pouch height (3mm border/side)
CHAMFER_LEG  = 20.0;    // 45-degree corner cut leg length (leaves 170mm straight spine)

// ISO 838 2-ring binder spacing (also compatible with standard European punches)
RING_PITCH_2 = 80.0;    // Center-to-center distance between ring holes
RING_HOLE_D  = 6.4;     // Clearance for binder rings & Chicago screws
RING_INSET   = 10.5;    // Hole center distance from binding edge

// Printer / CSG tolerances
TOL          = 0.25;    // General FDM sliding/drop-in clearance
EPS          = 0.05;    // Boolean overlap to guarantee clean manifold STL exports
$fn          = 48;

// 2D octagon polygon with equal 45-degree chamfers centered at (0,0)
module chamfered_rect_2d(w, h, c) {
    hw = w / 2;
    hh = h / 2;
    polygon(points = [
        [-hw + c, -hh],
        [ hw - c, -hh],
        [ hw,     -hh + c],
        [ hw,      hh - c],
        [ hw - c,  hh],
        [-hw + c,  hh],
        [-hw,      hh - c],
        [-hw,     -hh + c]
    ]);
}

// 3D chamfered plate centered in X/Y, sitting flat on Z=0
module chamfered_plate(w, h, t, c) {
    linear_extrude(height = t)
        chamfered_rect_2d(w, h, c);
}

// Vertical slot centered at (0,0) along X axis
module slot_2d(length, width) {
    r = width / 2;
    hull() {
        translate([-length/2 + r, 0]) circle(r = r);
        translate([ length/2 - r, 0]) circle(r = r);
    }
}

// Countersunk screw hole cutting downward from Z = h_total
module countersunk_hole(d_shaft = 4.4, d_head = 8.6, h_total = 6.0, h_head = 2.4) {
    translate([0, 0, -EPS])
        cylinder(d = d_shaft, h = h_total + 2 * EPS);
    translate([0, 0, h_total - h_head])
        cylinder(d1 = d_shaft, d2 = d_head, h = h_head + EPS);
}
