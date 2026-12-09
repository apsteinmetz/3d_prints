# Prusa cam mount

A flat base with two uprights. Each upright has a slot, open at the top, and a 25.2 mm wide ×
25 mm high camera PCB slides down into the slots. The uprights and slots lean 15° forward, so the
camera (facing the front, −y) points slightly down. The slots end 3 mm above the base, so the
board stops there with room under it for a connector on its bottom edge.

Prints base down with no supports. PLA.

## Dimensions

- Base: 30.6 mm (across the PCB) × 25 mm (through the PCB) × 3 mm
- Uprights: 3.9 mm thick × 8 mm long, 26 mm along the 15° lean; 29.2 mm high overall.
  Their mid-height sits over the base centre.
- Slots (measured along the lean): 2.0 mm wide (1.6 mm PCB + 0.2 mm per side), 1.4 mm deep,
  with a 0.6 mm lead-in at the top; 23 mm high, ending 3 mm above the base, so 23 mm of the
  25 mm PCB sits in them; slot bottoms 25.6 mm apart (0.2 mm clearance at each PCB edge)
- Clear opening between the uprights: 22.8 mm, so the 22 mm cable header passes with 0.4 mm
  each side; each slot holds 1.2 mm of PCB edge. The slot depth is derived from the header width.

Header clearance and the header being centred on the board are guesses; change them at the
top of the `.scad` file.

## Files

- `prusa_cam_mount.scad`: OpenSCAD source (`part = "print"` or `"assembly"` with a ghost PCB)
- `prusa_cam_mount.stl`: print plate
