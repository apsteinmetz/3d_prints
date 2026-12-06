// Temperature sensor case, COMPACT version: Adafruit Feather ESP32-S2 + LP803860 2000mAh LiPo
// The battery is taped to the underside of the lid and hangs over the Feather,
// so the case footprint is sized to the battery.
// Two parts: case (box) and a recessed, flush lid. No screws anywhere:
// - the Feather snaps in: pegs on the standoffs locate it, four spring clips hold it down;
// - the lid snaps on: a spring tab at each end hooks into a window in the end wall.
// The SHT40 sensor stays outside; its STEMMA QT cable passes through a wall hole.
//
// Orientation in use: the case stands on its USB-C end, so that end is the BOTTOM and the far
// end is the top. The long walls are the sides; seen from the lid, the LEFT side is the back
// wall (+y) and the RIGHT side is the front wall (y = 0, with the sensor hole).
// The code keeps its plan-view names: x along the length from the USB-C end ("left" wall in
// code = bottom), y across, z up from the floor.
//
// Units: mm.  Default `part = "both"` puts case and lid side by side (the .stl print layout);
// set it to "case", "lid" or "assembly" for one part or the assembled view.
// `copies` repeats "both", "case" or "lid" on the plate in a grid `columns` wide
// (e.g. openscad -D copies=4 -D columns=2 ...). The assembly view is always one copy.

part = "both";
copies  = 1;           // number of items (case+lid sets, cases or lids) on the plate
columns = 1;           // items per row along X; rows go along +Y
plate_gap = 10;        // space between parts on the plate

/* ---------------- Components ---------------- */
// LiPo battery LP803860: 8.0 x 38 x 60 mm
batt_l = 60;
batt_w = 38;
batt_h = 8;

// Adafruit Feather ESP32-S2
fe_l = 50.8;           // 2.0"
fe_w = 22.86;          // 0.9"
fe_t = 1.6;            // PCB thickness
fe_hole_dx = 45.72;    // mounting hole spacing along length (1.8")
fe_hole_dy = 17.78;    // mounting hole spacing across width (0.7")
fe_hole_inset = (fe_l - fe_hole_dx) / 2;   // 2.54 mm

/* ---------------- Case ---------------- */
wall   = 2;
floor_t = 2;
// Interior height is built up from the stack under the lid
pcb_clear = 6.5;       // PCB top to battery bottom (connectors, STEMMA QT plug)
tape_t    = 0.5;       // double-sided tape under the lid
corner_r = 3;          // outer vertical edge radius
clr    = 0.5;          // general clearance

// Feather standoffs, each with a locating peg that drops into a Feather mounting hole (2.5 mm)
standoff_h  = 4;       // height above floor
standoff_d  = 4.2;     // keeps clear of the clip slots in the floor
peg_d       = 2.1;
peg_h       = 1.4;     // a little less than the PCB thickness

// Snap clips: horizontal spring arms along the Feather's long edges. Each arm is fixed to the floor
// at one end; the free end carries a hook over the PCB edge. A slot through the floor under the free
// length lets the arm flex sideways, so it bends within the print layers (strong in PLA).
// Hooks sit over the header pads (no headers soldered), clear of the corner parts and the cable hole.
clip_tip_x  = 16;      // hook tip from each Feather end, along the board
clip_free   = 12;      // flexing length of the arm
clip_root   = 3;       // length fused to the floor
clip_t      = 1.5;     // arm thickness
clip_gap    = 0.3;     // arm inner face to PCB edge
clip_hook   = 0.7;     // hook overhang onto the PCB top
clip_hook_w = 3;       // hook length along the arm
clip_zclr   = 0.1;     // hook underside above PCB top
slot_gap    = 0.5;     // floor slot clearance around the free arm

// Corner posts on opposite corners (formerly the lid screw posts): they support the lid
// and set the space at each end of the battery where the lid tabs hang.
post_size    = 8.5;    // square corner post footprint (inside walls)

// Lid
// The lid is recessed: it drops inside the walls, flush with the rim, and rests
// on the corner posts plus a ledge around the inside of the walls.
lid_t     = 3.5;       // plate thickness
lid_clr   = 0.3;       // gap between lid edge and inner wall
ledge_w   = 1.5;       // width of the ledge the lid rests on; 45-deg chamfer underneath

