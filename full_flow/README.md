# Full Flow — RTL to GDS for `can_controller_collab`
### SCL CP8D 0.8µm Process · Silicon Number OS0209

This folder contains everything needed to reproduce the complete tapeout flow from scratch on a new machine — synthesis, place-and-route, GDS assembly, DRC, LVS, and post-layout simulation. No other folder in the repo is needed except the RTL files in the parent directory (`../can_*.v`, `../ring_oscillator.v`).

---

## Before You Start — What You Need to Install

You need four things on your machine. All of them are free and open source.

### 1. OpenLane (with Docker)

OpenLane is the tool that takes your RTL (Verilog) and turns it into a placed-and-routed chip layout. It runs inside Docker so you don't have to install each tool separately.

```bash
# Install Docker first (if you haven't): https://docs.docker.com/engine/install/
# Then install OpenLane:
git clone https://github.com/The-OpenROAD-Project/OpenLane.git ~/OpenLane
cd ~/OpenLane
make                        # pulls the Docker image and sets up the environment
make test                   # should print "Basic test passed" at the end
```

> [!IMPORTANT]
> **Clone this repo into OpenLane's designs folder** — that exact path is required.
> ```bash
> git clone https://github.com/DripGojo-eng/MPW.git \
>     ~/OpenLane/designs/can_controller_collab
> ```
> If you clone it anywhere else, the Docker volume mounts inside the scripts will not resolve correctly and you will get confusing `DESIGN_DIR not found` errors.

**OpenLane version this flow was verified on:** `efabless/openlane:2023.07.19`

If you have a newer version, set the env variable before running:
```bash
export OPENLANE_IMAGE=efabless/openlane:2023.07.19
```
You can check which image you have with `docker images | grep openlane`.

---

### 2. SCL CP8D 0.8µm PDK

This is the foundry kit from Semiconductors Laboratory (SCL), India. It is provided to MPW participants by SCL — it is not publicly downloadable. If you are an MPW participant you will have received a folder called `my_dtech_cp8d` (or similar) from SCL.

Place it at:
```
~/my_dtech_cp8d/
```

The PDK path the scripts expect is:
```
~/my_dtech_cp8d/Open_Source_SCL_0.8micron_PDK_digital/open_source_scl_cp8d/open_pdks/scl_cp8d/
```

If your copy is in a different location, open `cp8d_pdk_env_setting.source` in this folder and change the `MY_DTECH_DIR_PATH` line. Everything else derives from that one variable.

> [!WARNING]
> Never edit any file inside the PDK folder (`libs.ref/`, `libs.tech/`, GDS files, LEF files, Liberty files). If a tool reports an error involving a standard cell, the fix always goes on the design side — not in the PDK.

---

### 3. KLayout

