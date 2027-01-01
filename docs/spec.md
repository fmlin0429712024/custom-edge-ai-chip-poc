# Scorer specification (v0.1, proposed)

Status: **proposed, not yet signed off by the owner.**

| Item | Choice |
|---|---|
| Inputs `s0..s2` | unsigned 8-bit (0..255): moisture, temperature, crop condition, already normalised upstream |
| Weights `w0..w2` | signed 8-bit fixed point, Q1.7 (-128..127 means -1.0..0.992) |
| Accumulator | signed, 18 bits (range -97920..97155, no overflow possible) |
| Rounding | add 64, arithmetic shift right by 7 (ties go up) |
| Overflow | saturate the result to 0..255 |
| Output `score` | unsigned 8-bit |
| Interface | `in_valid` sampled on the rising edge; `out_valid` and `score` one cycle later; back-to-back inputs allowed |
| Reset | `rst_n`, synchronous, active low |

Open questions: where weights come from (ports for now), and the target clock frequency (set after the first OpenROAD report).
