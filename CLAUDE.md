# Notes for AI assistants working on this repo

Start with `docs/1-inception/vision.md`, then `domain/brief.md` (what and why) and `domain/spec.md` (exact behaviour). The phase map is in `docs/README.md`. `docs/` is how we work; `domain/` is what this project is about. `README.md` holds the current status; update it when a step changes.

This repo was started from [ai-product-starter](https://github.com/fmlin0429712024/ai-product-starter).

## What the owner is after
This is an AI PDLC project; the chip is the test case. Keep the project documents textbook-clean: plain, settled content, not notes from conversations. Read the owner's words for intent, use your own judgment and say when you disagree. Only the owner pauses, changes course or stops.

**Two loops.** PDLC asks *is it worth building?* (hypotheses, evals, decisions). SDLC asks *is it built right?* (issues, PRs, CI, review). Don't build what no hypothesis asked for.

## House rules (from the starter)
- **Small and textbook.** The mainstream approach, kept small. Fewer switches is better; every manual trigger is listed in `docs/switches.md`.
- **One issue = one PR.** A human merges. AI never merges or deploys.
- **Measure, then decide.** Every change to a skill or prompt re-runs `evals/`. A drop in score is a failing test. Each round ends with one line in `docs/decisions.md`.
- **The domain expert owns the ruler.** Golden set cases are `synthetic` until an expert accepts them, then `expert-signed`. Never present a synthetic result as validated.
- **Workflows vs skills.** `.github/workflows/` = deterministic orchestration. `.claude/skills/` = LLM judgment, each with a clear input → output. No prompt text in workflows or scripts.
- **Ask before you assume** the next step should always happen: if skipping it could cause harm, it belongs in a workflow, not a skill.
- **Step back at every milestone** and propose one structural improvement.
- **Agents decide, tools compute.** Any number a user sees comes from a script or an EDA tool, never from the model's arithmetic.
- Synthetic data only, unless the owner says otherwise.

## Rules for this project
- The product is the hardware block in `rtl/`. `plugin/` is the starter's placeholder and stays unused until a hypothesis needs it.
- Everything in this repository is written in English. The owner usually talks in Chinese; reply in the owner's language.
- The owner is new to chip design: explain terms in plain words.
- Public portfolio repo: keep the fiction notice, claim nothing that has not been run.
- `python -m pytest -q`, `make test` and `make synth` must pass.
- A change to `rtl/` must not also change `model/`, `vectors/` or `tb/`.

## Next steps
1. Owner reviews the PRD, the spec and the clock target, and runs the layout once (Codespace or Docker).
2. Look at the GDSII in a layout viewer and keep a screenshot.
3. Record the H1 decision in `docs/decisions.md`.
4. Propose the first variant with one stated hypothesis (H2).

Keep it free: no paid cloud resources. A Codespace or local Docker is enough.
