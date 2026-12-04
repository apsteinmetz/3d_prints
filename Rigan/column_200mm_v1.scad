// Sculptural column reconstructed from IMG_0971--IMG_0974.
// Units: millimetres. Photographic interpretation, not a measured scan.
height = 200;
slab_width = 40;
slab_thickness = 7;
lateral_offset = 12;
top_offset = 12;
cut_depth = 1.5;
cut_width = 1.25;
groove_count = 9;
// Set false for perfectly rectangular slab outlines.
shaped_edges = true;
$fn = 24;
eps = 0.02;

// Outline uses normalized height; the small edge changes evoke the stone
// silhouette without adding arbitrary surface texture. Base remains flat.
module slab(h) {
    rotate([90,0,0]) linear_extrude(height=slab_thickness)
        if (shaped_edges)
            polygon([[0,0],[slab_width,0],
              [slab_width,0.13*h],[slab_width-0.6,0.23*h],
              [slab_width,0.37*h],[slab_width-0.8,0.47*h],
              [slab_width,0.61*h],[slab_width-0.5,0.79*h],
              [slab_width,0.97*h],[slab_width-0.6,h],
              [0.8,h],[0,0.98*h],[0.5,0.84*h],
              [0,0.71*h],[0.9,0.58*h],[0,0.45*h],
              [0.7,0.30*h],[0,0.17*h]]);
        else square([slab_width,h]);
}

// Rectangular saw kerf, measured normal to the broad face.
// Local 2D coordinates are [x,z]. Segment ends overlap at bends.
module kerf(a,b,y) {
    dx=b[0]-a[0]; dz=b[1]-a[1];
    translate([a[0],y,a[1]]) rotate([0,-atan2(dz,dx),0])
        translate([-cut_width/2,0,-cut_width/2])
            cube([sqrt(dx*dx+dz*dz)+cut_width,
                  cut_depth+eps,cut_width]);
}
module stroke(points,y) {
    for(j=[0:len(points)-2]) kerf(points[j],points[j+1],y);
}

// Nested angular lines: shallow upper/lower runs joined by steep diagonals.
// The equations keep the diagonal runs straight and parallel.
module face_pattern(h,y,mirror_x=false,lower_turn=true) {
    sx=slab_width/40;
    sz=h/188;
    for(i=[0:groove_count-1]) {
        upper=162-7*i;
        lower=48-5*i;
        intercept=121+14*i;
        xt=(intercept-upper)/3.15;
        xb=(intercept-lower)/3.15;
        p=[[44,upper+6.6],[xt,upper+0.15*xt],
           [xb,lower+0.15*xb],[-4,lower-0.6]];
        q=[for(v=p) [(mirror_x ? 40-v[0] : v[0])*sx,v[1]*sz]];
        if(lower_turn) stroke(q,y);
        else {
            // Reverse face in IMG_0973 has long diagonals exiting the edge.
            r=[q[0],q[1],[(mirror_x ? -5 : 45)*sx,
                        (intercept-3*45)*sz]];
            stroke(r,y);
        }
    }
}

module column() {
    union() {
        // Front slab: y=-7..0, shortened at the top.
        difference() {
            slab(height-top_offset);
            face_pattern(height-top_offset,-slab_thickness-eps);
        }
        // Rear slab meets front along a broad, overlapping contact face.
        // Its patterned outer face is at y=+7.
        translate([lateral_offset,slab_thickness,0]) difference() {
            slab(height);
            face_pattern(height,-cut_depth,true,false);
        }
    }
}
assert(cut_depth>0 && cut_depth<slab_thickness,
       "Cut depth must be smaller than slab thickness");
assert(height>top_offset && groove_count>0);
color([0.72,0.58,0.39]) render(convexity=8) column();