// Lid snap tabs: one hangs from each end of the lid, against the end wall (the ledge is notched
// there). Its hook clicks into a window through the wall. To open, push a small screwdriver up
// into the window under the hook: the sloped hook face cams the tab inward and lifts that end.
tab_len   = 14;        // tab length below the lid underside
tab_t     = 1.2;       // tab thickness
tab_w     = 6;         // tab width along the wall
tab_hook  = 0.8;       // hook depth into the window
tab_lead  = 2;         // hook height: 0.5 mm flat tip + sloped lead-in below it
tab_play  = 0.1;       // window top above the hook's catch face
// Left tab centre along the end wall (interior y): between the Feather and the back-left post,
// clear of the USB-C plug and battery connector. The right tab is point-symmetric to it.
tab_y     = 29.8;

// Lettering cut into the lid top, one string per line, reading upright with the USB-C end down.
// The lid is printed top-down, so the lettering is engraved into the bed face.
label_lines   = ["Firebox Heat", "Temp. Sensor"];
label_font    = "Liberation Sans:style=Bold";
label_size    = 8;    // nominal; the block is then scaled to fit label_margin
label_spacing = 1.4;   // line pitch as a multiple of label_size
label_depth   = 0.6;   // engraving depth (3 layers at 0.2 mm)
label_rot     = -90;   // degrees, counter-clockwise seen from above; -90 = upright with USB-C end down
label_margin  = 5;     // clear space from the longest line to each lid edge

// Openings
usb_w = 13;            // USB-C opening (room for plug overmold)
usb_h = 7.5;
usb_r = 2;
wire_hole_d = 7;       // STEMMA QT cable (JST-SH plug passes through)
wire_hole_x = 23.5;    // along the front (long side) wall, from inner left (USB-C) wall
wire_hole_z = 11.75;   // above case bottom, between PCB and battery

// Small labels engraved into the outside of the walls, between each opening and the lid rim.
// Each reads normally when its wall is viewed face-on with the lid edge at the top.
wall_label_font  = "Liberation Sans:style=Bold";
wall_label_size  = 3.5;
wall_label_depth = 0.6;   // into the 2 mm wall
wall_label_z     = 20;    // "Sensor" label centre above the case bottom
wall_label_gap   = 1.0;   // "USB-C" and "Lid": clear space from the top of the opening to the letters

// Ventilation slots through the left side (back wall), across the wall height, beside the Feather.
// Long axis vertical as printed, so each slot's top is a short 2 mm bridge.
vent_n   = 3;
vent_w   = 2;          // slot width (along the case length)
vent_len = 10;         // slot length (floor-to-lid direction)
vent_z   = 4;          // bottom of the slots above the case bottom (top at 14, under the battery)
vent_pitch = 6;        // centre-to-centre spacing
vent_x   = 25.9;       // centre of the middle slot from the inner USB-C wall (Feather centre)

/* ---------------- Layout (interior coordinates, origin = inner front-left corner on floor) ---------------- */
// Feather along the front wall, USB-C end against the left wall.
fe_x = 0.5;            // PCB edge gap to left inner wall (USB-C sits at the wall)
fe_y = 3;              // room for the front clips to flex toward the wall
// Battery on the lid underside, between the two corner posts and inside the lid ledge.
batt_x = post_size + clr;
batt_y = ledge_w + clr;

in_l = batt_l + 2*(post_size + clr);
in_w = batt_w + 2*(ledge_w + clr);
inner_h = standoff_h + fe_t + pcb_clear + batt_h + tape_t;

out_l = in_l + 2*wall;
out_w = in_w + 2*wall;
out_h = floor_t + inner_h + lid_t;   // top rim; lid top is flush with it
ledge_z = out_h - lid_t;              // top of ledge/posts = underside of lid

// Corner posts on opposite corners: front-right and back-left (interior coords)
post_corners = [[in_l - post_size, 0], [0, in_w - post_size]];

// Feather mounting holes (interior coords)
fe_holes = [for (i = [0,1], j = [0,1])
            [fe_x + fe_hole_inset + i*fe_hole_dx, fe_y + (fe_w - fe_hole_dy)/2 + j*fe_hole_dy]];

pcb_top_z = floor_t + standoff_h + fe_t;      // world z of PCB top
usb_z = pcb_top_z + 1.6;                      // USB-C receptacle centre (3.2 mm tall)

$fn = 48;
eps = 0.01;

batt_z = ledge_z - tape_t - batt_h;   // world z of battery bottom (hangs from lid)

echo(str("Compact case: ", out_l, " x ", out_w, " x ", out_h, " mm"));

/* ---------------- Helpers ---------------- */
module rounded_box(l, w, h, r) {
    hull() for (x = [r, l - r], y = [r, w - r])
        translate([x, y, 0]) cylinder(r = r, h = h);
}

module rounded_rect_x(w, h, r, depth) {  // slot in YZ plane, extruded along X
    rotate([0, 90, 0]) linear_extrude(depth)
        offset(r) square([h - 2*r, w - 2*r], center = true);
}

