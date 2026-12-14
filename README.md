# Kitchen Dashboard (Pico) 🍳

A small always-on kitchen display built on a Raspberry Pi Pico 2 W: a 1.3" OLED,
a push knob and a buzzer. Turn the knob through the week's days to see the
weather and the family calendars, or one click left to the AeroPress brew timer.

```
[Brew] <- turn -> [Today] -> [Tomorrow] -> ... (a week ahead)
```

## What's here

| Folder | What | Runs on |
|---|---|---|
| [`firmware/`](firmware/) | Everything on the Pico: day screens, brew timer, Wi-Fi fetch, display drivers | The Pico (MicroPython) |
| [`kitchen-feed/`](kitchen-feed/) | Turns the Open-Meteo forecast and iCal calendars into one small `kitchen.json` for the Pico | The home server (Docker) |
| [`hardware/`](hardware/) | Parts list, wiring and pin assignments, build plan, roadmap, simulator | The bench |

## Quick start

1. **Build the hardware:** follow [`hardware/`](hardware/README.md).
2. **Deploy the feed** on the home server: see [`kitchen-feed/README.md`](kitchen-feed/README.md).
3. **Flash the Pico:** copy `firmware/config.example.py` to `config.py`, fill in
   Wi-Fi and the feed URL, then upload the files: see [`firmware/README.md`](firmware/README.md).

Tests for the timer state machine run on a computer, no Pico needed:

```sh
python3 firmware/test_timer.py
```

## History

This project grew out of the hardware edition of
[rebridge/aeropress-recipe-timer](https://github.com/rebridge/aeropress-recipe-timer)
and was moved here from that repo at commit `01f6cdf` (its `firmware-kitchen/`,
`kitchen-feed/` and `hardware/` folders). That repo keeps the web timer and the
timer-only firmware. The AeroPress-specific docs in `hardware/` come from there.

---

_Claude was used in the writing of this README._
