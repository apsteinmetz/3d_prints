from pathlib import Path
p=Path('column_200mm.scad');s=p.read_text(encoding='utf-8-sig')
s=s.replace('inscription = "Otto Rigan 2026";','inscription = "Otto Rigan";\ninscription_year = "2026";\ninscription_text_height = 1.55; // slightly larger than the previous 1.3 mm')
a=s.index('// Engrave the lettering');b=s.index('echo(base_dimensions=',a)
s=s[:a]+'''// Two-line inscription in the open top area on the left of the rear slab.
// Both lines face forward; the year sits below the name.
module base_inscription() {
    label_x=(column_xmin+lateral_offset)/2;
    label_y=column_ymax-6;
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
'''+s[b:]
p.write_text(s,encoding='utf-8')
