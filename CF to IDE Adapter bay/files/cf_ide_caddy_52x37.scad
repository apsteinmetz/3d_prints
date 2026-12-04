// ---------------------------------------------------------------------------
// 3.5" PC bay caddy / front bezel for a CF-to-IDE adapter card
//   VARIANT for a 52 x 37 mm adapter ("CF-IDE44/2.0mm ADAPTER V.H2",
//   the one with 4 assemble slots in its long edges)
//
// Identical to cf_ide_caddy.scad apart from the STANDOFFS section and the
// width of the floor cut-out. Shell, bezel, walls, floor and the four caddy
// mounting holes are unchanged.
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

// rectangular opening in the face (the CF card slot). The bottom edge and
// the centreline are the original ones; the opening itself was 50 x 6.5.
OPEN_Y_CENTER = -47.5;
OPEN_Z0       =   7.0;   // bottom edge
OPEN_W        =  44.0;
OPEN_H        =   5.0;
OPEN_Y0 = OPEN_Y_CENTER - OPEN_W / 2;   // -69.5
OPEN_Y1 = OPEN_Y_CENTER + OPEN_W / 2;   // -25.5
OPEN_Z1 = OPEN_Z0 + OPEN_H;             //  12.0

// round hole in the face (LED / activity light). LED_SIDE = +1 puts it on
// the viewer's left of the slot, -1 on the right: looking at the face the
// view direction is +X and up is +Z, so the viewer's left is +Y.
LED_D      =  3.6;
LED_Z      = 11.25;
LED_SIDE   = -1;
LED_OFFSET = 38.5;   // from the slot centreline
LED_Y = OPEN_Y_CENTER + LED_SIDE * LED_OFFSET;   // -86.0

// ================================= BODY ====================================

BACK_X  = 95.0;
BODY_Y0 = -98.349;    // outer faces of the side walls (100.824 overall)
BODY_Y1 =   2.475;
WALL_T  =   1.724;
FLOOR_T =   1.5625;

WALL_TOP    = 25.0;     // top of the side walls, below the bezel
WALL_FULL_X = 78.995;   // walls run level to here ...
WALL_BACK_Z =  9.0;     // ... then fall 45 deg to this height at BACK_X

// 45 deg chamfer carrying the top of the bezel down onto the side walls, so
// the run equals the rise. It starts at the back face of the bezel lips.
FACE_CHAMFER = FACE_TOP - WALL_TOP;   // 6.0

// oval hole in each side wall (from the mesh)
SIDE_HOLE_X  = 88.35;
SIDE_HOLE_Z  =  6.26;
SIDE_HOLE_RX =  1.10;
SIDE_HOLE_RZ =  1.525;

// inner faces of the side walls
IN_Y0 = BODY_Y0 + WALL_T;   // -96.625
IN_Y1 = BODY_Y1 - WALL_T;   //   0.751

// =============================== STANDOFFS =================================
// Four square posts, one under each of the adapter's edge slots.
//
// The adapter is 52 wide x 37 long. Its four mounting features are slots cut
// into the two long edges, not round holes: measured off the photo they are
// 2.3 wide x 2.7 deep with a rounded end, so a bottomed screw sits about
// 1.5 mm in from the board edge. That sets the across-the-caddy spacing.
// Along the caddy the two rows are given directly: 11 and 30 mm behind the
// inner face of the front plate.

ADAPTER_W  = 52.0;   // across the caddy
ADAPTER_L  = 37.0;   // front to back (for reference; the rows are set below)
SLOT_INSET =  1.5;   // slot centre, in from the board edge

STANDOFF_SIZE = 6.0;   // square in plan
STANDOFF_Z0   = 1.5;
STANDOFF_Z1   = 5.9;
STANDOFF_H    = STANDOFF_Z1 - STANDOFF_Z0;   // 4.4

// screw positions
SCREW_SPACING = ADAPTER_W - 2 * SLOT_INSET;          // 49.0, across the caddy
SCREW_Y_A = OPEN_Y_CENTER - SCREW_SPACING / 2;       // -72.0
SCREW_Y_B = OPEN_Y_CENTER + SCREW_SPACING / 2;       // -23.0
SCREW_FRONT_X = FACE_X1 + 11.0;                      // 18.149
SCREW_REAR_X  = FACE_X1 + 30.0;                      // 37.149

// Blind hole running the full height of the standoff. 1.7 is a pilot for an
// M2 self-tapping screw, which is what the 2.3 mm board slots take.
SCREW_D     = 1.7;
SCREW_DEPTH = STANDOFF_H;   // 4.4, down to STANDOFF_Z0

// ============================= FLOOR CUT-OUT ===============================
// Narrowed from 40 to 36 so the standoff rows sit on a proper ledge of floor
// rather than on the lip of the opening.

