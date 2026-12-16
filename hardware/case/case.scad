// Kitchen dashboard case
//
// A two-part printed box for the breadboard build: the Pico 2 WH on a
// 400-point breadboard sits on the floor, and the 1.3" OLED, the KY-040 knob
// and the buzzer hang from the lid, wired down with the same jumpers as on
// the bench. The screen's straight header is soldered with its long pins out
// of the back (hardware/build-plan-phase1.html, section 6), and the screen
// sits with those pins at the back edge of the lid. The lid layout matches hardware/simulator.html: screen on the
// left, knob at the back right, buzzer grille at the front right, USB cable
// out of the left end.
//
// Units are mm. +x is right (USB end on the left), +y is away from you
// (the back), +z is up. Every part is modelled where it sits in the
// finished box; the "print_*" parts rotate it onto the print bed.
//
// Render one part:   openscad -D 'part="lid"' -o lid.stl case.scad
// or run ./build.sh to export every STL and the preview pictures.

part = "assembly"; // [assembly, exploded, inside, on_stand, base, lid, oled_clamp, knob, stand, print_base, print_lid, print_oled_clamp, print_knob, print_stand, check, check_clamp, check_knob, check_lid, check_stand, check_inside, check_wires, sim_dims]

// Defaults match the parts this build uses: HUAREW 400-point breadboard,
// GODIYMODULES 1.3" SH1106 OLED, MTDELE KY-040, DIYables passive buzzer module.

/* [Inside the box: measure yours] */
bb = [84, 56, 10];        // 400-point breadboard, length x width x height
usb_z = 5.0;              // centre of the Pico's USB socket above the breadboard's top
usb_slot = [13.5, 11];    // the cable's plastic plug body passes through this (w x h); roomy, so breadboards 8.5-10 mm tall all line up
inner = [107, 61];        // free space inside the walls
inner_h = 40;             // floor to lid: jumper plugs stand 14 mm (+1.5 crimp) up from the breadboard, and their wires need ~3.7 mm to turn under the buzzer board

/* [Screen: 1.3" I2C OLED] */
oled_at = [-20, 4];         // centre of the screen window on the lid
oled_pcb = [35.4, 33.5, 1.2]; // board: along the pin row, across it, thickness
oled_view = [31.4, 16.7];   // window = the panel's viewing area (lit area is 29.42 x 14.7)
oled_view_dy = -2.05;       // lit area's centre minus the board's centre, + = away from the pins
                            // (lit area starts 7.35 mm from the pin edge: 7.35 + 14.7/2 - 33.5/2)
oled_depth = 3.0;           // lid underside to the board's front: the glass is 1.5 mm
oled_strap_y = 11.6;        // where the clamp strap crosses the back, measured from the edge without pins
// The straight header is soldered from the back: its plastic strip sits on the board's
// back and the jumper plugs push onto the long pins and hang straight down. The screen
// sits with its pins at the back edge, where the plugs hang over a bare strip of the
// breadboard (between row j and the back rail). The short pin ends and their solder
// stick out of the glass side into a shallow pocket in the lid.
oled_pin_in = 1.73;         // pin row's centre, in from the board's edge
oled_hdr = 2.5;             // header's plastic strip, on the board's back
oled_plug_len = 14;         // jumper plug housing, pushed onto the long pins
oled_tip_pocket = 0.8;      // lid is this much thinner over the short pin ends and solder

/* [Knob: KY-040 encoder] */
enc_at = [33, 8];
enc_hole = 7.4;     // M7 threaded bushing
enc_body = 13.4;    // square relief for the encoder body
enc_relief = 0.8;   // lid is this much thinner around the encoder, so the nut gets more thread
shaft = "D";        // [D, knurled] D: 6 mm shaft with a flat; knurled: plain 6 mm press fit
shaft_flat = 11;    // how far the flat runs down from the shaft's tip (on these it runs almost to the bushing)
enc_shaft = 20.9;   // shaft tip above the top of the encoder body (29 mm above the board's underside)

/* [Buzzer] */
buz_at = [33, -19];
buz_d = 12;         // passive buzzers are almost all 12 mm across
grille_hole = 2.0;

