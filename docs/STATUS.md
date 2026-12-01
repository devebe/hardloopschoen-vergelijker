# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 1 december 2026 (einde datamodel-sessie)_

## Fase
De datamodel-sessie is afgerond: alle agendapunten A1–A10 zijn besproken (besluitenlog `docs/sessions/2026-12-01-besluiten.md`). Volgende stap: backend werkt de besluiten uit in `docs/data-model.md` en de datamodel-ADR. Nog geen productcode.

## Afgerond
- **Repo openbaar** (ADR-0002) met ruleset `main-protection` op `main`: PR verplicht, geen force push/delete, **alleen squash-merge**. Verplichte CI-checks volgen zodra er CI is.
- **Repo-inrichting** (PR #3, gemerged): Spec Kit 1.4.5, constitution v1.0.1, issue- en PR-templates, `docs/ops.md`.
- **Project-bord**: [Hardloopschoen vergelijker – MVP](https://github.com/users/devebe/projects/2), openbaar, met Backlog / Ready / In progress / In review / Done.
- **Labels** (rol, type, status).
- **Datamodel-sessie** (30 november voorstart via Remote Control, 1 december sessie). Besluiten V1–V12 en A1–A10 in de besluitenlog. Kern:
  - Startmerken Puma, Nike, Saucony (On reserve). **Alleen wegschoenen** in de MVP. Landen **NL, BE, DE** (later FR, ES).
  - Elke versie is een eigen schoen; heren/dames op één pagina met toggle; geen colorways in de MVP; GTX doet mee in de likeness; tabel "wat is nieuw" met de voorganger (alleen specs).
  - 7 subjectieve kenmerken (1–10, als bereik), objectieve kenmerken incl. foam-naam en foam-type apart; samenvattingscijfers: demping, responsiviteit (energieteruggave), drop, gewicht.
  - Reviewer-scores **alleen uit geschreven reviews** (ADR-0004). Drempel 1.000 met kwaliteitslat; startlijst van 6 reviewers goedgekeurd. Geen labdata in de MVP.
  - Likeness-gewichten v0, gekalibreerd op vergelijkingen die reviewers zelf maken.
  - Eigen samenvatting van 4 regels per schoen; citaten zichtbaar met vertaling.
  - Eigen schoen: kiezen uit de database (optioneel MVP-onderdeel).
- **Toestemmingsverzoeken** verstuurd door de PO aan Doctors of Running, Road Trail Run en The Run Testers (1 december).

## In review
- **PR #17, sessie**, branch `docs/sessie-a2`: besluitenlog A2–A10 en V9–V12, ADR-0004, briefwijzigingen, deze status. Klaar om te mergen.
- **PR #15, bronnenonderzoek reviewers** (ronde 1 en 2): klaar om te mergen. Sluit #14.
- **PR #13, pilot Vomero 18**: voorgestelde scores (2 reviewers) en de inventaris van datapunten. Wacht op goedkeuring van de scores door de PO.
- **PR #9, conceptdatamodel**: wordt vervangen door `docs/data-model.md` + datamodel-ADR en daarna gesloten, niet gemerged.

## Lopend
- **Aanbiedersonderzoek** (backend, issue #16): 5–8 kandidaten per land (NL, BE, DE); de PO kiest er 3–4 per land.

## Volgende stappen
1. **Datamodel uitwerken** (backend): `docs/data-model.md` + datamodel-ADR (voorgesteld → PO) + rubric v1, op basis van de besluitenlog.
2. **Spec Kit-spec voor de startdata-feature** (`specs/`), opgeknipt in issues.
3. **Stack- en hosting-ADR** (DevOps), met een spike voor de scraper vanaf GitHub Actions.
4. **Dagelijkse LLM-interpretatie-job uitwerken** (backend + DevOps + QA), nu alleen voor geschreven bronnen (ADR-0004). Eisen in `docs/interpretation-job.md`; ADR met budget.

## Genomen beslissingen
| ADR | Onderwerp | Status |
|---|---|---|
| [0001](decisions/0001-reviewer-scores-mvp.md) | Reviewer-scores in de MVP: halfautomatisch via Claude Code | geaccepteerd |
| [0002](decisions/0002-repo-inrichting-en-zichtbaarheid.md) | Repo-inrichting en zichtbaarheid (openbaar maken voor gratis branch protection) | geaccepteerd |
| [0003](decisions/0003-youtube-transcripts-voor-extractie.md) | YouTube-transcripts voor extractie van reviewer-scores | vervangen door ADR-0004 |
| [0004](decisions/0004-alleen-geschreven-reviews.md) | Reviewer-scores alleen uit geschreven reviews | geaccepteerd |

Detailbesluiten PM: alleen squash-merge; precies één `role:`-label per issue (de eigenaar).

## MVP-onderdelen
| Onderdeel | Status |
|---|---|
| Zoeken | open |
| Detailpagina | open (inhoud vastgelegd in de sessie) |
| Vergelijking met 3 meest gelijkende schoenen | open (likeness v0 vastgelegd) |
| EN/NL | open |
| Winkels per locatie | open (aanbieders in onderzoek) |
| Startdata (Puma, Nike, Saucony; alleen wegschoenen) | open (datamodel volgt) |
| Optioneel: eigen schoen | open (optie b gekozen) |

## Wacht op de product owner
- **PR #17 (sessie) en PR #15 mergen.**
- **Pilotscores Vomero 18 goedkeuren** (PR #13).
- **Aanbieders kiezen** zodra het onderzoek klaar is (issue #16).
- **Antwoorden op de toestemmingsverzoeken** doorgeven.
- **Issue #6**: e-mailadres afschermen voor nieuwe commits.
- **Webworkflows van het Project-bord aanzetten** (issue #10).

## Risico's en open vragen
- **Weinig reviewer-data**: alleen geschreven reviews (ADR-0004) en meerdere sites sluiten AI uit. De startlijst telt 6 reviewers; per schoen zijn het er mogelijk maar 1–3. Maatregelen: drempel 1.000 met kwaliteitslat, magazines toegestaan, "gebaseerd op 1 bron" tonen, toestemming gevraagd aan drie sites.
- **Merken die bots blokkeren** (Adidas, New Balance, Asics, HOKA; On onzeker): voor de 2e golf handmatige invoer met bron-URL en beschikbaarheid via aanbieders. Niet omzeilen.
- **Scraper vanaf GitHub Actions** (datacenter-IP) wordt mogelijk vaker geblokkeerd. Spike vóór de stack-ADR.
- **Nike publiceert geen stack height**: handmatige invoer vanaf de fabrikantpagina (A3.4); geen labdata in de MVP.
- **Licentie**: de repo is openbaar zonder licentie; keuze volgt later (geen MVP-blokker).
- **E-mailadres in commits**: oudere commits tonen het persoonlijke adres van de product owner (issue #6).
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Budgetbesluit in de ADR van de interpretatie-job.
- **Gratis database**: pauzeert mogelijk bij inactiviteit. DevOps verifieert dit in de stack-ADR.
- **Werkwijze**: in de Remote Control-sessie van 30 november is één besluit (alleen geschreven reviews) niet vastgelegd. Maatregel: elk besluit krijgt direct een nummer in de besluitenlog en wordt gepusht vóór de volgende vraag.
