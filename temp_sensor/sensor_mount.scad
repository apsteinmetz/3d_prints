// ============================================================
// Sensor mount - two pieces, toolless sliding dovetail
// Derived from sliding-screen-catch/2-piece (catch_mount.scad and
// catch_lower.scad), with the catch's leg, root fillet and foot removed
// so the underside of the base is one flat, smooth face for the sensor.
//
//   mount - screws to the surface above with one countersunk screw
//           (beveled flat head, 3/8 in = 9.525 mm across the top, 82 deg).
//           Dovetail channel on its underside, open at both ends.
//   base  - flat plate with a full-width dovetail tongue on top; slides
//           into the mount from either end until both detent bumps click.
//
// Thickness is cut as far as practical for PLA: thinner base plate,
// shallower dovetail (same flank angle and clearance as the tested catch),
// and only screw_meat of material over the countersink. The countersink
// is the one dimension that can't shrink - it sets most of the mount.
//
// Coordinates (installed): origin at the base plate centre, bottom face
// of the base at z = 0, Z up toward the mounting surface. The base slides
// in along X.
//
// Print: base plate-down (smooth face on the bed, tongue up - flanks
// overhang ~27 deg, no support); mount frame-face down, channel up.
// Render with part = "print" (copies sets on one plate), "base", "mount" or
// "assembly" (explode > 0 to separate).
// ============================================================

part    = "print";   // "print", "base", "mount", "assembly"
explode = 0;         // assembly only: lift the mount this far
copies  = 2;         // print only: base + mount sets on the plate, in a column along Y

$fn = 64;

// ---- Plates ----
plate_w      = 25;   // X, along the slide
plate_d      = 30;   // Y
plate_t      = 2;    // base plate thickness under the tongue (catch used 3) // guess

// ---- Dovetail joint ----
// Shallower than the catch's 4 mm; flank angle (2 mm per side over 4 mm
// height) and clearance kept from the tested catch.
dt_h         = 3;    // tongue height // guess
dt_w_bot     = 14;   // tongue width at the base plate (narrow)
dt_w_top     = dt_w_bot + dt_h;  // tongue width at its top (wide), same flank angle as the catch
dt_clear     = 0.2;  // clearance per side (0.2 tested on the catch)

// ---- Snap detent (bump/dimple pair at each of +-det_x) ----
det_x        = 8;    // moved out from 7 to keep the dimples clear of the larger countersink
det_r        = 1.5;  // bump sphere radius
det_h        = 0.6;  // bump height above the tongue top (0.4 mm interference, tested on the catch)

// ---- Screw: beveled (countersunk) flat head ----
screw_head_d    = 25.4 * 3/8;  // 9.525 mm, head diameter at its top
screw_csk_angle = 82;          // included angle, US imperial flat heads
screw_csk_clear = 0.25;        // extra radius on the countersink, so the head sits ~0.3 mm below the channel ceiling // guess
screw_d         = 4.5;         // shank clearance hole (#8; use ~5.0 for #10) // guess
screw_meat      = 1.2;         // solid material between countersink bottom and mounting face (6 layers at 0.2) // guess

// ---- Derived ----
csk_d        = screw_head_d + 2 * screw_csk_clear;                       // ~10.03
csk_depth    = (csk_d - screw_d) / 2 / tan(screw_csk_angle / 2);         // ~3.18
mount_t      = dt_h + dt_clear + csk_depth + screw_meat;                 // ~7.58
total_t      = plate_t + mount_t;                                        // ~9.58
tongue_top_z = plate_t + dt_h;
ceil_z       = tongue_top_z + dt_clear;  // channel ceiling, where the screw head sits

echo(str("countersink depth = ", csk_depth, " mm, mount_t = ", mount_t,
         " mm, assembled thickness = ", total_t, " mm"));
assert(abs(det_x) - det_r - 0.1 > csk_d / 2 + 0.5,
       "detent dimples run into the countersink - increase det_x");
assert(det_x + det_r < plate_w / 2, "detent bumps past the plate end");

// Trapezoid (narrow at z=0, wide at z=h) in the Y-Z plane, extruded along +X.
module dovetail(w_bot, w_top, h, len) {
    rotate([90, 0, 90])
        linear_extrude(len)
            polygon([[-w_bot/2, 0], [w_bot/2, 0], [w_top/2, h], [-w_top/2, h]]);
}

// ================= Base (was catch_lower, no leg/foot) =================

module base_plate() {
    translate([-plate_w/2, -plate_d/2, 0]) cube([plate_w, plate_d, plate_t]);
}

module tongue() {
    translate([-plate_w/2, 0, plate_t - 0.01])
        dovetail(dt_w_bot, dt_w_top, dt_h + 0.01, plate_w);
    for (x = [-det_x, det_x])
        intersection() {
            translate([x, 0, tongue_top_z - (det_r - det_h)]) sphere(det_r);
            translate([x - det_r, -det_r, tongue_top_z - 0.01])
                cube([2*det_r, 2*det_r, det_h + 0.01]);
        }
}

module sensor_base() {
    union() { base_plate(); tongue(); }
}

// ================= Mount (was catch_mount) =================

module mount_body() {
    translate([-plate_w/2, -plate_d/2, plate_t]) cube([plate_w, plate_d, mount_t]);
}

// Through the full plate width, open at both ends.
module channel() {
    translate([-plate_w/2 - 1, 0, plate_t - 0.01])
        dovetail(dt_w_bot + 2*dt_clear,
                 dt_w_top + 2*dt_clear + 2*dt_clear * (dt_w_top - dt_w_bot) / (2*dt_h),
                 dt_h + dt_clear + 0.01,
                 plate_w + 2);
}

module screw_hole() {
    translate([0, 0, ceil_z - 1]) cylinder(d = screw_d, h = mount_t + 2);
    // countersink cone, opening downward into the channel ceiling
    translate([0, 0, ceil_z - 0.01])
        cylinder(d1 = csk_d, d2 = screw_d, h = csk_depth + 0.01);
}

module detent_dimples() {
    for (x = [-det_x, det_x])
        translate([x, 0, ceil_z - (det_r - det_h) + 0.1]) sphere(det_r + 0.1);
}

module sensor_mount_top() {
    difference() {
        mount_body();
        channel();
        screw_hole();
        detent_dimples();
    }
}

// ================= Output =================

gap = 4;   // between parts on the print plate

module mount_print() {   // mounting face down on the bed
    translate([0, 0, total_t]) rotate([180, 0, 0]) sensor_mount_top();
}

if (part == "base") sensor_base();
else if (part == "mount") mount_print();
else if (part == "assembly") {
    color("SteelBlue") sensor_base();
    color("Orange", 0.8) translate([0, 0, explode]) sensor_mount_top();
}
else {   // "print": copies sets, each a base and a mount side by side
    for (i = [0 : copies - 1])
        translate([0, (i - (copies - 1)/2) * (plate_d + gap), 0]) {
            translate([-(plate_w + gap)/2, 0, 0]) sensor_base();
            translate([ (plate_w + gap)/2, 0, 0]) mount_print();
        }
}