/* [Case] */
wall = 2.4;
floor_t = 2.0;
lid_t = 2.4;
r_out = 6;          // corner radius
label = "";         // text to engrave under the screen, e.g. "HELLO"; "" for none
label_size = 5;
post_pilot = 2.7;   // lid screws: M3 self-tapping pilot in the base's corner posts; 4.0 for M3 heat-set inserts
clamp_pilot_d = 2.6; // screen clamp: M3 self-tapping pilot in the lid's bosses
stand_angle = 30;   // tilt of the optional stand, degrees from flat

/* [Hidden] */
$fn = 48;
eps = 0.01;
outer = [inner.x + 2 * wall, inner.y + 2 * wall];
r_in = r_out - wall;
base_h = floor_t + inner_h;            // top of the walls = underside of the lid
post_r = 3.5;                          // lid screw posts in the inner corners
post_c = [inner.x / 2 - post_r, inner.y / 2 - post_r];
posts = [for (sx = [-1, 1], sy = [-1, 1]) [sx * post_c.x, sy * post_c.y]];
boss_h = 1.6;                          // lid bosses that sit on the posts (room for a countersink)
post_top = base_h - boss_h;
bb_x0 = -inner.x / 2 + 2 * post_r + 0.5; // breadboard's left end, clear of the posts
usb_zc = floor_t + bb.z + usb_z;
lip_h = 2.5;
lip_w = 1.4;
lip_gap = 0.3;
oled_pcb_c = [oled_at.x, oled_at.y + oled_view_dy]; // board centre (pins at the back; the lit area is off-centre towards them)
oled_pin_y = oled_pcb_c.y + oled_pcb.y / 2 - oled_pin_in; // the screen's pin row
oled_back = oled_depth + oled_pcb.z;                // lid underside to the board's back
strap_y = oled_pcb_c.y - oled_pcb.y / 2 + oled_strap_y;
strap_arm = 7;                                      // springy arm between each press strip and its screw boss
strap_boss_r = 3;
strap_dx = oled_pcb.x / 2 + strap_arm + strap_boss_r; // strap screw bosses, either side of the board
strap = [2 * (strap_dx + strap_boss_r), 6, 3.5];
strap_arm_t = 0.8;                                  // arm thickness: bends ~0.4 mm, so the strips press the board gently
strap_press = 0.4;                                  // how far the press strips reach past the bosses' ends (2 layers)
clamp_screw = 8;                                    // M3 x 8 pan head through the strap
clamp_pilot = clamp_screw - strap.z + 0.4;          // pilot depth from the boss's end: 0.4 mm past the screw tip

assert(bb.x + 0.5 <= inner.x - 2 * post_r - 0.5, "breadboard is too long for inner.x");
assert(bb.y + 3.2 <= inner.y, "breadboard is too wide for inner.y");
assert(oled_back + lid_t - clamp_pilot >= 1, "clamp_screw is too long: its pilot would come through the lid");
assert(oled_pin_y - 2.5 >= oled_at.y + oled_view.y / 2 + 1.5, "the pin pocket runs into the screen window");
assert(oled_pcb_c.y + oled_pcb.y / 2 + 1.5 <= inner.y / 2 - lip_gap - lip_w, "the screen's brackets run into the lid's lip");
assert(base_h - oled_back - oled_hdr - oled_plug_len - jp_crimp - jp_bend >= floor_t + bb.z + 1, "the screen's hanging plugs leave their wires no room above the breadboard: raise inner_h");

// ---------------------------------------------------------------- helpers

module rrect(size, r) {
    r2 = min(r, size.x / 2 - eps, size.y / 2 - eps);
    offset(r = r2) square([size.x - 2 * r2, size.y - 2 * r2], center = true);
}

// Rounded box from z=0 up, with an optional 45-degree chamfer on the bottom edge
module rbox(size, r, h, chamfer = 0) {
    if (chamfer > 0)
        hull() {
            linear_extrude(eps) rrect([size.x - 2 * chamfer, size.y - 2 * chamfer], r - chamfer);
            translate([0, 0, chamfer]) linear_extrude(h - chamfer) rrect(size, r);
        }
    else
        linear_extrude(h) rrect(size, r);
}