KLayout is the layout viewer and also runs DRC and LVS in batch mode (without a GUI). Install it from your package manager or from [klayout.de](https://www.klayout.de/build.html).

```bash
# Ubuntu / Debian:
sudo apt install klayout

# Or download the .deb from klayout.de and install with:
sudo dpkg -i klayout_*.deb
```

Verify: `klayout --version` should print something like `0.28.x`.

---

### 4. Icarus Verilog

Used for pre-layout and post-layout simulations.

```bash
sudo apt install iverilog
```

Verify: `iverilog -V` should print version 10.x or later.

---

## Folder Contents

```
full_flow/
├── README.md                    ← you are here
├── run_full_flow.sh             ← end-to-end runner (runs all 6 steps)
├── cp8d_pdk_env_setting.source  ← set your PDK and OpenLane paths here
├── config.json                  ← OpenLane design config (clock, density, die area)
├── pin_order.cfg                ← which pad goes on which side of the chip
│
├── src/                         ← OpenLane / OpenROAD step scripts
│   ├── yosys_script.tcl         ← synthesis (Yosys)
│   ├── floorplan_cp8d.tcl       ← floorplan
│   ├── pdn_cp8d.tcl             ← power distribution network
│   ├── placement_cp8d.tcl       ← cell placement
│   ├── cts_cp8d.tcl             ← clock tree synthesis
│   ├── routing_cp8d.tcl         ← global + detail routing
│   ├── rcx_cp8d.tcl             ← parasitic extraction
│   ├── run_sta.tcl              ← static timing analysis
│   ├── pad_pin_map.tcl          ← aligns core pins to padframe openings
│   ├── master_obs_patch.tcl     ← see note below ⚠
│   ├── script_openlane.tcl      ← orchestrates the above in order
│   ├── openlane_wrapper.tcl     ← OpenLane interactive mode wrapper
│   └── run_flow_entrypoint.sh   ← called inside Docker
│
├── klayout/
│   ├── frame5mmx5mm.gds         ← SCL foundry padframe (5mm × 5mm, 44 signal pads)
│   ├── OS0209.gds               ← silicon number block placed in final GDS
│   ├── core_iolib_cp8d.cdl      ← SPICE models for I/O pad cells (for LVS)
│   ├── def2gds.py               ← converts routed DEF → core GDS
│   ├── build_fullchip_gds.py    ← merges core GDS + padframe + silicon number block
│   ├── make_fullchip_cdl.py     ← builds full-chip SPICE netlist for LVS
│   ├── verilog2spice.py         ← converts gate-level Verilog → CDL
│   └── lvs_fullchip.lvs         ← KLayout LVS runset for full chip
│
└── tb/
    ├── tb_can_top.v             ← pre-layout functional testbench
    ├── tb_postlay.v             ← post-layout gate-level testbench (with timing)
    ├── tb_signoff_extra.v       ← extended signoff test suite
    └── sdf_wrap.v               ← SDF annotation helper
```

---

## ⚠ About `src/master_obs_patch.tcl`

This file is **auto-generated** and contains ~1990 lines of exact coordinates for metal obstruction (OBS) patches. It was created specifically for this design's floorplan (`DIE_AREA 300 300 4700 4700`, density 0.57). It patches known DRC-risky areas around pad ring vias so the router avoids them.

**What this means for you:**
- If you re-run with the **same** `config.json` settings, this file is used as-is and you should get the same result.
- If you change `DIE_AREA`, `PL_TARGET_DENSITY`, or the pin assignments, the patch coordinates are no longer valid. You would need to either regenerate the file (using `add_pad_power_straps.py`) or comment out its `source` call in `placement_cp8d.tcl` and accept that the router may produce some DRC violations around the pad ring that you will need to fix manually in the DEF.
- Do not edit this file by hand. The coordinates are in OpenROAD internal DBUs (1 DBU = 0.001µm for this PDK).

---

## Running the Flow

### Step 0 — Set up your environment

```bash
cd ~/OpenLane/designs/can_controller_collab
source full_flow/cp8d_pdk_env_setting.source
```

You should see a summary of your paths printed. Verify they all point to real directories before continuing.

### Step 1 — Run everything

```bash
chmod +x full_flow/run_full_flow.sh
./full_flow/run_full_flow.sh
```

The script runs these steps in order:

| Step | What it does | Tool |
|---|---|---|
| 1/6 Pre-layout simulation | Checks RTL logic is correct before spending hours on PnR | Icarus Verilog |
| 2/6 OpenLane PnR | Synthesis → floorplan → PDN → place → CTS → route → RCX → STA | Yosys + OpenROAD (Docker) |
| 3/6 Core GDS + CDL | Converts routed DEF to GDS; Verilog netlist to SPICE CDL | KLayout, Python |
| 4/6 Full-chip assembly | Merges core + padframe + silicon number block into one GDS | KLayout, Python |
| 5/6 DRC + LVS + MD5 | Checks layout against design rules; verifies layout matches schematic | KLayout |
| 6/6 Post-layout simulation | Gate-level sim with extracted timing to confirm functional correctness | Icarus Verilog |

Outputs land in `full_flow/deliverables/` (this folder is gitignored — it is for local runs only). The final submission deliverables for SCL are already in `../deliverables/` at the repo root.

### Optional environment overrides

```bash
# Use a different OpenLane Docker image:
OPENLANE_IMAGE=efabless/openlane:2023.07.19 ./full_flow/run_full_flow.sh

# Change the silicon number (if you are adapting this for a different MPW slot):
SILICON_NO=OS0210 ./full_flow/run_full_flow.sh

# Change GDS version tag:
VERSION=v2 ./full_flow/run_full_flow.sh
```

---

## Expected Results

If the flow completes without errors, you should see:

| Check | Expected result |
|---|---|
| Pre-layout simulation | `PASS: 0 errors` |
| STA (after PnR) | `wns 0.00  tns 0.00` (no timing violations) |
| DRC | `0 violations` |
| LVS | `Congratulations! Netlists match.` |
| Post-layout simulation | `PASS: 0 errors` and `SIGNOFF EXTRA SUITE: ALL PASS (0 errors)` |

---

## Chip Specifications

| Parameter | Value |
|---|---|
| Process | SCL CP8D 0.8µm, 2-metal |
| Die size | 5mm × 5mm |
| Core area | 550–4450µm on each axis |
| Placement density | 57% |
| Clock | `clk` input pad, 10 MHz (100ns period) |
| Standard cell library | `digital_cp8d` |
| Padframe | `frame5mmx5mm.gds` (SCL, 44 signal pads + power/ground) |
| Silicon Number | OS0209 |
| Top cell name | `OS0209` (case-sensitive — required by SCL) |

---

## Common Errors and Fixes

**`DESIGN_DIR not found` or `can_controller_collab not found` inside Docker**
→ Your repo is not cloned at `~/OpenLane/designs/can_controller_collab/`. Move it there.

**`PDK_ROOT does not exist`**
→ Run `source full_flow/cp8d_pdk_env_setting.source` first, or check that `MY_DTECH_DIR_PATH` in that file points to your actual PDK folder.

**`klayout: command not found`**
→ KLayout is not installed or not in your PATH. Install it (`sudo apt install klayout`) or add its install directory to PATH.

**Docker step hangs forever with no output**
→ The OpenLane interactive mode can deadlock if stdin is piped. The `run_flow_entrypoint.sh` avoids this by using `-file` instead of piping commands, but if you modified it, check that you are not using `echo "..." | docker run ...` style.

**LVS fails with "Pin count mismatch" on pad cells**
→ The CDL subcircuit port order for PVSS01, PVDD01, ASPAD00, SPAD00 must match the PDK exactly. The `core_iolib_cp8d.cdl` file in `klayout/` is already correct for this. Do not regenerate it from the PDK — it has been carefully verified.

**DRC violations around pad ring (Metal1 or Metal2 shorts)**
→ This usually means `master_obs_patch.tcl` coordinates do not match your floorplan. Check that `DIE_AREA` in `config.json` is `300 300 4700 4700` and `PL_TARGET_DENSITY` is `0.57`.

---

## SCL Submission Package

The files SCL requires for tapeout submission are in `../deliverables/` (repo root, not this folder):

| File | Description |
|---|---|
| `OS0209_can_top_27112026_v3.gds` | Final full-chip GDS (top cell: `OS0209`) |
| `OS0209_can_top_27112026_v3.md5` | MD5 checksum of the GDS |
| `scl_drc.txt` | KLayout DRC report (0 violations) |
| Signed Tapeout Form | PDF — you get this from SCL and sign it yourself |

Naming convention SCL requires: `<Silicon_No>_<Design_Name>_<ddmmyyyy>_<Version>.gds`
