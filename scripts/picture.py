#!/opt/orfs-python/bin/python3
"""Draw the finished layout as build/layout.png.

Run ./scripts/layout.sh first, in the same Codespace or tool image.
"""
import os
import sys
from pathlib import Path

import klayout.lay as lay

root = Path(__file__).resolve().parents[1]
orfs = Path(os.environ.get("ORFS", "/OpenROAD-flow-scripts"))
gds = root / "build/pnr/results/sky130hd/scorer/base/6_final.gds"
colours = orfs / "flow/platforms/sky130hd/sky130hd.lyp"
png = root / "build/layout.png"

if not gds.exists():
    sys.exit("No layout yet: run ./scripts/layout.sh first")
if not colours.exists():
    sys.exit(f"Layer colours not found: {colours}")

view = lay.LayoutView()
view.load_layout(str(gds))
view.load_layer_props(str(colours))
view.max_hier()
view.zoom_fit()
view.save_image(str(png), 1600, 1600)
print("Picture: build/layout.png")