// M3 countersunk screw hole, head at z=0 going down
module countersunk(depth) {
    translate([0, 0, -depth - eps]) cylinder(d = 3.4, h = depth + 2 * eps);
    translate([0, 0, -1.5]) cylinder(d1 = 3.4, d2 = 6.4, h = 1.5 + eps);
    cylinder(d = 6.4, h = 5);
}

// ---------------------------------------------------------------- base

module base() {
    difference() {
        union() {
            difference() {
                rbox(outer, r_out, base_h, chamfer = 0.6);
                translate([0, 0, floor_t]) rbox(inner, r_in, base_h);
            }
            // lid screw posts, merged into the corners
            for (p = posts) translate([p.x, p.y, 0]) cylinder(r = post_r, h = post_top);
            // low rails that keep the breadboard in place (its foam tape can stick to the floor too)
            translate([0, 0, floor_t - eps]) linear_extrude(2.5) bb_guides();
        }
        for (p = posts)
            translate([p.x, p.y, post_top - 12]) cylinder(d = post_pilot, h = 12 + eps);
        // USB slot through the left wall, chamfered on the outside
        translate([-outer.x / 2, 0, usb_zc]) rotate([0, 90, 0]) {
            translate([0, 0, -1]) linear_extrude(wall + 2) rrect([usb_slot.y, usb_slot.x], 1.5);
            translate([0, 0, -eps]) hull() {
                linear_extrude(eps) rrect([usb_slot.y + 2, usb_slot.x + 2], 2.5);
                translate([0, 0, 1]) linear_extrude(eps) rrect([usb_slot.y, usb_slot.x], 1.5);
            }
        }
    }
}

module bb_guides() {
    g = 1.2;
    c = 0.8;
    x1 = bb_x0 + bb.x;
    // along the front and back, only between 24 and 60 mm from the left end: the
    // breadboard's joining tabs stick out of one long side 10-19 and 65-74 mm in
    for (s = [-1, 1])
        translate([bb_x0 + 24, s > 0 ? bb.y / 2 + c : -bb.y / 2 - c - g]) square([36, g]);
    // across the right end
    translate([x1 + c, -bb.y / 2 - c - g]) square([g, bb.y + 2 * (c + g)]);
}

// ---------------------------------------------------------------- lid

module lid() {
    difference() {
        union() {
            // plate, small chamfer on the top edge
            translate([0, 0, base_h + lid_t]) mirror([0, 0, 1]) rbox(outer, r_out, lid_t, chamfer = 0.8);
            // locating lip just inside the walls, cut back at the corner posts
            translate([0, 0, base_h - lip_h]) linear_extrude(lip_h + eps) difference() {
                rrect([inner.x - 2 * lip_gap, inner.y - 2 * lip_gap], r_in - lip_gap);
                rrect([inner.x - 2 * (lip_gap + lip_w), inner.y - 2 * (lip_gap + lip_w)], r_in - lip_gap - lip_w);
                for (p = posts) translate(p) circle(r = post_r + 0.6);
            }
            // bosses that sit on the base's posts
            for (p = posts) translate([p.x, p.y, post_top + 0.2]) cylinder(r = post_r - 0.3, h = boss_h);
            oled_mount();
            // ring that locates the buzzer under the grille
            translate([buz_at.x, buz_at.y, base_h - 2.5])
                difference() {
                    cylinder(d = buz_d + 0.5 + 2.4, h = 2.5 + eps);
                    translate([0, 0, -1]) cylinder(d = buz_d + 0.5, h = 5);
                }
        }
        // screen window with a 45-degree bezel on the outside
        translate([oled_at.x, oled_at.y, base_h - 1]) {
            linear_extrude(lid_t + 2) rrect(oled_view, 1);
            translate([0, 0, 1 + lid_t - 1.2]) hull() {
                linear_extrude(eps) rrect(oled_view, 1);
                translate([0, 0, 1.2 + eps]) linear_extrude(eps) rrect([oled_view.x + 2.4, oled_view.y + 2.4], 2.2);
            }
        }
        // shallow pocket over the screen's short pin ends and their solder
        translate([oled_pcb_c.x - 6, oled_pin_y - 2.5, base_h - 1]) cube([12, 5, 1 + oled_tip_pocket]);
        // encoder: bushing hole and a thinner patch for the body
        translate([enc_at.x, enc_at.y, base_h - 1]) cylinder(d = enc_hole, h = lid_t + 2);
        translate([enc_at.x, enc_at.y, base_h - 1]) linear_extrude(1 + enc_relief) square(enc_body, center = true);
        // buzzer grille: 1 + 6 + 12 holes
        translate([buz_at.x, buz_at.y, base_h - 1]) {
            cylinder(d = grille_hole, h = lid_t + 2, $fn = 16);
            for (k = [0:5]) rotate(k * 60) translate([4.2, 0, 0]) cylinder(d = grille_hole, h = lid_t + 2, $fn = 16);
            for (k = [0:11]) rotate(k * 30 + 15) translate([8.4, 0, 0]) cylinder(d = grille_hole, h = lid_t + 2, $fn = 16);
        }
        // lid screws
        for (p = posts) translate([p.x, p.y, base_h + lid_t]) countersunk(lid_t + boss_h + 1);
        // pilots for the OLED clamp's screws
        for (sx = [-1, 1])
            translate([oled_pcb_c.x + sx * strap_dx, strap_y, base_h - oled_back - eps]) cylinder(d = clamp_pilot_d, h = clamp_pilot);
        // engraved label
        if (label != "")
            translate([oled_at.x, oled_at.y - oled_view.y / 2 - 10.5, base_h + lid_t - 0.6])
                linear_extrude(1)
                    text(label, size = label_size, font = "Liberation Sans:style=Bold", halign = "center", valign = "center", spacing = 1.15);
    }
}

