# 3D-printed case

A two-part box for the breadboard build. The Pico 2 WH stays on its 400-point
breadboard on the floor of the box. The OLED, the knob and the buzzer hang from
the lid, wired down with the same jumpers you used on the bench. The lid layout
is the one in the [3D simulator](../simulator.html): screen on the left, knob at
the back right, buzzer grille at the front right, and the USB cable out of the
left end.

![The closed case](images/assembly.png)

| | |
|---|---|
| ![Exploded view](images/exploded.png) | ![Inside: breadboard and Pico on the floor](images/inside.png) |
| ![Underside of the lid](images/lid-underside.png) | ![On the optional tilt stands](images/on-stand.png) |

Outside size: **112 × 66 × 43 mm**, or about 64 mm high to the top of the knob.

## Built for these parts

The defaults in [`case.scad`](case.scad) are set from the sellers' drawings for:

- **Breadboard:** HUAREW 400-point (from the 830 + 400 kit), 84 × 56 × 10 mm
- **Screen:** GODIYMODULES 1.3" SH1106 (board marked DST-013), board 35.4 × 33.5 × 1.2 mm,
  4 pins (GND VCC SCL SDA) on a right-angle header on the glass side
- **Knob:** MTDELE KY-040, D-shaft with a 6.5 mm flat, 29 mm from the bottom of the board to the shaft tip
- **Buzzer:** DIYables passive buzzer module (12 mm buzzer, right-angle 3-pin header: GND I/O VCC)

