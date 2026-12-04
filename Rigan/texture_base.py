from pathlib import Path
p=Path('column_200mm.scad');s=p.read_text(encoding='utf-8-sig')
a=s.index('echo(base_dimensions=')
s=s[:a]+'''// The base has the same seeded relief as the slabs. Texture is recessed
// from z=4, so its maximum thickness and total assembly height stay exact.
module stone_base() {
    nx=max(2,ceil(base_width/texture_pitch));
    ny=max(2,ceil(base_depth/texture_pitch));
    function id(i,j,k) = k*(nx+1)*(ny+1)+j*(nx+1)+i;
    pts=[for(k=[0:1],j=[0:ny],i=[0:nx])
        let(x=i*base_width/nx,y=j*base_depth/ny)
        [x,y,k==0 ? 0 : base_height-roughness*(1+grain(x,y,97))/2]];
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
    nx=ceil(slab_width/texture_pitch); ny=4;
    p=slab_points(height);
    ring=concat([for(i=[0:nx]) i],
       [for(j=[1:ny]) j*(nx+1)+nx],
       [for(i=[nx-1:-1:0]) ny*(nx+1)+i],
       [for(j=[ny-1:-1:1]) j*(nx+1)]);
    polygon([for(i=ring) [p[i][0],p[i][1]]]);
}
module buried_feet() {
    translate([0,0,base_height-roughness])
        linear_extrude(height=roughness+eps) union() {
            foot_profile();
            translate([slab_width+lateral_offset,-0.6])
                mirror([1,0]) mirror([0,1]) foot_profile();
        }
}
echo(base_dimensions=[base_width,base_depth,base_height]);
// Total assembly height: 204 mm.
color([0.72,0.58,0.39]) render(convexity=8) union() {
    stone_base();
    buried_feet();
    translate([0,0,base_height])
        scale([1,1,height/(height-top_drop)]) column();
}
'''
p.write_text(s,encoding='utf-8')
