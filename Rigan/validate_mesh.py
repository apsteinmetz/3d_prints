import re,collections,json
from pathlib import Path
s=Path('column_200mm.stl').read_text()
v=[tuple(map(float,p)) for p in re.findall(r'vertex\s+(\S+)\s+(\S+)\s+(\S+)',s)]
e=collections.Counter(); adj=collections.defaultdict(set)
for i in range(0,len(v),3):
 t=v[i:i+3]
 for a,b in zip(t,t[1:]+t[:1]):
  e[tuple(sorted((a,b)))]+=1;adj[a].add(b);adj[b].add(a)
remaining=set(v); components=0
while remaining:
 components+=1; stack=[remaining.pop()]
 while stack:
  for n in adj[stack.pop()]:
   if n in remaining: remaining.remove(n);stack.append(n)
report=dict(bounds=[[min(p[i] for p in v),max(p[i] for p in v)] for i in range(3)],components=components,non_manifold_edges=sum(c!=2 for c in e.values()),triangles=len(v)//3)
Path('mesh_validation.json').write_text(json.dumps(report,indent=2))
print(report)
