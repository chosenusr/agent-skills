# Lint files and sources

## Lint

[Vale](https://vale.sh/) checks the rules with the style in `vale/styles/Slop/`. The `extends: existence` files are the single word and phrase list. Vale checks structural rules (`extends: occurrence`) directly.

| File | Checks | Level |
|---|---|---|
| `WordsEN.yml` | Empty English buzzwords (including inflections) | warning |
| `PhrasesEN.yml` | English filler phrases, meta-talk, vague sources, chat leftovers | warning |
| `ParticiplesEN.yml` | English trailing participle clauses after a comma | warning |
| `WordsDE.yml` | Empty German buzzwords (including inflections, `ss` and `ß`) | warning |
| `PhrasesDE.yml` | German filler phrases, meta-talk, calques, vague sources, chat leftovers (`ss` and `ß`) | warning |
| `TrailingClausesDE.yml` | German trailing clauses after a comma (`, was … verbessert`, `, wodurch`) | warning |
| `Characters.yml` | Pictograph emojis and the English closing quote `”` | suggestion |
| `Dashes.yml` | En-dash or em-dash punctuation | suggestion |
| `SentenceLength.yml` | Sentences longer than 20 words (`occurrence`) | suggestion |

The English and German lists apply to every file, so a text in either language is checked. Status marks in tables, such as the check mark, stay allowed.

Common technical words with high false-positive rates stay off the list: `key`, `enhance`, `align with`, `challenge`, `clearer`, `practical`, `matters`, `landscape`, and German `massgeblich`.

## Sources

Review periodically and update the dates below after each pass.

| Source | Adopted | License | Checked |
|---|---|---|---|
| [Wikipedia: Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing) (WikiProject AI Cleanup) | Word lists, filler phrases, vague sources, rule 9 | CC BY-SA 4.0 (Wikipedia default; individual words only) | 2026-11-28 |
| [unslop](https://flaviocopes.com/unslop/), skill in [cursor/plugins](https://github.com/cursor/plugins) `pstack/skills/unslop` | Rules 1, 4, 7, 9 | MIT per article | 2026-12-11 |
| [doc-coauthoring](https://github.com/anthropics/skills/blob/main/skills/doc-coauthoring/SKILL.md) (Anthropic) | Reader Testing idea for rule 5 (no text copied) | License not listed | 2026-11-28 |
| [humanizer](https://github.com/c-b-g-m/blader-humanizer) (fork of blader/humanizer) | None (builds on Wikipedia) | Not checked | 2026-11-28 |
| [Vale](https://vale.sh/) | Lint tool | MIT | 2026-12-11 (3.31.0) |
| Review feedback on a documentation set | Rule 1 to 7 refinements (20-word cap, glossary links, no storytelling or meta-talk) | Own work | 2026-12-14 |
