// Sculptural column reconstructed from IMG_0971--IMG_0974.
// Units: millimetres. Photographic interpretation, not a measured scan.
height = 200; // column height above base
base_margin = 2; // clearance beyond every outermost column edge
base_height = 4;
inscription = "Otto Rigan";
inscription_year = "2026";
inscription_text_height = 1.55; // slightly larger than the previous 1.3 mm
inscription_depth = 0.65;
slab_width = 40;
// Cross-section thickness is controlled by thin_edge and thick_edge below.
lateral_offset = 12;
top_offset = 12;
cut_depth = 1.5;
cut_width = 1.25;
groove_count = 9;
// Set false to straighten narrow-edge outlines; face relief remains.
shaped_edges = true;
$fn = 24;
eps = 0.02;

// Wedge thickness and actual geometric stone relief (not a render texture).
// Each slab tapers across its width; relief remains small relative to the kerfs.
thin_edge = 5;
thick_edge = 15;
roughness = 0.5; // broad-face relief amplitude, mm
side_roughness = 0.28;
texture_pitch = 7; // mesh sampling, mm; lower values increase render cost
stone_seed = 3;
// Horizontal surfaces need finer sampling than the tall slab faces.
top_texture_pitch = 1.5;
top_roughness = roughness;
top_patch_size = 3;
// Seeded value noise: independent random lattice heights, smoothly blended.
// Larger and smaller patches replace the previous repeating sine waves.
// Changing stone_seed produces a different, repeatable stone surface.
texture_scale = max(3, texture_pitch*1.6); // size of the main irregular patches
function fract(v) = v-floor(v);
function stone_hash(i,j,k=0) = 2*fract(sin(i*127.1+j*311.7+
    k*74.7+stone_seed*91.37)*43758.5453123)-1;
function blend(t) = t*t*(3-2*t);
function mix(a,b,t) = a+(b-a)*t;
function stone_noise(x,z,k=0) =
    let(ix=floor(x), iz=floor(z), u=blend(fract(x)),v=blend(fract(z)))
    mix(mix(stone_hash(ix,iz,k),stone_hash(ix+1,iz,k),u),
        mix(stone_hash(ix,iz+1,k),stone_hash(ix+1,iz+1,k),u),v);
function grain(x,z,k=0) =
    let(q=texture_scale,
        // Warp the coordinates with a separate broad noise field to avoid
        // regularly aligned bumps, even when sampling with a coarse mesh.
        wx=x/q+0.7*stone_noise(x/(q*3),z/(q*3),k+21),
        wz=z/q+0.7*stone_noise(x/(q*3)+17,z/(q*3)-11,k+37))
    0.52*stone_noise(wx,wz,k)
  + 0.28*stone_noise(1.73*wx+0.61*wz+13,-0.61*wx+1.73*wz-7,k+5)
  + 0.20*stone_noise(3.19*wx-1.13*wz-23,1.13*wx+3.19*wz+19,k+11);
function thickness(x,z) = thin_edge+(thick_edge-thin_edge)*x/slab_width
    + roughness*grain(x,z)
    + 0.16*stone_noise(x/11,z/15,71);
function side_shift(z,u,k) = shaped_edges ?
    side_roughness*grain(7*u,z,k)
    +0.28*stone_noise(1.7*u,z/12,k+83) : 0;
// Irregular stone relief in the plane of a horizontal face.
function top_relief(x,y,k=4) = top_roughness *
    max(0,min(1,0.5+grain(x*texture_scale/top_patch_size,
                         y*texture_scale/top_patch_size,k)));
