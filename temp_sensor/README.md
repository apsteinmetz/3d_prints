# Firebox Heat Temp. Sensor case

OpenSCAD enclosure for an Adafruit Feather ESP32-S2 and an LP803860 (2000 mAh) LiPo battery.
The SHT40 sensor stays outside the case; its STEMMA QT cable passes through a hole in the wall.

![parts](sensor%20parts.jpg)

## Files

- `temp_sensor_case.scad` — standard version source.
- `temp_sensor_case_compact.scad` — compact version source (standalone; the two files share no code).
- Each file draws the case and lid side by side by default (`part = "both"`); set `part` to
  `"case"`, `"lid"` or `"assembly"` for a single part or the assembled view.
- `temp_sensor_case.stl` — standard version, case and lid together on one plate
  (case 74 × 69.4 × 23.5 mm).
- `temp_sensor_case_compact.stl` — compact version, case and lid together on one plate
  (case 82 × 46 × 26.1 mm).

## Versions

- **Standard:** the battery is taped to the case floor beside the Feather.
- **Compact:** the battery is taped to the underside of the lid and hangs over the Feather,
  so the case is only as big as the battery plus the two screw posts. It is about 18% smaller
  by volume, a little taller, and the lettering runs along the lid instead of across it.

## Features

- Battery attaches with double-sided tape (case floor, or lid underside in the compact version).
- Four Feather standoffs with pilot holes for M2.5 self-tapping screws.
- USB-C charging opening and a 7 mm sensor-cable hole.
- Recessed, flush lid on an internal ledge, held by two screws on opposite corners
  (8.4 mm overall, 5.6 mm head) in 2.25 mm deep straight-sided counterbores.
- "Firebox Heat / Temp. Sensor" engraved 0.6 mm into the lid.

## Printing (PLA)

- Case: open side up.
- Lid: flat side down, lettering facing up.
