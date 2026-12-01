# Constitution — Hardloopschoen vergelijker

Deze constitution geeft Spec Kit (`/speckit-specify`, `/speckit-plan`, `/speckit-tasks`, `/speckit-implement`) de vaste kaders voor elke feature. Hij is bewust kort en **verwijst** naar de bronnen in plaats van ze te kopiëren.

## Bronnen van waarheid
1. **`docs/PRODUCT_BRIEF.md`**: visie, scope, databeleid. Bron van waarheid voor productbeslissingen.
2. **`docs/decisions/`** (ADR's): geaccepteerde beslissingen die rollen overstijgen (stack, hosting, prestatie-eisen, datamodel, enz.).
3. **`docs/TEAM.md`**: rollen, eigenaarschap en werkstroom.

Deze constitution, en elke spec, elk plan en elke takenlijst die ermee gemaakt wordt, mag de brief en de geaccepteerde ADR's **nooit tegenspreken**. Bij een conflict winnen de brief en de ADR's. Een spec die van de brief wil afwijken, gaat eerst naar de PM, die het voorlegt aan de product owner. Een nieuwe ADR die een eerdere vervangt, gaat voor.

## Principes

### I. MVP-scope uit de brief
Bouw alleen wat in de MVP-scope van `docs/PRODUCT_BRIEF.md` staat: zoeken, detailpagina per schoen, vergelijking met de 3 meest gelijkende schoenen, EN/NL, winkels per locatie en de genoemde merken. Alles uit "Na de MVP" is buiten scope, tenzij de product owner anders besluit.

### II. €0-budget, alleen gratis tiers
De MVP kost niets. Hosting, database, CI en andere diensten draaien op gratis tiers. Een plan dat geld kost of een betaalde dienst vereist, wordt niet uitgevoerd zonder ADR en akkoord van de product owner. Beperkingen van gratis tiers staan in `docs/ops.md`.

### III. EU-regio
De database en de serverfuncties draaien in de EU (AVG, lage latency; zie `docs/TEAM.md`). Hoe statische bestanden worden uitgeleverd, staat in ADR-0006. De dagelijkse scraper mag op GitHub-runners buiten de EU draaien, omdat hij alleen openbare productdata verwerkt (geen persoonsgegevens) en naar de database in de EU schrijft (ADR-0006).

### IV. Mobile-first, licht, vooraf of server-side gerenderd
Elke pagina wordt eerst voor mobiel ontworpen, wordt vooraf of server-side gerenderd en blijft licht. De UI volgt het design system van de UX designer (`docs/design/`). De concrete prestatie-eisen staan in ADR-0006 en worden per PR bewaakt met Lighthouse CI.

### V. Tweetalig: EN en NL
Alle gebruikersteksten bestaan in het Engels en het Nederlands, onder de paden `/en/` en `/nl/`. Geen hardcoded teksten in één taal.

### VI. Data: de fabrikant is leidend voor objectieve specs
Objectieve specs (stack height, drop, enz.) komen van de fabrikant. Subjectieve kenmerken, reviewers, gewicht, archief en beschikbaarheid volgen het databeleid in de brief en het datamodel (`docs/data-model.md`, zodra vastgesteld).

### VII. Scraper zonder LLM-tokens
De dagelijkse scraper gebruikt geen LLM. Interpretatie met een LLM gebeurt in de MVP halfautomatisch (ADR-0001) en daarna alleen in een aparte job met harde begrenzing van het tokenverbruik (`docs/interpretation-job.md`).

### VIII. Werkwijze: branch, PR, QA, de product owner merget
- Elke taak is een GitHub Issue met een eigen branch en een PR naar `main`.
- CI moet groen zijn. QA keurt elke PR goed of af.
- Bij UI-wijzigingen staat de preview-URL in de PR en bekijkt de product owner de preview.
- **De product owner merget.** Agents mergen nooit.
- Secrets staan nooit in de repo, alleen in GitHub- en hosting-secrets (`docs/ops.md`).

## Governance
- Deze constitution wordt beheerd door de PM en gewijzigd via een PR die de product owner merget.
- Elke spec en elk plan bevat een korte constitution-check: welke principes raakt dit, en is er een conflict met de brief of een ADR? Bij een conflict stopt het werk tot de PM het heeft opgelost.
- Wijzigt de brief of wordt een ADR geaccepteerd die deze principes raakt, dan werkt de PM deze constitution bij.

**Versie**: 1.1.0 | **Vastgesteld**: 2026-11-30 | **Laatst gewijzigd**: 2026-12-01
