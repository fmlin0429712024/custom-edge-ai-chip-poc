"""Print the headline numbers of a layout run, from the tool's own reports."""
import json
from pathlib import Path

root = Path(__file__).resolve().parents[1] / "build" / "pnr"
metrics = {}
for f in sorted(root.glob("logs/sky130hd/scorer/base/*.json")):
    metrics.update(json.loads(f.read_text()))

ROWS = [
    ("Placed cell area (um^2)", "finish__design__instance__area"),
    ("Core area (um^2)", "finish__design__core__area"),
    ("Die area (um^2)", "finish__design__die__area"),
    ("Worst setup slack (ns)", "finish__timing__setup__ws"),
    ("Worst hold slack (ns)", "finish__timing__hold__ws"),
    ("Max frequency (Hz)", "finish__timing__fmax"),
    ("Power estimate (W)", "finish__power__total"),
    ("Routing rule violations", "detailedroute__route__drc_errors"),
]
for label, key in ROWS:
    print(f"{label:28} {metrics.get(key, 'not reported')}")
gds = root / "results/sky130hd/scorer/base/6_final.gds"
print(f"{'GDSII file (bytes)':28} {gds.stat().st_size if gds.exists() else 'missing'}")
raise SystemExit(0 if gds.exists() else 1)
