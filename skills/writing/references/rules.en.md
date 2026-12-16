# Anti-slop writing rules

These rules apply to every text a person reads: docs, specs, reports, open questions, merge request descriptions, and summaries. The German version is [rules.de.md](rules.de.md).

A project can add its own settings in `AGENTS.md`, such as the glossary path or the language per document type. Project settings win over the defaults named here.

## Rules

1. **Concrete, zero fluff, zero duplication.** Delete any sentence that could sit unchanged in another project (unslop, rule 27). Drop obsolete history unless it explains a current constraint. Link to live sources like a roadmap instead of copying their status.
2. **Direct and factual, neither robotic nor chatty.** Write crisp technical prose. Read key sentences aloud. Cut stiff phrasing nobody says, and cut storytelling, rhetorical questions, and conversational openers.
3. **Use `you` for reader actions and the system for facts.** Address the reader as `you` when they act (`You start the server`). Name the system directly when describing behavior (`The engine runs the tests`). Avoid impersonal `the human` except at explicit human-vs-machine boundaries.
4. **Short, varied sentences.** Every sentence needs a subject, a verb, and one clear point. Target at most 20 words. Vary sentence openings instead of stamping the same template across consecutive bullets. Avoid verbless telegram fragments, and keep terms consistent instead of cycling synonyms (unslop).
5. **Define terms in the glossary and link them.** Assume no chat history or prior context (Reader Testing). Add every non-trivial or project-specific term to the project glossary. Link its first mention on each page to the glossary. Include an external reference URL in the glossary for external technical terms. A project without a glossary explains each term at its first mention.
6. **Present reality first, planned work clearly separated.** Start with what is built and running today. Separate planned features clearly with `[Draft]` or future tense. Never describe an unbuilt design as today's behavior.
7. **No prose tables and no filler structures.** Use tables only for reference lists like commands, fields, statuses, or glossaries. Put comparisons and explanations in short sentences or simple lists. Cut meta-intros about the page itself. Cut trailing participle clauses (`highlighting …`, `ensuring …`), forced groups of three, and closing sign-offs (unslop). Also cut negative parallels (`X, not Y`), false ranges (`from X to Y`), and redundant bold list labels (`- **Cache:** The cache …`). Cut decorative emojis.
8. **Name sources and ask when unsure.** Never cite vague authorities (`experts`, `industry reports`). Name the real source or cut the claim. Never guess across gaps; record an open question instead.
9. **Report before rewriting.** Lints and reviewers report issues with file, line, and rule. Single word hits are hints; clusters signal slop (Wikipedia). Apply fixes as visible diffs without dropping facts or inventing claims (unslop).

## Examples

<!-- vale off -->
| Rule | Bad | Better |
|---|---|---|
| 1 | The architecture provides seamless, future-proof integration. | `yai` reads `.vale/styles/Slop/` directly from disk. |
| 2 | Today you have to trust the agent when it claims the tests are green. | Today tests run only inside the agent session with no independent check. |
| 2 | Want to run the app locally? Follow the installation guide. | Local setup and launch: Installation. |
| 3 | The human creates a new feature in the app. | You create a new feature in the app. |
| 4 | The runner starts the container; the executor checks the result; the engine stops the worker. | The runner starts the container. It then checks the result and stops the container. |
| 6 | The app guides features from spec to merge. | Today the app is a local web IDE for AI agents. In the future a flow adds the path from spec to merge. |
| 7 | This page explains who can do what and where the boundaries sit. | *(delete and start directly with the rules)* |
| 7 | The parser validates the schema, ensuring robust data quality. | The parser rejects files that miss required fields. |
| 7 | - **Cache:** The cache stores responses for 60 seconds. | - Responses stay in the cache for 60 seconds. |
| 8 | Experts recommend small slices. | D-20 caps slices at five criteria. |
<!-- vale on -->

Lint files and sources: [sources.md](sources.md).
