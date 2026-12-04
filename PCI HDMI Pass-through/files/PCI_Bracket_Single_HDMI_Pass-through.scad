// PCI Bracket with a single HDMI pass-through
//
// Derived from PCI_Bracket_Dual_HDMI_Pass-through.stl by reverse-engineering the
// mesh.  All dimensions below are the exact values measured from that mesh; the
// only change is that the second HDMI cut-out group has been removed and the
// remaining one re-centred along the bracket's long (vertical, when installed)
// axis.
//
// Coordinate system matches the original STL:
//   X = long axis of the bracket (vertical when installed in a case)
//   Y = width of the bracket face
//   Z = plate thickness / top-flange height

$fn = 48;

// ---------------------------------------------------------------- parameters

plate_t      = 1.5;      // sheet thickness
plate_z0     = -0.526;   // underside of the bracket face

// Bracket face outline (X,Y).  X = 0.806 .. 2.306 overlaps the top flange so the
// union is a clean solid rather than two bodies meeting on a coincident face.
face_outline = [
  [  0.806,  2.540],
  [  0.806, 21.590],
  [  5.701, 21.590],
  [  7.907, 18.420],
  [111.511, 18.420],
  [115.086, 14.305],
  [122.326, 14.305],
  [122.326,  4.115],
  [115.086,  4.115],
  [111.511,  0.000],
  [  7.907,  0.000],
  [  5.701,  2.540]
];

// --- HDMI pass-through group ------------------------------------------------
// In the original the two groups were centred at X = 34.385 and X = 83.734.
// The single remaining group is centred on the full-width part of the bracket
// face, which runs X = 7.907 .. 111.511  ->  centre 59.709.
// Change this one value to move the pass-through.
hdmi_center_x = (7.907 + 111.511) / 2;   // = 59.709

hdmi_center_y = 9.21;    // centre of the 18.42 mm wide face
hdmi_slot_x   = 15.0;    // slot length along the bracket
hdmi_slot_y   = 6.0;     // slot height across the bracket
screw_dx      = 13.4;    // screw hole offset from the slot centre
screw_r       = 2.0;     // screw hole radius (4 mm holes)

// --- Top mounting flange ----------------------------------------------------
// Sheet bent 90 deg at X = 2.306, standing up in +Z, with the usual PCI
// slotted screw notch.  Profile is given in (Y,Z) and extruded along X.
flange_x0 = 0.806;
flange_t  = 1.5;         // 0.806 .. 2.306

flange_profile = [
  [ 2.540, -0.526],
  [21.590, -0.526],
  [21.590, 12.404],
  [ 2.540, 12.404],
  [ 2.540,  8.904],
  [ 6.040,  8.904],   // screw notch: top edge
  [ 6.501,  8.719],   // notch end radius
  [ 6.912,  8.440],
  [ 7.253,  8.079],
  [ 7.508,  7.653],
  [ 7.667,  7.182],
  [ 7.720,  6.689],
  [ 7.667,  6.195],
  [ 7.508,  5.724],
  [ 7.253,  5.299],
  [ 6.912,  4.938],
  [ 6.501,  4.658],
  [ 6.040,  4.474],
  [ 2.540,  4.474]    // notch: bottom edge
];

// ------------------------------------------------------------------- modules

module hdmi_cutout(cx) {
  // HDMI opening
  translate([cx - hdmi_slot_x / 2, hdmi_center_y - hdmi_slot_y / 2])
    square([hdmi_slot_x, hdmi_slot_y]);
  // panel-mount screw holes either side
  translate([cx - screw_dx, hdmi_center_y]) circle(r = screw_r);
  translate([cx + screw_dx, hdmi_center_y]) circle(r = screw_r);
}

module bracket_face() {
  translate([0, 0, plate_z0])
    linear_extrude(height = plate_t)
      difference() {
        polygon(face_outline);
        hdmi_cutout(hdmi_center_x);
      }
}

module top_flange() {
  translate([flange_x0, 0, 0])
    rotate([90, 0, 90])
      linear_extrude(height = flange_t)
        polygon(flange_profile);
}

module pci_bracket_single_hdmi() {
  union() {
    bracket_face();
    top_flange();
  }
}

pci_bracket_single_hdmi();
