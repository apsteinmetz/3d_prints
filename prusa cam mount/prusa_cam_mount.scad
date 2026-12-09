// Prusa cam mount: a flat base with two uprights whose vertical slots hold a
// small square camera PCB on edge. The PCB slides down into the slots from the
// top and stops on the slot floors, slot_floor above the base, leaving room
// under it for a connector on its bottom edge.
//
// Coordinate system: x = across the PCB (its 25.2 mm width), y = through the
// PCB (the camera faces -y, the front), z = up. The base sits on z = 0, centred
// on x = 0, y = 0.
// In use: base flat on a surface, PCB in the slots leaning `tilt` degrees
// forward (top toward -y), so the camera points slightly down.
// Prints as shown, base down, no supports (the uprights lean 15 deg, well under 45).

/* [PCB] */
pcb_w     = 25.2;   // PCB width, across the slots
pcb_h     = 25;     // PCB height, standing in the slots
pcb_t     = 1.6;    // PCB thickness
header_w  = 22;     // cable header width along the PCB bottom edge (centred, guess)

/* [Fit] */
slot_clear_t = 0.2; // clearance per side through the PCB thickness
slot_clear_w = 0.2; // clearance per side at each PCB edge (slot bottom)
header_clear = 0.4; // guess: clearance per side between the header and the uprights

/* [Mount] */
base_l       = 25;  // base length along y (through the PCB)
base_t       = 3;   // base thickness
upright_wall = 2.5; // guess: material behind each slot bottom
upright_l    = 8;   // upright length along y, centred on the slot
slot_floor   = 3;   // slots end this far above the base; the PCB stops here
slot_h       = 23;  // slot length along the tilt, slot floor to top of upright
tilt         = 15;  // slots lean this many degrees toward -y (front), so the camera looks down
lead_in      = 0.6; // chamfer at the top of each slot for easy insertion

// Derived
slot_w      = pcb_t + 2 * slot_clear_t;       // slot width (y)
slot_span   = pcb_w + 2 * slot_clear_w;       // slot bottom to slot bottom (x)
inner_gap   = header_w + 2 * header_clear;    // clear opening between uprights: the header must pass
slot_depth  = (slot_span - inner_gap) / 2;    // how far each slot goes into its upright
grip        = (pcb_w - inner_gap) / 2;        // PCB edge held in each slot
upright_t   = slot_depth + upright_wall;      // upright thickness (x)
upright_h   = slot_floor + slot_h;            // upright length along the tilt, from the base top
pivot_y     = upright_h / 2 * sin(tilt);      // tilt pivot, so the uprights' mid-height sits over the base centre
foot        = base_t / cos(tilt) + upright_l / 2 * tan(tilt) + 1; // upright extension into the base
total_h     = base_t + upright_h * cos(tilt) + upright_l / 2 * sin(tilt); // highest point (back top corner)
front_y     = pivot_y - upright_h * sin(tilt) - upright_l / 2 * cos(tilt); // frontmost point of the uprights
base_w      = slot_span + 2 * upright_wall;   // base width (x)

assert(upright_l <= base_l, "uprights longer than the base");
assert(upright_l >= slot_w + 2 * lead_in + 2, "uprights too short around the slot");
assert(grip >= 1, "too little PCB edge in each slot");
assert(tilt >= 0 && tilt <= 45, "tilt beyond 45 degrees needs supports");
assert(front_y >= -base_l / 2, "tilted uprights overhang the base front");
assert(upright_h <= slot_floor + pcb_h, "uprights taller than the PCB");
echo(base_w = base_w, base_l = base_l, total_h = total_h, front_y = front_y,
     slot_w = slot_w, inner_gap = inner_gap, slot_depth = slot_depth, grip = grip);

$fn = 32;

module base() {
    translate([-base_w / 2, -base_l / 2, 0]) cube([base_w, base_l, base_t]);
}

// Tilt frame for the uprights, slots and PCB: origin on the top of the base,
// z along the slots, leaning tilt degrees toward -y (the front).
module tilted() {
    translate([0, pivot_y, base_t]) rotate([tilt, 0, 0]) children();
}

// One upright on the +x side (mirrored for -x), without its slot. It reaches
// down below the base top so the tilted foot is solid, then is cut off at z = 0.
module upright() {
    intersection() {
        tilted()
            translate([inner_gap / 2, -upright_l / 2, -foot])
                cube([upright_t, upright_l, upright_h + foot]);
        translate([-base_w, -base_l, 0]) cube([2 * base_w, 2 * base_l, 2 * total_h]);
    }
}

// The slot in the +x upright, with a lead-in chamfer at the top (tilt frame).
module slot() {
    e = 0.01;
    tilted() {
        translate([inner_gap / 2 - e, -slot_w / 2, slot_floor])
            cube([slot_depth + e, slot_w, slot_h + e]);
        // lead-in: widen the slot mouth by lead_in per side at the top
        hull() {
            translate([inner_gap / 2 - e, -slot_w / 2, upright_h - lead_in])
                cube([slot_depth + e, slot_w, e]);
            translate([inner_gap / 2 - e, -slot_w / 2 - lead_in, upright_h])
                cube([slot_depth + e, slot_w + 2 * lead_in, e]);
        }
    }
}

module mount() {
    difference() {
        union() {
            base();
            for (m = [0, 1]) mirror([m, 0, 0]) upright();
        }
        for (m = [0, 1]) mirror([m, 0, 0]) slot();
    }
}

// Ghost of the PCB for checking the fit.
module pcb() {
    color("green", 0.6)
        tilted() translate([-pcb_w / 2, -pcb_t / 2, slot_floor]) cube([pcb_w, pcb_t, pcb_h]);
}

part = "print"; // ["print", "assembly"]

if (part == "assembly") { mount(); %pcb(); }
else mount();
