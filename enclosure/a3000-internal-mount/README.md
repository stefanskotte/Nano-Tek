# Amiga 3000 internal drive mount

A 3D-printed mount that fits the Nano-Tek and an ESP32-S3 SuperMini in an Amiga 3000's internal floppy drive position. It's built on _antongale_'s [Amiga 3000 Drive Mount](https://www.thingiverse.com/thing:3086525) plate: the plate, its two tray clips, the upright front tab and the 94 × 70 mm drive screw holes are unchanged. The standoffs for the Nano-Tek and a cradle for the ESP32 are added to the plate's flat face.

As with the [Amiga 500](../a500-internal-bracket/) and [Amiga 1200](../a1200-internal-bracket/) brackets, the ESP32 plugs into the Nano-Tek's USB-C port through a straight USB-C coupler, and the cradle carries its weight.

![Rotated version, printed and fitted](images/printed_rotated.jpg)

## Two versions

| | [Rotated](rotated/) (recommended) | [Original](original/) |
|---|---|---|
| Nano-Tek orientation | Turned 90° clockwise: the Berg power connector (CN1) faces the cable end, opposite the tab | The 34-pin header faces the cable end and the Berg faces the side of the drive bay |
| Power connector | A standard floppy power plug fits | **The power plug hits the A3000 chassis.** A vertical (top-entry) Berg connector has to be retrofitted in place of CN1 |
| ESP32 run | Across the plate, from the board back toward the tab | Along the cable end, beside the board |
| Status | Printed and tested | Earlier layout, kept for boards with a vertical Berg connector |

![Original and rotated versions compared](images/versions_compared.png)

Use the **rotated** version unless you have, or want to fit, a vertical Berg power connector. In the original layout, the plug goes into CN1 sideways, toward the side of the drive bay, and there's no room for it in an A3000. Desoldering CN1 and fitting a vertical 4-pin floppy power header lets the plug go in from above instead.

## Single-piece or multi-piece

Each version comes as both:

- **Single piece** (`*_one_piece`): the plate with the standoffs and cradle built on. The tab and clips hang below the flat face, so it needs **supports** under the plate.
- **Multi-piece** (`*_plate`, `*_carrier`, `*_pins`): the plate prints exactly like the original (with four small square holes added). The standoffs and cradle sit on a separate 1.6 mm carrier, which four snap pins clip to the plate. **No supports**. The pins can be glued if you want it permanent. The boards sit 1.6 mm higher than on the single piece.

Each version's folder has the STEP and STL files for both, the OpenSCAD source and its own README.

## Folder layout

```
a3000_drive_mount.stl   antongale's A3000 drive mounting plate (CC BY-SA); both .scad files import it
images/                 Photo and comparison render
rotated/                Rotated version (recommended): .scad, STEP + STL, renders, README
original/               Original version (needs a vertical Berg): .scad, STEP + STL, renders, README
```

## Parts used

The same as the A500 and A1200 brackets:

| Part | Link | Notes |
|---|---|---|
| ESP32-S3 SuperMini | [AliExpress](https://www.aliexpress.com/item/1005007785809540.html) | 22.4 × 18 mm PCB; its USB-C socket sticks out 0.6 mm past the board |
| USB-C male-to-male adaptor | [AliExpress](https://www.aliexpress.com/item/1005011783048286.html) | Straight coupler, marked "3.1 TYPE-C 10Gbps"; leaves a 20 mm gap between the Nano-Tek and the ESP32 |

Use an ESP32-S3 (or S2), not a C3, if the ESP32 is to appear to FlashFloppy as a USB stick, and a coupler that passes the USB 2.0 data lines through. The [A500 README](../a500-internal-bracket/README.md#parts-used) has the details.

## Hardware

- The A3000's original drive screws and tray, as for a standard drive
- 3 × M2.5 heat-set inserts (3.6 mm hole, 4.5 mm deep) and 3 × M2.5 × 5 mm screws for the Nano-Tek. For self-tapping screws instead, set `use_inserts = false` (2.1 mm pilot).
- 2 zip ties for the ESP32 cradle
- Original version only: a vertical (top-entry) 4-pin floppy power header to replace CN1

## STEP files

The OpenSCAD `.scad` files are the parametric source. The STEP files are exported from them for use in other CAD tools: each part is a single solid with flat faces merged, but curved surfaces (holes, standoffs) are faceted, because the original plate is a mesh.

## Credits

- The drive mounting plate (`a3000_drive_mount.stl`) is _antongale_'s [Amiga 3000 Drive Mount](https://www.thingiverse.com/thing:3086525) (CC BY-SA), included unchanged. The Nano-Tek standoffs, ESP32 cradle, carrier and snap pins are added to it.
- Because these parts are built on a CC BY-SA design, they are shared under the same licence, [CC BY-SA](https://creativecommons.org/licenses/by-sa/4.0/).
