// ---------------------------------------------------------------------------
// 3.5" PC bay caddy / front bezel for a CF-to-IDE adapter card
//   SCREWLESS VARIANT for the 52 x 37 mm adapter
//   ("CF-IDE44/2.0mm ADAPTER V.H2", the one with 4 assemble slots)
//
// The board drops straight down into a pocket and is held by four snap
// fingers, no screws. Shell, bezel, walls, floor and the four caddy mounting
// holes are identical to cf_ide_caddy_52x37.scad; only the board mount and
// the floor cut-out differ.
//
// HOW IT HOLDS THE BOARD
//   - Four support pads set the board height, so the CF socket still lines
//     up with the slot in the face.
//   - Two guide walls just outside the board's long edges locate it across
//     the caddy; the face plate stops it at the front.
//   - Four snap fingers, one outside each of the board's edge slots, hook
//     over the top of the board. Press the board down until they click.
//     They sit at the slots because that is where the board is guaranteed
//     clear top and bottom - those spots are meant to take a screw head.
//     A slit either side of each finger frees it from the guide wall, so it
//     can actually spring.
//   - Two backstop lugs behind the rear edge stop the board being driven
//     backwards when a CF card is pushed into the socket. They sit in the
//     outboard corners, clear of the right-angle IDE header: measured off
//     the photo that header leaves 4.0 mm of bare board at the -Y corner
//     and 4.6 mm at the +Y corner.
//   - The jumper relief is a clearance pocket over the jumper footprint on
//     the right-hand edge (-Y), cut through the guide wall and the rear
//     support pad.
//
// To get the board out again, spring the four fingers outward.
//
// Coordinate system is identical to the source STL:
//   +X = toward the BACK of the caddy (front face at X ~ 6)
//   +Y = across the width      (Y = -99.925 .. 4.051)
//   +Z = up                    (base at Z = 0)
// ---------------------------------------------------------------------------

$fn = 64;
EPS = 0.01;

// ============================== FRONT BEZEL ================================

FACE_X0  =   6.003;   // outer surface of the front face      (from the mesh)
FACE_X1  =   7.149;   // inner surface, so the plate is 1.146 thick
LIP_X1   =   8.715;   // side lips of the bezel end here
FACE_Y0  = -99.925;   // the bezel is wider than the body
FACE_Y1  =   4.051;
FACE_TOP =  31.0;     // top of the bezel; the side walls stop lower

// rectangular opening in the face (the CF card slot)
OPEN_Y_CENTER = -47.5;
OPEN_Z0       =   7.0;   // bottom edge
OPEN_W        =  44.0;
OPEN_H        =   5.0;
OPEN_Y0 = OPEN_Y_CENTER - OPEN_W / 2;   // -69.5
OPEN_Y1 = OPEN_Y_CENTER + OPEN_W / 2;   // -25.5
OPEN_Z1 = OPEN_Z0 + OPEN_H;             //  12.0

// round hole in the face (LED / activity light)
LED_D      =  3.6;
LED_Z      = 11.25;
LED_SIDE   = -1;
LED_OFFSET = 38.5;
LED_Y = OPEN_Y_CENTER + LED_SIDE * LED_OFFSET;   // -86.0

// ================================= BODY ====================================

BACK_X  = 95.0;
BODY_Y0 = -98.349;
BODY_Y1 =   2.475;
WALL_T  =   1.724;
FLOOR_T =   1.5625;

WALL_TOP    = 25.0;
WALL_FULL_X = 78.995;
WALL_BACK_Z =  9.0;
FACE_CHAMFER = FACE_TOP - WALL_TOP;   // 6.0

SIDE_HOLE_X  = 88.35;
SIDE_HOLE_Z  =  6.26;
SIDE_HOLE_RX =  1.10;
SIDE_HOLE_RZ =  1.525;

IN_Y0 = BODY_Y0 + WALL_T;   // -96.625
IN_Y1 = BODY_Y1 - WALL_T;   //   0.751

// ================================ THE BOARD ================================
// Everything the mount is built from. Values marked (photo) were scaled off
// the supplied picture against the 52 mm width and are worth a caliper check.

