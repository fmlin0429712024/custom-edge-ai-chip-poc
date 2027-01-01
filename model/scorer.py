"""Reference model for the weighted scorer. See domain/spec.md."""
import random
from pathlib import Path


def score(s, w):
    assert all(0 <= x <= 255 for x in s)
    assert all(-128 <= x <= 127 for x in w)
    acc = sum(a * b for a, b in zip(s, w))
    return max(0, min(255, (acc + 64) >> 7))


# Directed cases: (sensors, weights)
DIRECTED = [
    ((0, 0, 0), (0, 0, 0)),
    ((100, 50, 20), (64, 32, 16)),
    ((255, 255, 255), (127, 127, 127)),      # saturate high
    ((255, 255, 255), (-128, -128, -128)),   # saturate low
    ((1, 0, 0), (63, 0, 0)),                 # just below half: 0
    ((1, 0, 0), (64, 0, 0)),                 # tie: rounds up to 1
    ((1, 0, 0), (-64, 0, 0)),                # negative tie: 0
    ((255, 0, 0), (127, 0, 0)),
    ((200, 100, 50), (127, -64, 32)),
    ((0, 0, 255), (0, 0, 127)),
    ((128, 128, 128), (127, 127, 2)),        # exactly 256: saturate
    ((128, 128, 128), (127, 127, 1)),        # exactly 255
]


def vectors(n_random=8, seed=1):
    rng = random.Random(seed)
    cases = list(DIRECTED)
    for _ in range(n_random):
        cases.append((tuple(rng.randint(0, 255) for _ in range(3)),
                      tuple(rng.randint(-128, 127) for _ in range(3))))
    return [(s, w, score(s, w)) for s, w in cases]


if __name__ == "__main__":
    out = Path(__file__).resolve().parent.parent / "vectors" / "vectors.hex"
    lines = ["".join(f"{v & 0xFF:02x}" for v in (*s, *w, y)) for s, w, y in vectors()]
    out.write_text("\n".join(lines) + "\n")
    print(f"wrote {len(lines)} vectors")