function cap_drop(x,u,h) = top_relief(x,u*thickness(x,h),4);
// Inner faces also carry shallow relief; a small joining overlap keeps the slabs solid.
// Outer faces, narrow edges and top are sampled as a closed triangle mesh.
// Share the exact slab vertices with the base footprint calculation.
function slab_points(h) =
    let(nx=ceil(slab_width/min(texture_pitch,top_texture_pitch)), nz=ceil(h/texture_pitch), ny=max(4,ceil(thick_edge/top_texture_pitch)))
    [for(k=[0:nz],j=[0:ny],i=[0:nx])
        let(x=i*slab_width/nx,z=k*h/nz,u=j/ny,
            edge=(i==0 ? side_shift(z,u,1) :
                 i==nx ? side_shift(z,u,2) : 0),
            top=k==nz ? -cap_drop(x,u,h) : 0)
        [x+edge,-u*thickness(x,z)-(1-u)*0.12*(1+grain(x,z,5)),z+top]];
module slab(h) {
    nx=ceil(slab_width/min(texture_pitch,top_texture_pitch)); nz=ceil(h/texture_pitch); ny=max(4,ceil(thick_edge/top_texture_pitch));
    function id(i,j,k) = (k*(ny+1)+j)*(nx+1)+i;
    pts=slab_points(h);
    // The bottom is exactly planar. Top peaks are kept at or below h.
    faces=concat(
      [for(k=[0:nz-1],i=[0:nx-1]) each
        [[id(i,0,k),id(i+1,0,k),id(i+1,0,k+1)],
         [id(i,0,k),id(i+1,0,k+1),id(i,0,k+1)]]],
      [for(k=[0:nz-1],i=[0:nx-1]) each
        [[id(i,ny,k),id(i,ny,k+1),id(i+1,ny,k+1)],
         [id(i,ny,k),id(i+1,ny,k+1),id(i+1,ny,k)]]],
      [for(k=[0:nz-1],j=[0:ny-1]) each
        [[id(0,j,k),id(0,j,k+1),id(0,j+1,k+1)],
         [id(0,j,k),id(0,j+1,k+1),id(0,j+1,k)],
         [id(nx,j,k),id(nx,j+1,k+1),id(nx,j,k+1)],
         [id(nx,j,k),id(nx,j+1,k),id(nx,j+1,k+1)]]],
      [for(j=[0:ny-1],i=[0:nx-1]) each
        [[id(i,j,0),id(i,j+1,0),id(i+1,j+1,0)],
         [id(i,j,0),id(i+1,j+1,0),id(i+1,j,0)],
         [id(i,j,nz),id(i+1,j+1,nz),id(i,j+1,nz)],
         [id(i,j,nz),id(i+1,j,nz),id(i+1,j+1,nz)]]]);
    polyhedron(points=pts,faces=faces,convexity=8);
}

// Subdivided cutters follow the tapered, dappled face. Their bottoms sit
// 1.5 mm beneath the local surface, keeping grooves continuous on the wedge.
module kerf(a,b,y=0) {
    dx=b[0]-a[0]; dz=b[1]-a[1]; length=sqrt(dx*dx+dz*dz);
    n=max(1,ceil(length/texture_pitch));
    px=-dz/length*cut_width/2; pz=dx/length*cut_width/2;
    pts=[for(i=[0:n],side=[-1,1],bottom=[0,1])
      let(x=a[0]+dx*i/n+side*px,z=a[1]+dz*i/n+side*pz)
      [x,-thickness(x,z)+(bottom ? cut_depth : -1),z]];
    faces=concat([[0,2,3],[0,3,1]],
      [[4*n,4*n+3,4*n+2],[4*n,4*n+1,4*n+3]],
      [for(i=[0:n-1],e=[[0,2],[2,3],[3,1],[1,0]]) each
        [[4*i+e[0],4*(i+1)+e[0],4*(i+1)+e[1]],
         [4*i+e[0],4*(i+1)+e[1],4*i+e[1]]]]);
    polyhedron(points=pts,faces=faces,convexity=4);
}
module stroke(points,y) {
    for(j=[0:len(points)-2]) kerf(points[j],points[j+1]);
}

