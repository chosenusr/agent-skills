# agent-skills

Shared [Agent Skills](https://agentskills.io) for Claude Code, Codex, GitHub Copilot CLI, Kiro CLI, and Antigravity.

## Skills

| Skill | Purpose |
|---|---|
| [`yaide-writing`](skills/yaide-writing/SKILL.md) | Anti-slop writing rules in English and German, with a Vale style and lint scripts |
| [`yaide-agent-skills-doctor`](skills/yaide-agent-skills-doctor/SKILL.md) | Checks and repairs the install of this set on a machine |

## Install

The [`skills` CLI](https://skills.sh/docs) installs the set once per machine. It needs Node.js 22.20 or later. The commands name a fixed CLI version, so that a new release never runs unseen. `doctor.sh` uses the same version.

```sh
npx skills@1.11.0 add chosenusr/agent-skills -g -a claude-code -a codex -a github-copilot -a kiro-cli -y
```

The copy sits in `~/.agents/skills/`. Codex, Copilot CLI, and Antigravity read that folder directly. Claude Code and Kiro CLI get a link in their own skill folder.

Leave `antigravity-cli` out of the agent list. Antigravity 1.5.30 fails on a linked skill folder and reads `~/.agents/skills/` without one.

Copilot CLI runs a skill script only with access to the skill folder:

```sh
copilot --add-dir ~/.agents/skills
```

## Check and repair

```sh
~/.agents/skills/yaide-agent-skills-doctor/scripts/doctor.sh --fix
```

The script checks Node.js, the skill folders, the links for Claude Code and Kiro CLI, and the Vale style. `--fix` repairs what failed, and `--update` pulls the newest state first.

## Update

```sh
npx skills@1.11.0 update -g
```

## Vale style of the `yaide-writing` skill

```sh
~/.agents/skills/yaide-writing/scripts/setup-vale.sh
```

The script links the `Slop` style into the default styles folder of Vale. A project then needs only this `.vale.ini`:

```ini
MinAlertLevel = suggestion

[*.md]
BasedOnStyles = Slop
```

## Layout

Each skill is one folder under `skills/` with a `SKILL.md` file. Scripts, references, and other assets sit next to it.
