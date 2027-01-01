"""The committed eval case agrees with the reference model."""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "model"))

from scorer import score  # noqa: E402


def test_eval_case_e1():
    assert score((100, 50, 20), (64, 32, 16)) == 65
