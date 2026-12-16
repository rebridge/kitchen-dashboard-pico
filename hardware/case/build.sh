#!/bin/sh
# Export the printable STLs, the preview pictures and the simulator's geometry from case.scad.
# Needs OpenSCAD (2021.01 or newer). Run it again after changing a number.
set -e
cd "$(dirname "$0")"
mkdir -p stl images

for p in base lid oled_clamp knob stand; do
    echo "stl/$p.stl"
    openscad -q -D "part=\"print_$p\"" -o "stl/$p.stl" case.scad
done

# Pictures need a screen; on a machine without one, xvfb-run provides it.
run=""
if [ -z "$DISPLAY" ] && command -v xvfb-run >/dev/null; then run="xvfb-run -a"; fi
img() { # name part camera
    echo "images/$1.png"
    $run openscad -q --colorscheme=Tomorrow --imgsize=1200,900 -D "part=\"$2\"" --camera="$3" -o "images/$1.png" case.scad
}
img assembly assembly 0,0,20,60,0,-35,330
img exploded exploded 0,0,62,62,0,-35,500
img inside inside 0,0,10,45,0,-30,300
img lid-underside print_lid 0,0,0,50,0,20,260
img on-stand on_stand 0,-15,25,72,0,-40,400

# The assembly simulator carries the parts' geometry inside the page.
if command -v python3 >/dev/null; then python3 sim_data.py; fi