BOARD_W = 52.0;    // across the caddy
BOARD_L = 37.0;    // front to back
PCB_T   =  1.6;    // board thickness - ASSUMED standard 1.6
BOARD_Z =  5.9;    // underside height, unchanged so the CF socket still
                   // lines up with the opening in the face

BOARD_X0 = FACE_X1;                  //  7.149, front edge against the plate
BOARD_X1 = BOARD_X0 + BOARD_L;       // 44.149, rear edge
BOARD_Y0 = OPEN_Y_CENTER - BOARD_W / 2;   // -73.5
BOARD_Y1 = OPEN_Y_CENTER + BOARD_W / 2;   // -21.5
BOARD_TOP = BOARD_Z + PCB_T;              //   7.5

// the four slots in the long edges (photo): 2.3 wide, 2.7 deep, rounded end
SLOT_W     = 2.3;
SLOT_INSET = 1.5;   // centre of the rounded end, in from the board edge
SLOT_X_FRONT = FACE_X1 + 11.0;   // 18.149
SLOT_X_REAR  = FACE_X1 + 30.0;   // 37.149

// The CF socket body stands about 1.0 mm inboard of the board edge (photo),
// so nothing may reach further in than that above the board.
SOCKET_CLEAR = 1.0;

// Jumper on one long edge, leads protruding 1 mm through the underside.
// It is on the right-hand edge seen from the front of the caddy: the view
// direction is +X and up is +Z, so the viewer's right is -Y.
// JUMPER_SIDE = -1 relieves the -Y edge, +1 the +Y edge, 0 both.
//
// It sits at the rear corner of the white CF card bracket. Measured off the
// photo, that corner is 28.3 mm behind the board's front edge (X 35.4) and
// the jumper runs forward of it, roughly X 28.3 .. 35.5. The relief below
// carries about 2 mm of margin at each end.
JUMPER_SIDE  = -1;
JUMPER_X0    = 26.0;
JUMPER_X1    = 37.0;
JUMPER_IN    =  4.0;   // how far in from the board edge to clear
JUMPER_DROP  =  1.6;   // below the board: 1 mm of lead plus margin

// ============================ MOUNT CONSTRUCTION ===========================

BOARD_FIT = 0.3;   // total slack across the width, so 0.15 a side
POCKET_Y0 = BOARD_Y0 - BOARD_FIT / 2;   // -73.65, inner face of the -Y guide
POCKET_Y1 = BOARD_Y1 + BOARD_FIT / 2;   // -21.35, inner face of the +Y guide

GUIDE_T   = 1.6;                 // guide wall thickness
GUIDE_TOP = BOARD_TOP + 0.6;     // 8.1, a little proud of the board

PAD_SIZE = 6.0;   // square support pads, centred on the slots

FINGER_W    = 6.0;    // along X
FINGER_T    = 1.2;    // across Y - thin so the finger can flex; see notes
SLIT_W      = 0.8;    // gap either side, freeing the finger from the wall
HOOK_OVER   = 0.7;    // inward reach of the hook, must stay under SOCKET_CLEAR
HOOK_H      = 1.0;    // hook height, with a lead-in ramp over it
FINGER_TOP  = BOARD_TOP + HOOK_H;

// Backstop lugs behind the board's rear edge.
// The IDE ribbon cable's IDC socket is about 49.2 mm wide against the
// board's 52, so it overhangs the rear edge leaving only ~1.4 mm of bare
// board at each corner, and it slides on from behind at the pin height.
// The lug therefore has to stay inside that 1.4 mm and must not stand above
// the board's top face, or the cable cannot seat.
BACKSTOP_GAP = 0.25;   // slack between the board edge and the lug
BACKSTOP_L   = 3.0;    // how far back the lug runs
BACKSTOP_W   = 1.2;    // from the pocket face: 1.05 mm onto the board
BACKSTOP_TOP = BOARD_TOP;   // flush with the board, never proud of it
BACKSTOP_X0  = BOARD_X1 + BACKSTOP_GAP;            // 44.399
BACKSTOP_X1  = BACKSTOP_X0 + BACKSTOP_L;           // 48.399

// ============================= FLOOR CUT-OUT ===============================

