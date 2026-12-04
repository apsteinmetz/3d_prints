// iPhone 15 base case with centered Brooklyn Nets router-style outline.
// Base mesh: iphone_15_base.stl
// Logo source: Brooklyn_Nets_primary_icon_logo_2024.svg
// Helper SVGs split the visual black art from the white knockout paths.

$fn = 96;

base_stl = "iphone_15_base.stl";
logo_black_svg = "Brooklyn_Nets_black.svg";
logo_knockouts_svg = "Brooklyn_Nets_knockouts.svg";

case_center = [0.591656, -0.600559, 3.625];
case_min_z = -1.9;
case_max_z = 9.15;

svg_import_center = [55.779, 55.779];
svg_import_size = [111.558, 111.558];

logo_height_mm = 50;
route_width_mm = 1;
route_depth_mm = 0.75;
route_overlap_mm = 0.08;
logo_rotation_deg = 180;

// Set to -1 for the outside/back face at case_min_z.
// If the preview shows the route on the wrong side, change this to 1.
route_side = -1;
flip_logo_x = true;

module base_case() {
    import(base_stl, convexity = 10);
}

module scaled_svg(svg_file) {
    scale([logo_height_mm / svg_import_size[0], logo_height_mm / svg_import_size[1]])
        translate([-svg_import_center[0], -svg_import_center[1]])
            import(svg_file, convexity = 10);
}

module nets_logo_unflipped_2d() {
    difference() {
        scaled_svg(logo_black_svg);
        scaled_svg(logo_knockouts_svg);
    }
}

module nets_logo_2d() {
    rotate(logo_rotation_deg)
        if (flip_logo_x) {
            mirror([1, 0])
                nets_logo_unflipped_2d();
        } else {
            nets_logo_unflipped_2d();
        }
}

module nets_outline_2d() {
    difference() {
        offset(delta = route_width_mm / 2)
            nets_logo_2d();
        offset(delta = -route_width_mm / 2)
            nets_logo_2d();
    }
}

module nets_router_cutter() {
    surface_z = route_side < 0 ? case_min_z : case_max_z;
    cutter_depth = route_depth_mm + route_overlap_mm;
    cutter_z = route_side < 0
        ? surface_z + route_depth_mm
        : surface_z - route_depth_mm;

    translate([case_center[0], case_center[1], cutter_z])
        mirror([0, 0, route_side < 0 ? 1 : 0])
            linear_extrude(height = cutter_depth)
                nets_outline_2d();
}

difference() {
    base_case();
    nets_router_cutter();
}
