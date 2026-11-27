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

out = pya.Layout()
out.dbu = 0.001
top = out.create_cell(sil_no)

# 1. Foundry padframe (5mm x 5mm)
ly_frame = pya.Layout()
ly_frame.read(frame_gds)
c_frame = out.create_cell(ly_frame.top_cell().name)
c_frame.copy_tree(ly_frame.top_cell())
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
print("Wrote:", out_gds)
print("Top cells:", [c.name for c in out.top_cells()])
print("BBox (um):", top.dbbox())
