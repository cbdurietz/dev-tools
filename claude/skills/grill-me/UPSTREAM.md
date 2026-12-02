# Upstream source

Copied **unchanged** from Matt Pocock's skills repository under the MIT License
(see `LICENSE` in this folder, copied unchanged).

| | |
|---|---|
| Repository | https://github.com/mattpocock/skills |
| Pinned commit | `fe3b143d813e0d9f0b22531e4e4c5f239745d643` (`main`, fetched 2026-12-02) |
| Upstream version | `mattpocock-skills` plugin 1.3.2 |
| License | MIT, Copyright (c) 2026 Matt Pocock |

## File mapping

| Upstream path | Local path | Changes |
|---|---|---|
| `skills/productivity/grill-me/SKILL.md` | `SKILL.md` | none |
| `skills/productivity/grill-me/agents/openai.yaml` | `agents/openai.yaml` | none |
| `LICENSE` | `LICENSE` | none |

`agents/openai.yaml` is metadata for OpenAI Codex; Claude ignores it. It's kept so the
copy stays identical to upstream.

This skill only calls the `grilling` skill, so install it together with
`claude/skills/grilling` (the `grill` bundle in the marketplace does that).

## Local changes

None. Record every local change here and in the table above, so a later upstream
comparison can tell our edits from theirs.

## Checking for upstream updates

https://github.com/mattpocock/skills/compare/fe3b143d813e0d9f0b22531e4e4c5f239745d643...main

Look only at `skills/productivity/grill-me/`.
