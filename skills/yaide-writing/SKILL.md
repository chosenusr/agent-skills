---
name: yaide-writing
description: Apply the anti-slop writing rules when writing or reviewing text for humans (docs, specs, ADRs, merge request descriptions, reports), in English or German. Use before committing docs or posting merge request text.
---

The rules live in this skill folder. Read the file that matches the language of the text and apply it:

- English: `references/rules.en.md`
- German: `references/rules.de.md`

Project settings in `AGENTS.md` win over the defaults in the rules. Typical settings are the glossary path and the language per document type.

## Writing new text

1. Read the rules file before drafting.
2. Draft directly in the target language against rules 1 to 8:
   - Concrete facts only. No generic filler, no obsolete history, and links to live sources instead of copied status lists.
   - Direct, factual technical prose without telegram style, storytelling, rhetorical questions, or meta-intros.
   - `you` (German `du`) when the reader acts, and the system as subject for factual behavior.
   - Short complete sentences of at most 20 words, one point each, with varied openings across bullets.
   - Every non-trivial term in the project glossary, linked at its first mention per page.
   - Reality first. Unbuilt designs carry `[Draft]` or `[Open]`.
   - Tables only for reference lists such as commands, fields, statuses, and glossaries.
   - Real sources by name, and gaps as open questions.
3. Run the steps under **Reviewing existing text** on the result before finishing.

## Reviewing existing text

1. Read the rules file.
2. Run the deterministic lint first: `scripts/lint.sh <targets>` from this skill folder. It runs Vale with the style of this skill and with the `.vale.ini` of the project when one exists. Without Vale, check the text by hand against the `tokens` lists in `vale/styles/Slop/`.
3. Review what Vale cannot catch across rules 1 to 9:
   - Generic sentences, obsolete history, and duplicated status lists.
   - The same sentence template across consecutive bullets.
   - Telegram fragments, storytelling, rhetorical questions, and conversational openers.
   - Impersonal `the human` where `you` or the system belongs.
   - Missing glossary entries, missing first-mention links, and missing external reference URLs.
   - Planned work described as today's behavior.
   - Meta-talk about the page itself.
   - Synonym cycling, forced groups of three, negative parallels, false ranges, redundant bold-label lists, vague claims, and missing questions.
4. Report before editing (rule 9). List each finding with file, line, and rule or source. Judge word hits in context.
5. Apply accepted fixes as visible edits. Never drop facts or add claims. A fix that could change meaning becomes a question.

## Vale setup for a project

`scripts/setup-vale.sh` links the `Slop` style into the default styles folder of Vale. After that, a plain `vale <file>` finds the style in every project whose `.vale.ini` contains `BasedOnStyles = Slop`. The project needs no copy of the style.
