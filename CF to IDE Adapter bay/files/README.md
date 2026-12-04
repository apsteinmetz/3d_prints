# CF to IDE Adapter Bay

![CF to IDE 5.25" caddy](cf_ide_caddy_startech_5_25.png)

3D-printable PC bay caddies / front bezels for CompactFlash-to-IDE adapter cards, modeled in OpenSCAD.

## Files

### `cf_ide_caddy_startech_3_5_original.scad`
3.5" PC bay caddy / front bezel for the StarTech IDE-to-Single-CF SSD Adapter Card Reader. Coordinate system matches the source STL, so it's a drop-in replacement (+X toward the back, +Y across the width, +Z up, base at Z = 0). Every parameter is an absolute dimension of the part; where a value was measured off the original mesh rather than chosen, the comment says so.

### `cf_ide_caddy_startech_5_25.scad`
5.25" PC bay caddy / front bezel for the same StarTech adapter, adapted in OpenSCAD from `Frontal_3.5_para_PC_de_Tarjeta_CF_a_IDE_-_Final.stl` (original object by Commodore Spain, see Leer.txt). Same coordinate system and drop-in-replacement convention as the 3.5" version, but sized for a 5.25" half-height bay (wider face, taller bezel).

### `cf_ide_caddy_52x37.scad`
3.5" PC bay caddy / front bezel variant sized for a 52 x 37 mm adapter ("CF-IDE44/2.0mm ADAPTER V.H2", the version with 4 assembly slots along its long edges). Identical to `cf_ide_caddy.scad` except for the STANDOFFS section and the width of the floor cut-out — shell, bezel, walls, floor, and the four caddy mounting holes are unchanged. Same coordinate system as above.

### `cf_ide_caddy_52x37_snap.scad`
Screwless variant of the 52 x 37 mm caddy. The board drops straight down into a pocket and is held by four snap fingers instead of screws. Shell, bezel, walls, floor, and the four caddy mounting holes are identical to `cf_ide_caddy_52x37.scad`; only the board mount and floor cut-out differ.

How it holds the board:
- Four support pads set the board height so the CF socket lines up with the slot in the face.
- Two guide walls just outside the board's long edges locate it across the caddy; the face plate stops it at the front.
- Four snap fingers, one outside each of the board's edge slots, hook over the top of the board and click into place when pressed down. A slit on either side of each finger frees it from the guide wall so it can spring.
- Two backstop lugs behind the rear edge stop the board from being driven backward when a CF card is inserted, positioned clear of the right-angle IDE header.
- A jumper relief pocket is cut through the guide wall and rear support pad over the jumper footprint on the -Y edge.

To remove the board, spring the four fingers outward.

### `gotek_3_5/bezel_extender.scad`
Simple bezel extender for a Gotek 3.5" floppy emulator: a 4-inch-wide L-shaped shelf-and-face part (horizontal base plus vertical front face) used to fill the gap between a Gotek unit and the drive bay opening. Not part of the CF-to-IDE adapter family, but included here as a related bay-fitting accessory. Hot glue to GOTEK.

## Other files

- `Video_Bracket_HDMI_Pass-through.stl` — HDMI pass-through video bracket.
- `cf_ide_caddy_startech_5_25.png` / `.stl` — rendered image and exported mesh for the 5.25" StarTech caddy.
- `gotek_3_5/bezel_extender.stl` — exported mesh for the Gotek bezel extender.
