# Working notes for agents

Read `docs/brief.md` (what and why), then `docs/spec.md` (exact behaviour). `README.md` holds the current status; update it when a step changes.

- Everything in this repository is written in English. The owner usually talks in Chinese; reply in the owner's language.
- The owner is new to chip design: explain terms in plain words.
- Public portfolio repo: keep the fiction notice, claim nothing that has not been run.
- `make test` and `make synth` must pass.
- A change to `rtl/` must not also change `model/`, `vectors/` or `tb/`.

## Next steps
1. Owner signs off `docs/spec.md`.
2. Add a repeatable SKY130 + OpenROAD (or OpenLane) flow and record the baseline area and timing.
3. Propose the first variant with one stated hypothesis.
