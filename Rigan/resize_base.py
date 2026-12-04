from pathlib import Path
p=Path('column_200mm.scad');s=p.read_text(encoding='utf-8-sig')
s=s.replace('base_width = 18;\nbase_depth = 18;','base_margin = 2; // clearance beyond every outermost column edge')
a=s.index('module slab(h) {');b=s.index('    // The bottom',a)
old=s[a:b]
start=old.index('    pts=');points=old[start:].replace('    pts=','',1).strip().rstrip(';')
s=s[:a]+'''// Share the exact slab vertices with the base footprint calculation.
function slab_points(h) =
    let(nx=ceil(slab_width/texture_pitch), nz=ceil(h/texture_pitch), ny=4)
    '''+points+''';
module slab(h) {
    nx=ceil(slab_width/texture_pitch); nz=ceil(h/texture_pitch); ny=4;
    function id(i,j,k) = (k*(ny+1)+j)*(nx+1)+i;
    pts=slab_points(h);
'''+s[b:]
a=s.index('// Base centered');b=s.index('    translate([0,0,base_height])',a)
s=s[:a]+'''// Bound both rough, tapered slabs, including texture and narrow-edge relief.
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
echo(base_dimensions=[base_width,base_depth,base_height]);
// Total assembly height: 204 mm.
color([0.72,0.58,0.39]) render(convexity=8) union() {
    translate([column_xmin-base_margin,column_ymin-base_margin,0])
        cube([base_width,base_depth,base_height]);
'''+s[b:]
p.write_text(s,encoding='utf-8')
