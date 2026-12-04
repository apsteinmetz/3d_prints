from pathlib import Path
p=Path('column_200mm.scad')
s=p.read_text(encoding='utf-8-sig')
a=s.index('// Outline uses')
b=s.index('// Nested angular')
s=s[:a]+'''// Wedge thickness and actual geometric stone relief (not a render texture).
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
// Inner face stays flat to make the joined slabs a single printable solid.
// Outer faces, narrow edges and top are sampled as a closed triangle mesh.
module slab(h) {
    nx=ceil(slab_width/texture_pitch); nz=ceil(h/texture_pitch); ny=4;
    function id(i,j,k) = (k*(ny+1)+j)*(nx+1)+i;
    pts=[for(k=[0:nz],j=[0:ny],i=[0:nx])
        let(x=i*slab_width/nx,z=k*h/nz,u=j/ny,
            edge=(i==0 ? side_shift(z,u,1) :
                 i==nx ? side_shift(z,u,2) : 0),
            top=k==nz ? -0.18*(1+grain(x,7*u,4)) : 0)
        [x+edge,-u*thickness(x,z),z+top]];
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
    faces=concat([[0,1,3],[0,3,2]],
      [[4*n,4*n+2,4*n+3],[4*n,4*n+3,4*n+1]],
      [for(i=[0:n-1],e=[[0,2],[2,3],[3,1],[1,0]]) each
        [[4*i+e[0],4*(i+1)+e[0],4*(i+1)+e[1]],
         [4*i+e[0],4*(i+1)+e[1],4*i+e[1]]]]);
    polyhedron(points=pts,faces=faces,convexity=4);
}
module stroke(points,y) {
    for(j=[0:len(points)-2]) kerf(points[j],points[j+1]);
}

'''+s[b:]
a=s.index('module column()')
s=s[:a]+'''module carved_slab(h,reverse_pattern=false) {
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
        translate([slab_width+lateral_offset,-0.12,0])
            mirror([1,0,0]) mirror([0,1,0])
                carved_slab(height,true);
    }
}
assert(thin_edge>cut_depth+roughness);
assert(height>top_offset && groove_count>0);
// Restore the exact 200 mm overall height after the slightly chipped top.
scale([1,1,height/(height-0.18)])
    color([0.72,0.58,0.39]) render(convexity=8) column();
'''
# Keep exact tallest point using the same evaluated top mesh samples.
s=s.replace('scale([1,1,height/(height-0.18)])','top_nx=ceil(slab_width/texture_pitch);\ntop_drop=min([for(i=[0:top_nx],j=[0:4])\n    0.18*(1+grain(i*slab_width/top_nx,7*j/4,4))]);\nscale([1,1,height/(height-top_drop)])')
p.write_text(s,encoding='utf-8')