// Corner brackets locate the OLED board, pads in the corners hold its glass
// off the lid, and the strap (oled_clamp) presses it in from behind. Nothing
// depends on where the module's own mounting holes are.
module oled_mount() {
    p = oled_pcb;
    c = 0.3;    // clearance around the board
    g = 1.2;    // bracket wall
    leg = 4;
    translate([oled_pcb_c.x, oled_pcb_c.y, base_h]) {
        // L brackets just outside each corner, as deep as the board's back
        for (sx = [-1, 1], sy = [-1, 1])
            translate([0, 0, -oled_back]) linear_extrude(oled_back + eps) {
                x0 = sx * (p.x / 2 + c);
                y0 = sy * (p.y / 2 + c);
                // leg along x (outside the long edge)
                translate([min(x0, x0 - sx * leg), sy > 0 ? y0 : y0 - g]) square([leg, g]);
                translate([sx > 0 ? x0 : x0 - g, sy > 0 ? y0 : y0 - g]) square([g, g]);
                // leg along y (outside the short edge)
                translate([sx > 0 ? x0 : x0 - g, min(y0, y0 - sy * leg)]) square([g, leg]);
            }
        // pads in the corners, outside the glass
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (p.x / 2 - 1.25), sy * (p.y / 2 - 1.25), -oled_depth])
                linear_extrude(oled_depth + eps) square(2.5, center = true);
        // strap screw bosses (M3 x 8: 3 mm of strap, 5 mm into the boss and lid;
        // the pilot is clamp_pilot deep, drilled in lid())
        for (sx = [-1, 1])
            translate([sx * strap_dx, strap_y - oled_pcb_c.y, -oled_back])
                cylinder(r = strap_boss_r, h = oled_back + eps);
    }
}

// The strap: screws to the two bosses beside the OLED and presses the board's
// left and right edges in with two raised strips. Each strip hangs on a thin
// arm, so screwing the strap down tight bends the arms, not the screen, and
// the screws can go in until they stop. Its middle is relieved so it never
// touches the parts on the back of the module.
module oled_clamp() {
    p = oled_pcb;
    translate([oled_pcb_c.x, strap_y, base_h - oled_back]) mirror([0, 0, 1])
        difference() {
            union() {
                translate([-strap.x / 2, -strap.y / 2, 0]) cube(strap);
                // press strips, a little proud of the bosses' ends
                for (sx = [-1, 1]) translate([sx * (p.x / 2 - 1.25) - 1.25, -strap.y / 2, -strap_press]) cube([2.5, strap.y, strap_press + eps]);
            }
            // relief over the parts on the module's back
            translate([-(p.x / 2 - 2.5), -strap.y / 2 - 1, -1]) cube([p.x - 5, strap.y + 2, 1 + 2]);
            // the arms: only strap_arm_t of plastic between each strip and its boss
            for (sx = [-1, 1]) translate([sx > 0 ? p.x / 2 : -p.x / 2 - strap_arm, -strap.y / 2 - 1, strap_arm_t]) cube([strap_arm, strap.y + 2, strap.z]);
            for (sx = [-1, 1]) translate([sx * strap_dx, 0, -1]) cylinder(d = 3.4, h = strap.z + 2);
        }
}

