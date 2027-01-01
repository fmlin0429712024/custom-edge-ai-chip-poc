# PRD: Custom Edge AI Chip PoC

Draft, not yet signed off. Fictional scenario.

| | Part | The number that matters |
|---|---|---|
| 1 | The story | A farm machine must answer "which field needs attention?" with no reliable network |
| 2 | The hypotheses | Pass and kill lines in [`hypotheses.yaml`](hypotheses.yaml) |
| 3 | The proof | 20 bit-exact vectors, all synthetic ([spec](../../domain/spec.md)) |
| 4 | Going live | Not applicable: an educational PoC, not for manufacturing |
| 5 | The risks | A test weakened to pass a design (signal: `tb/` or `vectors/` changes in the same PR as `rtl/`) |

## Where AI adds value

It proposes RTL variants and explains physical reports. A person checks the evidence and chooses.

## Open questions

- Where do the weights come from: ports, registers or constants?
- What clock frequency is the target? Set after the first place-and-route report.
