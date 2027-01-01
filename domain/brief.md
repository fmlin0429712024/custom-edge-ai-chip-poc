# From a farm-equipment problem to a chip layout: Custom AI Chip PoC

> **Fiction notice.** The farm product, project plan and design in this document are invented for teaching, and so is John Deere's part in them. Google and Broadcom do work together on custom chips (Google's TPUs), but nothing here describes that work; their names only illustrate the roles.

## Vision

A machine working on a remote farm is asked by its operator: *"Which field needs the most attention today?"* The device holds local soil moisture, temperature and crop condition data, but cannot depend on a stable internet connection. The ideal experience is not waiting for the cloud to come back: a compact model on the device makes the judgment on the spot and gives an actionable answer with low latency and low power.

This PoC translates that easily understood business need into a complete miniature custom-chip design journey: understand what the model actually computes, pick one representative compute block, describe it in RTL, verify it, measure it, let AI propose improvements from the evaluation results, and end with a GDSII layout that can be opened and inspected. The goal is not a complete farm machine or AI accelerator. It is to let someone with no semiconductor background see how a business goal turns, step by step, into logic gates, physical metrics and layout evidence.

The result should be more than a demo that runs. It should be a repeatable learning loop: every design conclusion is backed by a test or a report. AI may generate candidates and speed up exploration, but it does not replace tool verification or human trade-off decisions.

## Roles from product need to custom silicon

John Deere raises the product problem of remote, offline farm equipment. Google, as a hypothetical customer of the silicon partner, turns the user experience into model and system requirements: select or adapt a compact model, define accuracy, latency, memory, power, cost and deployment scale, and write the chip brief. Broadcom, as the custom silicon design and implementation partner, takes the architectural intent to a verified chip implementation. A foundry then manufactures it.

Four concepts to keep separate:

- **Product problem:** the job the device must do in the field.
- **Model:** the software computation that turns sensor data into a judgment. It can first run on a CPU, GPU or other standard hardware.
- **Chip:** the physical carrier that runs those computations efficiently, within area, frequency, power and cost constraints.
- **Manufacturing:** the foundry turning the final layout and process rules into silicon.

TPU is the name of Google's chip family, not a generic term for AI chips. The target here is a "custom edge AI chip", which keeps the role relationships without inflating a teaching block into a full TPU.

## Why measure the model before building a chip

Custom silicon should not start from a blank layout. First confirm the product and model direction on standard hardware: can a compact model make useful judgments from local data? What are its accuracy, response time, memory footprint and energy use? The model may come from an existing model library (Hugging Face is one possible source), internal training or further compression.

Measurements on standard hardware reveal which workloads are stable, repetitive and worth accelerating. Custom silicon has a business case only when deployment scale, offline response, power or unit cost become explicit constraints. A target such as "lower power within a given response time" or "reach a target unit cost at volume" is a design goal and must be kept separate from measured PoC results.

The order matters: first prove the model solves the right problem, then prove hardware is better at running its key computation.

## Hello World: a weighted scorer

The PoC uses one small, intuitive arithmetic block: read 2 to 4 sensor values, multiply each by a weight and add them to give a field an "attention score":

```
score = moisture × w1 + temperature × w2 + crop_condition × w3
```

Scores for several fields help higher-level logic decide which one to check first. The computation is also the multiply-accumulate (MAC) operation repeated throughout neural network inference, so it connects business language with chip language.

The block is deliberately small: input count, fixed-point width, weights, sign rules and overflow policy can all be written down, software can easily give the right answer, and the RTL can be synthesised and placed and routed quickly. It is a representative building block. It does not do language understanding, the whole field decision or the job of a full accelerator.

## A short, complete design pipeline