// Front face: full-width upper runs take precedence over the diagonals.
// Diagonals continue downward; lower runs stop at the first diagonal.
// Reverse face retains the original single-upper-band angular pattern.
module face_pattern(h,y,mirror_x=false,lower_turn=true) {
    sx=slab_width/40;
    sz=h/188;
    if(lower_turn) {
        upper_run_count=max(1,groove_count-2); // remove the lowest two upper runs
        upper_boundary=162-7*(upper_run_count-1);
        first_diagonal=121;
        for(i=[0:groove_count-1]) {
            upper=162-7*i;
            lower=48-5*i;
            intercept=121+14*i;
            // Preserve the original shallow angle and spacing, across the slab.
            if(i<upper_run_count)
                stroke([[-4*sx,(upper-0.6)*sz],
                        [44*sx,(upper+6.6)*sz]],y);
            // Clip steep lines to the underside of the lowest upper run.
            // Extending beyond the right/bottom edges lets the slab trim them.
            xt=(intercept-upper_boundary)/3.15;
            if(xt<44)
                stroke([[xt*sx,(upper_boundary+0.15*xt)*sz],
                        [44*sx,(intercept-3*44)*sz]],y);
            // The first steep diagonal trims every shallow lower run.
            xb=(first_diagonal-lower)/3.15;
            stroke([[-4*sx,(lower-0.6)*sz],
                    [xb*sx,(lower+0.15*xb)*sz]],y);
        }
    } else {
        // Original reverse-face equations and endpoints, unchanged.
        for(i=[0:groove_count-1]) {
            upper=162-7*i;
            lower=48-5*i;
            intercept=121+14*i;
            xt=(intercept-upper)/3.15;
            xb=(intercept-lower)/3.15;
            p=[[44,upper+6.6],[xt,upper+0.15*xt],
               [xb,lower+0.15*xb],[-4,lower-0.6]];
            q=[for(v=p) [(mirror_x ? 40-v[0] : v[0])*sx,v[1]*sz]];
            r=[q[0],q[1],[(mirror_x ? -5 : 45)*sx,
                        (intercept-3*45)*sz]];
            stroke(r,y);
        }
    }
}

module carved_slab(h,reverse_pattern=false) {
    difference() {
        slab(h);
        face_pattern(h,0,reverse_pattern,!reverse_pattern);
    }
}
module column() {
    union() {
        carved_slab(height-top_offset);
        // Mirror the wedge in both x and y: opposite outer faces are carved,
        // with the thick edges on opposite sides, as in the end views.
        translate([slab_width+lateral_offset,-0.6,0])
            mirror([1,0,0]) mirror([0,1,0])
                carved_slab(height,true);
    }
}
assert(thin_edge>cut_depth+roughness);
assert(height>top_offset && groove_count>0);
// Restore the exact 200 mm overall height after the slightly chipped top.
top_nx=ceil(slab_width/min(texture_pitch,top_texture_pitch));
top_ny=max(4,ceil(thick_edge/top_texture_pitch));
top_drop=min([for(i=[0:top_nx],j=[0:top_ny])
    cap_drop(i*slab_width/top_nx,j/top_ny,height)]);
// Bound both rough, tapered slabs, including texture and narrow-edge relief.
// The rectangle automatically follows changes to thickness, offset and seed.
footprint_points=concat(slab_points(height-top_offset),
    [for(p=slab_points(height))
        [slab_width+lateral_offset-p[0],-0.6-p[1],p[2]]]);
