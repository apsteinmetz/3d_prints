// Rocky statue: FDM / PLA version of statue_unsupported.stl, on a display base.
//
// The source STL is a third-party model made for resin (exported by CHITUBOX).
// It stands on three tiny leg tips, only one of which touches z = 0, and its mesh is
// not manifold (227 open edges, 86 duplicate faces, pinched edges, loose slivers).
// statue_repaired.stl is the same model repaired to a single watertight solid
// (duplicates and slivers removed, holes filled, MeshFix), with volume unchanged
// (44 092 mm^3). This file adds a disc base, with the three standing feet sunk into it, so
// the figure has a solid footprint on the bed instead of three tiny contact points.
//
// model_scale enlarges the whole print (statue and base together) about the origin.
//
// Coordinates: model's original x/y (times model_scale); z up; print bed at z = 0 (bottom of the base).
// In use: stands on the base, the same way it prints.
// Printing: PLA, base flat on the bed. The underside of the body and the raised and
// forward-pointing legs overhang, so it NEEDS SUPPORTS (PrusaSlicer organic supports,
// "support on build plate only" is enough). 0.1-0.15 mm layers recommended.
//
// part = "print" (default): statue on its base. "statue": repaired statue only, lifted.
//        "base": base only.

part = "print";

model_scale = 1.5;   // 1 = original size (about 80 mm tall on its base)

// ---- source model ----
statue_file = "statue_repaired.stl";

// Lowest point of each standing foot in the source model (measured from the STL).
foot_a = [-45.7, -8.1];   // lowest foot, touches z = 0
foot_b = [-36.4, 40.1];   // tip at z = 0.49
foot_c = [ 32.6,  3.2];   // tip at z = 0.75
foot_max_z = 0.75;        // highest of the three foot tips above z = 0

// ---- base ----
base_t       = 3;    // base thickness
foot_sink    = 1.5;  // how far the lowest foot sinks into the base
base_margin  = 7;    // base edge beyond the circle through the three feet  // guess, for looks
base_chamfer = 1;    // 45 deg chamfer on the top edge
base_fn      = 160;

// Base values above are at model_scale = 1; they scale with the model.

// ---- derived ----
statue_lift = base_t - foot_sink;   // raise the statue so its feet sink into the base

// Circumcircle of the three feet. The triangle is acute, so this is also the
// smallest circle around them.
function circumcenter(a, b, c) =
    let(d = 2 * (a.x * (b.y - c.y) + b.x * (c.y - a.y) + c.x * (a.y - b.y)),
        a2 = a * a, b2 = b * b, c2 = c * c)
    [(a2 * (b.y - c.y) + b2 * (c.y - a.y) + c2 * (a.y - b.y)) / d,
     (a2 * (c.x - b.x) + b2 * (a.x - c.x) + c2 * (b.x - a.x)) / d];

base_center = circumcenter(foot_a, foot_b, foot_c);
base_r      = norm(foot_a - base_center) + base_margin;

assert(foot_sink > foot_max_z,
       "every foot must reach into the base: foot_sink must exceed foot_max_z");
assert(2 * base_r * model_scale <= 210, "base must fit the MK3S bed (210 mm in y)");
echo(str("model_scale = ", model_scale, ", base diameter = ", 2 * base_r * model_scale,
         " mm, base thickness = ", base_t * model_scale, " mm, shallowest foot sunk ",
         (foot_sink - foot_max_z) * model_scale, " mm"));

module statue() {
    translate([0, 0, statue_lift]) import(statue_file, convexity = 10);
}

module base() {
    translate(base_center)
        rotate_extrude($fn = base_fn)
            polygon([[0, 0], [base_r, 0], [base_r, base_t - base_chamfer],
                     [base_r - base_chamfer, base_t], [0, base_t]]);
}

module statue_on_base() {
    union() {
        base();
        statue();
    }
}

scale(model_scale) {
    if (part == "print") statue_on_base();
    else if (part == "statue") statue();
    else if (part == "base") base();
}
