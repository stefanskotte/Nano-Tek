// ============================================================================
//  Nano-Tek -> Amiga 3000 drive mount, ORIGINAL (non-rotated) version
//
//  NOTE: in this layout the Nano-Tek's CN1 Berg power connector faces the side of the
//  drive bay, and a standard power plug hits the A3000 chassis. Use it only with a
//  vertical (top-entry) Berg connector retrofitted in place of CN1. Otherwise use the
//  rotated version in ../rotated/.
//  Adds Nano-Tek standoffs and an ESP32-S3 SuperMini cradle to an existing
//  A3000 drive mounting plate (a3000_drive_mount.stl: antongale's "Amiga 3000
//  Drive Mount", https://www.thingiverse.com/thing:3086525, CC BY-SA), leaving the plate's own
//  features untouched: the 94 x 70 mm drive screw holes, the two tray clips and
//  the upright front tab.
//
//  The original STL is flipped over its long (X) axis so its underside becomes the
//  working face: in use the upright tab and the two tray clips hang DOWN, and the
//  Nano-Tek and ESP32 sit on the flat face. Coordinates after the flip (mm):
//  plate X -50.2..50, Y -59..41, working face at Z 1.2, tab down to Z -8.8.
//  The tab is at X = -50; the Nano-Tek's 34-pin header faces the opposite edge (+X).
//
//  Layout (same parts as the A500/A1200 brackets): ESP32 22.4 mm + 0.6 mm socket
//  overhang + 20 mm coupler gap + 51 mm board = 94 mm run along Y.
//
//  Two ways to build it:
//    Option A, one piece:  part = "mount"    (needs supports under the plate)
//    Option B, two pieces: part = "plate"    (original plate + 4 pin holes, printed
//                                             the way the original prints)
//                          part = "carrier"  (standoffs + cradle on a thin base, flat)
//                          part = "pins"     (4 snap pins + 1 spare, printed flat)
//  Previews: "assembly" (A), "assembly_b" (B), "mount_view", and placeholder blocks
//  "nt_pcb", "nt_parts", "usb", "coupler", "esp_pcb".
// ============================================================================

part = "assembly";

/* [Original plate] */
plate_stl      = "../a3000_drive_mount.stl";   // the original A3000 plate, one folder up
plate_t        = 1.2;
plate_top      = plate_t;   // working face after the flip
plate_x1       = 50;        // edge opposite the tab (cables)
plate_y0       = -59;       // ESP32 end of the plate
screw_holes    = [[40.62, -55.99], [40.62, 38.02], [-29.43, -56.01], [-29.43, 38.00]];
screw_head_r   = 3.0;       // keep this clear around each hole for the screw head
clips          = [[3.8, 17, 15.8, 30], [4.0, -48, 16.0, -35]];   // X0,Y0,X1,Y1 of the clip openings

/* [Nano-Tek placement] */
nt_w           = 51;
nt_h           = 42;
nt_t           = 1.6;
cn3_overhang   = 1.32;
nt_rear_clear  = 0;          // CN3 shroud flush with the rear edge
nt_y_left      = -16;        // board's USB-C edge (Y); -16 keeps the board 3 mm clear of
                             // the screw hole at (40.6, 38) and the ESP32 inside the plate
standoff_h     = 6;          // above the plate top
standoff_d     = 5.4;
pad_d          = 9;          // wider foot spreads load into the thin plate
pad_t          = 1.2;
use_inserts    = true;
insert_d       = 3.6;
insert_depth   = 4.5;
selftap_d      = 2.1;
nt_holes       = [[4, 8], [4, 29], [47, 29]];   // board coords (from top-left corner)
nt_support     = [[49.5, 8]]; // post under CN1 (H4 is under the connector); moved 2.5 mm
                              // from H4 so it clears the tray clip

/* [ESP32-S3 SuperMini + straight USB-C coupler] */
nt_usb_cy      = 19.6;
usb_cz_above   = 1.63;
coupler_gap    = 20;
coupler_w      = 12;
coupler_h      = 5.5;
esp_len        = 22.4;
esp_w          = 18;
esp_pcb_t      = 1.2;
esp_usb_overhang = 0.6;
cradle_clear   = 0.3;
cradle_wall    = 1.6;
cradle_lip     = 2.5;

/* [Option B: carrier + snap pins] */
carrier_t      = 1.6;        // carrier base thickness
carrier_grow   = 2;          // base extends this far beyond the cradle walls
pin_spots      = [[27, 0, 90], [25, 24, 90], [10, -54, 0], [36, -26, 90]];  // X, Y, head angle
pin_t          = 3.0;        // pin thickness (= its height when printed flat)
pin_w          = 3.0;        // shank width
pin_hole       = 3.3;        // square hole in plate and carrier
pin_head_w     = 7;
pin_head_h     = 1.6;
pin_barb       = 0.5;        // barb overhang each side
pin_slot       = 0.9;        // split between the two prongs
pin_spare      = 1;

