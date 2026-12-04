// iPhone 17 case with centered router-cut Tryzub outline.
// Base mesh: A_CoverIphone17Minimal.stl
// Logo mesh: tryzub.stl
//
// The STL bounds below were measured from the source meshes in this folder.
// Adjust logo_height_mm, route_width_mm, or route_depth_mm to tune the mark.

$fn = 96;

base_stl = "A_CoverIphone17Minimal.stl";
logo_stl = "tryzub.stl";

case_center = [0.000505, 0, 3.7];
case_min_z = -1.6;
case_max_z = 9;

logo_center = [125, 105, 2.5];
logo_size = [45, 75, 5];

logo_height_mm = 50;
route_width_mm = 1;
route_depth_mm = 0.75;
logo_overlap_mm = 0.08;

// Set to -1 for the outside back surface of this case mesh.
// If your slicer preview shows the logo on the inside, change this to 1.
route_side = -1;

module base_case() {
    import(base_stl, convexity = 10);
}

module centered_tryzub_profile_2d() {
    logo_scale = logo_height_mm / logo_size[1];

    scale([logo_scale, logo_scale])
        projection(cut = false)
            translate([-logo_center[0], -logo_center[1], -logo_center[2]])
                import(logo_stl, convexity = 10);
}

module tryzub_outline_2d() {
    difference() {
        offset(delta = route_width_mm / 2)
            centered_tryzub_profile_2d();
        offset(delta = -route_width_mm / 2)
            centered_tryzub_profile_2d();
    }
}

module router_outline_cutter() {
    surface_z = route_side < 0 ? case_min_z : case_max_z;
    cutter_depth = route_depth_mm + logo_overlap_mm;
    cutter_z = route_side < 0
        ? surface_z + route_depth_mm
        : surface_z - route_depth_mm;

    translate([
        case_center[0],
        case_center[1],
        cutter_z
    ])
        mirror([0, 0, route_side < 0 ? 1 : 0])
            linear_extrude(height = cutter_depth)
                tryzub_outline_2d();
}

difference() {
    base_case();
    router_outline_cutter();
}