// ---------------------------------------------------------------- knob

knob_d = 25;
knob_h = 17;
knob_hole = [4, 11];  // shaft hole: starts this far up from the knob's underside, this deep
module knob_at_rest() {
    // the knob slides on until the shaft's tip reaches the end of the hole
    translate([enc_at.x, enc_at.y, base_h + enc_relief + enc_shaft - knob_hole[0] - knob_hole[1]]) knob();
}

module knob() {
    difference() {
        hull() {
            cylinder(d = knob_d, h = knob_h - 1, $fn = 96);
            cylinder(d = knob_d - 2, h = knob_h, $fn = 96);
        }
        // grip grooves
        for (k = [0:29]) rotate(k * 12) translate([knob_d / 2 + 0.3, 0, 2]) cylinder(d = 1.8, h = knob_h, $fn = 12);
        // room for the nut and bushing
        translate([0, 0, -eps]) cylinder(d = 14, h = knob_hole[0] + eps);
        // shaft hole
        // shaft hole: round at the mouth, D-shaped only at the end, where the shaft has its flat
        translate([0, 0, knob_hole[0] - eps]) {
            d_len = shaft == "D" ? min(shaft_flat - 1, knob_hole[1]) : 0;
            cylinder(d = shaft == "D" ? 6.2 : 5.9, h = knob_hole[1] - d_len + eps, $fn = 32);
            if (shaft == "D")
                translate([0, 0, knob_hole[1] - d_len]) linear_extrude(d_len + eps)
                    intersection() { circle(d = 6.2, $fn = 32); translate([-4, -4]) square([4 + 1.6, 8]); }
        }
        // pointer on top, on the same side as the shaft's flat
        translate([4.5, -0.6, knob_h - 0.8]) cube([knob_d / 2 - 6, 1.2, 1]);
    }
}

// ---------------------------------------------------------------- stand

// Optional: tilts the box back so the screen faces you. Print two, put one
// under each end. A side view, extruded 14 mm, so it prints flat with no supports.
stand_w = 14;
stand_t = 4;
stand_lip = [4, 9];       // thickness, height above the deck
stand_deck = 52;
stand_q = [stand_lip[0] * cos(stand_angle) + stand_lip[1] * sin(stand_angle) + 1, stand_t]; // the box's front-bottom edge rests here
module stand_profile() {
    a = stand_angle;
    t = stand_t;
    q = stand_q;
    e = q + stand_deck * [cos(a), sin(a)]; // top end of the deck
    tail = e.x + 12;                       // reaches past where a press on the knob points
    module deck_strip() translate(q) rotate(a) translate([-stand_lip[0], -t]) square([stand_deck + stand_lip[0], t]);
    module wedge() hull() { deck_strip(); translate([q.x, 0]) square([e.x - q.x, t]); } // top edge = the deck line
    intersection() {
        square([tail + 1, 200]);
        union() {
            deck_strip();
            translate(q) rotate(a) translate([-stand_lip[0], -t]) square([stand_lip[0], t + stand_lip[1]]);
            square([tail, t]);
            difference() { wedge(); offset(delta = -t) wedge(); }
        }
    }
}
module stand() {
    linear_extrude(stand_w) stand_profile();
}

// ---------------------------------------------------------------- stand-ins for the electronics (previews and checks only)

module components() { box_parts(); lid_parts(); }

