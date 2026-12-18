#!/usr/bin/env python3
"""Put the case's geometry into assembly.html, so the simulator shows the real parts.

Exports base, lid, oled_clamp, knob and stand from case.scad in their assembled
positions (not the print orientation used in stl/), plus the numbers the
simulator needs (part "sim_dims"), and writes them into the
<script id="caseData"> block of assembly.html. build.sh runs this; run it by
hand after changing case.scad if you only want the simulator updated.

Needs OpenSCAD and Python 3, nothing else.
"""
import base64
import json
import os
import re
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
SCAD = os.path.join(HERE, "case.scad")
PAGE = os.path.join(HERE, "assembly.html")
PARTS = ["base", "lid", "oled_clamp", "knob", "stand"]
STEP = 0.01  # mm per unit when positions are packed as 16-bit integers


def openscad(part, out):
    # -q would also silence the echo export, so the dims run keeps OpenSCAD's chatter
    quiet = [] if out.endswith(".echo") else ["-q"]
    subprocess.run(["openscad", *quiet, "-D", f'part="{part}"', "-o", out, SCAD], check=True,
                   stderr=subprocess.DEVNULL if not quiet else None)


def read_stl(path):
    """Triangles from an ASCII or binary STL, as a list of 3 (x, y, z) tuples."""
    data = open(path, "rb").read()
    if data[:5] == b"solid" and b"facet" in data[:400]:
        nums = re.findall(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", data)
        v = [tuple(float(c) for c in n) for n in nums]
    else:
        n = struct.unpack_from("<I", data, 80)[0]
        v = []
        for k in range(n):
            f = struct.unpack_from("<12f", data, 84 + 50 * k)
            v += [f[3:6], f[6:9], f[9:12]]
    return [v[i:i + 3] for i in range(0, len(v), 3)]


def pack(tris):
    """Shared vertices as int16 (STEP mm units) and indices as uint16/uint32, base64."""
    index, pos, idx = {}, [], []
    for tri in tris:
        for p in tri:
            key = tuple(round(c / STEP) for c in p)
            if key not in index:
                index[key] = len(pos)
                pos.append(key)
            idx.append(index[key])
    if max(abs(c) for p in pos for c in p) > 32767:
        sys.exit("a part is too big to pack: raise STEP in sim_data.py")
    wide = len(pos) > 65535
    p_bytes = struct.pack(f"<{3 * len(pos)}h", *[c for p in pos for c in p])
    i_bytes = struct.pack(f"<{len(idx)}{'I' if wide else 'H'}", *idx)
    return {
        "p": base64.b64encode(p_bytes).decode(),
        "i": base64.b64encode(i_bytes).decode(),
        "wide": wide,
    }


def main():
    out = {"step": STEP, "dims": {}, "meshes": {}}
    with tempfile.TemporaryDirectory() as tmp:
        echo = os.path.join(tmp, "dims.echo")
        openscad("sim_dims", echo)
        for line in open(echo):
            m = re.match(r'ECHO: "DIM", "(\w+)", (.*)$', line.strip())
            if m:
                out["dims"][m.group(1)] = json.loads(m.group(2))
        if not out["dims"]:
            sys.exit("OpenSCAD printed no DIM lines for part sim_dims")
        for part in PARTS:
            print(f"simulator: {part}")
            stl = os.path.join(tmp, part + ".stl")
            openscad(part, stl)
            out["meshes"][part] = pack(read_stl(stl))

    page = open(PAGE, encoding="utf-8").read()
    block = re.compile(r'(<script type="application/json" id="caseData">)(.*?)(</script>)', re.S)
    if not block.search(page):
        sys.exit("assembly.html has no caseData block")
    page = block.sub(lambda m: m.group(1) + json.dumps(out, separators=(",", ":")) + m.group(3), page, count=1)
    open(PAGE, "w", encoding="utf-8").write(page)
    print(f"assembly.html: {len(page) // 1024} KB")


if __name__ == "__main__":
    main()
