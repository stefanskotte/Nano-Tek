# Amiga 3000 mount: rotated version (recommended)

The Nano-Tek is turned 90° clockwise compared with the [original version](../original/), so its CN1 Berg power connector points at the cable end of the plate (opposite the upright tab). The floppy power plug goes in from that end, clear of the chassis. This is the version that has been printed and tested.

![Rotated version, printed](../images/printed_rotated.jpg)

- The Nano-Tek is at the cable end, centred across the plate's width. The Berg connector body sits 0.5 mm inside the plate edge.
- The 34-pin header runs along the long side of the board.
- The ESP32 cradle and coupler run back across the plate toward the tab. The ESP32 ends about 3 mm short of the tab end, on the top face, clear of the tab, which hangs underneath.
- A support post sits under the Berg connector (the Nano-Tek's fourth hole is under the connector, so it can't take a screw).
- The standoffs and cradle stay clear of the tray clips and the drive screw holes.

## Files

| File | What it is |
|---|---|
| `nanotek_a3000_rotated_one_piece.step` / `.stl` | **Single piece**: plate, standoffs and cradle in one. Needs supports. About 22 g |
| `nanotek_a3000_rotated_plate.step` / `.stl` | **Multi-piece**: the original plate with four 3.3 mm square pin holes, in its original print orientation. About 16 g |
| `nanotek_a3000_rotated_carrier.step` / `.stl` | **Multi-piece**: 1.6 mm carrier with the standoffs and ESP32 cradle. About 13 g |
| `nanotek_a3000_rotated_pins.step` / `.stl` | **Multi-piece**: 4 snap pins and 1 spare |
| `nanotek_a3000_rotated.scad` | OpenSCAD source; imports `../a3000_drive_mount.stl` |
| `images/` | Preview renders |

Weights are for PETG.

## Single piece

![Single piece with the boards in place](images/one_piece_assembly.png)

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
openscad -D 'part="mount"'   -o nanotek_a3000_rotated_one_piece.stl nanotek_a3000_rotated.scad
openscad -D 'part="plate"'   -o nanotek_a3000_rotated_plate.stl     nanotek_a3000_rotated.scad
openscad -D 'part="carrier"' -o nanotek_a3000_rotated_carrier.stl   nanotek_a3000_rotated.scad
openscad -D 'part="pins"'    -o nanotek_a3000_rotated_pins.stl      nanotek_a3000_rotated.scad
```

`part` can also be `assembly` (single piece with placeholder blocks for the Nano-Tek, coupler and ESP32) or `assembly_b` (the multi-piece version assembled).

## Adjusting the design

| Parameter | Value | What it sets |
|---|---|---|
| `berg_inset` | 0.5 | How far the Berg connector body sits inside the plate's cable-end edge; a negative value lets it stick out |
| `nt_y_top` | 12.7 | Position across the plate of the board's Berg edge; 12.7 centres the board |
| `standoff_h` | 6 | Board height above the plate |
| `use_inserts` | true | Heat-set insert holes, or 2.1 mm self-tapping pilots |
| `coupler_gap`, `esp_len` | 20, 22.4 | Coupler gap and ESP32 length (measured) |
| `carrier_t` | 1.6 | Multi-piece carrier thickness |
| `pin_hole`, `pin_barb`, `pin_slot` | 3.3, 0.5, 0.9 | Snap pin fit |
| `pin_spots` | | Pin positions and head angles |

## Credits

Built on _antongale_'s [Amiga 3000 Drive Mount](https://www.thingiverse.com/thing:3086525) (CC BY-SA); see the [main README](../README.md#credits).
