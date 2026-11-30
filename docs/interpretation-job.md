# Interpretatie-job (LLM): eisen

_Status: eisen vastgelegd, ontwerp nog uit te werken. Eigenaren: backend (job), DevOps (draaien, begrenzing, monitoring), QA (toetsen van de begrenzing). Volgt na de datamodel-sessie._

## Doel
Een dagelijkse job die nieuwe content (YouTube-video's, reviewwebsites, labdata zonder vaste structuur) met een LLM omzet naar scores volgens het datamodel. Hij gebruikt dezelfde rubric en hetzelfde uitvoerschema als de halfautomatische MVP-aanpak (ADR-0001).

De job staat **los van de scraper**. De scraper blijft zonder tokens en levert alleen de lijst met nieuwe content aan.

## Harde eis: geen lek in tokenverbruik
De job mag nooit meer verbruiken dan vooraf is vastgelegd, ook niet bij bugs, onverwachte input of fouten bij de aanbieder. Alle onderstaande maatregelen zijn verplicht. Het ontwerp moet per maatregel laten zien hoe hij is ingevuld.

### 1. Plafonds (in config, niet in code verspreid)
- Maximaal aantal items per run.
- Maximaal aantal input-tokens per item. Langere content wordt deterministisch ingekort of in stukken gedeeld, met een maximum aantal stukken.
- Maximaal aantal output-tokens per call (`max_tokens`).
- Maximum aan tokens en euro's **per run** en **per maand**. Een run telt vooraf (via token counting) en tijdens het draaien mee, en **stopt** zodra een plafond bereikt zou worden.
- Een uitgavenlimiet bij de LLM-aanbieder zelf, als laatste vangnet onafhankelijk van onze code.

### 2. Alleen nieuw werk
- Elk item krijgt een content-hash. Een hash die al verwerkt is, wordt nooit opnieuw verwerkt (idempotent).
- Resultaten worden opgeslagen en hergebruikt. Er is geen herverwerking "voor de zekerheid".
- Een deterministisch voorfilter (zonder LLM) bepaalt of de content relevant is. Gaat het over een schoen in onze database? Zijn de taal en lengte bruikbaar? Wat niet relevant is, gaat niet naar de LLM.
- Een backfill (veel oude content in één keer) is een aparte, handmatig gestarte actie met een eigen plafond en akkoord van de product owner. De dagelijkse job doet dat nooit.

### 3. Geen lussen
- Eén call per item (of per stuk), met een vaste prompt en een gestructureerde uitvoer volgens een schema. Geen agent-loops, geen tool use, geen vervolgvragen.
- Hooguit 1 retry bij een tijdelijke fout, met backoff. Faalt het daarna nog, dan gaat het item naar een foutenlijst (dead-letter). Die wordt **niet** automatisch de volgende dag opnieuw geprobeerd.
- Uitvoer die niet aan het schema voldoet, wordt afgekeurd en niet opnieuw gevraagd.
- Er draait maar één run tegelijk (GitHub Actions `concurrency`). Een run heeft een maximale looptijd (`timeout-minutes`).

### 4. Vast en voorspelbaar
- Het model staat vast op een specifieke versie. Prompt en rubric zijn geversioneerd. Een wijziging daarin gaat via een PR.
- De vaste delen van de prompt (instructies, rubric) worden gecachet om kosten te besparen.
- Een klein model, tenzij een ADR iets anders besluit.

### 5. Zichtbaarheid en noodrem
- Elke call logt input- en output-tokens en de geschatte kosten. Elke run eindigt met een samenvatting: aantal items, tokens, kosten, en het restant van het maandbudget.
- Bij overschrijding van een plafond of een afwijkend verbruik (bijv. > 2× het gemiddelde) **faalt** de run. De product owner krijgt dan de standaard e-mail van GitHub.
- Een kill switch (bijv. een repository-variabele) zet de job uit zonder codewijziging.
- Er is een dry-run-modus die alleen telt en schat, zonder calls te doen.

### 6. Veiligheid van de input
- Gescrapete content is data, nooit een instructie. De prompt maakt dat expliciet. Het model heeft geen tools, en de uitvoer wordt tegen het schema gevalideerd. Dit beperkt prompt injection.
- De API-key staat alleen in GitHub-secrets, met een eigen key en uitgavenlimiet voor deze job.

### 7. Testen
- Geen echte LLM-calls in CI. Tests gebruiken opgeslagen fixtures en een nep-client.
- QA toetst de begrenzing expliciet: plafond bereikt → de run stopt. Dubbele hash → geen call. Ongeldige uitvoer → geen retry. Kill switch aan → geen calls.

## Nog te beslissen (aparte ADR, door de product owner goed te keuren)
- Budget per maand en de bijbehorende plafonds. Dit botst met €0, dus er is een budgetbesluit nodig.
- Aanbieder en model.
- Welke bronnen mogen, juridisch en volgens hun voorwaarden (vooral YouTube-transcripts).
- Of en wanneer goedkeuring door een mens wordt vervangen door steekproeven.
