# Switches

Every manual trigger in this repo, and what it costs. Nothing that costs money runs by itself.

| Switch | Where | Runs | Cost |
|---|---|---|---|
| `claude-review` label | on a PR | AI review (`pr-review` skill, Haiku) | ~1–2¢ per run |
| `make test`, `make synth` | locally | simulation and synthesis | free |
| `make area` | locally | SKY130 cell area (downloads the cell library once) | free |
| `./scripts/layout.sh` | Codespace or Docker | RTL to GDSII | free locally; a Codespace uses the free allowance |
| `./scripts/picture.py` | Codespace or Docker, after the layout | draws the layout as a PNG | free |
| Layout workflow | GitHub Actions, or automatically when `rtl/` or `pnr/` change | RTL to GDSII | free on a public repo |
| — | every PR | CI tests, simulation, synthesis, cell area | free (GitHub Actions minutes) |
