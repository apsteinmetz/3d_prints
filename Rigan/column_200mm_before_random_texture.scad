// Sculptural column reconstructed from IMG_0971--IMG_0974.
// Units: millimetres. Photographic interpretation, not a measured scan.
height = 200;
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
thin_edge = 5.2;
thick_edge = 8.8;
roughness = 0.32; // broad-face relief amplitude, mm
side_roughness = 0.28;
texture_pitch = 2; // mesh sampling, mm; lower values increase render cost
stone_seed = 3;
function grain(x,z,k=0) =
    0.44*sin(47*x+31*z+79*k+stone_seed*17)*sin(19*x-53*z+23*k)
  + 0.30*sin(83*x-39*z+61*k+17)*sin(37*x+71*z+11*k)
  + 0.17*sin(153*x+117*z+47*k)
  + 0.09*sin(249*x-193*z+83*k);
function thickness(x,z) = thin_edge+(thick_edge-thin_edge)*x/slab_width
    + roughness*grain(x,z)
    + 0.16*sin(8*x+6*z)*sin(3*z+19);
function side_shift(z,u,k) = shaped_edges ?
    side_roughness*grain(7*u,z,k)+0.28*sin(7*z+90*k) : 0;
// Inner faces also carry shallow relief; a small joining overlap keeps the slabs solid.
// Outer faces, narrow edges and top are sampled as a closed triangle mesh.
module slab(h) {
    nx=ceil(slab_width/texture_pitch); nz=ceil(h/texture_pitch); ny=4;
    function id(i,j,k) = (k*(ny+1)+j)*(nx+1)+i;
    pts=[for(k=[0:nz],j=[0:ny],i=[0:nx])
        let(x=i*slab_width/nx,z=k*h/nz,u=j/ny,
            edge=(i==0 ? side_shift(z,u,1) :
                 i==nx ? side_shift(z,u,2) : 0),
            top=k==nz ? -0.18*(1+grain(x,7*u,4)) : 0)
        [x+edge,-u*thickness(x,z)-(1-u)*0.12*(1+grain(x,z,5)),z+top]];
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
top_nx=ceil(slab_width/texture_pitch);
top_drop=min([for(i=[0:top_nx],j=[0:4])
    0.18*(1+grain(i*slab_width/top_nx,7*j/4,4))]);
scale([1,1,height/(height-top_drop)])
    color([0.72,0.58,0.39]) render(convexity=8) column();