$fn = 48;
eps = 0.01;

// ---------------------------------------------------------------- derived
nt_x_top   = plate_x1 - nt_rear_clear - cn3_overhang - nt_h;   // board top edge (front)
nt_bot_z   = plate_top + standoff_h;
usb_cz     = nt_bot_z + nt_t + usb_cz_above;
usb_cx     = nt_x_top + nt_usb_cy;                              // ESP32 centre line (X)
esp_y1     = nt_y_left - coupler_gap - esp_usb_overhang;        // ESP32 PCB, USB end
esp_y0     = esp_y1 - esp_len;                                  // antenna end
esp_bot_z  = usb_cz - usb_cz_above - esp_pcb_t;
cradle_top = esp_bot_z - cradle_clear;

// board coords (bx along the board, by down from the top edge) -> plate coords
function nt2xy(p) = [nt_x_top + p[1], nt_y_left + p[0]];

module in_clip(c, grow = 0.6) translate([c[0] - grow, c[1] - grow, -1]) cube([c[2] - c[0] + 2*grow, c[3] - c[1] + 2*grow, 40]);

// ---------------------------------------------------------------- additions
module standoffs() {
    for (p = concat(nt_holes, nt_support)) translate([each nt2xy(p), plate_top - eps]) {
        cylinder(d = pad_d, h = pad_t);
        cylinder(d = standoff_d, h = standoff_h + eps);
    }
}
module standoff_holes() {
    for (p = nt_holes) translate([each nt2xy(p), nt_bot_z - (use_inserts ? insert_depth : standoff_h - 0.5)])
        cylinder(d = use_inserts ? insert_d : selftap_d, h = 20);
}

module esp_cradle() {
    x0 = usb_cx - esp_w/2 - cradle_clear - cradle_wall;
    x1 = usb_cx + esp_w/2 + cradle_clear + cradle_wall;
    y0 = max(plate_y0, esp_y0 - cradle_clear);
    y1 = esp_y1 + 1;
    difference() {
        union() {
            translate([x0, y0, plate_top - eps]) cube([x1 - x0, y1 - y0, cradle_top - plate_top + eps]);
            for (xx = [x0, x1 - cradle_wall])
                translate([xx, y0, plate_top - eps]) cube([cradle_wall, y1 - y0, esp_bot_z + cradle_lip - plate_top]);
            // saddle under the coupler
            translate([usb_cx - coupler_w/2 - 1.5, esp_y1 + esp_usb_overhang + 0.5, plate_top - eps])
                cube([coupler_w + 3, coupler_gap - 1, usb_cz - coupler_h/2 - 0.3 - plate_top]);
        }
        // hollow the pedestal
        translate([x0 + cradle_wall, y0 + cradle_wall, plate_top + 1.2]) cube([x1 - x0 - 2*cradle_wall, y1 - y0 - 2*cradle_wall - 1, cradle_top - plate_top - 3]);
        // zip-tie slots
        for (yy = [esp_y0 + 5, esp_y1 - 6]) for (xx = [x0 - 1, x1 - cradle_wall - 1])
            translate([xx, yy, cradle_top - 5]) cube([cradle_wall + 2, 4, 3.5]);
        // stay clear of the tray clips
        for (c = clips) in_clip(c);
    }
}

module additions() {
    difference() {
        union() { standoffs(); esp_cradle(); }
        standoff_holes();
        for (h = screw_holes) translate([h[0], h[1], -1]) cylinder(r = screw_head_r, h = 40);   // screw access
        for (c = clips) in_clip(c, 0.3);                                                       // tray clips stay clear
    }
}

// original plate, flipped over the X axis: underside up, tab and clips pointing down
module plate() translate([0, 0, plate_t]) rotate([180, 0, 0]) import(plate_stl, convexity = 6);
module mount() { union() { plate(); additions(); } }

// ---------------------------------------------------------------- option B
// footprint of the carrier base: under the board, plus the cradle and coupler run
module carrier_outline() {
    cx0 = usb_cx - esp_w/2 - cradle_clear - cradle_wall - carrier_grow;
    cx1 = usb_cx + esp_w/2 + cradle_clear + cradle_wall + carrier_grow;
    union() {
        translate([nt_x_top, nt_y_left]) square([plate_x1 - nt_x_top, nt_w]);       // under the board
        translate([cx0, plate_y0]) square([cx1 - cx0, nt_y_left - plate_y0 + 1]);   // cradle + coupler
        translate([6, plate_y0]) square([cx0 - 6 + 1, 10]);                          // flange for the pin at (10, -54)
    }
}
module carrier_base() {
    difference() {
        translate([0, 0, plate_top]) linear_extrude(carrier_t) carrier_outline();
        for (c = clips) in_clip(c, 0.6);
        for (h = screw_holes) translate([h[0], h[1], -1]) cylinder(r = screw_head_r, h = 40);
    }
}
module pin_holes() {
    for (p = pin_spots) translate([p[0], p[1], -20]) cube([pin_hole, pin_hole, 60], center = true);
}
// carrier: base + the same standoffs and cradle, lifted by the base thickness
module carrier() {
    difference() {
        union() {
            carrier_base();
            translate([0, 0, carrier_t]) additions();
        }
        pin_holes();
    }
}
module plate_b() difference() { plate(); pin_holes(); }

