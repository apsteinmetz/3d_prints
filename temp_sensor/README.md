# Firebox Heat Temp. Sensor case

OpenSCAD enclosure for an Adafruit Feather ESP32-S2 and an LP803860 (2000 mAh) LiPo battery.
The SHT40 sensor stays outside the case; its STEMMA QT cable passes through a hole in the wall.

![parts](sensor%20parts.jpg)

## Files

- `temp_sensor_case.scad` — parametric source. Set `part` to `"case"`, `"lid"`, `"both"` or `"assembly"`.
- `temp_sensor_case.stl` — case body.
- `temp_sensor_lid.stl` — lid.

## Features

- Battery attaches to the case floor with double-sided tape.
- Four Feather standoffs with pilot holes for M2.5 self-tapping screws.
- USB-C charging opening and a 7 mm sensor-cable hole.
- Recessed, flush lid on an internal ledge, held by two screws on opposite corners
  (8.4 mm overall, 5.6 mm head) in 2.25 mm deep straight-sided counterbores.
- "Firebox Heat / Temp. Sensor" engraved 0.6 mm into the lid.

## Printing (PLA, no supports)

- Case: open side up.
- Lid: flat side down, lettering facing up.
