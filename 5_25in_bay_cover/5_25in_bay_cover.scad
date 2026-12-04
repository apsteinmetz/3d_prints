// 5.25 inch PC drive bay cover / blanking plate
// Units: millimeters
//
// Coordinate system:
//   X = width, Y = height, Z = depth
//   Front visible face is at Z = 0.
//   Hollow rear opening, rear stop lip, and screw ears are at Z = cover_depth.

$fn = 48;
eps = 0.01;

cover_width = 148.0;
cover_height = 42.0;
cover_depth = 10.0;

wall_thickness = 2.0;
front_thickness = 2.0;

// Rear flange/lip that surrounds the hollow back and stops the cover from
// pushing through the drive bay opening.
rear_lip_overhang = 2.0;
rear_lip_thickness = 2.0;

// Legacy flat side screw ears extending from the rear lip.
add_screw_ears = true;
ear_extension = 12.0;
ear_lip_overlap = 1.0;
ear_height = 11.0;
ear_end_bevel = 2.0;
screw_hole_diameter = 3.4; // M3 clearance
screw_hole_offset_from_lip_edge = 7.5;

// Rearward 5.25 inch bay mounting rails.
add_rear_mount_rails = false;
bay_mount_width = 146.0;
rear_rail_depth = 138.0;
side_rail_thickness = 2.6;
side_rail_height = 18.0;
rear_screw_hole_depth = 132.0;
rear_screw_hole_diameter = 4.2; // clearance for common PC case screws

// Mostly open lower support frame tying the extended rails together.
add_base_extension = false;
base_extension_thickness = 2.0;
base_side_strip_width = 10.0;
base_rear_crossbar_depth = 8.0;
base_center_spine_width = 8.0;

module box_centered_xy(size) {
    translate([-size[0] / 2, -size[1] / 2, 0])
        cube(size);
}

module hollow_cover_body() {
    difference() {
        box_centered_xy([cover_width, cover_height, cover_depth]);

        // Open rear cavity, leaving 2 mm side walls and a 2 mm front face.
        translate([0, 0, front_thickness])
            box_centered_xy([
                cover_width - 2 * wall_thickness,
                cover_height - 2 * wall_thickness,
                cover_depth - front_thickness + eps
            ]);
    }
}

module rear_stop_lip() {
    lip_width = cover_width + 2 * rear_lip_overhang;
    lip_height = cover_height + 2 * rear_lip_overhang;

    translate([0, 0, cover_depth - rear_lip_thickness])
        difference() {
            box_centered_xy([lip_width, lip_height, rear_lip_thickness]);

            translate([0, 0, -eps])
                box_centered_xy([
                    cover_width - 2 * wall_thickness,
                    cover_height - 2 * wall_thickness,
                    rear_lip_thickness + 2 * eps
                ]);
        }
}

module ear_profile(side, tab_width, tab_height) {
    x_inner = -tab_width / 2;
    x_outer = tab_width / 2;
    y_bottom = -tab_height / 2;
    y_top = tab_height / 2;

    // Only the outside end corners are beveled.
    if (side > 0) {
        polygon([
            [x_inner, y_bottom],
            [x_outer - ear_end_bevel, y_bottom],
            [x_outer, y_bottom + ear_end_bevel],
            [x_outer, y_top - ear_end_bevel],
            [x_outer - ear_end_bevel, y_top],
            [x_inner, y_top]
        ]);
    } else {
        polygon([
            [x_inner + ear_end_bevel, y_bottom],
            [x_outer, y_bottom],
            [x_outer, y_top],
            [x_inner + ear_end_bevel, y_top],
            [x_inner, y_top - ear_end_bevel],
            [x_inner, y_bottom + ear_end_bevel]
        ]);
    }
}

module screw_ear(side) {
    lip_side_edge = cover_width / 2 + rear_lip_overhang;
    tab_width = ear_extension + ear_lip_overlap;
    tab_center_x = side * (lip_side_edge + ear_extension / 2 - ear_lip_overlap / 2);
    screw_center_x = side * (lip_side_edge + screw_hole_offset_from_lip_edge);

    translate([tab_center_x, 0, cover_depth - rear_lip_thickness])
        difference() {
            linear_extrude(height = rear_lip_thickness)
                ear_profile(side, tab_width, ear_height);

            translate([screw_center_x - tab_center_x, 0, rear_lip_thickness / 2])
                cylinder(h = rear_lip_thickness + 0.4, d = screw_hole_diameter, center = true);
        }
}

module side_mount_hole() {
    rotate([0, 90, 0])
        cylinder(h = side_rail_thickness + 1.0, d = rear_screw_hole_diameter, center = true);
}

module rear_mount_rail(side) {
    rail_z0 = cover_depth - rear_lip_thickness;
    rail_len = rear_rail_depth - rail_z0;
    rail_center_x = side * (bay_mount_width / 2 - side_rail_thickness / 2);

    translate([rail_center_x, 0, rail_z0])
        difference() {
            box_centered_xy([side_rail_thickness, side_rail_height, rail_len]);

            translate([0, 0, rear_screw_hole_depth - rail_z0])
                side_mount_hole();
        }
}

module base_extension() {
    base_z0 = cover_depth - rear_lip_thickness;
    base_len = rear_rail_depth - base_z0;
    base_y0 = -cover_height / 2;
    side_strip_x = bay_mount_width / 2 - base_side_strip_width / 2;

    union() {
        // Side strips sit under the mounting rails and leave the center open.
        for (side = [-1, 1])
            translate([side * side_strip_x - base_side_strip_width / 2, base_y0, base_z0])
                cube([base_side_strip_width, base_extension_thickness, base_len]);

        // Rear crossbar keeps the long rails from spreading.
        translate([-bay_mount_width / 2, base_y0, rear_rail_depth - base_rear_crossbar_depth])
            cube([bay_mount_width, base_extension_thickness, base_rear_crossbar_depth]);

        // Narrow center spine supports the open base without filling it in.
        translate([-base_center_spine_width / 2, base_y0, base_z0])
            cube([base_center_spine_width, base_extension_thickness, base_len]);
    }
}

module bay_cover() {
    union() {
        hollow_cover_body();
        rear_stop_lip();

        if (add_rear_mount_rails) {
            rear_mount_rail(-1);
            rear_mount_rail(1);
        }

        if (add_base_extension)
            base_extension();

        if (add_screw_ears) {
            screw_ear(-1);
            screw_ear(1);
        }
    }
}

bay_cover();
