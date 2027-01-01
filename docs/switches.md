# Switches

Every manual trigger in this repo, and what it costs. Nothing that costs money runs by itself.

| Switch | Where | Runs | Cost |
|---|---|---|---|
| `claude-review` label | on a PR | AI review (`pr-review` skill, Haiku) | ~1–2¢ per run |
| `make test`, `make synth` | locally | simulation and synthesis | free |
| `make area` | locally | SKY130 cell area (downloads the cell library once) | free |
| — | every PR | CI tests, simulation, synthesis, cell area | free (GitHub Actions minutes) |
