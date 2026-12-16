# Schreibregeln gegen Slop

Die Regeln gelten für alle Texte, die Menschen lesen: Doku, Specs, Berichte, offene Fragen, MR-Beschreibungen und Zusammenfassungen. Die englische Fassung steht in [rules.en.md](rules.en.md).

Ein Projekt kann eigene Vorgaben in `AGENTS.md` ergänzen, etwa den Pfad zum Glossar oder die Sprache je Dokumenttyp. Vorgaben des Projekts gehen den Standards hier vor.

Die Fassung nutzt die Schweizer Schreibweise mit `ss`. Die Wortliste erfasst `ss` und `ß`.

## Regeln

1. **Konkret, ohne Füllstoff, ohne Doppelungen.** Streiche jeden Satz, der unverändert in einem anderen Projekt stehen könnte (unslop, Regel 27). Lass überholte Geschichte weg, ausser sie erklärt eine heutige Einschränkung. Verlinke lebende Quellen wie eine Roadmap, statt ihren Stand zu kopieren.
2. **Direkt und sachlich, weder steif noch geschwätzig.** Schreib knappe technische Prosa. Lies wichtige Sätze laut. Streiche steife Wendungen, die niemand sagt. Streiche auch Erzählton, rhetorische Fragen und Gesprächseinstiege.
3. **`du` für Handlungen, das System für Fakten.** Sprich die Leserin oder den Leser mit `du` an, wenn sie handeln (`Du startest den Server`). Nenne das System beim Namen, wenn du Verhalten beschreibst (`Die Engine führt die Tests aus`). Vermeide das unpersönliche `der Mensch`, ausser an der Grenze zwischen Mensch und Maschine.
4. **Kurze, abwechslungsreiche Sätze.** Jeder Satz braucht ein Subjekt, ein Verb und genau eine Aussage. Richtwert: höchstens 20 Wörter. Wechsle die Satzanfänge, statt dieselbe Schablone über mehrere Listenpunkte zu legen. Vermeide Telegrammstil ohne Verb. Halte denselben Fachbegriff durch, statt Synonyme durchzuwechseln (unslop).
5. **Begriffe im Glossar erklären und verlinken.** Setze weder Chatverlauf noch Vorwissen voraus (Reader Testing). Trage jeden nicht trivialen oder projekteigenen Begriff ins Glossar des Projekts ein. Verlinke die erste Nennung pro Seite mit dem Glossar. Externe Fachbegriffe erhalten im Glossar eine externe Referenz-URL. Ein Projekt ohne Glossar erklärt jeden Begriff bei der ersten Nennung.
6. **Erst der heutige Stand, Geplantes klar getrennt.** Beginne mit dem, was heute gebaut ist und läuft. Kennzeichne Geplantes mit `[Draft]` oder im Futur. Beschreibe nie einen ungebauten Entwurf als heutiges Verhalten.
7. **Keine Prosa-Tabellen und keine Füllformen.** Tabellen dienen nur Nachschlagelisten wie Befehlen, Feldern, Status oder Glossaren. Vergleiche und Erklärungen gehören in kurze Sätze oder einfache Listen. Streiche Einleitungen über die Seite selbst. Streiche oberflächliche Nachsätze am Satzende (`…, was die Leistung verbessert`, `…, wodurch …`, englisch `highlighting …`), Dreiergruppen aus Gewohnheit und Schlussfloskeln (unslop). Streiche ebenso negative Parallelen („X, nicht Y“ als Stilmittel), falsche Spannen („von X bis Y“ ohne echte Skala) und redundante Fettdruck-Labels in Listen (`- **Leistung:** Die Leistung …`). Streiche Emojis als Schmuck.
8. **Quellen nennen, bei Unklarheit fragen.** Keine vagen Quellen (`Experten`, `Branchenberichte`). Nenne die echte Quelle oder streiche die Aussage. Rate nicht über Lücken hinweg; halte eine offene Frage fest.
9. **Melden, dann umschreiben.** Lint und Prüfer melden Befunde mit Datei, Zeile und Regel. Ein einzelner Worttreffer ist ein Hinweis; erst die Häufung ist ein starkes Zeichen (Wikipedia). Korrekturen sind als Diff sichtbar. Sie streichen keine Fakten und fügen keine Behauptungen hinzu (unslop).

## Beispiele

<!-- vale off -->
| Regel | Schlecht | Besser |
|---|---|---|
| 1 | Die Architektur bietet eine nahtlose, zukunftssichere Integration. | `yai` liest `.vale/styles/Slop/` direkt von Platte. |
| 2 | Heute musst du dem Agenten glauben, wenn er behauptet, die Tests seien grün. | Heute laufen Tests nur in der Agenten-Session, ohne unabhängige Prüfung. |
| 2 | Du willst die App lokal starten? Folge der Installationsanleitung. | Lokale Einrichtung und Start: Installation. |
| 3 | Der Mensch legt in der App ein neues Feature an. | Du legst in der App ein neues Feature an. |
| 4 | Der Runner startet den Container; der Executor prüft das Ergebnis; die Engine beendet den Worker. | Der Runner startet den Container. Danach prüft er das Ergebnis und beendet den Container. |
| 6 | Die App führt Features von der Spec bis zum Merge. | Heute ist die App eine lokale Web-IDE für KI-Agenten. Künftig ergänzt ein Flow den Weg von der Spec bis zum Merge. |
| 7 | Diese Seite erklärt, wer was darf und wo die Grenzen liegen. | *(streichen und direkt mit den Regeln beginnen)* |
| 7 | Der Cache speichert Antworten, was die Leistung deutlich verbessert. | Der Cache speichert Antworten 60 Sekunden lang. Die Antwortzeit sinkt von 400 auf 20 Millisekunden. |
| 7 | - **Cache:** Der Cache speichert Antworten 60 Sekunden lang. | - Antworten bleiben 60 Sekunden im Cache. |
| 8 | Experten empfehlen kurze Slices. | D-20 begrenzt Slices auf höchstens fünf Kriterien. |
<!-- vale on -->

## Besonderheiten im Deutschen

- Der Gedankenstrich `–` ist im Deutschen korrekt. `Dashes.yml` meldet ihn deshalb nur als Hinweis.
- Das englische Schlusszeichen `”` ist im Deutschen falsch. `Characters.yml` meldet es als Hinweis. Deutsche Texte nutzen `„…“` oder `«…»`.
- Deutsch hängt Nachsätze mit `was` oder `wodurch` an, wo Englisch ein Partizip nutzt. `TrailingClausesDE.yml` meldet beide Formen. Ein Treffer in einer indirekten Frage (`Ich prüfe, was das ermöglicht`) ist ein Fehltreffer.
- `massgeblich` steht bewusst nicht in der Wortliste. In Regeln ist das Wort korrekt: „massgeblich ist …“.
- Für Deutsch gibt es keine gepflegte Quelle wie die Wikipedia-Liste. `WordsDE.yml` und `PhrasesDE.yml` sind eigene Listen und werden an echten Texten nachgeschärft.

Lint-Dateien und Quellen: [sources.md](sources.md).
