from pathlib import Path
p=Path('column_200mm.scad');s=p.read_text(encoding='utf-8-sig')
s=s.replace('upper_boundary=162-7*(groove_count-1);','upper_run_count=max(1,groove_count-2); // remove the lowest two upper runs\n        upper_boundary=162-7*(upper_run_count-1);')
s=s.replace('            stroke([[-4*sx,(upper-0.6)*sz],\n                    [44*sx,(upper+6.6)*sz]],y);','            if(i<upper_run_count)\n                stroke([[-4*sx,(upper-0.6)*sz],\n                        [44*sx,(upper+6.6)*sz]],y);')
p.write_text(s,encoding='utf-8')
