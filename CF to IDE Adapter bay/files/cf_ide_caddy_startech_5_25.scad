// ---------------------------------------------------------------------------
// 5.25" PC bay caddy / front bezel for a CF-to-IDE adapter card
// This accommodates the StarTech IDE to Single CF SSD Adapter Card Reader
// Adapted in OpenSCAD from
//   "Frontal_3.5_para_PC_de_Tarjeta_CF_a_IDE_-_Final.stl"
//   (original object by Commodore Spain, see Leer.txt)
//
// Coordinate system is identical to the source STL, so this is a drop-in
// replacement:
//   +X = toward the BACK of the caddy (front face at X ~ 6)
//   +Y = across the width      (centred on the original 3.5" bay centreline)
//   +Z = up                    (base at Z = 0)
//
// Every parameter below is an absolute dimension of the part as it stands.
// Where a number was measured off the original mesh rather than chosen, the
// comment says so.
// ---------------------------------------------------------------------------

$fn = 64;
EPS = 0.01;

// ============================== FRONT BEZEL ================================

BAY_CENTER_Y = -47.937;  // centreline inherited from the original 3.5" shell
BAY_BODY_W   = 146.05;   // 5.25" half-height device body width
BAY_FACE_W   = 149.20;   // 5.25" front bezel width, with side overhang
BAY_FACE_H   =  41.30;   // 5.25" half-height front bezel height

FACE_X0  =   6.003;   // outer surface of the front face      (from the mesh)
FACE_X1  =   7.649;   // inner surface, so the plate is 1.646 thick
LIP_X1   =   8.715;   // side lips of the bezel end here
FACE_Y0  = BAY_CENTER_Y - BAY_FACE_W / 2;   // the bezel is wider than the body
FACE_Y1  = BAY_CENTER_Y + BAY_FACE_W / 2;
FACE_TOP = BAY_FACE_H;                      // top of the bezel; the side walls stop lower
FACE_CENTER_Z = FACE_TOP / 2;

// rectangular opening in the face (the CF card slot), centred on the 5.25"
// bezel.
OPEN_Y_CENTER = BAY_CENTER_Y;
OPEN_W        =  44.0;
OPEN_H        =   5.0;
OPEN_Y0 = OPEN_Y_CENTER - OPEN_W / 2;
OPEN_Y1 = OPEN_Y_CENTER + OPEN_W / 2;
OPEN_Z0 = FACE_CENTER_Z - OPEN_H / 2;
OPEN_Z1 = OPEN_Z0 + OPEN_H;

// round hole in the face (LED / activity light). LED_SIDE = +1 puts it on
// the viewer's left of the slot, -1 on the right: looking at the face the
// view direction is +X and up is +Z, so the viewer's left is +Y.
LED_D      =  3.6;
LED_Z      = FACE_CENTER_Z;
LED_SIDE   = -1;
LED_OFFSET = 38.5;   // from the slot centreline
LED_Y = OPEN_Y_CENTER + LED_SIDE * LED_OFFSET;

// Recessed label on the front face.
LABEL_TEXT  = "Compact Flash Drive";
LABEL_SIZE  = 5.0;
LABEL_DEPTH = 0.55;
LABEL_Z     = OPEN_Z1 + 4.6;

// Recessed Amiga Boing Ball emblem on the viewer's left of the slot.
BOING_D         = BAY_FACE_H * 0.75;
BOING_R         = BOING_D / 2;
BOING_DEPTH     = 0.55;
BOING_OUTLINE_W = 0.8;
BOING_GRID_N    = 6;
BOING_TILE      = BOING_D / BOING_GRID_N;
BOING_Y         = (OPEN_Y1 + FACE_Y1) / 2;
BOING_Z         = FACE_CENTER_Z;

// ================================= BODY ====================================

BACK_X  = 146.5;  // extended to keep the rear side mount holes inside the wall
BODY_Y0 = BAY_CENTER_Y - BAY_BODY_W / 2;    // outer faces of the side walls
BODY_Y1 = BAY_CENTER_Y + BAY_BODY_W / 2;
WALL_T  =   1.724;
FLOOR_T =   1.5625;

