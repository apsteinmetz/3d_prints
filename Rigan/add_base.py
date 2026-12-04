from pathlib import Path
p=Path('column_200mm.scad')
s=p.read_text(encoding='utf-8-sig')
s=s.replace('height = 200;','height = 200; // column height above base\nbase_width = 18;\nbase_depth = 18;\nbase_height = 4;')
s=s.replace('scale([1,1,height/(height-top_drop)])\n    color([0.72,0.58,0.39]) render(convexity=8) column();','''// Base centered under the combined slab footprint. Total height: 204 mm.
color([0.72,0.58,0.39]) render(convexity=8) union() {
    translate([(slab_width+lateral_offset-base_width)/2,
               (-thick_edge+thick_edge-0.6)/2-base_depth/2,0])
        cube([base_width,base_depth,base_height]);
    translate([0,0,base_height])
        scale([1,1,height/(height-top_drop)]) column();
}''')
p.write_text(s,encoding='utf-8')
