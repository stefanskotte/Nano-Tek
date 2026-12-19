# Amiga 3000 mount: original version (needs a vertical Berg connector)

> **Power connector clearance:** in this layout the Nano-Tek's CN1 Berg power connector faces the side of the drive bay, and a standard floppy power plug hits the A3000 chassis. This version only works if you **retrofit a vertical (top-entry) 4-pin Berg power header** in place of CN1, so the plug goes in from above. Otherwise use the [rotated version](../rotated/).

This was the first layout. The Nano-Tek sits at the cable end of the plate (opposite the upright tab), with its 34-pin header along that edge. The ESP32 cradle and coupler run along the cable end beside the board.

![Single piece with the boards in place](images/one_piece_assembly.png)

- The 34-pin header is on the cable-end edge of the plate.
- The Berg connector is on the board's side edge, pointing at the side of the drive bay. That's the clearance problem.
- A support post sits beside the Berg connector, moved 2.5 mm from the Nano-Tek's fourth hole so it clears a tray clip.
- The standoffs and cradle stay clear of the tray clips and the drive screw holes.

## Fitting a vertical Berg connector

Desolder CN1 and fit a vertical (top-entry) 4-pin 2.5 mm-pitch floppy power header in the same holes, keeping pin 1 (+5 V) in the same place. Check the polarity against the Nano-Tek schematic before powering up: pin 1 is +5 V, pins 2 and 3 are GND and pin 4 isn't connected. The vertical header is taller than the original, so check there's room for the plug above the board inside the drive bay.

## Files

| File | What it is |
|---|---|
| `nanotek_a3000_original_one_piece.step` / `.stl` | **Single piece**: plate, standoffs and cradle in one. Needs supports. About 22 g |
| `nanotek_a3000_original_plate.step` / `.stl` | **Multi-piece**: the original plate with four 3.3 mm square pin holes, in its original print orientation. About 16 g |
| `nanotek_a3000_original_carrier.step` / `.stl` | **Multi-piece**: 1.6 mm carrier with the standoffs and ESP32 cradle. About 12 g |
| `nanotek_a3000_original_pins.step` / `.stl` | **Multi-piece**: 4 snap pins and 1 spare |
| `nanotek_a3000_original.scad` | OpenSCAD source; imports `../a3000_drive_mount.stl` |
| `images/` | Preview renders |

Weights are for PETG.

## Single piece

Print with the flat (component) face **up**. The upright tab and the two tray clips hang below the plate, so enable supports under the plate; supports from the build plate only are enough. 3–4 walls and 30 %+ infill give solid standoffs.

## Multi-piece

![Multi-piece: plate, carrier and snap pins](images/multi_piece_assembly.png)

All three parts print without supports:

- **Plate:** prints the same way as the original A3000 plate.
- **Carrier:** base flat on the bed.
- **Pins:** flat on their side, as laid out in the file.

![Snap pins](images/snap_pins.png)

To assemble, lay the carrier on the plate's flat face (the face away from the tab and clips), line up the four square holes, and push a pin through each from the carrier side until its barbs snap out under the plate. For a permanent fit, put a drop of glue on each pin before pushing it in.

Snap fits depend on the printer and filament, so print one pin first and try it in a hole. If it's too stiff or too loose, adjust `pin_hole`, `pin_barb` and `pin_slot`.

## Exporting from the source

```
openscad -D 'part="mount"'   -o nanotek_a3000_original_one_piece.stl nanotek_a3000_original.scad
openscad -D 'part="plate"'   -o nanotek_a3000_original_plate.stl     nanotek_a3000_original.scad
openscad -D 'part="carrier"' -o nanotek_a3000_original_carrier.stl   nanotek_a3000_original.scad
openscad -D 'part="pins"'    -o nanotek_a3000_original_pins.stl      nanotek_a3000_original.scad
```

`part` can also be `assembly` (single piece with placeholder blocks for the Nano-Tek, coupler and ESP32) or `assembly_b` (the multi-piece version assembled).

## Adjusting the design

| Parameter | Value | What it sets |
|---|---|---|
| `nt_y_left` | −16 | Position of the board's USB-C edge along the plate; −16 keeps the board 3 mm clear of a drive screw hole and the ESP32 on the plate |
| `nt_rear_clear` | 0 | Gap between the 34-pin header and the plate's cable-end edge |
| `standoff_h` | 6 | Board height above the plate |
| `use_inserts` | true | Heat-set insert holes, or 2.1 mm self-tapping pilots |
| `coupler_gap`, `esp_len` | 20, 22.4 | Coupler gap and ESP32 length (measured) |
| `carrier_t` | 1.6 | Multi-piece carrier thickness |
| `pin_hole`, `pin_barb`, `pin_slot` | 3.3, 0.5, 0.9 | Snap pin fit |
| `pin_spots` | | Pin positions and head angles |

## Credits

Built on _antongale_'s [Amiga 3000 Drive Mount](https://www.thingiverse.com/thing:3086525) (CC BY-SA); see the [main README](../README.md#credits).
