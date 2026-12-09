# Rocky statue (PLA)

FDM/PLA version of a third-party Rocky figure model. The original files (resin-oriented STLs and
`Rocky 3D Print Instructions.docx`) are someone else's design and are not committed here; only
the files in `statue_unsupported/` listed below are.

## Files

| File | What it is |
|---|---|
| `statue_unsupported/statue_pla.scad` | My OpenSCAD source: adds a disc base to the repaired statue and scales the print (`model_scale`, default 1.5) |
| `statue_unsupported/statue_pla.stl` | Print plate: statue on its base at 150 %, 159.8 × 156.7 × 121.2 mm |
| `statue_unsupported/statue_repaired.stl` | The original `statue_unsupported.stl` repaired to one watertight solid (derived from the third-party model) |

## Changes from the original

- Mesh repaired: duplicate faces and loose slivers removed, holes and pinched edges fixed (MeshFix).
  Volume unchanged.
- Only three legs reach the bed, and only one tip touches z = 0. A 3 mm disc base (4.5 mm at 150 %),
  centred on those three feet, with the feet sunk 1.5 mm into it, gives the figure a solid footprint.
- "Amaze Amaze Amaze" in raised letters (7.5 mm, 0.9 mm high at 150 %) curves along the front edge
  of the base, under the waving and forward legs.

## Printing

PLA, base down. Needs supports under the body and the raised and forward legs (PrusaSlicer
organic supports, "everywhere": most overhangs are above the base, which "build plate only" would
skip). 0.1–0.15 mm layers.
