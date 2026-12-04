// Simple bezel extender
// Units: millimeters

$fn = 32;

inch = 25.4;

width = 4 * inch;
face_height = 0.25 * inch;
base_depth = 0.25 * inch;

face_thickness = 1.5;
base_thickness = 1.0;

module bezel_extender() {
    union() {
        // Horizontal base/shelf.
        cube([width, base_depth, base_thickness], center = false);

        // Vertical front face.
        cube([width, face_thickness, face_height], center = false);
    }
}

bezel_extender();
