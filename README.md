# CAN 2.0A/B Controller (`can_controller_collab`) — SCL CP8D 0.8µm

This directory contains **only** the signoff-verified RTL (`*.v` in the root) and a single self-contained `full_flow/` folder with all scripts, configs, padframe inputs, and testbenches needed to reproduce the full RTL-to-GDS tapeout flow on another machine.

## Directory Layout

```text
can_controller_collab/
├── README.md
├── can_bit_stuff.v          # Synthesizable CAN 2.0A/B RTL
├── can_btl.v
├── can_crc15.v
├── can_error.v
├── can_fsm.v
├── can_reg_bank.v
├── can_top.v
├── ring_oscillator.v
├── full_flow/               # Complete, portable RTL-to-GDS flow
│   ├── config.json
│   ├── pin_order.cfg
│   ├── cp8d_pdk_env_setting.source
│   ├── run_full_flow.sh     # End-to-end runner
│   ├── src/                 # OpenLane / OpenROAD Tcl & Python scripts
│   ├── klayout/             # GDS/CDL scripts, frame5mmx5mm.gds, OS0209.gds, LVS rules
│   └── tb/                  # Pre-layout & post-layout testbenches
└── deliverables/            # Verified OS0209 tapeout deliverables (GDS, CDL, DRC, LVS, MD5, STA)
```

## Prerequisites on a New Machine

1. **OpenLane** installed at `$HOME/OpenLane` (with this folder at `$HOME/OpenLane/designs/can_controller_collab`).
2. **SCL CP8D 0.8µm PDK** installed at `$HOME/my_dtech_cp8d/Open_Source_SCL_0.8micron_PDK_digital/open_source_scl_cp8d/open_pdks` (or edit `MY_DTECH_DIR_PATH` / `OPENLANE_PATH` in `full_flow/cp8d_pdk_env_setting.source`).
3. **Tools**: Docker (OpenLane image, default `efabless/openlane:2023.07.19`), `klayout`, `iverilog` / `vvp`, `python3`.

## Running the Full Flow

```bash
chmod +x full_flow/run_full_flow.sh
./full_flow/run_full_flow.sh
```

Optional environment overrides:
- `SILICON_NO=OS0209` (top cell & silicon-number GDS prefix)
- `OPENLANE_IMAGE=<your-openlane-docker-image>`

Outputs (GDS, CDL, `scl_drc.txt`, `OS0209.lvsdb`, `.md5`, simulation binaries) are written to `full_flow/deliverables/`.
