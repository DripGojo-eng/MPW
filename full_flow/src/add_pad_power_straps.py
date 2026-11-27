#!/usr/bin/env python3
"""
add_pad_power_straps.py — Inject wide VDD and GROUND power trunks into *_pdn.def
connecting the core power rings to all 4 PVDD01 and all 4 PVSS01 pads of frame5mmx5mm.gds.
All coordinates in DBU (1000 DBU = 1 um), 5nm-grid aligned.
"""
import re
import sys

def parse_existing_vias(sp_text):
    """Return list of (x, y) DBU coordinates for all existing M2_M1 vias in SPECIALNETS."""
    vias = []
    for m in re.finditer(r"\(\s*(\d+)\s+(\d+)\s*\)\s*M2_M1\b", sp_text):
        vias.append((int(m.group(1)), int(m.group(2))))
    return vias


def via_grid(x0, y0, x1, y1, step=3500, existing_vias=None, min_pitch=3500):
    lines = []
    existing = existing_vias or []
    x = x0
    while x <= x1:
        y = y0
        while y <= y1:
            if not any(abs(x - vx) < min_pitch and abs(y - vy) < min_pitch for vx, vy in existing):
                lines.append(f"      NEW metal1 0 + SHAPE STRIPE ( {x} {y} ) M2_M1")
                existing.append((x, y))
            y += step
        x += step
    return lines

def find_nearest_followpin_y(sp_text, net_name, target_y):
    """Find the Y coordinate of the nearest M1 followpin rail for net_name."""
    m = re.search(rf"-\s+{net_name}\b.*?;", sp_text, re.S)
    if not m:
        return target_y
    ys = []
    for line in m.group(0).splitlines():
        mm = re.search(r"metal1\s+7000\b.*?\(\s*\d+\s+(\d+)\s*\)", line)
        if mm:
            ys.append(int(mm.group(1)))
    if not ys:
        return target_y
    return min(ys, key=lambda y: abs(y - target_y))


