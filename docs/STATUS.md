# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 1 december 2026_

## Fase
Repo ingericht; de datamodel-sessie loopt (voorstart en pilot gedaan, agendapunten A1–A10 open). Nog geen productcode.

## Afgerond
- **Repo openbaar** (ADR-0002) met ruleset `main-protection` op `main`: PR verplicht, geen force push/delete, **alleen squash-merge**. Verplichte CI-checks volgen zodra er CI is.
- **Project-bord**: [Hardloopschoen vergelijker – MVP](https://github.com/users/devebe/projects/2), openbaar, met Backlog / Ready / In progress / In review / Done.
- **Labels** (rol, type, status).

## In review
- **PR #3, repo-inrichting** (Spec Kit 1.4.5, constitution v1.0.1, templates, `docs/ops.md`): **QA goedgekeurd**, klaar om te mergen. Sluit #4 en #5.
- **PR #12, ADR-0003 + besluitenlog voorstart**: klaar om te mergen.
- **PR #13, pilot Vomero 18**: voorgestelde scores (2 reviewers) en een inventaris van datapunten. Input voor A3, A4 en A6. Niet mergen vóór de sessie; de PO keurt de scores goed.
- **PR #12, ADR-0003 (geaccepteerd) + besluitenlog**: klaar om te mergen.
- **PR #13, pilot Nike Vomero 18**: scores staan op "voorgesteld" en wachten op goedkeuring per score door de PO. Bevat ook de inventaris van datapunten (input A3).
- **PR #9, conceptdatamodel** (`docs/data-model-concept.md`): de input voor de sessie. Niet mergen vóór de sessie; wordt na de sessie verwerkt in `docs/data-model.md` + ADR.

## Lopend
- **Datamodel-sessie** (gestart 30 november via Remote Control, verder op 1 december). Besluiten V1–V8 staan in de besluitenlog (PR #12). Zie het [sessieplan](sessions/2026-12-datamodel-sessie.md). 21 open vragen (O1–O21 in PR #9), gebundeld naar de 10 agendapunten.
## Volgende stappen (vastgesteld door de product owner)
1. **Datamodel vastleggen**: aparte sessie (backend + PM). Oplevering: `docs/data-model.md` + ADR. Inclusief een status per reviewer-score (voorgesteld / goedgekeurd), bewijs en bron (zie ADR-0001), en de verfijning van de likeness-gewichten.
2. **Dagelijkse LLM-interpretatie-job uitwerken** (backend + DevOps + QA). Eisen in `docs/interpretation-job.md`; het ontwerp moet elke maatregel tegen een lek in tokenverbruik invullen. Oplevering: een ontwerp + ADR met budget, aanbieder, model en toegestane bronnen.

## Genomen beslissingen
| ADR | Onderwerp | Status |
|---|---|---|
| [0001](decisions/0001-reviewer-scores-mvp.md) | Reviewer-scores in de MVP: halfautomatisch via Claude Code | geaccepteerd |
| [0002](decisions/0002-repo-inrichting-en-zichtbaarheid.md) | Repo-inrichting en zichtbaarheid (openbaar maken voor gratis branch protection) | geaccepteerd |
| 0003 (PR #12) | YouTube-transcripts voor extractie van reviewer-scores (wijzigt ADR-0001) | geaccepteerd |
| 0003 (PR #12) | YouTube-transcripts gebruiken voor extractie, één stem per reviewer | geaccepteerd |

Detailbesluiten PM: alleen squash-merge; precies één `role:`-label per issue (de eigenaar).

## MVP-onderdelen
| Onderdeel | Status |
|---|---|
| Zoeken | open |
| Detailpagina | open |
| Vergelijking met 3 meest gelijkende schoenen | open |
| EN/NL | open |
| Winkels per locatie | open |
| Startdata (2–3 merken) | open |

## Wacht op de product owner
- **PR #3 mergen.**
- **Issue #6**: e-mailadres afschermen voor nieuwe commits.
- **Webworkflows van het Project-bord aanzetten** (zie issue #10 en `docs/ops.md` §5 stap 5).
- **Datamodel-sessie 1 december**: de beslissingen O1–O21.

## Risico's en open vragen
- **Reviewer-data schaars** (pilot): maar 2 bruikbare reviewers voor de Vomero 18. 4 grote reviewsites sluiten AI uit in robots.txt (opt-out) en YouTube gaf HTTP 429. Dit raakt het onderscheidend vermogen uit de brief (reviewer-bereiken). Opties bespreken bij A4: toestemming vragen aan reviewers, meer kleine reviewers, en de verwachting bijstellen (bereik bij n ≥ 2).
- **Merken die bots blokkeren** (Adidas, New Balance, Asics, HOKA; On onzeker): automatisch scrapen kan voor de helft van de merken uit de brief mogelijk niet. Niet omzeilen. In de sessie beslissen (O4): handmatige invoer met bron-URL en beschikbaarheid via aanbieders.
- **Scraper vanaf GitHub Actions** (datacenter-IP) wordt mogelijk vaker geblokkeerd dan de steekproef. Voorstel: een spike vóór de stack-ADR (O2).
- **Licentie**: de repo is openbaar zonder licentie; keuze volgt later (geen MVP-blokker).
- **E-mailadres in commits**: oudere commits tonen het persoonlijke adres van de product owner (issue #6).
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Er is een budgetbesluit nodig in de ADR van de interpretatie-job.
- **Toegang tot reviewer-data (hoog)**: transcripts mogen volgens ADR-0003, maar YouTube gaf in de pilot Vomero 18 (PR #13) twee keer direct HTTP 429. Ook sluiten Doctors of Running, Road Trail Run, Runner's World en The Running Channel AI uit in robots.txt, en dat respecteren we. In de pilot waren maar 2 reviewers bruikbaar (BITR, WearTesters). Dit bedreigt de reviewer-bereiken uit de brief. Opties: reviewers om toestemming vragen, de PO kijkt video's zelf, of een andere route (bijv. labdata). Bespreken in de sessie (A4).
- **Gratis database**: pauzeert mogelijk bij inactiviteit. Waarschijnlijk geen probleem, omdat de dagelijkse scraper elke dag schrijft. DevOps verifieert dit in de stack-ADR, samen met de limieten, het voorkomen van lock-in (standaard Postgres) en een vangnet voor de zoekbalk.