// interior -> world
module at_in(p, z = 0) translate([wall + p[0], wall + p[1], z]) children();

/* ---------------- Case ---------------- */
module case_body() {
    feather_clips();
    difference() {
        union() {
            difference() {
                rounded_box(out_l, out_w, out_h, corner_r);
                at_in([0, 0], floor_t) cube([in_l, in_w, out_h]);
            }
            // corner posts
            for (c = post_corners)
                at_in(c, floor_t - eps) cube([post_size, post_size, ledge_z - floor_t + eps]);
            lid_ledge();
            // Feather standoffs with locating pegs
            for (h = fe_holes) at_in(h, floor_t - eps) {
                cylinder(d = standoff_d, h = standoff_h + eps);
                translate([0, 0, standoff_h]) {
                    cylinder(d = peg_d, h = peg_h - 0.4 + eps);
                    translate([0, 0, peg_h - 0.4]) cylinder(d1 = peg_d, d2 = peg_d - 0.6, h = 0.4);
                }
            }
        }
        // lid tab windows and ledge notches
        lid_tabs(case_cuts = true);
        // floor slots under the clip arms
        feather_clips(slots = true);
        // USB-C opening, left wall, centred on the Feather
        translate([-1, wall + fe_y + fe_w/2, usb_z])
            rounded_rect_x(usb_w, usb_h, usb_r, wall + 2);
        // Ventilation slots, left side (back wall)
        for (i = [0 : vent_n - 1])
            hull() for (z = [vent_z + vent_w/2, vent_z + vent_len - vent_w/2])
                translate([wall + vent_x + (i - (vent_n - 1)/2) * vent_pitch, wall + in_w - 1, z])
                    rotate([-90, 0, 0]) cylinder(d = vent_w, h = wall + 2);
        wall_labels();
        // Sensor cable hole, front wall (right side in use)
        translate([wall + wire_hole_x, -1, wire_hole_z])
            rotate([-90, 0, 0]) cylinder(d = wire_hole_d, h = wall + 2);
    }
}

// Four snap clips, two per long edge of the Feather, arms running toward the board ends.
// Local frame: x along the arm from the hook tip (0) toward the root, y outward from the PCB edge.
module clip_local(slots) {
    hz = pcb_top_z + clip_zclr;                  // hook underside
    top = hz + 0.4 + 1.5;                       // 0.4 mm hook lip + chamfer rise
    len = clip_free + clip_root;
    if (slots)
        translate([-slot_gap, clip_gap - slot_gap, -1])
            cube([clip_free + slot_gap, clip_t + 2*slot_gap, floor_t + 1 + eps]);
    else {
        translate([0, clip_gap, 0]) cube([len, clip_t, top]);
        // hook: flat underside, chamfered top so the PCB pushes the arm out as it goes down
        rotate([90, 0, 90]) linear_extrude(clip_hook_w)
            polygon([[clip_gap + eps, hz], [-clip_hook, hz], [-clip_hook, hz + 0.4],
                      [clip_gap + eps, top]]);
    }
}

module feather_clips(slots = false) {
    for (side = [0, 1], end = [0, 1]) {
        tip_x = end == 0 ? clip_tip_x : fe_l - clip_tip_x;
        edge_y = side == 0 ? fe_y : fe_y + fe_w;
        at_in([fe_x + tip_x, edge_y])
            mirror([end == 0 ? 1 : 0, 0, 0]) mirror([0, side == 0 ? 1 : 0, 0])
                clip_local(slots);
    }
}

// Lid snap tabs. Local frame: u = distance in from the end wall's inner face (outward is -u),
// v along the wall, z from the lid underside (world z = ledge_z + z for the case cuts).
module tab_local(case_cuts) {
    cz = -tab_len + tab_lead;                   // hook catch face
    if (case_cuts) {
        // window through the wall: from below the tab tip (screwdriver access) up to the catch face
        translate([-wall - 1, -tab_w/2 - 0.5, ledge_z - tab_len - 1.5])
            cube([wall + 1 + eps, tab_w + 1, tab_len + cz + 1.5 + tab_play]);
        // notch in the ledge so the tab sits against the wall
        translate([-eps, -tab_w/2 - 0.5, ledge_z - ledge_w - 1])
            cube([ledge_w + 2*eps, tab_w + 1, ledge_w + 1 + eps]);
    } else {
        translate([lid_clr, -tab_w/2, -tab_len]) cube([tab_t, tab_w, tab_len + eps]);
        // hook: flat catch face on top, sloped lead-in underneath
        rotate([90, 0, 0]) linear_extrude(tab_w, center = true)
            polygon([[lid_clr + eps, cz], [-tab_hook, cz], [-tab_hook, cz - 0.5],
                     [lid_clr + eps, -tab_len]]);
    }
}