Other modules will usually fit too. See [Measure first](#measure-first).

## What to print

The STLs in [`stl/`](stl/) are already turned the right way up for printing.
None of them needs supports.

| File | What | Prints | Notes |
|---|---|---|---|
| [`base.stl`](stl/base.stl) | The box | Floor down | Corner posts for the lid screws, rails that hold the breadboard, USB slot |
| [`lid.stl`](stl/lid.stl) | Lid with screen window, knob hole and grille | Top face down | Mounts for all three modules on its underside |
| [`oled_clamp.stl`](stl/oled_clamp.stl) | Strap that holds the screen in | Flat | Small. Print it with the lid. |
| [`knob.stl`](stl/knob.stl) | Knob | Top face down | Optional: the black 14 mm knob that came with the encoders works too |
| [`stand.stl`](stl/stand.stl) | Two tilt stands | Flat | Optional: tip the box back 30° so the screen faces you |

Everything together takes roughly 100 g of filament.

**Material:** PETG, or ASA/ABS. It sits next to a kettle, and PLA can soften
from heat and steam. **Settings:** 0.2 mm layers, 4 walls, 15–20 % infill.

**Print the lid first.** It's the quicker part and has every fit that depends
on your modules. Check them before spending hours on the base.

No printer? See [PARTS.md → Option B](../PARTS.md#option-b-custom-3d-print-ordered-online-no-printer-needed)
for print services, libraries and makerspaces. Upload the files from `stl/`.

## Hardware

| Qty | Part | For |
|---|---|---|
| 4 | M3 × 10 countersunk (flat-head) screws | Lid to base |
| 2 | M3 × 8 pan-head screws | OLED clamp |
| 4 | Small self-adhesive rubber feet | So the box doesn't slide when you press the knob |

The screws cut their own thread into the printed plastic. If you'd rather use
M3 heat-set inserts in the base, set `pilot = 4.0` before exporting the base.

## Measure first

Cheap modules vary between sellers, and even between batches. These are the
numbers that matter. They are all at the top of [`case.scad`](case.scad), and
the defaults come from the listings for the parts above. It's worth checking
them on the parts in your hand before you print.

| Measure | Default | Setting |
|---|---|---|
| Breadboard length × width × height | 84 × 56 × 10 mm | `bb` |
| OLED board, along the pin row × across it × thickness | 35.4 × 33.5 × 1.2 mm | `oled_pcb` |
| OLED: how far the middle of the lit area is from the middle of the board, top to bottom (away from the pins is +) | −2.05 mm (towards the pins) | `oled_view_dy` |
| The USB cable's plastic plug body, width × height | must fit 12.5 × 8.5 mm | `usb_slot` |
| Encoder shaft: D-shaped (one flat side) or knurled | D | `shaft` |
| Encoder: how far the flat runs down from the shaft's tip | 6.5 mm | `shaft_flat` |
| Encoder: shaft tip above the top of the metal body | 20.9 mm | `enc_shaft` |

Digital calipers make this easy (see [PARTS.md → Tools](../PARTS.md#v2-enclosure-option-a)).
To check the screen, turn it on with something drawn and measure from the pin
edge of the board to the middle of the lit area. On these screens that's about
14.7 mm. A screen with the lit area centred would be half the board, about
16.7 mm, and `oled_view_dy = 0`.

The lid expects the screen's pins to point sideways on its glass side, as on
this build, with the plugs lying flat in a channel. A screen with straight
pins out of the back fits too: its plugs hang down over the Pico instead.

## Putting it together

[`assembly.html`](assembly.html) shows these steps in 3D, animated one at a
time. Download it and open it in a browser (it needs an internet connection for
three.js). The printed parts in it come from `case.scad`, so they match the STLs.

1. **Rubber feet** on the bottom of the base, near the corners.
2. **Breadboard** into the base, pushed against the left end (the USB end),
   between the rails. Its foam tape can stick it down if you like. The Pico's
   USB socket should face the slot.
3. **Screen** into the lid. Peel the protective film off the glass first: its
   tab sticks out past the board and would catch on a bracket. Glass towards
   the window, header at the front edge (towards you), so the jumper plugs lie
   flat in the channel and point at the front wall. The screen drops between
   the four corner brackets and rests on the small pads. Its own mounting holes
   aren't used. Lay the clamp strap across the back with its two raised strips
   on the board and screw it down until it's snug. Don't crank it.
4. **Encoder** up through the round hole from underneath, with its pins pointing
   left (towards the screen). Washer and nut on top: finger-tight plus a
   quarter turn. Leave the knob off for now, so the lid can lie on its face
   while you wire.
5. **Buzzer** into the ring under the grille. Its sound hole faces the grille.
   Two or three small dabs of hot glue where its side meets the ring keep it
   there. Keep glue off the face.
6. **Wire it** as on the bench ([BUILD-PLAN.md](../BUILD-PLAN.md#3-wiring)). Use
   jumpers long enough (15–20 cm) to lift the lid off and lay it beside the box.
   If they're still on from the bench, leave them: the modules go into the lid
   with their wires on. Long power loops on the breadboard fit folded over its
   right-hand end, but short jumpers are tidier.
7. **USB cable** in through the slot, into the Pico.
8. **Lid on.** The lip on its underside drops inside the walls. Four M3 × 10
   screws go into the corner posts.
9. **Knob** on until it stops, with the line on top on the same side as the
   shaft's flat. Press it and check you can still feel the click.

In the box the screen's pins are at the bottom of the picture, probably the
other way up from the bench. If it comes out upside down, set `ROTATE = 180` in
[`firmware/display.py`](../../firmware/display.py).

## Changing it

The case is an [OpenSCAD](https://openscad.org/) script, so you change it by
editing numbers. Open `case.scad` in OpenSCAD, set `part` (the Customizer
panel lists every part and setting), and press F5 to look or F6 to render.
`part = "assembly"` shows the closed box with stand-ins for the electronics.
`part = "exploded"` lifts it apart.

To export everything again (STLs, pictures and the geometry inside
`assembly.html`):

```sh
./build.sh
```

`python3 sim_data.py` on its own updates just the simulator.

**Fit checks.** The `check*` parts are wherever the case runs into the
stand-ins for the electronics (`check`, `check_knob`), into its other parts
(`check_lid`, `check_stand`), or where the modules under the lid run into the
breadboard and Pico (`check_inside`). Run them after moving anything. A clean result is
empty, and OpenSCAD says "Current top level object is empty". The exception is
`check_clamp`: it shows the clamp's two press strips, which push into the OLED
board on purpose.

```sh
openscad -D 'part="check"' -o check.stl case.scad
```

## Why it's like this

- **38.5 mm inside.** The jumper plugs stand about 14 mm up from the
  breadboard, and the buzzer's board hangs 10 mm down from the lid right above
  some of them, so the wires need the few millimetres in between to turn. It
  also leaves room for a screen whose plugs hang down from pins on its back.
- **A channel in the lid in front of the screen.** The screen's header lies on
  its glass side, so its plugs sit between the board and the lid. The lid is
  0.8 mm thinner there, which leaves about 1.3 mm of air over them, and the
  lip has a gap where their wires turn down.
- **The screen doesn't use its own mounting holes.** Their spacing differs from
  seller to seller, so the board is held by its outline instead. Corner brackets
  locate it, pads keep the glass off the lid, and the strap presses it in from
  behind. The strap only touches the board's left and right edges, away from the
  parts on its back.
- **The lid is thinner around the encoder** (1.6 mm instead of 2.4 mm), so more
  of the threaded bushing sticks through for the nut: about 7 mm on these
  encoders.
- **The printed knob's hole is round at the mouth and D-shaped only at the
  end.** These shafts have their flat only on the top 6.5 mm.
- **The breadboard sits at the left end,** just clear of the screw posts. That
  puts the Pico's USB socket about 12 mm in from the outside of the wall, which
  any normal micro-USB plug reaches. The space at the right end is for spare
  jumper wire.
- **Screws from the top, into posts in the base.** You can open it without
  turning it over and spilling the breadboard.

---

_Claude was used in the writing of this README and the case design._
