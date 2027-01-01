# PRD: Custom Edge AI Chip PoC

Version 0.2, draft for the owner's review. Fictional scenario; see the notice in the [brief](../../domain/brief.md).

## 1. Problem

A farm machine works where the network is unreliable. Its operator asks: *"Which field needs the most attention today?"* The data is on the machine, so the answer should be computed there.

## 2. Goals

| Goal | Meaning |
|---|---|
| Product (in the story) | Rank fields offline, from local sensor data |
| Project (real) | Take one small block from a product need to a chip layout with the AI PDLC method |

**Not goals:** manufacturing the chip, building a full AI accelerator, or claiming real performance for a real product.

## 3. Product

The machine reads three values per field: moisture, temperature and crop condition. A **scorer** multiplies each by a weight and adds them, giving an attention score from 0 to 255. Software compares the scores and picks the field.

```
sensors -> [ scorer: 3 multiplies + 1 add ] -> score per field -> software picks the highest
```

Multiply-then-add (**MAC**) is the operation that neural networks repeat most, which is why it is a fair first block.

## 4. Requirements

| ID | Requirement | How it is checked | State |
|---|---|---|---|
| R1 | The score matches the reference model bit for bit ([spec](../../domain/spec.md)) | `make test`, 20 synthetic vectors | Met |
| R2 | A result one clock cycle after the input; back-to-back inputs allowed | `make test` | Met |
| R3 | Built from SKY130 standard cells; area recorded | `make area` | Met: baseline recorded |
| R4 | Meets a target clock frequency | `./scripts/layout.sh` | Met at a proposed 50 MHz |
| R5 | Placed and routed with no design rule violations | `./scripts/layout.sh` | 0 router violations; full sign-off checks not run |
| R6 | A GDSII layout that opens in a viewer | Layout file and screenshot | Met: [picture](../images/layout.png) drawn with KLayout |

Terms: **standard cell**, a ready-made logic gate from the chip factory's library. **Place and route**, putting the cells on the chip and wiring them. **Design rules**, the factory's limits on shapes and spacing. **GDSII**, the layout file.

## 5. Baseline

| Measure | Value | Source |
|---|---|---|
| Standard cells | 877 | `make area` |
| Cell area | 7,708.6 µm² | `make area` |

This is a quick synthesis estimate. Area depends on the tool version, so compare variants only with the pinned layout flow:

| Measure (`./scripts/layout.sh`) | Value |
|---|---|
| Placed cell area | 7,386 µm² |
| Die area | 17,621 µm² |
| Setup slack at 20 ns | +10.06 ns |
| Router rule violations | 0 |

## 6. Hypotheses

Pass and kill lines are in [`hypotheses.yaml`](hypotheses.yaml). They judge engineering claims only.

- **H1, the method:** the whole path from need to layout runs from a clean checkout and leaves evidence at every step.
- **H2, AI's value on the design:** AI can propose a smaller circuit that is still bit-exact.

## 7. Iterations

Each iteration is end to end or extends a working path.

| Iteration | Adds | Done when |
|---|---|---|
| 1. Hello World | Baseline from need to GDSII | R1 to R6 are met |
| 2. First AI variant | One change with one hypothesis, same checks | A comparison table and a recorded choice |
| 3. Deeper | Chosen after iteration 2, for example more inputs or a shared multiplier | Set then |

A **shared multiplier** (one multiplier used three times) is smaller but slower. It breaks R2, so it needs a spec change first, made separately from the circuit change.

## 8. Who does what

| AI | Tools | Person |
|---|---|---|
| Drafts, proposes variants, explains reports | Give every number and every pass or fail | Approves the spec, merges, picks the variant |

## 9. Risks

| Risk | Signal or response |
|---|---|
| A test is weakened so a design passes | `tb/` or `vectors/` changes in the same PR as `rtl/` |
| The block looks too small to matter | Say it is iteration 1; depth comes from iterations 2 and 3 |
| The OpenROAD toolchain is hard to set up | Prefer a pinned container; keep synthesis results usable on their own |

## 10. Open questions

- Where do the weights come from: ports (today), registers or constants?
- What clock frequency is the target? 50 MHz is a relaxed first value; the report estimates about 100 MHz is possible.