FLOOR_CUT_W = 36.0;
FLOOR_CUT_L = 60.0;
FLOOR_CUT_X_CENTER = 46.0745;
FLOOR_CUT_Y_CENTER = (BODY_Y0 + BODY_Y1) / 2;

FLOOR_CUT_X0 = FLOOR_CUT_X_CENTER - FLOOR_CUT_L / 2;   //  16.07
FLOOR_CUT_X1 = FLOOR_CUT_X_CENTER + FLOOR_CUT_L / 2;   //  76.07
FLOOR_CUT_Y0 = FLOOR_CUT_Y_CENTER - FLOOR_CUT_W / 2;   // -65.94
FLOOR_CUT_Y1 = FLOOR_CUT_Y_CENTER + FLOOR_CUT_W / 2;   // -29.94

// ============================= MOUNTING HOLES ==============================

MOUNT_HOLE_D  = 3.2;
MOUNT_INSET_Y = 4.0;
MOUNT_X_A = FACE_X0 + 35.0;   // 41.003
MOUNT_X_B = FACE_X0 + 80.0;   // 86.003

// =============================== SHELL MODULES =============================

module front_bezel() {
    difference() {
        union() {
            translate([FACE_X0, FACE_Y0, 0])
                cube([FACE_X1 - FACE_X0, FACE_Y1 - FACE_Y0, FACE_TOP]);
            translate([FACE_X1, FACE_Y0, 0])
                cube([LIP_X1 - FACE_X1, IN_Y0 - FACE_Y0, FACE_TOP]);
            translate([FACE_X1, IN_Y1, 0])
                cube([LIP_X1 - FACE_X1, FACE_Y1 - IN_Y1, FACE_TOP]);
        }
        translate([FACE_X0 - EPS, OPEN_Y0, OPEN_Z0])
            cube([FACE_X1 - FACE_X0 + 2 * EPS,
                  OPEN_Y1 - OPEN_Y0, OPEN_Z1 - OPEN_Z0]);
        translate([FACE_X0 - EPS, LED_Y, LED_Z])
            rotate([0, 90, 0])
                cylinder(h = FACE_X1 - FACE_X0 + 2 * EPS, d = LED_D);
    }
}

module wall_solid() {
    difference() {
        translate([0, WALL_T, 0])
            rotate([90, 0, 0])
                linear_extrude(height = WALL_T)
                    polygon([[LIP_X1,                0          ],
                             [LIP_X1,                FACE_TOP   ],
                             [LIP_X1 + FACE_CHAMFER, WALL_TOP   ],
                             [WALL_FULL_X,           WALL_TOP   ],
                             [BACK_X,                WALL_BACK_Z],
                             [BACK_X,                0          ]]);
        translate([SIDE_HOLE_X, WALL_T / 2, SIDE_HOLE_Z])
            rotate([90, 0, 0])
                scale([SIDE_HOLE_RX, SIDE_HOLE_RZ, 1])
                    cylinder(h = WALL_T + 2 * EPS, r = 1, center = true);
    }
}

module walls() {
    translate([0, BODY_Y0, 0]) wall_solid();
    translate([0, IN_Y1,   0]) wall_solid();
}

module floor_slab() {
    difference() {
        translate([FACE_X1, IN_Y0, 0])
            cube([BACK_X - FACE_X1, IN_Y1 - IN_Y0, FLOOR_T]);
        translate([FLOOR_CUT_X0, FLOOR_CUT_Y0, -EPS])
            cube([FLOOR_CUT_X1 - FLOOR_CUT_X0,
                  FLOOR_CUT_Y1 - FLOOR_CUT_Y0, FLOOR_T + 2 * EPS]);
    }
}

module mount_holes() {
    for (y = [BODY_Y0 + MOUNT_INSET_Y, BODY_Y1 - MOUNT_INSET_Y])
        for (x = [MOUNT_X_A, MOUNT_X_B])
            translate([x, y, -EPS])
                cylinder(h = FLOOR_T + 2 * EPS, d = MOUNT_HOLE_D);
}

// ============================== BOARD MOUNT ================================

