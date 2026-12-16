# 3D-printed case

A two-part box for the breadboard build. The Pico 2 WH stays on its 400-point
breadboard on the floor of the box. The OLED, the knob and the buzzer hang from
the lid, wired down with the same jumpers you used on the bench. The lid layout
is the one in the [3D simulator](../simulator.html): screen on the left, knob at
the back right, buzzer grille at the front right, and the USB cable out of the
left end.

The screen's header has to be soldered first, the way the
[build plan's soldering guide](../build-plan-phase1.html) does it: long pins out
of the back. See [Before you start](#before-you-start).

![The closed case](images/assembly.png)

| | |
|---|---|
| ![Exploded view](images/exploded.png) | ![Inside: breadboard and Pico on the floor](images/inside.png) |
| ![Underside of the lid](images/lid-underside.png) | ![On the optional tilt stands](images/on-stand.png) |

Outside size: **112 × 66 × 44 mm**, or about 66 mm high to the top of the knob.

## Built for these parts

The defaults in [`case.scad`](case.scad) are set from the sellers' drawings for:

- **Breadboard:** HUAREW 400-point (from the 830 + 400 kit), 84 × 56 × 10 mm
- **Screen:** GODIYMODULES 1.3" SH1106 (board marked DST-013), board 35.4 × 33.5 × 1.2 mm,
  4 pins (GND VCC SCL SDA) on the straight header that comes with it, soldered with the long pins out of the back
- **Knob:** MTDELE KY-040, D-shaft whose flat runs almost down to the thread, 29 mm from the bottom of the board to the shaft tip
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

## Before you start

**Solder the screen's header.** Follow section 6 of the
[build plan](../build-plan-phase1.html): long pins in the breadboard, the screen
glass-up on top, solder the short ends. The black plastic strip and the long
pins end up on the back of the screen. That's the way this case expects.

Then, while you can still read the pin names on the front (GND, VCC, SCL, SDA),
push the screen's four jumper wires onto the long pins and leave them on. Once
the screen is in the lid, the names face the lid and you can't see them.

Soldered pins can take the faster setting: `I2C_HZ = 400_000` in
[`firmware/display.py`](../../firmware/display.py).

## Hardware

| Qty | Part | For |
|---|---|---|
| 4 | M3 × 10 countersunk (flat-head) screws | Lid to base |
| 2 | M3 × 8 pan-head screws | Screen clamp. Don't swap in a lid screw: a 10 mm one would poke through the top of the lid. |
| 4 | Small self-adhesive rubber feet | Under the box, so it doesn't slide when you press the knob |
| 4 | More rubber feet (optional) | Two under each tilt stand, if you use them |
| 1 | Nut and washer for the encoder | Most KY-040s come with them. If yours didn't: M7 × 0.75 thin nut. |
| | Hot glue | Holds the buzzer in its ring |
| | Small screwdriver to fit the screws (usually Phillips #1), pliers or a small spanner | Screws, and the encoder's nut |

The screws cut their own thread into the printed plastic. If you'd rather use
M3 heat-set inserts in the base, set `post_pilot = 4.0` (and `post_r = 4` for
thicker walls around them) before exporting the base. That setting only changes
the base; the screen clamp's screws keep their own pilot holes.

## Measure first

Cheap modules vary between sellers, and even between batches. These are the
numbers that matter. They are all at the top of [`case.scad`](case.scad), and
the defaults come from the listings for the parts above. It's worth checking
them on the parts in your hand before you print.

| Measure | Default | Setting |
|---|---|---|
| Breadboard length × width × height | 84 × 56 × 10 mm (anything from 82–84 long, up to about 57.5 wide and 8.5–10 tall fits as it is) | `bb` |
| OLED board, along the pin row × across it × thickness | 35.4 × 33.5 × 1.2 mm | `oled_pcb` |
| OLED: how far the middle of the lit area is from the middle of the board, top to bottom (away from the pins is +) | −2.05 mm (towards the pins) | `oled_view_dy` |
| Screen, once soldered: from the back of its board to the bottom of the jumper plugs on its pins | 2.5 + 14 mm | `oled_hdr`, `oled_plug_len` |
| The USB cable's plastic plug body, width × height | must fit 13.5 × 11 mm | `usb_slot` |
| Encoder shaft: D-shaped (one flat side) or knurled | D | `shaft` |
| Encoder: how far the flat runs down from the shaft's tip | 11 mm | `shaft_flat` |
| Encoder: shaft tip above the top of the metal body | 20.9 mm | `enc_shaft` |

Digital calipers make this easy (see [PARTS.md → Tools](../PARTS.md#v2-enclosure-option-a)).
To check the screen, turn it on with something drawn and measure from the pin
edge of the board to the middle of the lit area. On these screens that's about
14.7 mm. A screen with the lit area centred would be half the board, about
16.7 mm, and `oled_view_dy = 0`.

The lid expects the screen's straight header soldered from the back, with the
jumper plugs hanging straight down from the back edge. A screen with a
right-angle header, or pins soldered the other way, would need changes.

## Putting it together

[`assembly.html`](assembly.html) shows these steps in 3D, animated one at a
time. Download it and open it in a browser (it needs an internet connection for
three.js). The printed parts in it come from `case.scad`, so they match the STLs.

1. **Rubber feet** on the bottom of the base, about 3 cm in from each end, so
   they miss the tilt stands if you use them later.
2. **Breadboard** into the base, pushed against the left end (the USB end),
   between the rails. Its foam tape can stick it down if you like. The Pico's
   USB socket should face the slot.
   - Swap the long power loops for short jumpers (5–10 cm). The long ones take
     up the room the other wires need.
   - Leave the back row of holes and the back power rails empty behind the
     middle of the Pico (columns 7 to 11). The screen's plugs hang down there.
3. **Screen** into the lid. Peel the protective film off the glass first: its
   tab sticks out past the board and would catch on a bracket. Glass towards
   the window, pins at the back edge (away from you), the same way round as on
   the bench, with its four wires on. The screen drops between the four corner
   brackets and rests on the small pads. Its own mounting holes aren't used.
   Lay the clamp strap across the back with its two raised strips on the board
   and screw it down until the screws stop. The strap's thin arms bend, so the
   screen isn't squeezed.
4. **Encoder** up through the round hole from underneath, with its pins pointing
   left (towards the screen). Turn the lid face up and put the washer and nut on
   top: finger-tight plus a quarter turn. Then lay the lid face down again over
   the edge of the table, or on a mug, so the shaft hangs free while you wire.
5. **Buzzer** into the ring under the grille, its pins pointing left (towards
   the screen; the other way, its board won't fit). Its sound hole faces the
   grille. Two or three small dabs of hot glue where its side meets the ring
   keep it there. Keep glue off the face.
6. **Wire it** as on the bench ([BUILD-PLAN.md](../BUILD-PLAN.md#3-wiring)). Use
   jumpers long enough (15–20 cm) to lay the lid face down beside the box. If
   they're still on from the bench, leave them: the modules go into the lid
   with their wires on.
7. **USB cable** in through the slot, into the Pico.
8. **Lid on.** Swing it over towards you (not over the back: the buzzer's wires
   won't reach), tuck the spare wire into the empty space at the right-hand end,
   and lower it. The lip on its underside drops inside the walls. Four M3 × 10
   screws go into the corner posts. Stop when they're snug.
9. **Knob** on until it stops, with the line on top on the same side as the
   shaft's flat. Press it and check you can still feel the click.
10. **Tilt stands** (optional): two rubber feet under each, so they can't slide
    back when you press the knob, then set the box on them.

The screen sits the same way round as on the bench, so the picture comes out the
right way up with the same settings. If it's ever upside down, switch `ROTATE`
in [`firmware/display.py`](../../firmware/display.py) between 0 and 180.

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
(`check_lid`, `check_stand`), where the modules under the lid run into the
breadboard and Pico (`check_inside`), or where the jumper plugs, the screen's
hanging plugs and the room their wires need to turn run into anything
(`check_wires`). Run them after moving anything. A clean result is
empty, and OpenSCAD says "Current top level object is empty". The exception is
`check_clamp`: it shows the clamp's two press strips, which push into the OLED
board on purpose.

```sh
openscad -D 'part="check"' -o check.stl case.scad
```

## Why it's like this

- **40 mm inside.** The jumper plugs stand about 15.5 mm up from the
  breadboard, and the buzzer's board hangs 10 mm down from the lid right above
  some of them. The wires need about 4 mm in between to turn.
- **The screen's pins are at the back edge.** With its header soldered from the
  back, the screen's plugs hang about 21 mm under the lid. At the front edge
  they would land on the Pico's own pins. At the back they hang over the bare
  strip between the breadboard's last row and its back power rail, with room
  for the wires to turn. It also puts the screen the same way round as on the
  bench, so the picture needs no change. A shallow pocket in the lid clears the
  short pin ends and solder on the glass side.
- **The screen doesn't use its own mounting holes.** Their spacing differs from
  seller to seller, so the board is held by its outline instead. Corner brackets
  locate it, pads keep the glass off the lid, and the strap presses it in from
  behind. The strap only touches the board's left and right edges, away from the
  parts on its back, and it presses through two thin arms, so the screws can go
  in until they stop without bending the screen.
- **The lid is thinner around the encoder** (1.6 mm instead of 2.4 mm), so more
  of the threaded bushing sticks through for the nut: about 7 mm on these
  encoders.
- **The printed knob's hole is round at the mouth and D-shaped for the rest.**
  The flat on these shafts runs from the tip almost down to the thread.
- **The breadboard sits at the left end,** just clear of the screw posts. That
  puts the Pico's USB socket about 12 mm in from the outside of the wall, which
  any normal micro-USB plug reaches. The space at the right end is for spare
  jumper wire.
- **Roomy rails and slot.** 400-point breadboards differ by a millimetre or two
  between sellers, and they have joining tabs on their sides. The rails that
  hold the breadboard stop short of the tabs and leave 0.8 mm each side, and
  the USB slot (13.5 × 11 mm) lines up with the Pico's socket on any breadboard
  from 8.5 to 10 mm tall.
- **Screws from the top, into posts in the base.** You can open it without
  turning it over and spilling the breadboard.

---

_Claude was used in the writing of this README and the case design._
