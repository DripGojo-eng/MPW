import os
import pya

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
FLOW_DIR = os.path.dirname(SCRIPT_DIR)
DELIV_DIR = os.path.join(FLOW_DIR, "deliverables")
os.makedirs(DELIV_DIR, exist_ok=True)

sil_no = globals().get("silicon_no", "OS0209")
frame_gds = globals().get("frame_gds", os.path.join(SCRIPT_DIR, "frame5mmx5mm.gds"))
core_gds = globals().get("core_gds", os.path.join(DELIV_DIR, "can_top.gds"))
sil_gds = globals().get("sil_gds", os.path.join(SCRIPT_DIR, f"{sil_no}.gds"))
out_gds = globals().get("out_gds", os.path.join(DELIV_DIR, f"{sil_no}_can_top.gds"))

default_pads_gds = os.path.join(
    os.environ.get("PDK_ROOT", ""),
    os.environ.get("PDK", "scl_cp8d"),
    "libs.ref/digital_cp8d/gds/pads_cp8d.gds",
)
pads_gds = globals().get("pads_gds", default_pads_gds)

# Active digital signal pads: replace template SPAD00/ASPAD00 with IPAD00 (in) / OTPD01 (out).
# Unused pads remain untouched.
PAD_SWAP_MAP = {
    (700.95, 4695.10): "IPAD00",   # clk
    (1050.95, 4695.10): "IPAD00",  # rst_n
    (1400.95, 4695.10): "IPAD00",  # cs_n
    (2100.95, 4695.10): "IPAD00",  # we_n
    (2450.95, 4695.10): "IPAD00",  # oe_n
    (2800.95, 4695.10): "OTPD01",  # irq
    (3500.95, 4695.10): "IPAD00",  # osc_en
    (3850.95, 4695.10): "OTPD01",  # osc_out

    (4695.10, 350.95): "IPAD00",   # addr[0]
    (4695.10, 700.95): "IPAD00",   # addr[1]
    (4695.10, 1050.95): "IPAD00",  # addr[2]
    (4695.10, 1400.95): "IPAD00",  # can_rx
    (4695.10, 2100.95): "OTPD01",  # can_tx
    (4695.10, 2450.95): "OTPD01",  # status_busy
    (4695.10, 2800.95): "OTPD01",  # status_err
    (4695.10, 3500.95): "OTPD01",  # bus_off

    (350.95, 304.90): "IPAD00",    # din[0]
    (700.95, 304.90): "IPAD00",    # din[1]
    (1050.95, 304.90): "IPAD00",   # din[2]
    (1400.95, 304.90): "IPAD00",   # din[3]
    (2100.95, 304.90): "IPAD00",   # din[4]
    (2450.95, 304.90): "IPAD00",   # din[5]
    (2800.95, 304.90): "IPAD00",   # din[6]
    (3500.95, 304.90): "IPAD00",   # din[7]

    (304.90, 350.95): "OTPD01",    # dout[0]
    (304.90, 700.95): "OTPD01",    # dout[1]
    (304.90, 1050.95): "OTPD01",   # dout[2]
    (304.90, 1400.95): "OTPD01",   # dout[3]
    (304.90, 2100.95): "OTPD01",   # dout[4]
    (304.90, 2450.95): "OTPD01",   # dout[5]
    (304.90, 2800.95): "OTPD01",   # dout[6]
    (304.90, 3500.95): "OTPD01",   # dout[7]
}

out = pya.Layout()
out.dbu = 0.001
top = out.create_cell(sil_no)

# 1. Foundry padframe (5mm x 5mm) with active digital I/O pads
ly_frame = pya.Layout()
ly_frame.read(frame_gds)
c_frame = out.create_cell(ly_frame.top_cell().name)
c_frame.copy_tree(ly_frame.top_cell())

ly_pads = pya.Layout()
ly_pads.read(pads_gds)
c_ipad = out.create_cell("IPAD00")
c_ipad.copy_tree(ly_pads.cell("IPAD00"))
c_otpd = out.create_cell("OTPD01")
c_otpd.copy_tree(ly_pads.cell("OTPD01"))

swapped = 0
for inst in list(c_frame.each_inst()):
    d = inst.dtrans.disp
    key = (round(d.x, 2), round(d.y, 2))
    if key in PAD_SWAP_MAP:
        inst.cell_index = (c_ipad if PAD_SWAP_MAP[key] == "IPAD00" else c_otpd).cell_index()
        swapped += 1
assert swapped == 32, f"Expected 32 swapped pads, got {swapped}"
top.insert(pya.DCellInstArray(c_frame.cell_index(), pya.DTrans(0, 0)))

# 2. Core design (can_top)
ly_core = pya.Layout()
ly_core.read(core_gds)
c_core = out.create_cell("can_top")
c_core.copy_tree(ly_core.top_cell())
top.insert(pya.DCellInstArray(c_core.cell_index(), pya.DTrans(0, 0)))

# 3. Silicon number block (placed in open bottom-left channel)
ly_sil = pya.Layout()
ly_sil.read(sil_gds)
sil_block_name = f"{sil_no}_sil_no_block"
ly_sil.top_cell().name = sil_block_name
c_sil = out.create_cell(sil_block_name)
c_sil.copy_tree(ly_sil.top_cell())
top.insert(pya.DCellInstArray(c_sil.cell_index(), pya.DTrans(500.0, 350.0)))

out.write(out_gds)
print("Wrote:", out_gds, f"(swapped {swapped} active pads to IPAD00/OTPD01)")
print("Top cells:", [c.name for c in out.top_cells()])
print("BBox (um):", top.dbbox())
