# 3D prints

A collection of separate 3D-print projects, one per folder, mostly parametric OpenSCAD.
`README.md` is the index of projects; keep its table up to date when a project is added,
renamed or removed. Some projects have their own `README.md` or `CLAUDE.md`
(e.g. `sliding-screen-catch/CLAUDE.md`): read it before working in that folder. Its rules
take precedence over this file for that project.

## Printer and materials

- Printer: **Original Prusa MK3S**, 0.4 mm nozzle, bed 250 × 210 mm. Every print plate must fit it.
- Default material is **PLA** unless a project says otherwise (phone cases are TPU 95A;
  `phone_cases/MK3S_Prusament_TPU95A.ini` holds those slicer settings).
- Slicer: PrusaSlicer. `.3mf` files are PrusaSlicer projects, which the user often re-saves by hand
  (painted supports, tuned settings). Do not regenerate or overwrite a `.3mf` without asking.

## Design conventions

- OpenSCAD is the target for designs. create an STL file as well.
- Units are millimetres. Z up, the print bed at z = 0 for print layouts.
- Keep every dimension as a named parameter at the top of the `.scad` file (or in the project's
  shared/common file). Derive dependent values instead of hard-coding them. Mark any value not
  measured or confirmed by the user with `// guess`.
- One module per feature, combined in a top-level module per part.
- Prefer toolless designs rather than requiring screws or other assembly hardware.
- Each file has a header comment saying what the part is, its coordinate system, how it is
  oriented in use, and how it prints.
- Use a `part = "..."` selector when a file has several parts (`"print"`/`"both"`, single parts,
  `"assembly"`), defaulting to the print layout. Where useful, `copies`/`columns` repeat parts on
  the plate.
- Design for printing without supports where practical: overhangs ≤ 45°, flat faces on the bed,
  holes and slots oriented so they print cleanly. Say so when a design needs supports.
- Fit clearances that have worked: sliding dovetail 0.2 mm per side; snap/detent interference about
  0.4 mm. Reuse proven geometry from other projects (e.g. the dovetail in `sliding-screen-catch`)
  rather than re-inventing it.
- For flexing PLA parts (clips, spring legs, tabs) keep the bending strain at or below about 1 %
  and show the calculation, ideally as an `echo`/`assert` in the file.
- When a design change affects how the user describes the part, describe it in the user's
  terms (e.g. in `temp_sensor`, the USB-C end is the **bottom** and the long walls are the **sides**).

## Tools

- In Linux OpenSCAD 2021.01 is a **Flatpak**; there is no `openscad` on PATH. Run it with absolute paths:
  `flatpak run org.openscad.OpenSCAD -o "$PWD/part.stl" "$PWD/part.scad"`
  (add `-D 'part="lid"'` etc. to override parameters). Version 2021.01 lacks newer features
  (no `textmetrics`, no Manifold backend), so keep code compatible with it.
- PrusaSlicer 2.9 is a Flatpak too: `flatpak run com.prusa3d.PrusaSlicer`.
- Remaining instructions apply to Windows machines as well.
- Python: Pillow and numpy are available; trimesh and matplotlib are not.
- After changing a model, render it to STL and check that the render succeeds, gives a single
  manifold solid per part, and that the overall size and plate layout are as expected.

## Outputs

- STL files are committed next to their source, named after it. A project's STL normally holds
  the complete print plate (e.g. case and lid together). Regenerate the STL whenever the source
  changes, and update the project README's dimensions and file list.
- Do not create preview PNGs or other images unless the user asks.
- `.gcode`, logs, backups, zips and HEIC photos are git-ignored; do not commit them.

## Third-party designs

`PCI HDMI Pass-through` and `CF to IDE Adapter bay` contain other people's Thingiverse designs
under Creative Commons licenses. Keep their `LICENSE.txt` and `README.txt`, keep attribution when
deriving from them, and say in the README which files are the user's own.

## Git

- Remote: https://github.com/apsteinmetz/3d_prints, branch `main`. The repo is **public**.
- Commit only when the user asks. Commit with the GitHub noreply email
  (`10889837+apsteinmetz@users.noreply.github.com`); the user does not want a personal email in the
  public history.
- Commit sources, STLs and README updates for a change together, with a message naming the project.
