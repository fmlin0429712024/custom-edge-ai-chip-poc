# Decision log

One line per round. Newest first. A round ends when a hypothesis or an eval run has a number.

| Date | Hypothesis / eval | Measured | Decision | Why |
|---|---|---|---|---|
| 2027-01-01 | H1, the method, [#5](https://github.com/fmlin0429712024/custom-edge-ai-chip-poc/issues/5): the baseline scorer from need to GDSII | 5 of 5 evidence items (pass line: 5 of 5). 5 successful layout runs in CI, and one by the owner in a Codespace. 20 of 20 vectors, `synthetic` | continue | The owner, new to chip design, ran the layout and saw the result. Limits: the block is very small, and full foundry sign-off checks were not run. Next: a first AI-proposed variant (H2) |

Decisions: **continue** · **pivot** (change the idea, new hypothesis) · **kill** (stop; note what we learned) · **retire**.

The number decides the line, but a person writes the decision. Judge a version on at least 3 runs before deciding. Note the golden set's status (`synthetic` or `expert-signed`) in the Measured column.

## Retired

Nothing retired yet.