def main():
    if len(sys.argv) < 2:
        sys.exit("Usage: add_pad_power_straps.py <can_top_pdn.def>")
    def_path = sys.argv[1]
    with open(def_path, "r") as f:
        text = f.read()

    # Locate SPECIALNETS first so we can avoid colliding with existing pdngen vias
    # and align LEFT/RIGHT GROUND M1 bridges to GROUND followpin rows (avoiding VDD followpins).
    sp_m = re.search(r"(SPECIALNETS\s+\d+\s*;.*?END SPECIALNETS)", text, re.S)
    if not sp_m:
        raise RuntimeError("Could not find SPECIALNETS section")
    sp_text = sp_m.group(1)
    existing_vias = parse_existing_vias(sp_text)

    left_gnd_y  = find_nearest_followpin_y(sp_text, "GROUND", 3211000)
    right_gnd_y = find_nearest_followpin_y(sp_text, "GROUND", 1811000)

    # VDD straps (90 um wide on metal2; M2_M1 vias on TOP/BOTTOM M1 VDD ring)
    # Core VDD M1 ring: y_bot=479700 (464700..494700), y_top=4514250 (4499250..4529250)
    # Core VDD M2 ring: x_left=475800 (460800..490800), x_right=4527900 (4512900..4542900)
    vdd_lines = [
        # TOP PVDD01 (x=1762900..1862900, y=4695450..4785800)
        "      NEW metal2 90000 + SHAPE STRIPE ( 1813000 4499250 ) ( 1813000 4700000 )",
        # BOTTOM PVDD01 (x=3162900..3262900, y=214200..304550)
        "      NEW metal2 90000 + SHAPE STRIPE ( 3213000 300000 ) ( 3213000 494700 )",
        # LEFT PVDD01 (x=214200..304550, y=1762900..1862900) - merges with VDD M2 ring
        "      NEW metal2 90000 + SHAPE STRIPE ( 300000 1813000 ) ( 490800 1813000 )",
        # RIGHT PVDD01 (x=4695450..4785800, y=3162900..3262900) - merges with VDD M2 ring
        "      NEW metal2 90000 + SHAPE STRIPE ( 4512900 3213000 ) ( 4700000 3213000 )",
    ]
    vdd_lines += via_grid(1772000, 4503000, 1854000, 4525500, step=3500, existing_vias=existing_vias)
    vdd_lines += via_grid(3172000, 468500,  3254000, 491000,  step=3500, existing_vias=existing_vias)

    # GROUND straps (56 um M2 trunks; 20 um M1 bridges aligned to GROUND followpin rows)
    # Core GROUND M1 ring: y_bot=512700 (497700..527700), y_top=4481250 (4466250..4496250)
    # Core GROUND M2 ring: x_left=508800 (493800..523800), x_right=4494900 (4479900..4509900)
    gnd_lines = [
        # TOP PVSS01 (x=3180250..3241550, y=4695100..4785800) - M2 crosses VDD M1 cleanly
        "      NEW metal2 56000 + SHAPE STRIPE ( 3211000 4466250 ) ( 3211000 4700000 )",
        # BOTTOM PVSS01 (x=1780250..1841550, y=214200..304900) - M2 crosses VDD M1 cleanly
        "      NEW metal2 56000 + SHAPE STRIPE ( 1811000 300000 ) ( 1811000 527700 )",
        # LEFT PVSS01 (x=214200..304900, y=3180250..3241550) - M2->M1 bridge on GROUND followpin row
        "      NEW metal2 56000 + SHAPE STRIPE ( 300000 3211000 ) ( 440000 3211000 )",
        f"      NEW metal1 20000 + SHAPE STRIPE ( 415000 {left_gnd_y} ) ( 523800 {left_gnd_y} )",
        # RIGHT PVSS01 (x=4695100..4785800, y=1780250..1841550) - M2->M1 bridge on GROUND followpin row
        "      NEW metal2 56000 + SHAPE STRIPE ( 4560000 1811000 ) ( 4700000 1811000 )",
        f"      NEW metal1 20000 + SHAPE STRIPE ( 4479900 {right_gnd_y} ) ( 4585000 {right_gnd_y} )",
    ]
    gnd_lines += via_grid(3187000, 4470000, 3235000, 4492500, step=3500, existing_vias=existing_vias)
    gnd_lines += via_grid(1787000, 501500,  1835000, 524000,  step=3500, existing_vias=existing_vias)
    # LEFT GROUND M2<->M1 via arrays (outside VDD M2 at 418..436, and on GROUND M2 at 498..520)
    gnd_lines += via_grid(419000, left_gnd_y - 7000, 436000, left_gnd_y + 7000, step=3500, existing_vias=existing_vias)
    gnd_lines += via_grid(498000, left_gnd_y - 7000, 520000, left_gnd_y + 7000, step=3500, existing_vias=existing_vias)
    # RIGHT GROUND M2<->M1 via arrays (on GROUND M2 at 4484..4506, and outside VDD M2 at 4564..4581)
    gnd_lines += via_grid(4484000, right_gnd_y - 7000, 4506000, right_gnd_y + 7000, step=3500, existing_vias=existing_vias)
    gnd_lines += via_grid(4564000, right_gnd_y - 7000, 4581000, right_gnd_y + 7000, step=3500, existing_vias=existing_vias)

    def inject_net(txt, net_name, extra_lines):
        pat = re.compile(rf"(^\s*-\s+{net_name}\b[^\n]*\n.*?)(?:\s*;)", re.S | re.M)
        m = pat.search(txt)
        if not m:
            raise RuntimeError(f"Could not find SPECIALNETS entry for {net_name}")
        replacement = m.group(1) + "\n" + "\n".join(extra_lines) + " ;"
        return txt[:m.start()] + replacement + txt[m.end():]

    sp_text = inject_net(sp_text, "GROUND", gnd_lines)
    sp_text = inject_net(sp_text, "VDD", vdd_lines)
    text = text[:sp_m.start()] + sp_text + text[sp_m.end():]

    with open(def_path, "w") as f:
        f.write(text)
    print(f"Injected {len(vdd_lines)} VDD and {len(gnd_lines)} GROUND strap/via entries into {def_path}")

if __name__ == "__main__":
    main()