WALL_TOP    = 17.5;     // low side wall with clearance above the mount holes
WALL_FULL_X = 78.995;   // walls run level to here ...
WALL_BACK_Z = WALL_TOP; // ... and stay level to the back

// 45 deg chamfer carrying the top of the bezel down onto the side walls, so
// the run equals the rise. It starts at the back face of the bezel lips.
FACE_CHAMFER = FACE_TOP - WALL_TOP;

// inner faces of the side walls
IN_Y0 = BODY_Y0 + WALL_T;
IN_Y1 = BODY_Y1 - WALL_T;

// ============================= FLOOR CUT-OUT ===============================

FLOOR_CUT_W = 40.0;   // across the width  (Y)
FLOOR_CUT_X0 = 16.0745;
FLOOR_CUT_X1 = BACK_X - 8.0;                   // leave a rear rail behind the rear mount holes
FLOOR_CUT_L = FLOOR_CUT_X1 - FLOOR_CUT_X0;     // front to back     (X)
FLOOR_CUT_X_CENTER = (FLOOR_CUT_X0 + FLOOR_CUT_X1) / 2;
FLOOR_CUT_Y_CENTER = (BODY_Y0 + BODY_Y1) / 2;  // -47.937, on the centreline

FLOOR_CUT_Y0 = FLOOR_CUT_Y_CENTER - FLOOR_CUT_W / 2;   // -67.94
FLOOR_CUT_Y1 = FLOOR_CUT_Y_CENTER + FLOOR_CUT_W / 2;   // -27.94

// =============================== STANDOFFS =================================
// Four blocks in two rows. The front row carries the drive screws; the rear
// row is blank and only supports the card. X datums are measured from the
// front surface of the face plate; the front row tucks 0.149 mm into the
// plate so it welds solidly to it.

SLOT_TO_STANDOFF_TOP = 3.6;  // preserves the original adapter-to-slot offset
STANDOFF_Z0 = 1.5;
STANDOFF_Z1 = FACE_CENTER_Z - SLOT_TO_STANDOFF_TOP;
STANDOFF_H  = STANDOFF_Z1 - STANDOFF_Z0;
STANDOFF_W  = 7.5;

STANDOFF_SPACING = 60.0;   // between the screw holes, across the width
STANDOFF_Y_A = OPEN_Y_CENTER - STANDOFF_SPACING / 2;
STANDOFF_Y_B = OPEN_Y_CENTER + STANDOFF_SPACING / 2;

STANDOFF_FRONT_X0 =  7.0;             // at the face plate
STANDOFF_FRONT_X1 = FACE_X0 + 11.5;   // 17.503
STANDOFF_REAR_X0  = FACE_X0 + 55.0;   // 61.003
STANDOFF_REAR_X1  = FACE_X0 + 65.0;   // 71.003

// blind drive screw hole, front row only. It runs the full height of the
// standoff and bottoms out inside the floor slab.
SCREW_D     = 2.7;
SCREW_X     = 14.5;
SCREW_DEPTH = STANDOFF_H;   // down to STANDOFF_Z0

// Extra floor lightening cutouts for the wide 5.25" shell. They sit outside
// the StarTech standoffs and leave a perimeter rail at each side wall.
SIDE_FLOOR_CUT_MARGIN_Y = 6.0;
STANDOFF_CLEARANCE_Y    = 5.0;
SIDE_FLOOR_CUT_X0       = FLOOR_CUT_X0;
SIDE_FLOOR_CUT_X1       = FLOOR_CUT_X1;
SIDE_FLOOR_CUT_A_Y0     = IN_Y0 + SIDE_FLOOR_CUT_MARGIN_Y;
SIDE_FLOOR_CUT_A_Y1     = STANDOFF_Y_A - STANDOFF_W / 2 - STANDOFF_CLEARANCE_Y;
SIDE_FLOOR_CUT_B_Y0     = STANDOFF_Y_B + STANDOFF_W / 2 + STANDOFF_CLEARANCE_Y;
SIDE_FLOOR_CUT_B_Y1     = IN_Y1 - SIDE_FLOOR_CUT_MARGIN_Y;

