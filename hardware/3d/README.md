# Drought History: 3D-printable parts

Pot label stakes and a centred weighing cradle. The cradle keeps each pot at the same place on the balance. Zero the balance with the empty cradle on it.

**Status:** CAD available: drafted in OpenSCAD and rendered to STL. Not sliced, printed or fit-checked.

Source: `drought-history.scad` (OpenSCAD 2021.01 or later). Board and sensor sizes are nominal: measure yours and edit the source before printing.

| File | Size X × Y × Z (mm) | Solid volume, before (cm³) | Revision 3 (cm³) | Saved |
|---|---|---|---|---|
| `stl/weigh-cradle.stl` | 91 × 91 × 10 | 33.4 | 27.9 | 17% |
| `stl/label-stake.stl` | 34 × 87.99 × 2 | 1.9 | 1.7 | 8% |
| **All** | | 35.3 | 29.6 | 16% |

**Revision 3 (2026-12-18):** The weighing cradle has a tapered outer wall (2.4 mm at the rim), a chamfered bed edge and six extra windows under the pot rim; the label stake is rounded, with a tapered stem. Hole sizes and positions, seats, fits and overall sizes are unchanged; checked with `parts_check.json` (OasisAgritech parts checker). Solid volume is the plastic in a fully solid part; real prints use less with infill.

## Printing

- Stage 1, bench and demo: PLA+, indoors only. It softens at about 55–60 °C: never outdoors or in a barn, and never left in a parked vehicle or closed trunk in a warm climate.
- Stage 2, field trial, once the geometry is settled: ASA for sun and barns, or PETG for shade. Set `material_profile` to `ASA_FIELD` or `PETG_FIELD` and export again; the STL files are `PLA_BENCH`.
- Guide: https://oasisagritech.org/designs/print-guide/

3D view: https://oasisagritech.org/designs/drought-history/

Licence: CERN-OHL-P-2.0 (hardware).
