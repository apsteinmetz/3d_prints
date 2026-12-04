// 3.5 inch Gotek / floppy-emulator caddy for a 5.25 inch drive bay
//
// Coordinate system:
//   X = bay width
//   Y = depth into the computer
//   Z = height
//
// This model leaves the inside front corners square and has no rear stop plate.
// Gotek clones and old cases vary, so the mounting holes are slotted along Y
// for adjustment.

$fn = 48;

// ---------------------------------------------------------------- parameters

// 5.25 inch bay envelope
bay_w        = 146.0;
bay_h        = 41.3;
tray_depth   = 135.0;

// Front bezel / faceplate
face_w       = 148.5;
face_h       = 42.6;
face_t       = 3.0;
face_corner  = 2.0;

// 3.5 inch Gotek / floppy body envelope
gotek_w      = 102.0;
gotek_h      = 25.4;
gotek_depth  = 123.0;
gotek_clear  = 0.8;

// Gotek front opening in the faceplate
gotek_open_w = gotek_w + gotek_clear;
gotek_open_h = gotek_h + gotek_clear;
gotek_open_r = 1.5;

// Structure
floor_t      = 3.0;
side_t       = 3.0;
rail_h       = gotek_h;
face_overlap = 0.5;

// Screw holes
m3_clear_d   = 3.4;
pc_clear_d   = 4.2;     // clearance for common 6-32 case screws
slot_len     = 10.0;

// Mounting positions.  Adjust after checking against your exact case/Gotek.
gotek_screw_z = floor_t + gotek_h / 2;
gotek_screw_y = [15.0, 60.0, 90.0];

bay_screw_z   = bay_h / 2;
bay_screw_y   = [52.0, 132.0];

gotek_z0 = floor_t;

// ---------------------------------------------------------------- utilities

module rounded_rect_2d(w, h, r) {
  hull() {
    for (x = [-w / 2 + r, w / 2 - r])
      for (z = [r, h - r])
        translate([x, z]) circle(r = r);
  }
}

module side_slot(d, len) {
  hull() {
    translate([0, -len / 2, 0])
      rotate([0, 90, 0]) cylinder(d = d, h = 20, center = true);
    translate([0, len / 2, 0])
      rotate([0, 90, 0]) cylinder(d = d, h = 20, center = true);
  }
}

module faceplate() {
  difference() {
    linear_extrude(height = face_t)
      rounded_rect_2d(face_w, face_h, face_corner);

    // Gotek face opening
    translate([0, gotek_z0 - gotek_clear / 2, -0.5])
      linear_extrude(height = face_t + 1)
        rounded_rect_2d(gotek_open_w, gotek_open_h, gotek_open_r);
  }
}

module tray_solid() {
  union() {
    // Bottom shelf
    translate([-bay_w / 2, 0, 0])
      cube([bay_w, tray_depth, floor_t]);

    // Outer side walls for the 5.25 inch bay screws
    translate([-bay_w / 2, 0, 0])
      cube([side_t, tray_depth, bay_h]);
    translate([bay_w / 2 - side_t, 0, 0])
      cube([side_t, tray_depth, bay_h]);

    // Square-ended inner rails that locate and mount the Gotek body.
    translate([-gotek_w / 2 - side_t, 0, floor_t - face_overlap])
      cube([side_t, gotek_depth, rail_h + face_overlap]);
    translate([gotek_w / 2, 0, floor_t - face_overlap])
      cube([side_t, gotek_depth, rail_h + face_overlap]);
  }
}

module screw_cuts() {
  // Case-side 5.25 inch bay mounting slots.
  for (side = [-1, 1])
    for (y = bay_screw_y)
      translate([side * (bay_w / 2 - side_t / 2), y, bay_screw_z])
        side_slot(pc_clear_d, slot_len);

  // Gotek / 3.5 inch side mounting slots.
  for (side = [-1, 1])
    for (y = gotek_screw_y)
      translate([side * (gotek_w / 2 + side_t / 2), y, gotek_screw_z])
        side_slot(m3_clear_d, slot_len);
}

module gotek_5_25_caddy() {
  difference() {
    union() {
      translate([0, face_overlap, 0]) rotate([90, 0, 0]) faceplate();
      tray_solid();
    }

    screw_cuts();
  }
}

gotek_5_25_caddy();