// on the floor: breadboard, Pico and the USB plug
module box_parts() {
    bbt = floor_t + bb.z;
    pico_x0 = bb_x0 + (bb.x - 29 * 2.54) / 2 - 1.37; // rows 1-20, USB end hanging off row 1
    color("#efece4") translate([bb_x0, -bb.y / 2, floor_t + 0.05]) cube([bb.x, bb.y, bb.z - 0.05]);
    color("#1f6b3a") translate([pico_x0, -10.5, bbt + 2.5]) cube([51, 21, 1]);
    color("#121214") for (s = [-1, 1]) translate([pico_x0, s * 8.89 - 1.25, bbt]) cube([51, 2.5, 2.5]);
    color("#b4b6ba") translate([pico_x0 - 1.3, -4, bbt + 3.5]) cube([5.5, 8, 3]);
    // micro-USB plug: metal tip in the socket, plastic body out through the slot
    color("#b4b6ba") translate([pico_x0 - 1.3 - 1, -3.4, usb_zc - 0.9]) cube([1 + 3, 6.8, 1.8]);
    color("#3a3a3f") translate([pico_x0 - 1.3 - 1 - 20, -5.5, usb_zc - 3.5]) cube([20, 11, 7]);
    color("#3a3a3f") translate([pico_x0 - 1.3 - 21, 0, usb_zc]) rotate([0, -90, 0]) cylinder(d = 4, h = 25);
}

// the screen's straight header on its back, and the jumper plugs hanging from it
module oled_header_parts() {
    translate([oled_pcb_c.x - 5.08, oled_pin_y - 1.27, base_h - oled_back - 0.05]) {
        color("#121214") translate([0, 0, -oled_hdr]) cube([10.16, 2.54, oled_hdr]);
        color("#2a2a2e") translate([0, 0, -oled_hdr - oled_plug_len]) cube([10.16, 2.54, oled_plug_len]);
        // crimp tails, where the wires leave
        color("#2a2a2e") translate([0.47, 0.47, -oled_hdr - oled_plug_len - jp_crimp]) cube([10.16 - 0.94, 1.6, jp_crimp]);
    }
    // the short pin ends and solder on the glass side
    color("#c9c9c9") translate([oled_pcb_c.x - 4.6, oled_pin_y - 0.8, base_h - oled_depth - 0.05]) cube([9.2, 1.6, 2.3]);
}

// hanging from the lid: OLED, KY-040 and buzzer module
module lid_parts() {
    // OLED: board and glass, pins at the back edge, then its header and plugs
    translate([oled_pcb_c.x, oled_pcb_c.y, base_h]) mirror([0, 1, 0]) {
        color("#16171a") translate([-oled_pcb.x / 2, -oled_pcb.y / 2, -oled_back - 0.05]) cube(oled_pcb); // 0.05 off the pads, so the check can come out empty
        // glass 5.25-28.25 mm from the pin edge
        color("#07080a") translate([-34.5 / 2, -oled_pcb.y / 2 + 5.25, -oled_depth + 0.05]) cube([34.5, 23, 1.5]);
    }
    oled_header_parts();
    // KY-040 upside down: body up in the lid's relief, pins (right-angle) pointing left
    translate([enc_at.x, enc_at.y, base_h + enc_relief - 0.05]) {
        color("#b4b6ba") translate([-6.2, -6.2, -6.5]) cube([12.4, 12.4, 6.5]);
        color("#b4b6ba") cylinder(d = 7, h = enc_shaft - 12);
        color("#b4b6ba") cylinder(d = 6, h = enc_shaft - shaft_flat + eps);
        color("#b4b6ba") translate([0, 0, enc_shaft - shaft_flat]) linear_extrude(shaft_flat)
            intersection() { circle(d = 6); translate([-4, -4]) square([4 + (shaft == "D" ? 1.5 : 4), 8]); }
        color("#b4b6ba") translate([0, 0, lid_t - enc_relief + 0.1]) cylinder(d = 9.8, h = 2, $fn = 6);
        color("#22262e") translate([-26 + 8.5, -9.4, -6.5 - 1.6]) cube([26, 18.8, 1.6]);
        color("#2a2a2e") translate([-26 + 8.5 - 14, -6.35, -6.5]) cube([14, 12.7, 2.54]);
    }
    // buzzer module upside down, buzzer in the ring under the grille
    translate([buz_at.x, buz_at.y, base_h]) {
        color("#121214") translate([0, 0, -8.5]) cylinder(d = buz_d, h = 8.5 - 0.05);
        color("#22262e") translate([-26, -6.5, -8.5 - 1.6]) cube([32, 13, 1.6]);
        // right-angle header pointing left, jumper plugs on it
        color("#2a2a2e") translate([-26 - 14, -3.81, -8.5]) cube([14 + 2, 7.62, 2.54]);
    }
}

