---
name: yaide-agent-skills-doctor
description: Check and repair the install of the shared agent skills on this machine (skill folders, harness links, Vale style). Use when a shared skill is missing in a harness, when Vale cannot find the Slop style, or after setting up a new machine.
---

Run `scripts/doctor.sh` from this skill folder and report its output.

- `scripts/doctor.sh` checks the install and changes nothing. Exit code 0 means every check passed.
- Each output line starts with `ok`, `FAIL`, `skip`, or `new`. `new` reports a newer version of the shared set.
- `scripts/doctor.sh --fix` repairs what failed: it reinstalls the shared set, links the Vale style, and removes links that break Antigravity.
- `scripts/doctor.sh --update` first moves the shared set to the newest state of the repo, then checks.

Ask before running `--fix` or `--update`, because both change files in the home folder.
