# agent-skills

Shared [Agent Skills](https://agentskills.io) for Claude Code, Codex, GitHub Copilot CLI, Kiro CLI, and Antigravity.

## Skills

| Skill | Purpose |
|---|---|
| [`writing`](skills/writing/SKILL.md) | Anti-slop writing rules in English and German, with a Vale style and lint scripts |

## Install

The [`skills` CLI](https://skills.sh/docs) installs the set once per machine. It needs Node.js 22.20 or later.

```sh
npx skills add chosenusr/agent-skills -g -a claude-code -a codex -a github-copilot -a kiro-cli -y
```

The copy sits in `~/.agents/skills/`. Codex, Copilot CLI, and Antigravity read that folder directly. Claude Code and Kiro CLI get a link in their own skill folder.

Leave `antigravity-cli` out of the agent list. Antigravity 1.5.30 fails on a linked skill folder and reads `~/.agents/skills/` without one.

Copilot CLI runs a skill script only with access to the skill folder:

```sh
copilot --add-dir ~/.agents/skills
```

## Update

```sh
npx skills update -g
```

## Vale style of the `writing` skill

```sh
~/.agents/skills/writing/scripts/setup-vale.sh
```

The script links the `Slop` style into the default styles folder of Vale. A project then needs only this `.vale.ini`:

```ini
MinAlertLevel = suggestion

[*.md]
BasedOnStyles = Slop
```

## Layout

Each skill is one folder under `skills/` with a `SKILL.md` file. Scripts, references, and other assets sit next to it.
