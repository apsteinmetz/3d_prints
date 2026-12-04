# Sculptural column — stone surface revision

Open `column_200mm.scad` in OpenSCAD. `column_200mm.stl` is the matching printable solid.

- Overall height: 200 mm, flat base.
- Two offset slabs, each tapering from nominal 5.2 to 8.8 mm across its width.
- Opposed thick edges, based on the photographic end views.
- Actual mesh relief on broad faces, exposed inner faces, narrow sides and top.
- Nominal outer-face relief: 0.32 mm; narrow-edge relief: 0.28 mm.
- Straight angular grooves follow the tapered surface with 1.5 mm depth in the thickness direction. Local stone relief and mesh sampling produce small variations from exact normal depth.
- Width, taper and texture are photographic estimates, not measured dimensions.

Adjust `thin_edge`, `thick_edge`, `roughness`, `side_roughness`, and `stone_seed` near the top of the source. `texture_pitch` controls surface sampling and rendering cost. The earlier rectangular version is retained as `column_200mm_v1.scad`.

The slabs overlap internally to create one watertight part. The source is self-contained and needs no external mesh or library.

Texture revision: seeded multiscale value noise with coordinate warping replaces periodic sine-wave relief. Change stone_seed for a new random realization; texture_scale controls patch size. Existing thickness, roughness and texture_pitch settings are preserved.

Base revision: centered rectangular pedestal, 18 x 18 x 4 mm. Column height above the base remains 200 mm; total assembly height is 204 mm. Current saved thickness and texture settings were preserved.

Base correction: the pedestal now automatically bounds all rough slab vertices and extends 2 mm beyond the column on each side. Height remains 4 mm; assembly height remains 204 mm. The earlier 18 x 18 mm specification is superseded.

Top-surface correction: slab caps and base top use dedicated 1.5 mm sampling and 3 mm random patches, with top_roughness matching the face roughness. This replaces the old weak 0.18 mm cap variation. Height and rectangular base margins are preserved.

Groove revision: front upper runs now cross the full slab width. Diagonals are clipped below the lowest upper run and continue downward to the slab edge. Lower runs terminate at the first diagonal. Reverse-face groove equations and endpoints are preserved.

Upper-band adjustment: removed the two lowest upper runs from the front face (seven remain), extending all steep diagonals upward to the new lowest run. Lower runs and reverse face remain unchanged.

Inscription: Otto Rigan 2026 is engraved into the top front ledge of the base, inside the 2 mm border. The cutting tool extends beneath the rough relief for continuous lettering.

Inscription layout update: moved the engraving to the exposed top area left of the rear slab. Otto Rigan appears above 2026. Letter height is now 1.55 mm, increased from 1.3 mm.

Inscription position: moved the two-line name/year to the exposed front-right area on the top of the base, preserving text size and engraving depth.