FLOOR_CUT_W = 36.0;   // across the width  (Y)
FLOOR_CUT_L = 60.0;   // front to back     (X)
FLOOR_CUT_X_CENTER = 46.0745;                  // 5 mm ahead of the base centre
FLOOR_CUT_Y_CENTER = (BODY_Y0 + BODY_Y1) / 2;  // -47.937, on the centreline

FLOOR_CUT_X0 = FLOOR_CUT_X_CENTER - FLOOR_CUT_L / 2;   //  16.07
FLOOR_CUT_X1 = FLOOR_CUT_X_CENTER + FLOOR_CUT_L / 2;   //  76.07
FLOOR_CUT_Y0 = FLOOR_CUT_Y_CENTER - FLOOR_CUT_W / 2;   // -65.94
FLOOR_CUT_Y1 = FLOOR_CUT_Y_CENTER + FLOOR_CUT_W / 2;   // -29.94

// ============================= MOUNTING HOLES ==============================

MOUNT_HOLE_D  = 3.2;   // M3 clearance
MOUNT_INSET_Y = 4.0;   // from the outer side surfaces of the caddy
MOUNT_X_A = FACE_X0 + 35.0;   // 41.003
MOUNT_X_B = FACE_X0 + 80.0;   // 86.003

// =============================== MODULES ===================================

// Front bezel: the flat plate plus the two side lips that wrap around the
// body. Both stand to FACE_TOP; the side walls stop at WALL_TOP and are
// blended up to the bezel by the chamfer in wall_solid().
module front_bezel() {
    difference() {
        union() {
            // full-width plate
            translate([FACE_X0, FACE_Y0, 0])
                cube([FACE_X1 - FACE_X0, FACE_Y1 - FACE_Y0, FACE_TOP]);
            // side lips, flush with the outside of the plate
            translate([FACE_X1, FACE_Y0, 0])
                cube([LIP_X1 - FACE_X1, IN_Y0 - FACE_Y0, FACE_TOP]);
            translate([FACE_X1, IN_Y1, 0])
                cube([LIP_X1 - FACE_X1, FACE_Y1 - IN_Y1, FACE_TOP]);
        }
        // CF card slot
        translate([FACE_X0 - EPS, OPEN_Y0, OPEN_Z0])
            cube([FACE_X1 - FACE_X0 + 2 * EPS,
                  OPEN_Y1 - OPEN_Y0, OPEN_Z1 - OPEN_Z0]);
        // LED hole
        translate([FACE_X0 - EPS, LED_Y, LED_Z])
            rotate([0, 90, 0])
                cylinder(h = FACE_X1 - FACE_X0 + 2 * EPS, d = LED_D);
    }
}

// One side wall, occupying Y from 0 to WALL_T in its own frame. It rises to
// FACE_TOP where it meets the bezel, drops 45 deg to WALL_TOP, runs level to
// WALL_FULL_X, then falls away 45 deg to the back.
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
        // oval hole through the wall
        translate([SIDE_HOLE_X, WALL_T / 2, SIDE_HOLE_Z])
            rotate([90, 0, 0])
                scale([SIDE_HOLE_RX, SIDE_HOLE_RZ, 1])
                    cylinder(h = WALL_T + 2 * EPS, r = 1, center = true);
    }
}

module walls() {
    translate([0, BODY_Y0, 0]) wall_solid();   // BODY_Y0 .. IN_Y0
    translate([0, IN_Y1,   0]) wall_solid();   // IN_Y1   .. BODY_Y1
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

// One square standoff, centred on its screw hole.
module standoff(x, y) {
    difference() {
        translate([x - STANDOFF_SIZE / 2, y - STANDOFF_SIZE / 2, STANDOFF_Z0])
            cube([STANDOFF_SIZE, STANDOFF_SIZE, STANDOFF_H]);
        translate([x, y, STANDOFF_Z1 - SCREW_DEPTH])
            cylinder(h = SCREW_DEPTH + EPS, d = SCREW_D);
    }
}

module standoffs() {
    for (x = [SCREW_FRONT_X, SCREW_REAR_X])
        for (y = [SCREW_Y_A, SCREW_Y_B])
            standoff(x, y);
}

module mount_holes() {
    for (y = [BODY_Y0 + MOUNT_INSET_Y, BODY_Y1 - MOUNT_INSET_Y])
        for (x = [MOUNT_X_A, MOUNT_X_B])
            translate([x, y, -EPS])
                cylinder(h = FLOOR_T + 2 * EPS, d = MOUNT_HOLE_D);
}

module caddy() {
    difference() {
        union() {
            front_bezel();
            walls();
            floor_slab();
            standoffs();
        }
        mount_holes();
    }
}

caddy();
