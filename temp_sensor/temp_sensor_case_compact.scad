// Temperature sensor case, COMPACT version: Adafruit Feather ESP32-S2 + LP803860 2000mAh LiPo
// The battery is taped to the underside of the lid and hangs over the Feather,
// so the case footprint is sized to the battery.
// Two parts: case (box) and a recessed, flush lid, joined by two screws on opposite corners.
// The SHT40 sensor stays outside; its STEMMA QT cable passes through a wall hole.
//
// Units: mm.  Default `part = "both"` puts case and lid side by side (the .stl print layout);
// set it to "case", "lid" or "assembly" for one part or the assembled view.

part = "both";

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

// Feather standoffs (M2.5 holes on the Feather)
standoff_h  = 4;       // height above floor
standoff_d  = 5;
standoff_hole_d = 2.2; // pilot for M2.5 self-tapping screw (use 2.7 for clearance + nut)

// Lid screws (8.4 mm overall incl. 5.6 mm dia head; assumed ~M3)
screw_d      = 3;
screw_head_d = 5.6;
cbore_d      = screw_head_d + 0.4;  // vertical-sided counterbore
cbore_depth  = 2.25;
screw_clear_d = screw_d + 0.4;      // hole through lid
screw_pilot_d = 2.5;                // pilot hole in case posts (self-tapping M3)
screw_pilot_depth = 10;
screw_inset  = 4.25;                // screw centre from inner wall faces (keeps counterbore inside lid)
post_size    = 2*screw_inset;       // square corner post footprint (inside walls)

// Lid
// The lid is recessed: it drops inside the walls, flush with the rim, and rests
// on the screw posts plus a ledge around the inside of the walls.
lid_t     = 3.5;       // plate thickness (counterbore leaves 1.25 mm under head)
lid_clr   = 0.3;       // gap between lid edge and inner wall
ledge_w   = 1.5;       // width of the ledge the lid rests on; 45-deg chamfer underneath

// Lettering cut into the lid top, along the lid length, one string per line.
// The lid is printed top-up.
label_lines   = ["Firebox Heat", "Temp. Sensor"];
label_font    = "Liberation Sans:style=Bold";
label_size    = 8;    // nominal; the block is then scaled to fit label_margin
label_spacing = 1.4;   // line pitch as a multiple of label_size
label_depth   = 0.6;   // engraving depth (3 layers at 0.2 mm)
label_rot     = 0;    // degrees, counter-clockwise seen from above
label_margin  = 10;    // clear space from the longest line to each lid edge

// Openings
usb_w = 13;            // USB-C opening (room for plug overmold)
usb_h = 7.5;
usb_r = 2;
wire_hole_d = 7;       // STEMMA QT cable (JST-SH plug passes through)
wire_hole_x = 22;      // along the front wall, from inner left wall
wire_hole_z = 10.75;   // above case bottom, between PCB and battery

/* ---------------- Layout (interior coordinates, origin = inner front-left corner on floor) ---------------- */
// Feather along the front wall, USB-C end against the left wall.
fe_x = 0.5;            // PCB edge gap to left inner wall (USB-C sits at the wall)
fe_y = 1.5;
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

// Screw posts on opposite corners: front-right and back-left (interior coords)
screw_pts = [[in_l - screw_inset, screw_inset],
             [screw_inset, in_w - screw_inset]];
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
    difference() {
        union() {
            difference() {
                rounded_box(out_l, out_w, out_h, corner_r);
                at_in([0, 0], floor_t) cube([in_l, in_w, out_h]);
            }
            // corner screw posts
            for (c = post_corners)
                at_in(c, floor_t - eps) cube([post_size, post_size, ledge_z - floor_t + eps]);
            lid_ledge();
            // Feather standoffs
            for (h = fe_holes)
                at_in(h, floor_t - eps) cylinder(d = standoff_d, h = standoff_h + eps);
        }
        // lid screw pilot holes
        for (s = screw_pts)
            at_in(s, ledge_z - screw_pilot_depth) cylinder(d = screw_pilot_d, h = screw_pilot_depth + 1);
        // Feather standoff pilot holes
        for (h = fe_holes)
            at_in(h, floor_t + 0.6) cylinder(d = standoff_hole_d, h = standoff_h + 1);
        // USB-C opening, left wall, centred on the Feather
        translate([-1, wall + fe_y + fe_w/2, usb_z])
            rounded_rect_x(usb_w, usb_h, usb_r, wall + 2);
        // Sensor cable hole, front wall
        translate([wall + wire_hole_x, -1, wire_hole_z])
            rotate([-90, 0, 0]) cylinder(d = wire_hole_d, h = wall + 2);
    }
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
// Flat plate that fits inside the walls. Modelled and printed top-up:
// bottom on the bed, lettering and counterbores facing up.
module lid_body() {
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
        // screw clearance holes + vertical-sided counterbores
        for (s = screw_pts) {
            at_in(s, -1) cylinder(d = screw_clear_d, h = lid_t + 2);
            at_in(s, lid_t - cbore_depth) cylinder(d = cbore_d, h = cbore_depth + 1);
        }
    }
}

/* ---------------- Reference models (assembly view only) ---------------- */
module battery_model()
    %at_in([batt_x, batt_y], batt_z) cube([batt_l, batt_w, batt_h]);
module feather_model()
    %at_in([fe_x, fe_y], floor_t + standoff_h) cube([fe_l, fe_w, fe_t]);

/* ---------------- Output ---------------- */
if (part == "case") case_body();
else if (part == "lid") lid_body();
else if (part == "both") {
    case_body();
    translate([out_l + 10, 0, 0]) lid_body();
}
else if (part == "assembly") {
    case_body();
    battery_model();
    feather_model();
    translate([0, 0, ledge_z]) lid_body();
}