// snap pin profile (u across, v along the axis; head underside at v = 0)
grip = plate_t + carrier_t + 0.1;
module pin_2d() {
    difference() {
        union() {
            translate([-pin_head_w/2, -pin_head_h]) square([pin_head_w, pin_head_h]);
            translate([-pin_w/2, -0.01]) square([pin_w, grip + 0.02]);
            polygon([[-(pin_w/2 + pin_barb), grip], [pin_w/2 + pin_barb, grip],
                     [pin_w/2 - 0.4, grip + 1.8], [-(pin_w/2 - 0.4), grip + 1.8]]);
        }
        translate([-pin_slot/2, 1.2]) square([pin_slot, grip + 3]);
    }
}
module pin() linear_extrude(pin_t) pin_2d();   // printed flat
// pin as installed: axis vertical, pointing down through carrier and plate
module pin_installed(p) translate([p[0], p[1], plate_top + carrier_t]) rotate([0, 0, p[2]])
    rotate([90, 0, 0]) translate([0, 0, -pin_t/2]) mirror([0, 1, 0]) pin();

// ---------------------------------------------------------------- preview blocks
// (bx, by_up) -> plate: board local (bx, by) maps to (X = x_top + by, Y = y_left + bx)
module board_block(bx0, by0, bw, bh, h) translate([nt_x_top + by0, nt_y_left + bx0, nt_bot_z + nt_t]) cube([bh, bw, h]);
module nt_pcb()   translate([nt_x_top, nt_y_left, nt_bot_z]) difference() { cube([nt_h, nt_w, nt_t]); for (p = concat(nt_holes, [[47, 8]])) translate([p[1], p[0], -1]) cylinder(d = 2.7, h = 5); }
module nt_parts() {
    board_block(-0.5, 32.4, 51.8, 10.9, 9);     // CN3 34-pin shroud (rear edge)
    board_block(39.5, 0.45, 14, 10.7, 8);       // CN1 power
    board_block(0, 0.23, 21, 3.54, 8.5);        // J4 1x8
    board_block(20.4, 4.08, 11.2, 3.54, 8.5);   // J3 1x4
    board_block(44.6, 11.25, 6, 13.7, 8.5);     // J2 2x5
    translate([nt_x_top + 9.3, nt_y_left + 12.2, nt_bot_z + nt_t]) cylinder(d = 9, h = 5.5);   // buzzer
}
module usb() {
    translate([nt_x_top + 15.13, nt_y_left - 0.5, nt_bot_z + nt_t]) cube([8.94, 7.8, 3.26]);
    translate([usb_cx - 4.47, esp_y1 + esp_usb_overhang - 7.5, esp_bot_z + esp_pcb_t]) cube([8.94, 7.5, 3.26]);
}
module coupler()  translate([usb_cx - coupler_w/2, esp_y1 + esp_usb_overhang, usb_cz - coupler_h/2]) cube([coupler_w, coupler_gap, coupler_h]);
module esp_pcb()  translate([usb_cx - esp_w/2, esp_y0, esp_bot_z]) cube([esp_w, esp_len, esp_pcb_t]);

// ---------------------------------------------------------------- output
module boards() { color("darkgreen") nt_pcb(); color("dimgray") nt_parts(); color("silver") usb();
                  color("gray") coupler(); color("navy") esp_pcb(); }
if (part == "mount") mount();
else if (part == "plate") rotate([180, 0, 0]) translate([0, 0, -plate_t]) plate_b();     // original print orientation
else if (part == "carrier") translate([0, 0, -plate_top]) carrier();                       // base on the bed
else if (part == "pins") for (i = [0 : len(pin_spots) - 1 + pin_spare]) translate([i * (pin_head_w + 3), 0, 0]) pin();
else if (part == "plate_b") plate_b();
else if (part == "carrier_b") carrier();
else if (part == "pins_b") for (p = pin_spots) pin_installed(p);
else if (part == "boards_b") translate([0, 0, carrier_t]) boards();
else if (part == "assembly_b") { color("wheat") plate_b(); color("tan") carrier(); color("ivory") for (p = pin_spots) pin_installed(p); translate([0, 0, carrier_t]) boards(); }
else if (part == "mount_view") color("wheat") mount();
else if (part == "nt_pcb") nt_pcb();
else if (part == "nt_parts") nt_parts();
else if (part == "usb") usb();
else if (part == "coupler") coupler();
else if (part == "esp_pcb") esp_pcb();
else {
    color("wheat") mount();
    color("darkgreen") nt_pcb(); color("dimgray") nt_parts(); color("silver") usb();
    color("gray") coupler(); color("navy") esp_pcb();
}