// ---------------------------------------------------------------- jumpers (checks only)

// Male dupont plugs standing in the breadboard, as wired in BUILD-PLAN.md section 3 and
// photographed on the bench, and above each the least room its wire needs to turn over.
jp_house = 14;                  // dupont housing length
jp_crimp = 1.5;                 // crimp tail past the housing
jp_bend = 3 + 1.4 / 2;          // bend radius ~2x a 1.4 mm wire, plus half the wire
function bb_col(n) = bb_x0 + (bb.x - 29 * 2.54) / 2 + (n - 1) * 2.54; // column n = Pico pin n (front) or 41 - n (back)
jumper_plugs = [ // [x, y]: rows a -13.97, b -11.83 (pushed out by the Pico's edge), i 11.83, j 13.97; rails +-21.59, +-24.13
    [bb_col(6), -13.97], [bb_col(7), -11.83],                                             // OLED SDA, SCL
    [bb_col(14), -13.97], [bb_col(15), -11.83], [bb_col(16), -13.97],                     // encoder CLK, DT, SW
    [bb_col(20), -11.83],                                                                 // buzzer I/O
    [-40.4, -21.59], [-34.4, -24.13], [7.9, -21.59], [10.5, -24.13], [15.5, -21.59], [18.1, -24.13], // module power
    [32.4, -24.13], [35.5, -21.59], [29.0, 21.59], [32.5, 24.13],                         // rail bridges
    [bb_col(3), 13.97], [bb_col(5), 11.83], [-34.3, 24.13], [-28.0, 21.59]                // pins 38 and 36 to the back rails
];
module jumpers() for (p = jumper_plugs) translate([p.x, p.y, floor_t + bb.z + 0.05]) {
    translate([-1.27, -1.27, 0]) cube([2.54, 2.54, jp_house - 0.05]);
    translate([-0.8, -0.8, jp_house - 0.05]) cube([1.6, 1.6, jp_crimp]);
    translate([-1.27, -1.27, jp_house - 0.05 + jp_crimp]) cube([2.54, 2.54, jp_bend]);
}
// the room the screen's four wires need to turn, under its hanging plugs
module oled_plug_bend()
    translate([oled_pcb_c.x - 5.08, oled_pin_y - 1.27, base_h - oled_back - oled_hdr - oled_plug_len - jp_crimp - jp_bend]) cube([10.16, 2.54, jp_bend]);
// the Pico's header pins and solder, ~1.5 mm proud of its board (estimate)
module pico_pin_tips() for (s = [-1, 1])
    translate([bb_x0 + (bb.x - 29 * 2.54) / 2 - 0.8, s * 8.89 - 0.8, floor_t + bb.z + 3.5]) cube([19 * 2.54 + 1.6, 1.6, 1.5]);

// ---------------------------------------------------------------- views

case_color = "#d8c7ae";
knob_color = "#4a3428";
accent_color = "#e0a458";

module case_parts(gap = 0, clamp_gap = 0, knob_gap = 0) {
    color(case_color) base();
    translate([0, 0, gap]) {
        color(case_color) lid();
        translate([0, 0, -clamp_gap]) color(accent_color) oled_clamp();
        translate([0, 0, knob_gap]) color(knob_color) knob_at_rest();
    }
}

module on_stand_feet() {
    for (x = [-outer.x / 2 + 8, outer.x / 2 - 8 - stand_w])
        color(accent_color) translate([x, -outer.y / 2 - stand_q.x, 0]) rotate([90, 0, 90]) stand();
}

