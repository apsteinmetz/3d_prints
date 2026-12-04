// Snap-in switch plate with four latching posts
// Reverse-engineered from photos (ruler for scale). All dimensions in mm.
// Measurements from photos are approx. +/-0.5 mm -- check with calipers
// and adjust the parameters below before printing.

$fn = 48;

// ---------- Plate ----------
plate_w      = 22.5;   // width (short side)
plate_l      = 61.5;   // length (long side)
plate_t      = 2.5;    // thickness
face_chamfer = 0.8;    // bevel on the underside (visible face) edges

// ---------- Latch posts (4x, one at each corner, along the long edges) ----------
post_len     = 5.0;    // length of each post along the plate's long edge, at the base
post_len_top = 3.0;    // length of each post at the top (posts taper symmetrically)
post_t       = 2.0;    // wall thickness of post
post_h       = 8.0;    // height of post above top of plate (incl. hook)
post_inset_y = 4.5;    // distance from plate end to start of post
post_inset_x = 0.0;    // distance from plate long edge to outer face of post

hook_out     = 1.2;    // how far the barb sticks out past the post
hook_bottom  = 5.5;    // height of barb's catching (flat) underside above plate
hook_flat    = 0.4;    // short vertical land on the barb tip

// ======================================================================

module plate() {
    // chamfered bottom edges, square top edges
    hull() {
        translate([-(plate_w/2 - face_chamfer), -(plate_l/2 - face_chamfer), 0])
            cube([plate_w - 2*face_chamfer, plate_l - 2*face_chamfer, 0.01]);
        translate([-plate_w/2, -plate_l/2, face_chamfer])
            cube([plate_w, plate_l, plate_t - face_chamfer]);
    }
}

// Profile in local XZ: x=0 is inner face of post, +x points outward.
module latch_profile() {
    polygon([
        [0, 0],
        [post_t, 0],
        [post_t, hook_bottom],
        [post_t + hook_out, hook_bottom],
        [post_t + hook_out, hook_bottom + hook_flat],
        [post_t, post_h],          // sloped lead-in up to top of post
        [0, post_h]
    ]);
}

// Side profile in local YZ: trapezoid, post_len at base -> post_len_top at top
module taper_profile() {
    d = (post_len - post_len_top) / 2;
    polygon([[0, 0], [post_len, 0], [post_len - d, post_h], [d, post_h]]);
}

module latch() {
    intersection() {
        // hook cross-section extruded along +Y
        rotate([90, 0, 0]) translate([0, 0, -post_len])
            linear_extrude(post_len) latch_profile();
        // taper, extruded along +X through the full post + hook
        translate([-1, 0, 0]) rotate([90, 0, 90])
            linear_extrude(post_t + hook_out + 2) taper_profile();
    }
}

module latches() {
    for (sx = [-1, 1], sy = [-1, 1]) {
        y0 = sy < 0 ? -plate_l/2 + post_inset_y
                    :  plate_l/2 - post_inset_y - post_len;
        x_outer = plate_w/2 - post_inset_x;
        translate([0, 0, plate_t])
        if (sx > 0)
            translate([x_outer - post_t, y0, 0]) latch();
        else
            translate([-x_outer + post_t, y0, 0]) mirror([1, 0, 0]) latch();
    }
}

module switch_plate() {
    plate();
    latches();
}

switch_plate();
