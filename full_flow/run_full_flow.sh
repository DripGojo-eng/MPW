#!/usr/bin/env bash
# Portable end-to-end RTL-to-GDS tapeout runner for can_controller_collab (SCL CP8D 0.8um)
set -euo pipefail

FLOW_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RTL_DIR="$(cd "$FLOW_DIR/.." && pwd)"
DELIV_DIR="$FLOW_DIR/deliverables"
SILICON_NO="${SILICON_NO:-OS0209}"
DESIGN_NAME="${DESIGN_NAME:-CAN_CONTROLLER}"
DATE_TAG="${DATE_TAG:-$(date +%d%m%Y)}"
VERSION="${VERSION:-v0}"
BASE_NAME="${SILICON_NO}_${DESIGN_NAME}_${DATE_TAG}_${VERSION}"
OUT_GDS="$DELIV_DIR/${BASE_NAME}.gds"
OUT_DRC="$DELIV_DIR/${BASE_NAME}_drc.txt"

source "$FLOW_DIR/cp8d_pdk_env_setting.source"
mkdir -p "$DELIV_DIR" "$FLOW_DIR/results/synthesis"

echo "=== [1/6] Pre-layout RTL Simulation ==="
iverilog -g2012 -o "$DELIV_DIR/prelay.out" "$FLOW_DIR/tb/tb_can_top.v" "$RTL_DIR"/*.v
vvp "$DELIV_DIR/prelay.out" | tail -10

echo "=== [2/6] OpenLane PnR (Docker) ==="
# Expects OPENLANE_IMAGE env var or standard efabless/openlane image
OPENLANE_IMAGE="${OPENLANE_IMAGE:-efabless/openlane:2023.07.19}"
docker run --rm \
  -u "$(id -u):$(id -g)" \
  -v "$OPENLANE_PATH:/openlane" \
  -v "$PDK_ROOT:$PDK_ROOT" \
  -e "PDK_ROOT=$PDK_ROOT" \
  -e "PDK=$PDK" \
  "$OPENLANE_IMAGE" \
  bash /openlane/designs/can_controller_collab/full_flow/src/run_flow_entrypoint.sh

echo "=== [3/6] Generate Core GDS & CDL ==="
RT_DEF="$FLOW_DIR/runs/RUN/results/routing/can_top_rt.def"
RT_PWR_V="$FLOW_DIR/runs/RUN/results/routing/can_top_rt_pwr.v"
RT_SIM_V="$FLOW_DIR/runs/RUN/results/routing/can_top_rt_sim.v"

python3 "$FLOW_DIR/klayout/verilog2spice.py" \
  -spice "$FLOW_DIR/klayout/core_iolib_cp8d.cdl" \
  -verilog "$RT_PWR_V" \
  -output "$DELIV_DIR/can_top.cdl" \
  -pos_pwr VDD -neg_pwr GROUND -delimiter

klayout -b -zz \
  -rd "in_def=$RT_DEF" \
  -rd "out_gds=$DELIV_DIR/can_top.gds" \
  -r "$FLOW_DIR/klayout/def2gds.py"

echo "=== [4/6] Assemble Full-Chip GDS & CDL ($SILICON_NO) ==="
klayout -b -zz \
  -rd "silicon_no=$SILICON_NO" \
  -rd "frame_gds=$FLOW_DIR/klayout/frame5mmx5mm.gds" \
  -rd "pads_gds=$PDK_ROOT/$PDK/libs.ref/digital_cp8d/gds/pads_cp8d.gds" \
  -rd "core_gds=$DELIV_DIR/can_top.gds" \
  -rd "sil_gds=$FLOW_DIR/klayout/${SILICON_NO}.gds" \
  -rd "out_gds=$OUT_GDS" \
  -r "$FLOW_DIR/klayout/build_fullchip_gds.py"

python3 "$FLOW_DIR/klayout/make_fullchip_cdl.py" \
  --core-cdl "$DELIV_DIR/can_top.cdl" \
  --iolib-cdl "$FLOW_DIR/klayout/core_iolib_cp8d.cdl" \
  --out-cdl "$DELIV_DIR/${SILICON_NO}.cdl" \
  --top-cell "$SILICON_NO"

echo "=== [5/6] Full-Chip KLayout DRC & LVS ==="
klayout -b -zz \
  -rd "input=$OUT_GDS" \
  -rd "cell=$SILICON_NO" \
  -rd "report=$OUT_DRC" \
  -r "$PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/drc.lydrc"
[ -f "$DELIV_DIR/scl_drc.txt" ] && [ ! -f "$OUT_DRC" ] && mv "$DELIV_DIR/scl_drc.txt" "$OUT_DRC"

klayout -b -zz \
  -rd "input=$OUT_GDS" \
  -rd "top_cell=$SILICON_NO" \
  -rd "schematic1=$DELIV_DIR/${SILICON_NO}.cdl" \
  -rd "report=$DELIV_DIR/${SILICON_NO}.lvsdb" \
  -rd "target_netlist=$DELIV_DIR/${SILICON_NO}_extracted.cir" \
  -r "$FLOW_DIR/klayout/lvs_fullchip.lvs"

(cd "$DELIV_DIR" && md5sum "$(basename "$OUT_GDS")" > "$(basename "$OUT_GDS" .gds).md5")

echo "=== [6/6] Post-Layout Gate-Level Simulation ==="
PDK_VERILOG="$PDK_ROOT/$PDK/libs.ref/digital_cp8d/verilog/cp8d.v"
iverilog -g2012 -o "$DELIV_DIR/postlay.out" "$FLOW_DIR/tb/tb_postlay.v" "$RT_SIM_V" "$PDK_VERILOG"
vvp "$DELIV_DIR/postlay.out"
iverilog -g2012 -DGATE_LEVEL -o "$DELIV_DIR/signoff_extra.out" "$FLOW_DIR/tb/tb_signoff_extra.v" "$RT_SIM_V" "$PDK_VERILOG"
vvp "$DELIV_DIR/signoff_extra.out"

echo "DONE! Deliverables in: $DELIV_DIR"
