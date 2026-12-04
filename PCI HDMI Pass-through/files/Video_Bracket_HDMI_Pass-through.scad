// Flat bracket with a single HDMI pass-through
//
// A simple flat plate variant of the HDMI pass-through cut-out defined in
// PCI_Bracket_Single_HDMI_Pass-through.scad, mounted on a plain
// rectangular bar instead of the PCI bracket profile to match the
// Amiga 2000 video card slot cover.
//
// Plate:  122 mm x 20 mm, rounded corners (2 mm radius)
// Holes:  one 2 mm (diameter) screw hole at each end, centred on the short
//         axis (Y), with hole centres 4.5" (114.3 mm) apart and therefore
//         equidistant from the plate ends.

$fn = 48;

// ---------------------------------------------------------------- parameters

plate_t      = 1.5;      // sheet thickness
plate_len    = 122;      // X: overall plate length
plate_wid    = 20;       // Y: overall plate width
corner_r     = 2;        // corner rounding radius

end_hole_d   = 2;        // end mounting screw hole diameter
end_hole_r   = end_hole_d / 2;
end_hole_spacing = 4.5 * 25.4;               // 4.5 in, centre-to-centre
end_hole_margin   = (plate_len - end_hole_spacing) / 2; // dist from ends to hole centres

// --- Perimeter reinforcement -------------------------------------------------
// A raised rim around the plate edges for stiffness: thicker on the two ends
// (where the mounting screw holes are, and which they are allowed to
// penetrate) than along the two long sides.
reinforce_h    = 4;      // added height, on top of plate_t
reinforce_side = 2;      // width of the rim along the long (side) edges
reinforce_end  = 8;      // width of the rim along the short (end) edges

// --- Triangular reinforcement grid -----------------------------------------
// Raised ribs that fill the open bay inside the perimeter rim.  The keepout
// leaves room for the panel-mounted HDMI socket body and its screw hardware.
grid_rib_w        = 1.2;  // width of each triangular-grid rib
grid_pitch        = 12;   // spacing between parallel ribs
hdmi_clearance_x  = 36;   // clear width around HDMI socket + panel screws
hdmi_clearance_y  = 14;   // clear height around HDMI socket body
hdmi_clearance_r  = 1.5;  // rounded corners on the clearance area

// --- HDMI pass-through group (same geometry as the PCI bracket version) -----
hdmi_center_x = plate_len / 2;   // centred along the plate
hdmi_center_y = plate_wid / 2;   // centred across the plate
hdmi_slot_x   = 15.0;    // slot length along the bracket
hdmi_slot_y   = 6.0;     // slot height across the bracket
screw_dx      = 13.4;    // panel-mount screw hole offset from the slot centre (26 mm apart)
screw_r       = 2.0;     // panel-mount screw hole radius (4 mm holes)

// ------------------------------------------------------------------- modules

module rounded_rect(len, wid, r) {
  hull() {
    for (x = [r, len - r])
      for (y = [r, wid - r])
        translate([x, y]) circle(r = r);
  }
}

module hdmi_cutout(cx) {
  // HDMI opening
  translate([cx - hdmi_slot_x / 2, hdmi_center_y - hdmi_slot_y / 2])
    square([hdmi_slot_x, hdmi_slot_y]);
  // panel-mount screw holes either side
  translate([cx - screw_dx, hdmi_center_y]) circle(r = screw_r);
  translate([cx + screw_dx, hdmi_center_y]) circle(r = screw_r);
}

module end_holes_2d() {
  translate([end_hole_margin, plate_wid / 2]) circle(r = end_hole_r);
  translate([plate_len - end_hole_margin, plate_wid / 2]) circle(r = end_hole_r);
}

// Full-height cut so the end holes penetrate both the plate and the
// reinforcement rim.
module end_holes_3d() {
  h = plate_t + reinforce_h;
  translate([end_hole_margin, plate_wid / 2, -0.5])
    cylinder(r = end_hole_r, h = h + 1);
  translate([plate_len - end_hole_margin, plate_wid / 2, -0.5])
    cylinder(r = end_hole_r, h = h + 1);
}

// 2D outline of the perimeter reinforcement rim (side + end strips, clipped
// to the rounded plate outline).
module reinforcement_outline() {
  intersection() {
    union() {
      // long-edge (side) strips
      translate([0, 0]) square([plate_len, reinforce_side]);
      translate([0, plate_wid - reinforce_side]) square([plate_len, reinforce_side]);
      // short-edge (end) strips
      translate([0, 0]) square([reinforce_end, plate_wid]);
      translate([plate_len - reinforce_end, 0]) square([reinforce_end, plate_wid]);
    }
    rounded_rect(plate_len, plate_wid, corner_r);
  }
}

module hdmi_socket_clearance() {
  translate([hdmi_center_x - hdmi_clearance_x / 2,
             hdmi_center_y - hdmi_clearance_y / 2])
    rounded_rect(hdmi_clearance_x, hdmi_clearance_y, hdmi_clearance_r);
}

module grid_stripes(angle) {
  grid_span = sqrt(plate_len * plate_len + plate_wid * plate_wid) + grid_pitch * 4;
  stripe_count = ceil(grid_span / grid_pitch);

  translate([plate_len / 2, plate_wid / 2])
    rotate(angle)
      for (i = [-stripe_count : stripe_count])
        translate([i * grid_pitch, 0])
          square([grid_rib_w, grid_span], center = true);
}

module triangular_grid_outline() {
  difference() {
    intersection() {
      translate([reinforce_end, reinforce_side])
        square([plate_len - 2 * reinforce_end,
                plate_wid - 2 * reinforce_side]);
      union() {
        grid_stripes(0);
        grid_stripes(60);
        grid_stripes(-60);
      }
    }
    hdmi_socket_clearance();
  }
}

module flat_bracket_hdmi() {
  difference() {
    union() {
      linear_extrude(height = plate_t)
        difference() {
          rounded_rect(plate_len, plate_wid, corner_r);
          hdmi_cutout(hdmi_center_x);
        }
      translate([0, 0, plate_t])
        linear_extrude(height = reinforce_h)
          reinforcement_outline();
      translate([0, 0, plate_t])
        linear_extrude(height = reinforce_h)
          triangular_grid_outline();
    }
    end_holes_3d();
  }
}

flat_bracket_hdmi();