module lid_tabs(case_cuts = false) {
    at_in([0, tab_y]) tab_local(case_cuts);
    at_in([in_l, in_w - tab_y]) mirror([1, 0, 0]) tab_local(case_cuts);
}

// Engraved wall labels. Each is placed on the outer face named by `face`
// ("front", "usb_end" = x = 0, "top_end" = x = out_l) at position p along that face (world coords).
module wall_label(txt, face, p, z = wall_label_z) {
    d = wall_label_depth;
    module t() linear_extrude(d + 1)
        text(txt, size = wall_label_size, font = wall_label_font, halign = "center", valign = "center");
    if (face == "front")        translate([p, d, z]) rotate([90, 0, 0]) t();
    else if (face == "usb_end") translate([d, p, z]) rotate([90, 0, -90]) t();
    else if (face == "top_end") translate([out_l - d, p, z]) rotate([90, 0, 90]) t();
}

module wall_labels() {
    // centre height for capital letters sitting wall_label_gap above an opening's top
    function above(top) = top + wall_label_gap + wall_label_size/2;
    usb_top = usb_z + usb_h/2;
    window_top = ledge_z - tab_len + tab_lead + tab_play;
    wall_label("Sensor", "front", wall + wire_hole_x);
    wall_label("USB-C", "usb_end", wall + fe_y + fe_w/2, above(usb_top));
    wall_label("Lid", "usb_end", wall + tab_y, above(window_top));
    wall_label("Lid", "top_end", wall + in_w - tab_y, above(window_top));
}

// Ledge ring inside the walls; its underside is a 45-degree chamfer.
module lid_ledge() {
    difference() {
        at_in([0, 0], ledge_z - ledge_w - eps) cube([in_l, in_w, ledge_w + eps]);
        hull() {
            at_in([0, 0], ledge_z - ledge_w - 2*eps) cube([in_l, in_w, eps]);
            at_in([ledge_w, ledge_w], ledge_z - eps) cube([in_l - 2*ledge_w, in_w - 2*ledge_w, 2*eps]);
        }
    }
}

/* ---------------- Lid ---------------- */
// Flat plate that fits inside the walls, with the snap tabs hanging below it.
// Modelled top-up (underside at z = 0); printed upside down, lettering on the bed (see lid_print).
module lid_body() {
    lid_tabs();
    lid_l = in_l - 2*lid_clr;
    lid_w = in_w - 2*lid_clr;
    difference() {
        at_in([lid_clr, lid_clr]) cube([lid_l, lid_w, lid_t]);
        // engraved label, centred on the lid
        n = len(label_lines);
        at_in([in_l/2, in_w/2], lid_t - label_depth)
            rotate([0, 0, label_rot])
                linear_extrude(label_depth + 1)
                  // scale the whole block so the longest line spans the lid less margins
                  resize([(abs(sin(label_rot)) > 0.5 ? lid_w : lid_l) - 2*label_margin, 0], auto = true)
                    for (i = [0 : n - 1])
                        translate([0, ((n - 1)/2 - i) * label_size * label_spacing])
                            text(label_lines[i], size = label_size, font = label_font,
                                 halign = "center", valign = "center");
    }
}

// Lid in print orientation: top face on the bed, tabs pointing up.
module lid_print() translate([0, out_w, lid_t]) rotate([180, 0, 0]) lid_body();

/* ---------------- Reference models (assembly view only) ---------------- */
module battery_model()
    %at_in([batt_x, batt_y], batt_z) cube([batt_l, batt_w, batt_h]);
module feather_model()
    %at_in([fe_x, fe_y], floor_t + standoff_h) cube([fe_l, fe_w, fe_t]);

/* ---------------- Output ---------------- */
// Repeat the children `copies` times in a grid, `columns` per row, each cell `pitch` apart.
module plate_grid(pitch)
    for (i = [0 : copies - 1])
        translate([(i % columns) * pitch[0], floor(i / columns) * pitch[1], 0]) children();

cell_l = out_l + plate_gap;            // case or lid footprint plus gap (both are out_l x out_w or less)
cell_w = out_w + plate_gap;
if (part == "case") plate_grid([cell_l, cell_w]) case_body();
else if (part == "lid") plate_grid([cell_l, cell_w]) lid_print();
else if (part == "both") plate_grid([2*cell_l, cell_w]) {
    case_body();
    translate([cell_l, 0, 0]) lid_print();
}
else if (part == "assembly") {
    case_body();
    battery_model();
    feather_model();
    translate([0, 0, ledge_z]) lid_body();
}
