from pathlib import Path
p=Path('column_200mm.scad')
s=p.read_text(encoding='utf-8-sig')
Path('column_200mm_before_random_texture.scad').write_text(s,encoding='utf-8')
a=s.index('function grain(');b=s.index('// Inner faces',a)
s=s[:a]+'''// Seeded value noise: independent random lattice heights, smoothly blended.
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
'''+s[b:]
p.write_text(s,encoding='utf-8')
