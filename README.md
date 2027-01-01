# Custom Edge AI Chip PoC

**A stress test of the AI PDLC method: an unfamiliar field, and a product that is a hardware design instead of a software service.**

The method was built on enterprise and healthcare software. Does it still hold when both the field and the deliverable are new? In round one it did. Starting with no chip design experience, and working with AI, the owner went from a product need to a real chip layout, with evidence at every step ([decision log](docs/decisions.md)). The block is very small on purpose: the method is what is being tested, not the chip.

Built with open-source tools: the SKY130 process and OpenROAD.

> **Fictional scenario for learning.** The farm product, its plan and John Deere's part in it are invented. Google and Broadcom do work together on custom chips (Google's TPUs), but nothing here describes that work; their names only illustrate the roles.

## The case

A machine on a remote farm is asked *"which field needs attention today?"* and cannot rely on the network. The product question becomes a model, the model's repeated arithmetic becomes a hardware block, and the block becomes a layout.

| Role (fictional) | Job |
|---|---|
| John Deere | States the offline product need |
| Google | Turns it into model and system requirements: the chip brief |
| Broadcom | Designs and implements the custom silicon |
| Foundry | Manufactures from the final layout (out of scope here) |

The block: a three-input weighted scorer, a small multiply-accumulate (MAC) slice. It is not a full model or a full accelerator.

## How it is built

![The work is done in a GitHub Codespace, checked by CI on every pull request, merged by a person, and ends in a GDSII layout file for a foundry](docs/images/flow.svg)

Two kinds of cloud machine, two jobs. A **Codespace** is a workbench: a development machine opened in the browser, where a person and AI work. A **CI runner** is the checker: a fresh machine that runs the tests and is then thrown away. Neither ships anything: the deliverable of a chip project is a file, the GDSII layout.

The green labels are **offline evals**: checks with a known right answer, run before anything is accepted. There is no online eval, because no chip is made or put into service.

## Build the layout

Both ways use the same pinned tool image, and CI runs it on every change to the circuit or the flow. The Codespace has been run by hand; the laptop way has not yet.

**Codespace** (nothing to install): on GitHub, *Code → Codespaces → Create codespace on main*, then `./scripts/layout.sh`. To see the result, run `./scripts/picture.py` and open `build/layout.png`. The 2-core machine fits within the free monthly allowance of a personal account; stop the codespace when done.

**Laptop with Docker** (no cloud allowance used; remove the image to uninstall):

```sh
docker run --rm -v "$PWD:/work" -w /work openroad/orfs@sha256:978a53fc1d3300e52a70d47c0a35d6d1a8f5d65cc5c7c8feedc79d92e1d19b21 ./scripts/layout.sh
```

![The finished layout of the scorer: rows of standard cells joined by coloured metal wires, with the input pins named along the edges](docs/images/layout.png)

*The finished layout, drawn from the GDSII file. The rows are standard cells; each colour is one layer of the chip, such as a level of metal wiring. The names at the edges are the input and output pins.*

The layout and reports land in `build/pnr/`. In CI they are kept as the `layout` artifact of the [Layout workflow](.github/workflows/layout.yml).

## Status

| Step | State |
|---|---|
| 1. Product brief and PRD | Draft ([brief](domain/brief.md), [PRD](docs/1-inception/prd.md)) |
| 2. Number format and interface | Proposed, awaiting sign-off ([spec](domain/spec.md)) |
| 3. Software reference and test vectors | Done |
| 4. RTL baseline and functional simulation | Done |
| 5. Synthesis to SKY130 cells | Done: 877 cells, 7,709 µm² (quick estimate, `make area`) |
| 6. Place and route, timing (OpenROAD) | Done in CI: 7,386 µm² placed, 50 MHz target met, 0 routing violations |
| 7. AI-proposed variant and comparison | Not started |
| 8. GDSII and layout review | GDSII built in CI and in a Codespace, and [drawn](docs/images/layout.png); full sign-off checks not run |

## Run it

Needs Python 3 (with pytest and pyyaml), Icarus Verilog and Yosys.

```sh
make test    # regenerate vectors, simulate, compare bit for bit
make synth   # generic synthesis statistics
make area    # SKY130 cell count and area (downloads the cell library once)
python -m pytest -q
```

## How the work is run

Started from [ai-product-starter](https://github.com/fmlin0429712024/ai-product-starter): hypotheses with pass and kill lines, a decision log, and one issue per PR with a human merge. The [phase map](docs/README.md) shows where each thing lives.

## Rules for AI-assisted changes

1. AI proposes a variant with a stated hypothesis; tool output is the only evidence.
2. A change to `rtl/` must not also change `model/`, `vectors/` or `tb/`. The judge is not edited by the contestant.
3. Every candidate passes the same tests before area or speed is compared.
4. A person picks the winner and records why. Failed candidates are kept.

## Glossary

| Term | Plain meaning |
|---|---|
| RTL | Code that describes a circuit: what is computed and when |
| Testbench | Test code that drives the circuit and checks its answers |
| Synthesis | Turning RTL into logic gates |
| Place and route | Placing the gates on the chip and wiring them |
| Timing | Whether signals arrive within one clock cycle |
| PDK | A foundry's rules and cell library (here SKY130, 130 nm) |
| GDSII | The layout geometry file handed to a foundry |
| Tape-out | Committing the final design to manufacturing |