// the closed box tilted onto two stands
module tilted(sink = 0) {
    translate([0, -outer.y / 2, stand_q.y]) rotate([stand_angle, 0, 0]) translate([0, outer.y / 2, sink]) children();
}
module on_stand() {
    on_stand_feet();
    tilted() { case_parts(); components(); }
}

if (part == "assembly") { case_parts(); components(); }
else if (part == "exploded") {
    color(case_color) base();
    box_parts();
    translate([0, 0, 60]) {
        color(case_color) lid();
        lid_parts();
        translate([0, 0, -26]) color(accent_color) oled_clamp();
        translate([0, 0, 25]) color(knob_color) knob_at_rest();
    }
}
else if (part == "inside") { color(case_color) base(); box_parts(); }
else if (part == "on_stand") on_stand();
else if (part == "base") color(case_color) base();
else if (part == "lid") color(case_color) lid();
else if (part == "oled_clamp") oled_clamp();
else if (part == "knob") knob();
else if (part == "stand") stand();
// print orientation: flat face on the bed, nothing needs supports
else if (part == "print_base") base();
else if (part == "print_lid") color(case_color) translate([0, 0, base_h + lid_t]) rotate([180, 0, 0]) lid();
else if (part == "print_oled_clamp") translate([-oled_pcb_c.x, -strap_y, -(base_h - oled_back - strap.z)]) oled_clamp();
else if (part == "print_knob") translate([0, 0, knob_h]) rotate([180, 0, 0]) knob();
else if (part == "print_stand") for (y = [0, 45]) translate([0, y, 0]) stand(); // you need two
// fit checks: each should come out empty ("Current top level object is empty").
// check_clamp is the exception: its press strips overlap the OLED board on purpose.
else if (part == "check") intersection() { union() { base(); lid(); } components(); }
else if (part == "check_clamp") intersection() { oled_clamp(); components(); }
else if (part == "check_knob") intersection() { knob_at_rest(); union() { lid(); components(); } }
else if (part == "check_lid") intersection() { base(); translate([0, 0, 0.01]) lid(); }
// the modules hanging from the lid against the breadboard and Pico underneath
else if (part == "check_inside") intersection() { box_parts(); lid_parts(); }
// the jumper plugs standing in the breadboard and the screen's hanging plugs, with the
// room their wires need to turn, against everything above and around them
else if (part == "check_wires") {
    intersection() { jumpers(); union() { base(); lid(); oled_clamp(); lid_parts(); box_parts(); } }
    intersection() { union() { oled_header_parts(); oled_plug_bend(); } union() { base(); lid(); oled_clamp(); box_parts(); pico_pin_tips(); jumpers(); } }
}
else if (part == "check_stand") intersection() { on_stand_feet(); tilted(sink = 0.01) base(); }
// numbers the assembly simulator (assembly.html) needs; sim_data.py reads them
else if (part == "sim_dims")
    for (d = [
        ["outer", outer], ["inner", inner], ["base_h", base_h], ["lid_t", lid_t], ["floor_t", floor_t],
        ["posts", posts], ["bb", bb], ["bb_x0", bb_x0], ["pico_x0", bb_x0 + (bb.x - 29 * 2.54) / 2 - 1.37],
        ["usb_zc", usb_zc], ["oled_pcb_c", oled_pcb_c], ["oled_pcb", oled_pcb], ["oled_back", oled_back],
        ["oled_depth", oled_depth], ["oled_pin_y", oled_pin_y], ["oled_hdr", oled_hdr], ["oled_plug_len", oled_plug_len],
        ["strap_y", strap_y], ["strap_dx", strap_dx], ["strap", strap],
        ["clamp_screw", clamp_screw], ["enc_at", enc_at], ["enc_relief", enc_relief], ["enc_shaft", enc_shaft],
        ["shaft_flat", shaft_flat], ["buz_at", buz_at], ["buz_d", buz_d],
        ["knob_z", base_h + enc_relief + enc_shaft - knob_hole[0] - knob_hole[1]], ["knob_h", knob_h], ["knob_d", knob_d],
        ["stand_q", stand_q], ["stand_angle", stand_angle], ["stand_w", stand_w],
        ["stand_x", [-outer.x / 2 + 8, outer.x / 2 - 8 - stand_w]]
    ]) echo("DIM", d[0], d[1]);