1. **Freeze the request and success criteria.** A short product brief: when the device is offline, where inputs come from, how fast it must answer, the power budget, expected deployment volume. Unknowns are listed as open constraints, not hidden.
2. **Define the workload and number format.** Fix three sensor inputs, ranges, fixed-point widths, weights, rounding and overflow. A software reference model generates normal, boundary, negative and saturation vectors. "Correct" must be decidable bit by bit.
3. **Build the RTL baseline.** The most direct multiply-add datapath in Verilog/SystemVerilog, with explicit interface timing: when inputs are valid, how many cycles a result takes, whether back-to-back input is allowed. Its value is a comparable starting point, not optimality.
4. **Pass the functional gate.** The testbench feeds fixed vectors to the RTL and compares each result with the software reference. A smaller area or higher frequency never compensates for a wrong answer. Test commands and result summaries must be repeatable.
5. **Get feedback from the physical world.** Run synthesis and place and route; record standard-cell area, critical path, slack or maximum frequency, and power estimates where tools and activity data allow. This exposes trade-offs software cannot see: more parallel multipliers, extra pipeline stages, narrower widths.
6. **Let AI propose candidates, not declare answers.** Give AI the goals, RTL, test results and physical reports. It may suggest or edit variants, for example serial versus parallel computation, one more pipeline stage, adjusted bit widths within the allowed precision, or fixing RTL that synthesises inefficiently. Every variant goes through the same tests and physical flow. AI's explanation is a design hypothesis; tool output is the evidence.
7. **A person chooses a verified result.** No single mystery score. Set non-negotiable gates first (all tests pass, timing met), then compare area, latency, throughput and power among those that pass. A person picks by business priority and records the reason.
8. **Generate and inspect the layout.** Finish place and route and design rule checks; output the netlist, reports, a layout screenshot and GDSII.

## The AI evolution and eval loop

It works like CI/CD: each design change triggers build, functional test, synthesis, place and route and metric comparison, and the result feeds the next change.

```
goals and constraints → AI proposes/edits a candidate → automated verification
→ physical metrics → comparison and diagnosis → next candidate
```

The point is not to have AI write many versions of the RTL at random but to give each round a clear, falsifiable hypothesis, such as "adding a pipeline stage may improve the critical path". Failed candidates are valuable: they show a direction does not work under current constraints and avoid repeated attempts.

Accumulated candidates, prompts, changes, tests and reports form a small data flywheel. The PoC does not assume any fixed speed-up from AI; it aims to show faster hypothesis formation and more systematic search, always bounded by automated evaluation.

## Deliverables and acceptance

**Business and design inputs**
- A short product/chip brief linking the offline farm problem, model workload and hardware constraints.
- Explicit inputs, weights, widths, rounding, overflow, interface timing and performance targets.
- A software reference and fixed test vectors covering normal and boundary cases.

**Baseline and iteration evidence**
- A synthesisable RTL baseline and testbench with all tests passing.
- At least one AI-assisted RTL candidate, with its goal, reason for change and result.
- The same automated flow for every candidate: function, area, timing and, where feasible, power.
- A comparison table with at least one explainable, quantified change.
- Failed candidates, reasons and fixes retained.

**Final physical output**
- A human-confirmed selected version and the reason.
- Its regression record, netlist, synthesis report and place-and-route report.
- GDSII that opens in a layout viewer, and a clear layout screenshot.
- A reproducible command path from clean inputs to key reports and layout.

An audience should be able to answer four questions along one chain of evidence: Which business problem is solved? Why is this computation worth a hardware block? What did the AI change? Why is the final design better under the constraints?

## Boundaries and development order

This is an educational exercise using the open SkyWater SKY130 PDK and OpenROAD, not a commercial tape-out design deliverable to TSMC.

The next development agent should proceed in this order, getting a small verifiable result at each step:

1. Freeze the three-input formula, number format, interface and 10 to 20 test cases.
2. Complete the software reference and simplest RTL baseline; pass simulation.
3. Build the shortest repeatable path from RTL to OpenROAD reports and GDSII.
4. Read the baseline report, choose one clear objective and have AI propose the first variant.
5. Evaluate baseline and variant through the same gates; produce a comparison table and a human decision record.
6. Turn it into one demonstrable journey from business need to layout, then decide whether to extend to more inputs, more MACs, model integration or system interfaces.

Success in phase one is not designing the strongest chip. It is connecting business, model, RTL, EDA, AI iteration, human judgment and layout into one unbroken chain with evidence at every step.