// ============================= MOUNTING HOLES ==============================

MOUNT_HOLE_D = 1.5;

// 5.25" optical-drive side mount pattern, measured from the front face.
// Front holes are 2 1/8" behind the face; rear holes are 3 1/8" behind front.
SIDE_MOUNT_X_A = FACE_X0 + 53.975;
SIDE_MOUNT_X_C = SIDE_MOUNT_X_A + 79.375;
SIDE_MOUNT_Z   = 10.00;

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
        // recessed label
        translate([FACE_X0 + LABEL_DEPTH + EPS, OPEN_Y_CENTER, LABEL_Z])
            rotate([90, 0, -90])
                linear_extrude(height = LABEL_DEPTH + 2 * EPS)
                    text(LABEL_TEXT, size = LABEL_SIZE,
                         halign = "center", valign = "baseline");
        translate([FACE_X0 + BOING_DEPTH + EPS, BOING_Y, BOING_Z])
            rotate([90, 0, -90])
                linear_extrude(height = BOING_DEPTH + 2 * EPS)
                    boing_ball_2d();
    }
}

module boing_ball_2d() {
    union() {
        difference() {
            circle(r = BOING_R);
            circle(r = BOING_R - BOING_OUTLINE_W);
        }
        intersection() {
            circle(r = BOING_R - BOING_OUTLINE_W * 1.6);
            rotate(-8)
                boing_checker_patches_2d();
        }
    }
}

module boing_checker_patches_2d() {
    for (row = [-3 : 2])
        for (col = [-3 : 2])
            if ((row + col) % 2 == 0)
                translate([(col + 0.5) * BOING_TILE,
                           (row + 0.5) * BOING_TILE])
                    offset(r = BOING_TILE * 0.08)
                        square([BOING_TILE * 0.72, BOING_TILE * 0.72],
                               center = true);
}

// One side wall, occupying Y from 0 to WALL_T in its own frame. It rises to
// FACE_TOP where it meets the bezel, drops 45 deg to WALL_TOP, then stays
// level to the back.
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
        // 5.25" bay side mounting holes
        for (x = [SIDE_MOUNT_X_A, SIDE_MOUNT_X_C])
            translate([x, WALL_T / 2, SIDE_MOUNT_Z])
                rotate([90, 0, 0])
                    cylinder(h = WALL_T + 2 * EPS, d = MOUNT_HOLE_D,
                             center = true);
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
        for (cut = [[SIDE_FLOOR_CUT_A_Y0, SIDE_FLOOR_CUT_A_Y1],
                    [SIDE_FLOOR_CUT_B_Y0, SIDE_FLOOR_CUT_B_Y1]])
            translate([SIDE_FLOOR_CUT_X0, cut[0], -EPS])
                cube([SIDE_FLOOR_CUT_X1 - SIDE_FLOOR_CUT_X0,
                      cut[1] - cut[0], FLOOR_T + 2 * EPS]);
    }
}

// One standoff block, centred on y_center. screw = true adds the blind drive
// screw hole on the standoff centreline.
module standoff(x0, x1, y_center, screw) {
    difference() {
        translate([x0, y_center - STANDOFF_W / 2, STANDOFF_Z0])
            cube([x1 - x0, STANDOFF_W, STANDOFF_H]);
        if (screw)
            translate([SCREW_X, y_center, STANDOFF_Z1 - SCREW_DEPTH])
                cylinder(h = SCREW_DEPTH + EPS, d = SCREW_D);
    }
}

module standoffs() {
    for (y = [STANDOFF_Y_A, STANDOFF_Y_B]) {
        standoff(STANDOFF_FRONT_X0, STANDOFF_FRONT_X1, y, true);
        standoff(STANDOFF_REAR_X0,  STANDOFF_REAR_X1,  y, false);
    }
}

module caddy() {
    union() {
        front_bezel();
        walls();
        floor_slab();
        standoffs();
    }
}

caddy();