// Square pad the board rests on. side = -1 for the -Y edge, +1 for the +Y.
module support_pad(x, side) {
    y = (side < 0) ? BOARD_Y0 + SLOT_INSET : BOARD_Y1 - SLOT_INSET;
    translate([x - PAD_SIZE / 2, y - PAD_SIZE / 2, FLOOR_T])
        cube([PAD_SIZE, PAD_SIZE, BOARD_Z - FLOOR_T]);
}

// Guide wall running the length of the board, just outside its edge. It
// carries on past the rear edge to tie the backstop lug in.
module guide_wall(side) {
    y0 = (side < 0) ? POCKET_Y0 - GUIDE_T : POCKET_Y1;
    translate([BOARD_X0, y0, FLOOR_T])
        cube([BACKSTOP_X1 - BOARD_X0, GUIDE_T, GUIDE_TOP - FLOOR_T]);
}

// Backstop lug: bears on the board's rear edge, reaching in from the wall
// only as far as the IDE header allows.
module backstop(side) {
    y0 = (side < 0) ? POCKET_Y0 : POCKET_Y1 - BACKSTOP_W;
    translate([BACKSTOP_X0, y0, FLOOR_T])
        cube([BACKSTOP_L, BACKSTOP_W, BACKSTOP_TOP - FLOOR_T]);
}

// Slits either side of a snap finger, so it is a free cantilever off the
// floor instead of part of the guide wall.
module finger_slits(x, side) {
    y0 = (side < 0) ? POCKET_Y0 - GUIDE_T - EPS : POCKET_Y1 - EPS;
    for (s = [-1, 1])
        translate([x + s * FINGER_W / 2 - ((s < 0) ? SLIT_W : 0), y0, FLOOR_T])
            cube([SLIT_W, GUIDE_T + 2 * EPS, FINGER_TOP - FLOOR_T + EPS]);
}

// Snap finger: a thin post outside the board edge with a hook that reaches
// back over the top of the board. The hook is a wedge, so pressing the board
// down springs the finger outward until it clicks over.
module snap_finger(x, side) {
    // signed inward direction: +1 means material grows toward +Y
    dir  = (side < 0) ? 1 : -1;
    face = (side < 0) ? POCKET_Y0 : POCKET_Y1;   // inner face of the pocket
    translate([x, face, 0]) {
        // upright, sitting outboard of the pocket face
        translate([-FINGER_W / 2, (dir > 0) ? -FINGER_T : 0, FLOOR_T])
            cube([FINGER_W, FINGER_T, FINGER_TOP - FLOOR_T]);
        // hook, wedge section in the Y-Z plane
        translate([-FINGER_W / 2, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = FINGER_W)
                    polygon([[0,               BOARD_TOP         ],
                             [dir * HOOK_OVER, BOARD_TOP         ],
                             [0,               BOARD_TOP + HOOK_H]]);
    }
}

// Clearance for the jumper leads: cut through the guide wall and into the
// support pads, from just below the board upward.
module jumper_relief(side) {
    rib   = max(GUIDE_T, FINGER_T);
    outer = (side < 0) ? POCKET_Y0 - rib : POCKET_Y1 + rib;
    inner = (side < 0) ? BOARD_Y0 + JUMPER_IN : BOARD_Y1 - JUMPER_IN;
    y0 = min(outer, inner) - EPS;
    y1 = max(outer, inner) + EPS;
    translate([JUMPER_X0, y0, BOARD_Z - JUMPER_DROP])
        cube([JUMPER_X1 - JUMPER_X0, y1 - y0,
              FACE_TOP - (BOARD_Z - JUMPER_DROP)]);
}

module board_mount() {
    difference() {
        union() {
            for (side = [-1, 1]) {
                guide_wall(side);
                backstop(side);
                for (x = [SLOT_X_FRONT, SLOT_X_REAR]) {
                    support_pad(x, side);
                    snap_finger(x, side);
                }
            }
        }
        for (side = [-1, 1]) {
            if (JUMPER_SIDE == 0 || JUMPER_SIDE == side)
                jumper_relief(side);
            for (x = [SLOT_X_FRONT, SLOT_X_REAR])
                finger_slits(x, side);
        }
    }
}

module caddy() {
    difference() {
        union() {
            front_bezel();
            walls();
            floor_slab();
            board_mount();
        }
        mount_holes();
    }
}

caddy();
