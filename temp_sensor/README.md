# Firebox Heat Temp. Sensor case

OpenSCAD enclosure for an Adafruit Feather ESP32-S2 and an LP803860 (2000 mAh) LiPo battery.
The SHT40 sensor stays outside the case; its STEMMA QT cable passes through a hole in the wall.

![parts](sensor%20parts.jpg)

## Files

- `temp_sensor_case_compact.scad` — case source. It draws the case and lid side by side by default
  (`part = "both"`); set `part` to `"case"`, `"lid"` or `"assembly"` for a single part or the
  assembled view.
- `copies` (default 1) repeats `"both"`, `"case"` or `"lid"` on the plate in a grid `columns` wide
  (default 1), with `plate_gap` (10 mm) between parts. For example,
  `openscad -D copies=4 -D columns=2 -o plate.stl temp_sensor_case_compact.scad`.
- `temp_sensor_case_compact.stl` — 2 case + lid sets on one plate
  (`-D copies=2`; plate about 184 × 102 mm, case 82 × 46 × 27.1 mm).

## Design

The battery is taped to the underside of the lid and hangs over the Feather, so the case is only
as big as the battery plus room at each end for the lid tabs. It has no screws: the Feather and the lid both snap
in. It is meant to stand on its USB-C end (the **bottom**). The long walls are the sides, and the
lettering reads upright with the USB-C end down.

## Features

- Battery attaches to the lid underside with double-sided tape.
- The Feather snaps in without screws. A peg on each of the four standoffs drops into a
  mounting hole, and four spring clips (two per long edge) hook 0.7 mm over the PCB edge. The hooks
  sit on the header pads, so the Feather must have no headers soldered. Each clip is a horizontal arm
  fixed to the floor at one end, with a slot through the floor under it, so it flexes sideways along
  the print layers. Press the board straight down to fit it. To remove it, pry the clips outward
  with a small flat tool.
- USB-C charging opening, and a 7 mm sensor-cable hole in the right side, 23.5 mm from the bottom
  (USB-C end).
- Three 2 × 10 mm ventilation slots through the left side, beside the Feather.
- Recessed, flush lid on an internal ledge that snaps on. A 14 mm spring tab hangs from each
  end of the lid and clicks into a small window through the end wall. To open it, push a small
  screwdriver up into each window under the hook. The sloped hook face pushes the tab in and lifts
  that end of the lid.
- "Firebox Heat / Temp. Sensor" engraved 0.6 mm into the lid.
- Small labels (3.5 mm, 0.6 mm deep) engraved on the outside walls, each between its
  opening and the lid rim: "Sensor" over the cable hole, "USB-C" over the USB-C port, and "Lid"
  over each lid-tab window.

## Printing (PLA)

- Case: open side up.
- Lid: lettering side down, tabs up (the STL is already laid out that way).

## Sensor mount

`sensor_mount.scad` — two-piece toolless mount, derived from the 2-piece
[sliding screen catch](../sliding-screen-catch/2-piece) with the catch's leg and foot removed, so the
base's underside is one flat face for the sensor.

- **mount** — screws to the surface with one countersunk screw (beveled flat head, 3/8 in / 9.525 mm
  across the top, 82°). Dovetail channel open at both ends.
- **base** — flat 25 × 30 mm plate with a dovetail tongue; slides in from either end until both detents click.

Assembled thickness ≈ 9.6 mm (base 2 mm plate + 3 mm tongue; mount 7.6 mm, of which the countersink is 3.2 mm).
All dimensions are parameters at the top of the file. Set `part` to `"print"` (`copies` sets, default 2),
`"base"`, `"mount"` or `"assembly"`.

- `sensor_mount_print.stl` — 2 sets (base + mount each) on one plate.
- `sensor_mount_base.stl`, `sensor_mount_mount.stl` — one part each, in print orientation.

Print in PLA: base smooth face down, mount mounting face down; no supports.
