# Hardware

The kitchen dashboard is the same device as the AeroPress timer's hardware
edition: a breadboard build, USB-powered, no battery.

| Part | Choice | Pico pins |
|---|---|---|
| Microcontroller | Raspberry Pi Pico 2 WH (Wi-Fi is needed for the day screens) | — |
| Display | 1.3" I2C OLED, 128×64 mono (SH1106 or SSD1306) | SDA **GP4**, SCL **GP5** |
| Input | KY-040 rotary encoder with push | CLK **GP10**, DT **GP11**, SW **GP12** |
| Sound | Passive buzzer module (low-level trigger) | I/O **GP15** |
| Power | USB only; modules powered from **3V3(OUT)** (physical pin 36), never 5 V | — |

## Documents

- [PARTS.md](PARTS.md): what to buy and why each part was chosen
- [BUILD-PLAN.md](BUILD-PLAN.md): software setup, wiring, and pin assignments
- [ROADMAP.md](ROADMAP.md): milestones from Blink to a soldered, boxed v2
- [build-plan-phase1.html](build-plan-phase1.html): interactive Phase 1 build plan (wiring diagrams, wire checklists, soldering guide)
- [simulator.html](simulator.html): interactive 3D simulator of the board
- [case/](case/README.md): 3D-printable case (OpenSCAD source, ready-to-print STLs, assembly steps)

These were written for the AeroPress timer and moved here with the firmware, so
they talk about the brew timer. The wiring is identical; the dashboard only adds
Wi-Fi, which the Pico 2 W has built in.

---

_Claude was used in the writing of this README._
