from pathlib import Path
p=Path('column_200mm.scad');s=p.read_text(encoding='utf-8-sig')
Path('column_before_top_fix.scad').write_text(s,encoding='utf-8')
s=s.replace('stone_seed = 3;','''stone_seed = 3;
// Horizontal surfaces need finer sampling than the tall slab faces.
top_texture_pitch = 1.5;
top_roughness = roughness;
top_patch_size = 3;''')
pos=s.index('// Inner faces')
s=s[:pos]+'''// Irregular stone relief in the plane of a horizontal face.
function top_relief(x,y,k=4) = top_roughness *
    max(0,min(1,0.5+grain(x*texture_scale/top_patch_size,
                         y*texture_scale/top_patch_size,k)));
function cap_drop(x,u,h) = top_relief(x,u*thickness(x,h),4);
'''+s[pos:]
s=s.replace('ceil(slab_width/texture_pitch)','ceil(slab_width/min(texture_pitch,top_texture_pitch))')
s=s.replace('ny=4','ny=max(4,ceil(thick_edge/top_texture_pitch))')
s=s.replace('top=k==nz ? -0.18*(1+grain(x,7*u,4)) : 0','top=k==nz ? -cap_drop(x,u,h) : 0')
s=s.replace('top_drop=min([for(i=[0:top_nx],j=[0:4])\n    0.18*(1+grain(i*slab_width/top_nx,7*j/4,4))]);','top_ny=max(4,ceil(thick_edge/top_texture_pitch));\ntop_drop=min([for(i=[0:top_nx],j=[0:top_ny])\n    cap_drop(i*slab_width/top_nx,j/top_ny,height)]);')
s=s.replace('ceil(base_width/texture_pitch)','ceil(base_width/top_texture_pitch)').replace('ceil(base_depth/texture_pitch)','ceil(base_depth/top_texture_pitch)')
s=s.replace('base_height-roughness*(1+grain(x,y,97))/2','base_height-top_relief(x,y,97)')
s=s.replace('base_height-roughness])','base_height-top_roughness])').replace('height=roughness+eps','height=top_roughness+eps')
p.write_text(s,encoding='utf-8')
