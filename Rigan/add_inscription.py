from pathlib import Path
p=Path('column_200mm.scad');s=p.read_text(encoding='utf-8-sig')
s=s.replace('base_height = 4;','''base_height = 4;
inscription = "Otto Rigan 2026";
inscription_depth = 0.65;''')
s=s.replace('echo(base_dimensions=[base_width,base_depth,base_height]);','''// Engrave the lettering into the narrow front ledge, facing the viewer.
// The cutter reaches below the deepest top-surface relief.
module base_inscription() {
    translate([(column_xmin+column_xmax)/2,
               column_ymin-base_margin/2,
               base_height-top_roughness-inscription_depth])
        linear_extrude(height=top_roughness+inscription_depth+eps)
            resize([min(26,base_width-4),1.3])
                text(inscription,size=2,font="Arial:style=Bold",
                     halign="center",valign="center",$fn=24);
}
echo(base_dimensions=[base_width,base_depth,base_height]);''')
s=s.replace('    stone_base();','    difference() {\n        stone_base();\n        base_inscription();\n    }')
p.write_text(s,encoding='utf-8')
