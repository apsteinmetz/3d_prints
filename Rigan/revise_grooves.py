from pathlib import Path
p=Path('column_200mm.scad');s=p.read_text(encoding='utf-8-sig')
Path('column_before_groove_revision.scad').write_text(s,encoding='utf-8')
a=s.index('// Nested angular lines:');b=s.index('\nmodule carved_slab',a)
s=s[:a]+'''// Front face: full-width upper runs take precedence over the diagonals.
// Diagonals continue downward; lower runs stop at the first diagonal.
// Reverse face retains the original single-upper-band angular pattern.
module face_pattern(h,y,mirror_x=false,lower_turn=true) {
    sx=slab_width/40;
    sz=h/188;
    if(lower_turn) {
        upper_boundary=162-7*(groove_count-1);
        first_diagonal=121;
        for(i=[0:groove_count-1]) {
            upper=162-7*i;
            lower=48-5*i;
            intercept=121+14*i;
            // Preserve the original shallow angle and spacing, across the slab.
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
'''+s[b:]
p.write_text(s,encoding='utf-8')