column_xmin=min([for(p=footprint_points) p[0]]);
column_xmax=max([for(p=footprint_points) p[0]]);
column_ymin=min([for(p=footprint_points) p[1]]);
column_ymax=max([for(p=footprint_points) p[1]]);
base_width=column_xmax-column_xmin+2*base_margin;
base_depth=column_ymax-column_ymin+2*base_margin;
// The base has the same seeded relief as the slabs. Texture is recessed
// from z=4, so its maximum thickness and total assembly height stay exact.
module stone_base() {
    nx=max(2,ceil(base_width/top_texture_pitch));
    ny=max(2,ceil(base_depth/top_texture_pitch));
    function id(i,j,k) = k*(nx+1)*(ny+1)+j*(nx+1)+i;
    pts=[for(k=[0:1],j=[0:ny],i=[0:nx])
        let(x=i*base_width/nx,y=j*base_depth/ny)
        [x,y,k==0 ? 0 : base_height-top_relief(x,y,97)]];
    faces=concat(
      [for(j=[0:ny-1],i=[0:nx-1]) each
       [[id(i,j,0),id(i,j+1,0),id(i+1,j+1,0)],
        [id(i,j,0),id(i+1,j+1,0),id(i+1,j,0)],
        [id(i,j,1),id(i+1,j+1,1),id(i,j+1,1)],
        [id(i,j,1),id(i+1,j,1),id(i+1,j+1,1)]]],
      [for(i=[0:nx-1]) each
       [[id(i,0,0),id(i+1,0,0),id(i+1,0,1)],
        [id(i,0,0),id(i+1,0,1),id(i,0,1)],
        [id(i,ny,0),id(i,ny,1),id(i+1,ny,1)],
        [id(i,ny,0),id(i+1,ny,1),id(i+1,ny,0)]]],
      [for(j=[0:ny-1]) each
       [[id(0,j,0),id(0,j,1),id(0,j+1,1)],
        [id(0,j,0),id(0,j+1,1),id(0,j+1,0)],
        [id(nx,j,0),id(nx,j+1,1),id(nx,j,1)],
        [id(nx,j,0),id(nx,j+1,0),id(nx,j+1,1)]]]);
    translate([column_xmin-base_margin,column_ymin-base_margin,0])
        polyhedron(points=pts,faces=faces,convexity=4);
}
// Extend just the column's foot into the textured base to prevent tiny
// air pockets at the joint. This buried support is hidden under the slabs.
module foot_profile() {
    nx=ceil(slab_width/min(texture_pitch,top_texture_pitch)); ny=max(4,ceil(thick_edge/top_texture_pitch));
    p=slab_points(height);
    ring=concat([for(i=[0:nx]) i],
       [for(j=[1:ny]) j*(nx+1)+nx],
       [for(i=[nx-1:-1:0]) ny*(nx+1)+i],
       [for(j=[ny-1:-1:1]) j*(nx+1)]);
    polygon([for(i=ring) [p[i][0],p[i][1]]]);
}
module buried_feet() {
    translate([0,0,base_height-top_roughness])
        linear_extrude(height=top_roughness+eps) union() {
            foot_profile();
            translate([slab_width+lateral_offset,-0.6])
                mirror([1,0]) mirror([0,1]) foot_profile();
        }
}
// Two-line inscription in the open front-right area of the base top.
// Both lines face forward; the year sits below the name.
module base_inscription() {
    label_x=(slab_width+column_xmax)/2;
    label_y=column_ymin+6;
    name_width=min(10,lateral_offset-2);
    translate([label_x,label_y,
               base_height-top_roughness-inscription_depth])
        linear_extrude(height=top_roughness+inscription_depth+eps) {
            translate([0,1.2])
                resize([name_width,inscription_text_height])
                    text(inscription,size=2,font="Arial:style=Bold",
                         halign="center",valign="center",$fn=24);
            translate([0,-1.2])
                resize([name_width*0.45,inscription_text_height])
                    text(inscription_year,size=2,font="Arial:style=Bold",
                         halign="center",valign="center",$fn=24);
        }
}
echo(base_dimensions=[base_width,base_depth,base_height]);
// Total assembly height: 204 mm.
color([0.72,0.58,0.39]) render(convexity=8) union() {
    difference() {
        stone_base();
        base_inscription();
    }
    buried_feet();
    translate([0,0,base_height])
        scale([1,1,height/(height-top_drop)]) column();
}

